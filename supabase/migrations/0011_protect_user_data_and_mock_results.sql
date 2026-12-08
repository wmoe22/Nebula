-- These writes belong to the signup trigger or the application backend.
drop policy if exists "Users can insert own profile" on public.profiles;
revoke insert on public.profiles from anon, authenticated;

drop policy if exists "Users can upsert own diagnostic flag" on public.user_entitlements;
drop policy if exists "Users can update own diagnostic flag" on public.user_entitlements;
revoke insert, update, delete on public.user_entitlements from anon, authenticated;
drop trigger if exists trg_prevent_client_entitlement_escalation on public.user_entitlements;
drop function if exists public.prevent_client_entitlement_escalation();

drop policy if exists "Anyone can insert question reports" on public.question_reports;
revoke insert on public.question_reports from anon, authenticated;

drop policy if exists "Users manage own mock tests" on public.mock_tests;
create policy "Users read own mock tests" on public.mock_tests for select
to authenticated using (auth.uid() = user_id);
drop policy if exists "Users manage own mock test results" on public.mock_test_results;
create policy "Users read own mock test results" on public.mock_test_results for select
to authenticated using (auth.uid() = user_id);
revoke insert, update, delete on public.mock_tests, public.mock_test_results
from anon, authenticated;

-- A NULL mode identifies a legacy row whose origin could not be verified.
alter table public.mock_tests
  add column generated_mode text check (generated_mode in ('standard', 'diagnostic', 'adaptive')),
  add column completed_response jsonb;

create function public.record_mock_test_submission(
  p_test_id uuid,
  p_user_id uuid,
  p_answers jsonb,
  p_response jsonb
) returns jsonb
language plpgsql
security invoker
set search_path = ''
as $$
declare
  exam public.mock_tests%rowtype;
  access public.user_entitlements%rowtype;
  pro boolean;
  response jsonb;
begin
  select * into exam from public.mock_tests
    where id = p_test_id and user_id = p_user_id for update;
  if not found then
    return jsonb_build_object('status', 'not_found');
  end if;
  if exam.generated_mode is null then
    return jsonb_build_object('status', 'legacy');
  end if;
  if exam.completed_response is not null then
    return jsonb_build_object('status', 'ok', 'response', exam.completed_response);
  end if;

  -- This row lock serializes submissions of different free exams by the same user.
  insert into public.user_entitlements (user_id) values (p_user_id)
    on conflict (user_id) do nothing;
  select * into strict access from public.user_entitlements
    where user_id = p_user_id for update;

  pro := access.plan_tier = 'pro'
    and coalesce(access.expires_at > clock_timestamp(), false);
  if not pro and (access.diagnostic_completed or exam.generated_mode = 'adaptive') then
    return jsonb_build_object('status', 'payment_required');
  end if;
  if not access.diagnostic_completed and (not pro or exam.generated_mode = 'diagnostic') then
    update public.user_entitlements set diagnostic_completed = true, updated_at = now()
      where user_id = p_user_id;
  end if;
  response := p_response || jsonb_build_object('paywall_required', not pro);

  insert into public.mock_test_results (
    mock_test_id, user_id, score, total, skill_breakdown, answers
  ) values (
    p_test_id, p_user_id, (response ->> 'score')::integer,
    (response ->> 'total')::integer, response -> 'skill_breakdown', p_answers
  );
  update public.mock_tests set completed_response = response
    where id = p_test_id;

  return jsonb_build_object('status', 'ok', 'response', response);
end;
$$;

revoke execute on function public.record_mock_test_submission(uuid, uuid, jsonb, jsonb)
  from public, anon, authenticated;
grant execute on function public.record_mock_test_submission(uuid, uuid, jsonb, jsonb)
  to service_role;
