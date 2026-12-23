create function public.restore_progress(p_user_id uuid)
returns jsonb
language sql
stable
set search_path = ''
as $$
  select jsonb_build_object(
    'exam_date', (select exam_date from public.profiles where id = p_user_id),
    'daily_goal', (select daily_goal from public.profiles where id = p_user_id),
    'lesson_results', coalesce((
      select jsonb_agg(jsonb_build_object(
        'id', coalesce(client_id, 'server:' || id::text),
        'lesson_id', lesson_id,
        'xp', xp,
        'accuracy', accuracy,
        'completed_at', completed_at
      ))
      from public.lesson_results
      where user_id = p_user_id
    ), '[]'::jsonb),
    'question_attempts', coalesce((
      select jsonb_agg(jsonb_build_object(
        'id', coalesce(attempt.client_id, 'server:' || attempt.id::text),
        'question_id', coalesce(attempt.question_id, attempt.practice_question_id),
        'skill', coalesce(lesson_question.skill, practice_question.skill),
        'correct', attempt.correct,
        'attempted_at', attempt.attempted_at,
        'next_review_at', attempt.next_review_at,
        'review_stage', attempt.review_stage
      ))
      from public.question_attempts as attempt
      left join public.questions as lesson_question on lesson_question.id = attempt.question_id
      left join questionbank.questions as practice_question on practice_question.id = attempt.practice_question_id
      where attempt.user_id = p_user_id
    ), '[]'::jsonb),
    'daily_activity', coalesce((
      select jsonb_agg(jsonb_build_object(
        'activity_date', activity_date,
        'xp', xp,
        'minutes', minutes
      ))
      from public.daily_activity
      where user_id = p_user_id
    ), '[]'::jsonb)
  );
$$;

revoke all on function public.restore_progress(uuid) from public, anon, authenticated;
grant execute on function public.restore_progress(uuid) to service_role;
