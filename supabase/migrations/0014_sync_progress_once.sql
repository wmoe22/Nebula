alter table public.profiles
  drop constraint profiles_daily_goal_check,
  add constraint profiles_daily_goal_check check (daily_goal in (5, 10, 15, 20, 30));

alter table public.lesson_results
  add column client_id text,
  add constraint lesson_results_user_client_id_key unique (user_id, client_id);

alter table public.question_attempts
  add column client_id text,
  add column practice_question_id uuid references questionbank.questions(id) on delete cascade,
  alter column question_id drop not null,
  add constraint question_attempts_one_question
    check (num_nonnulls(question_id, practice_question_id) = 1),
  add constraint question_attempts_user_client_id_key unique (user_id, client_id);

create index question_attempts_practice_question_idx
  on public.question_attempts (practice_question_id)
  where practice_question_id is not null;

create function public.sync_progress(p_user_id uuid, p_payload jsonb)
returns jsonb
language plpgsql
set search_path = ''
as $$
declare
  lesson_count integer;
  attempt_count integer;
  day_count integer;
begin
  if p_payload->>'exam_date' is not null or p_payload->>'daily_goal' is not null then
    insert into public.profiles (id, exam_date, daily_goal)
    values (
      p_user_id, (p_payload->>'exam_date')::date,
      coalesce((p_payload->>'daily_goal')::integer, 10)
    )
    on conflict (id) do update set
      exam_date = coalesce(excluded.exam_date, public.profiles.exam_date),
      daily_goal = coalesce((p_payload->>'daily_goal')::integer, public.profiles.daily_goal);
  end if;

  with valid as materialized (
    select incoming.*
    from jsonb_to_recordset(p_payload->'lesson_results')
      as incoming(id text, lesson_id uuid, xp integer, accuracy numeric, completed_at timestamptz)
    join public.lessons on lessons.id = incoming.lesson_id
  ), inserted as (
    insert into public.lesson_results (user_id, client_id, lesson_id, xp, accuracy, completed_at)
    select p_user_id, id, lesson_id, xp, accuracy, completed_at from valid
    on conflict (user_id, client_id) do nothing
  )
  select count(*) into lesson_count from valid;

  with valid as materialized (
    select incoming.id, lesson_question.id as lesson_question_id,
      practice_question.id as practice_question_id, incoming.correct,
      incoming.attempted_at, incoming.next_review_at, incoming.review_stage,
      incoming.selected_choice, incoming.error_cause, incoming.elapsed_seconds
    from jsonb_to_recordset(p_payload->'question_attempts') as incoming(
      id text, question_id uuid, correct boolean, attempted_at timestamptz,
      next_review_at timestamptz, review_stage integer, selected_choice text,
      error_cause text, elapsed_seconds integer
    )
    left join public.questions as lesson_question on lesson_question.id = incoming.question_id
    left join (
      questionbank.questions as practice_question
      join questionbank.exam_sets as practice_set
        on practice_set.id = practice_question.exam_set_id and practice_set.is_practice
    ) on practice_question.id = incoming.question_id and lesson_question.id is null
    where lesson_question.id is not null or practice_question.id is not null
  ), inserted as (
    insert into public.question_attempts (
      user_id, client_id, question_id, practice_question_id, correct,
      attempted_at, next_review_at, review_stage, selected_choice, error_cause, elapsed_seconds
    )
    select p_user_id, id, lesson_question_id, practice_question_id, correct,
      attempted_at, next_review_at, review_stage, selected_choice, error_cause, elapsed_seconds
    from valid
    on conflict (user_id, client_id) do nothing
  )
  select count(*) into attempt_count from valid;

  insert into public.daily_activity (user_id, activity_date, xp, minutes)
  select p_user_id, activity_date, max(xp), max(minutes)
  from jsonb_to_recordset(p_payload->'daily_activity')
    as incoming(activity_date date, xp integer, minutes integer)
  group by activity_date
  on conflict (user_id, activity_date) do update set
    xp = greatest(excluded.xp, public.daily_activity.xp),
    minutes = greatest(excluded.minutes, public.daily_activity.minutes);
  get diagnostics day_count = row_count;

  return jsonb_build_object(
    'synced_lessons', lesson_count,
    'synced_attempts', attempt_count,
    'synced_days', day_count
  );
end;
$$;

revoke all on function public.sync_progress(uuid, jsonb) from public, anon, authenticated;
grant execute on function public.sync_progress(uuid, jsonb) to service_role;
