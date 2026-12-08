-- 1. Create dedicated schema
create schema if not exists questionbank;

grant usage on schema questionbank to anon, authenticated, service_role;

-- 2. Exam / Test Sets (maps to each JSON file in questionbank/gen/)
create table if not exists questionbank.exam_sets (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  title text not null,
  jlpt_level text not null default 'N5',
  is_free_diagnostic boolean not null default false,
  total_questions integer not null default 0,
  time_limit_minutes integer not null default 90,
  is_published boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- 3. Question Bank Items (maps 1:1 to questionbank/gen/*.json entries)
create table if not exists questionbank.questions (
  id uuid primary key default gen_random_uuid(),
  source_id text unique not null,
  exam_set_id uuid references questionbank.exam_sets(id) on delete cascade,
  order_index integer not null,
  skill text not null check (skill in ('vocab', 'grammar', 'reading', 'listening')),
  category text not null,
  instruction_ja text,
  passage_ja text,
  prompt_ja text not null,
  prompt_my text,
  choices jsonb not null,
  correct_order text not null,
  correct_answer text not null,
  audio_url text,
  listening_script text,
  image_urls jsonb not null default '[]'::jsonb,
  explanation text,
  explanation_my text,
  is_published boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (exam_set_id, order_index)
);

create index if not exists idx_qb_questions_exam_order
  on questionbank.questions (exam_set_id, order_index);

create index if not exists idx_qb_questions_skill_category
  on questionbank.questions (skill, category)
  where is_published = true;

-- 4. Row-Level Security
alter table questionbank.exam_sets enable row level security;
alter table questionbank.questions enable row level security;

drop policy if exists "Authenticated users can read published exam sets" on questionbank.exam_sets;
create policy "Authenticated users can read published exam sets"
  on questionbank.exam_sets for select
  to authenticated
  using (is_published = true);

drop policy if exists "Authenticated users can read published questionbank items" on questionbank.questions;
create policy "Authenticated users can read published questionbank items"
  on questionbank.questions for select
  to authenticated
  using (is_published = true);

grant select on questionbank.exam_sets, questionbank.questions to authenticated;
grant all on questionbank.exam_sets, questionbank.questions to service_role;

-- 5. Expose questionbank schema via PostgREST (requires reload)
alter role authenticator set pgrst.db_schemas = 'public, graphql_public, questionbank';
notify pgrst, 'reload config';
