alter table public.question_reports
  alter column question_id drop not null,
  add column bank_question_id uuid references questionbank.questions(id) on delete cascade,
  add column question_prompt_ja text,
  add constraint question_reports_one_question
    check (num_nonnulls(question_id, bank_question_id) = 1);

create index question_reports_user_created_idx
  on public.question_reports (user_id, created_at desc);

create function public.create_question_report(
  p_user_id uuid, p_question_id uuid, p_reason text, p_note text
)
returns jsonb
language plpgsql
set search_path = ''
as $$
declare
  lesson_id uuid;
  bank_id uuid;
  prompt text;
  report public.question_reports%rowtype;
begin
  select q.id, q.prompt_ja into lesson_id, prompt
  from public.questions as q
  join public.lessons as l on l.id = q.lesson_id
  join public.units as u on u.id = l.unit_id
  where q.id = p_question_id and q.status = 'published' and u.published;

  if lesson_id is null then
    select q.id, q.prompt_ja into bank_id, prompt
    from questionbank.questions as q
    join questionbank.exam_sets as e on e.id = q.exam_set_id
    where q.id = p_question_id
      and (
        (q.is_published and e.is_published and e.is_practice)
        or exists (
          select 1 from public.mock_tests as test
          where test.user_id = p_user_id and test.generated_mode is not null
            and test.question_ids ? p_question_id::text
        )
      );
  end if;

  if lesson_id is null and bank_id is null then
    return jsonb_build_object('status', 'not_found');
  end if;

  perform pg_advisory_xact_lock(hashtextextended(p_user_id::text, 0));
  if (
    select count(*) from public.question_reports
    where user_id = p_user_id and created_at >= now() - interval '1 hour'
  ) >= 20 then
    return jsonb_build_object('status', 'rate_limited');
  end if;

  insert into public.question_reports (
    user_id, question_id, bank_question_id, question_prompt_ja, reason, note
  ) values (
    p_user_id, lesson_id, bank_id, prompt, p_reason, left(p_note, 500)
  ) returning * into report;

  return jsonb_build_object(
    'id', report.id, 'question_id', p_question_id,
    'reason', report.reason, 'status', report.status
  );
end;
$$;

revoke all on function public.create_question_report(uuid, uuid, text, text)
  from public, anon, authenticated;
grant execute on function public.create_question_report(uuid, uuid, text, text)
  to service_role;
