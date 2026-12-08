-- Add Learn Phase study_cards payload to lessons for "Learn First, Test Second" curriculum.

alter table public.lessons
  add column if not exists study_cards jsonb not null default '[]'::jsonb;
