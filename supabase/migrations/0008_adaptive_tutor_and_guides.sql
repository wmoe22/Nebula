-- 1. Extend questionbank.questions for distractor rationales, cause tags, concepts, and vocab links
alter table questionbank.questions
  add column if not exists distractor_explanations jsonb not null default '{}'::jsonb,
  add column if not exists error_cause_map jsonb not null default '{}'::jsonb,
  add column if not exists concept_id text,
  add column if not exists vocab_ids jsonb not null default '[]'::jsonb;

create index if not exists idx_qb_questions_concept
  on questionbank.questions (concept_id)
  where is_published = true;

-- 2. User entitlements for post-diagnostic paywall gating
create table if not exists public.user_entitlements (
  user_id uuid primary key references auth.users(id) on delete cascade,
  plan_tier text not null default 'free' check (plan_tier in ('free', 'pro')),
  diagnostic_completed boolean not null default false,
  expires_at timestamptz,
  updated_at timestamptz not null default now()
);

alter table public.user_entitlements enable row level security;

drop policy if exists "Users can read own entitlement" on public.user_entitlements;
create policy "Users can read own entitlement"
  on public.user_entitlements for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can upsert own diagnostic flag" on public.user_entitlements;
create policy "Users can upsert own diagnostic flag"
  on public.user_entitlements for insert
  to authenticated
  with check (auth.uid() = user_id and plan_tier = 'free');

drop policy if exists "Users can update own diagnostic flag" on public.user_entitlements;
create policy "Users can update own diagnostic flag"
  on public.user_entitlements for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

grant select, insert, update on public.user_entitlements to authenticated;
grant all on public.user_entitlements to service_role;

-- 3. Admin-authored Study Guides (test-taking strategies)
create table if not exists public.study_guides (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  category text not null check (category in (
    'elimination', 'distractor_patterns', 'time_management', 'guessing', 'skip_strategy', 'section_tips'
  )),
  title_en text not null,
  title_my text not null,
  summary_en text not null,
  summary_my text not null,
  body_md_en text not null,
  body_md_my text not null,
  sort_order integer not null default 0,
  is_published boolean not null default true,
  updated_at timestamptz not null default now()
);

alter table public.study_guides enable row level security;

drop policy if exists "Authenticated users can read published study guides" on public.study_guides;
create policy "Authenticated users can read published study guides"
  on public.study_guides for select
  to authenticated
  using (is_published = true);

grant select on public.study_guides to authenticated;
grant all on public.study_guides to service_role;

