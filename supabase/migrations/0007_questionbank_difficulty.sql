alter table questionbank.questions
  add column if not exists difficulty text not null default 'medium'
  check (difficulty in ('easy', 'medium', 'hard'));

create index if not exists idx_qb_questions_difficulty
  on questionbank.questions (difficulty)
  where is_published = true;
