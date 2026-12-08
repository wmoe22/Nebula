create extension if not exists pgcrypto;

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  exam_date date,
  daily_goal integer not null default 10 check (daily_goal in (5, 10, 15)),
  role text not null default 'user' check (role in ('user', 'admin')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create trigger profiles_set_updated_at
before update on public.profiles
for each row execute function public.set_updated_at();

create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.profiles (id, display_name)
  values (new.id, coalesce(new.raw_user_meta_data->>'full_name', new.raw_user_meta_data->>'name'))
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
after insert on auth.users
for each row execute function public.handle_new_user();

create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1
    from public.profiles
    where id = auth.uid()
      and role = 'admin'
  );
$$;

create or replace function public.prevent_role_escalation()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  if new.role is distinct from old.role and not public.is_admin() then
    raise exception 'Only admins can change profile role';
  end if;
  return new;
end;
$$;

create trigger profiles_prevent_role_escalation
before update on public.profiles
for each row execute function public.prevent_role_escalation();

create table public.units (
  id uuid primary key default gen_random_uuid(),
  level text not null default 'N5' check (level in ('N5')),
  sort_order integer not null,
  title_ja text not null,
  title_my text not null,
  version integer not null default 1 check (version >= 1),
  published boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index units_sort_order_idx on public.units (sort_order);

create trigger units_set_updated_at
before update on public.units
for each row execute function public.set_updated_at();

create table public.lessons (
  id uuid primary key default gen_random_uuid(),
  unit_id uuid not null references public.units(id) on delete cascade,
  sort_order integer not null,
  title_ja text not null,
  title_my text not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index lessons_unit_sort_idx on public.lessons (unit_id, sort_order);

create trigger lessons_set_updated_at
before update on public.lessons
for each row execute function public.set_updated_at();

create table public.questions (
  id uuid primary key default gen_random_uuid(),
  lesson_id uuid not null references public.lessons(id) on delete cascade,
  sort_order integer not null default 0,
  type text not null check (type in ('multiple_choice', 'fill_in_blank', 'sentence_reorder', 'listening')),
  skill text not null check (skill in ('vocab', 'grammar', 'reading', 'listening')),
  grammar_tag text not null default '',
  prompt_ja text not null,
  prompt_my text not null,
  options jsonb not null default '[]'::jsonb,
  correct_answer text not null,
  explanation_my text not null,
  audio_path text,
  status text not null default 'draft' check (status in ('draft', 'reviewed', 'published')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index questions_lesson_sort_idx on public.questions (lesson_id, sort_order);
create index questions_skill_status_idx on public.questions (skill, status);

create trigger questions_set_updated_at
before update on public.questions
for each row execute function public.set_updated_at();

create table public.lesson_results (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  lesson_id uuid not null references public.lessons(id) on delete cascade,
  xp integer not null check (xp >= 0),
  accuracy numeric(5,2) not null check (accuracy >= 0 and accuracy <= 100),
  completed_at timestamptz not null default now()
);

create index lesson_results_user_completed_idx on public.lesson_results (user_id, completed_at desc);

create table public.question_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  question_id uuid not null references public.questions(id) on delete cascade,
  correct boolean not null,
  attempted_at timestamptz not null default now(),
  next_review_at timestamptz,
  review_stage integer not null default 0 check (review_stage >= 0)
);

create index question_attempts_user_review_idx on public.question_attempts (user_id, next_review_at);
create index question_attempts_user_question_idx on public.question_attempts (user_id, question_id, attempted_at desc);

create table public.daily_activity (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  activity_date date not null,
  xp integer not null default 0 check (xp >= 0),
  minutes integer not null default 0 check (minutes >= 0),
  unique (user_id, activity_date)
);

create index daily_activity_user_date_idx on public.daily_activity (user_id, activity_date desc);

create table public.mock_tests (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  duration_seconds integer not null check (duration_seconds > 0),
  question_ids jsonb not null,
  created_at timestamptz not null default now()
);

create index mock_tests_user_created_idx on public.mock_tests (user_id, created_at desc);

create table public.mock_test_results (
  id uuid primary key default gen_random_uuid(),
  mock_test_id uuid not null references public.mock_tests(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  score integer not null check (score >= 0),
  total integer not null check (total > 0),
  skill_breakdown jsonb not null,
  answers jsonb not null default '{}'::jsonb,
  completed_at timestamptz not null default now()
);

create index mock_test_results_user_completed_idx on public.mock_test_results (user_id, completed_at desc);

create table public.waitlist_entries (
  id uuid primary key default gen_random_uuid(),
  email text not null unique,
  locale text not null default 'my' check (locale in ('my', 'en')),
  created_at timestamptz not null default now()
);

-- Enable Row Level Security on every table
alter table public.profiles enable row level security;
alter table public.units enable row level security;
alter table public.lessons enable row level security;
alter table public.questions enable row level security;
alter table public.lesson_results enable row level security;
alter table public.question_attempts enable row level security;
alter table public.daily_activity enable row level security;
alter table public.mock_tests enable row level security;
alter table public.mock_test_results enable row level security;
alter table public.waitlist_entries enable row level security;

-- profiles policies
create policy "Users can view own profile or admin can view all"
on public.profiles for select
using (auth.uid() = id or public.is_admin());

create policy "Users can insert own profile"
on public.profiles for insert
with check (auth.uid() = id);

create policy "Users can update own profile"
on public.profiles for update
using (auth.uid() = id or public.is_admin())
with check (auth.uid() = id or public.is_admin());

-- units policies
create policy "Anyone can read published units or admin reads all"
on public.units for select
using (published = true or public.is_admin());

create policy "Admins can insert units"
on public.units for insert
with check (public.is_admin());

create policy "Admins can update units"
on public.units for update
using (public.is_admin())
with check (public.is_admin());

create policy "Admins can delete units"
on public.units for delete
using (public.is_admin());

-- lessons policies
create policy "Anyone can read lessons in published units or admin reads all"
on public.lessons for select
using (
  public.is_admin()
  or exists (
    select 1 from public.units u
    where u.id = unit_id and u.published = true
  )
);

create policy "Admins can insert lessons"
on public.lessons for insert
with check (public.is_admin());

create policy "Admins can update lessons"
on public.lessons for update
using (public.is_admin())
with check (public.is_admin());

create policy "Admins can delete lessons"
on public.lessons for delete
using (public.is_admin());

-- questions policies
create policy "Anyone can read published questions in published units or admin reads all"
on public.questions for select
using (
  public.is_admin()
  or (
    status = 'published'
    and exists (
      select 1
      from public.lessons l
      join public.units u on u.id = l.unit_id
      where l.id = lesson_id and u.published = true
    )
  )
);

create policy "Admins can insert questions"
on public.questions for insert
with check (public.is_admin());

create policy "Admins can update questions"
on public.questions for update
using (public.is_admin())
with check (public.is_admin());

create policy "Admins can delete questions"
on public.questions for delete
using (public.is_admin());

-- lesson_results policies
create policy "Users read own lesson results or admin reads all"
on public.lesson_results for select
using (auth.uid() = user_id or public.is_admin());

create policy "Users write own lesson results"
on public.lesson_results for insert
with check (auth.uid() = user_id);

create policy "Users update own lesson results"
on public.lesson_results for update
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "Users delete own lesson results"
on public.lesson_results for delete
using (auth.uid() = user_id);

-- question_attempts policies
create policy "Users read own question attempts or admin reads all"
on public.question_attempts for select
using (auth.uid() = user_id or public.is_admin());

create policy "Users write own question attempts"
on public.question_attempts for insert
with check (auth.uid() = user_id);

create policy "Users update own question attempts"
on public.question_attempts for update
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "Users delete own question attempts"
on public.question_attempts for delete
using (auth.uid() = user_id);

-- daily_activity policies
create policy "Users manage own daily activity"
on public.daily_activity for all
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

-- mock_tests policies
create policy "Users manage own mock tests"
on public.mock_tests for all
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

-- mock_test_results policies
create policy "Users manage own mock test results"
on public.mock_test_results for all
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

-- waitlist_entries policies
create policy "Anyone can join waitlist"
on public.waitlist_entries for insert
with check (true);

create policy "Admins can view waitlist"
on public.waitlist_entries for select
using (public.is_admin());

-- Storage bucket for audio files
insert into storage.buckets (id, name, public)
values ('audio', 'audio', true)
on conflict (id) do nothing;

create policy "Public read access for audio bucket"
on storage.objects for select
using (bucket_id = 'audio');

create policy "Admins can upload audio"
on storage.objects for insert
with check (bucket_id = 'audio' and public.is_admin());

create policy "Admins can update audio"
on storage.objects for update
using (bucket_id = 'audio' and public.is_admin());

create policy "Admins can delete audio"
on storage.objects for delete
using (bucket_id = 'audio' and public.is_admin());
