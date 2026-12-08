alter table questionbank.exam_sets
  add column is_practice boolean not null default false;

-- Sets 38–40 are the practice corpus. The diagnostic and other generated sets
-- remain answer-key private and are graded by the backend.
update questionbank.exam_sets
set is_practice = true
where slug in (
  'jlpt_n5_generated_test_38',
  'jlpt_n5_generated_test_39',
  'jlpt_n5_generated_test_40'
)
  and not is_free_diagnostic;

alter table questionbank.exam_sets
  add constraint exam_set_practice_not_diagnostic
  check (not (is_practice and is_free_diagnostic));

drop policy "Authenticated users can read published exam sets" on questionbank.exam_sets;
create policy "Authenticated users can read published practice sets"
  on questionbank.exam_sets for select
  to authenticated
  using (is_published and is_practice);

drop policy "Authenticated users can read published questionbank items" on questionbank.questions;
create policy "Authenticated users can read published practice questions"
  on questionbank.questions for select
  to authenticated
  using (
    is_published and exists (
      select 1
      from questionbank.exam_sets as exam
      where exam.id = exam_set_id and exam.is_published and exam.is_practice
    )
  );

revoke select on questionbank.questions from anon, authenticated;
grant select (
  id, exam_set_id, order_index, skill, category, difficulty, instruction_ja,
  passage_ja, prompt_ja, prompt_my, choices, correct_answer, explanation,
  explanation_my, audio_url, is_published
) on questionbank.questions to authenticated;
