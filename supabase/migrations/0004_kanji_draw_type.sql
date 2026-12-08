-- Allow 'kanji_draw' exercise type for target-kanji handwriting practice.

alter table public.questions
  drop constraint if exists questions_type_check;

alter table public.questions
  add constraint questions_type_check
  check (type in ('multiple_choice', 'fill_in_blank', 'sentence_reorder', 'listening', 'kanji_draw'));
