-- 1. Extend public.question_attempts with cause tracking and pacing metrics
alter table public.question_attempts
  add column if not exists selected_choice text,
  add column if not exists error_cause text,
  add column if not exists elapsed_seconds integer;

grant all on public.question_attempts to service_role;

-- 2. Admin RLS policies and grants for study_guides, mini_lessons, and vocab_entries
drop policy if exists "Admins can manage study guides" on public.study_guides;
create policy "Admins can manage study guides"
  on public.study_guides for all
  to authenticated
  using (public.is_admin())
  with check (public.is_admin());

grant insert, update, delete on public.study_guides to authenticated;

drop policy if exists "Admins can manage mini lessons" on public.mini_lessons;
create policy "Admins can manage mini lessons"
  on public.mini_lessons for all
  to authenticated
  using (public.is_admin())
  with check (public.is_admin());

grant insert, update, delete on public.mini_lessons to authenticated;

drop policy if exists "Admins can manage vocab entries" on questionbank.vocab_entries;
create policy "Admins can manage vocab entries"
  on questionbank.vocab_entries for all
  to authenticated
  using (public.is_admin())
  with check (public.is_admin());

grant insert, update, delete on questionbank.vocab_entries to authenticated;
