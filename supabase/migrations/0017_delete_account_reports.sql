-- A report note can contain personal information supplied by its author.
alter table public.question_reports
  drop constraint question_reports_user_id_fkey,
  add constraint question_reports_user_id_fkey
    foreign key (user_id) references auth.users(id) on delete cascade;

create index question_reports_user_id_idx on public.question_reports (user_id);