-- Seed initial admin strategy guides (idempotent on slug)
insert into public.study_guides (
  slug, category, title_en, title_my, summary_en, summary_my, body_md_en, body_md_my, sort_order
) values
(
  'eliminate-wrong-options',
  'elimination',
  'Eliminate Wrong Options First',
  'မှားသောရွေးချယ်မှုများကို ဦးစွာဖယ်ရှားနည်း',
  'Cross out impossible choices before picking your final answer.',
  'အဖြေမရွေးမီ မဖြစ်နိုင်သော ရွေးချယ်မှုများကို ဖယ်ရှားပါ။',
  'Never read 4 options looking for the single right one in isolation. Long-press or tap the strikethrough icon to cross out choices with the wrong part of speech, wrong tense, or mismatched particle. Narrowing 4 options down to 2 raises your odds from 25% to 50% immediately.',
  'ရွေးချယ်မှု ၄ ခုထဲမှ မဖြစ်နိုင်သော အဖြေများကို ဦးစွာ ဖယ်ရှားပါ။',
  1
),
(
  'spot-distractor-patterns',
  'distractor_patterns',
  'Spot JLPT N5 Distractor Traps',
  'JLPT N5 ထောင်ချောက်အဖြေများကို သိမြင်နည်း',
  'Recognize look-alike kanji, particle swaps, and time-word traps.',
  'ဆင်တူခန်းဂျိများနှင့် ဝိဘတ်ထောင်ချောက်များကို ခွဲခြားပါ။',
  'JLPT N5 distractors follow repeatable patterns: (1) Kanji Reading swaps long vs. short vowels (かわ vs かあ), (2) Sentential Grammar pairs に (destination/time) vs で (action location), and (3) Listening scripts mention two times or prices before correcting one with でも or やっぱり.',
  'JLPT N5 တွင် အသံရှည်/တို မှားယွင်းမှုနှင့် に/で ဝိဘတ်လဲလှယ်မှုများ အမေးများသည်။',
  2
),
(
  'time-management-n5',
  'time_management',
  'Manage Section Pacing Under Time Pressure',
  'စာမေးပွဲအချိန် စီမံခန့်ခွဲနည်း',
  'Budget 25s for vocab, 35s for grammar, and 60s for reading passages.',
  'ဝေါဟာရ၊ သဒ္ဒါနှင့် စာဖတ်ခြင်းအတွက် အချိန်ခွဲဝေပါ။',
  'Do not burn 3 minutes on a single grammar puzzle. Keep Vocab questions under 25 seconds, Grammar under 35 seconds, and save at least 15 minutes for Reading passages. Check the pacing report after every mock to see where you stall.',
  'မေးခွန်းတစ်ခုတည်းတွင် အချိန်အကြာကြီး မပေးဘဲ ကျော်ဖြတ်ပါ။',
  3
),
(
  'when-to-guess-and-skip',
  'skip_strategy',
  'When to Flag, Skip, and Guess',
  'မေးခွန်းကျော်ရန်နှင့် ခန့်မှန်းဖြေဆိုရန် အချိန်',
  'There is no guessing penalty on JLPT. Never leave an answer blank.',
  'JLPT တွင် အမှတ်နှုတ်ခြင်း မရှိပါ။ အဖြေလွတ် မထားပါနှင့်။',
  'If you cannot eliminate any option after 40 seconds, flag the item, pick your best remaining choice, and move on. JLPT N5 has zero penalty for wrong guesses, so leaving blanks throws away free points.',
  'စက္ကန့် ၄၀ ကျော်ပါက Flag မှတ်ပြီး အကောင်းဆုံးအဖြေတစ်ခု ရွေးချယ်၍ ရှေ့ဆက်ပါ။',
  4
)
on conflict (slug) do nothing;

-- 4. Just-in-time Mini-Lessons & Concept Dependencies
create table if not exists public.mini_lessons (
  concept_id text primary key,
  prerequisite_concepts text[] not null default '{}',
  title_en text not null,
  title_my text not null default '',
  body_md_en text not null,
  body_md_my text not null default '',
  examples_json jsonb not null default '[]'::jsonb,
  is_published boolean not null default true,
  updated_at timestamptz not null default now()
);

alter table public.mini_lessons enable row level security;

drop policy if exists "Authenticated users can read published mini lessons" on public.mini_lessons;
create policy "Authenticated users can read published mini lessons"
  on public.mini_lessons for select
  to authenticated
  using (is_published = true);

grant select on public.mini_lessons to authenticated;
grant all on public.mini_lessons to service_role;

-- 5. Exam-driven N5 Vocabulary Bank (seeded from vocabulary.md)
create table if not exists questionbank.vocab_entries (
  id uuid primary key default gen_random_uuid(),
  word_ja text unique not null,
  reading_kana text not null,
  meaning_en text not null default '',
  meaning_my text not null default '',
  exam_weight integer not null default 1,
  example_sentence_ja text,
  example_sentence_en text,
  example_sentence_my text,
  confusable_group_id text,
  audio_url text,
  memory_tip_en text,
  memory_tip_my text,
  is_published boolean not null default true,
  created_at timestamptz not null default now()
);

alter table questionbank.vocab_entries enable row level security;

drop policy if exists "Authenticated users can read published vocab entries" on questionbank.vocab_entries;
create policy "Authenticated users can read published vocab entries"
  on questionbank.vocab_entries for select
  to authenticated
  using (is_published = true);

grant select on questionbank.vocab_entries to authenticated;
grant all on questionbank.vocab_entries to service_role;
