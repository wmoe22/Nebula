-- Add question_reports table and review/mock metadata on questions.

alter table public.questions
  add column if not exists difficulty smallint not null default 1 check (difficulty between 1 and 3),
  add column if not exists mock_section text check (mock_section in ('vocab', 'grammar_reading', 'listening')),
  add column if not exists reviewed_by uuid references auth.users(id) on delete set null,
  add column if not exists reviewed_at timestamptz;

create table if not exists public.question_reports (
  id uuid primary key default gen_random_uuid(),
  question_id uuid not null references public.questions(id) on delete cascade,
  user_id uuid references auth.users(id) on delete set null,
  reason text not null check (reason in ('wrong_answer', 'unclear_burmese', 'audio_issue', 'typo', 'other')),
  note text not null default '',
  status text not null default 'open' check (status in ('open', 'resolved', 'dismissed')),
  created_at timestamptz not null default now(),
  resolved_at timestamptz
);

create index if not exists question_reports_status_created_idx
  on public.question_reports (status, created_at desc);

create index if not exists question_reports_question_idx
  on public.question_reports (question_id);

alter table public.question_reports enable row level security;

drop policy if exists "Anyone can insert question reports" on public.question_reports;
create policy "Anyone can insert question reports"
on public.question_reports for insert
with check (true);

drop policy if exists "Admins can read question reports" on public.question_reports;
create policy "Admins can read question reports"
on public.question_reports for select
using (public.is_admin());

drop policy if exists "Admins can update question reports" on public.question_reports;
create policy "Admins can update question reports"
on public.question_reports for update
using (public.is_admin())
with check (public.is_admin());

grant select, insert, update, delete on public.question_reports to authenticated;
grant insert on public.question_reports to anon;
