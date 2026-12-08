# QA Report

## Phase 1 Random 10% Spot-Check Checklist (4 of 37 Lessons)

Please verify these four randomly selected lessons against the source books for missing grammar points, wrong readings, and wrong Burmese glosses.

- [ ] **learn1 Lesson 2** ([learn1_2.json](file:///home/wmoe/Programming/Work/testtake/extracts/learning/learn1_2.json))
  - Verify all 8 grammar points (demonstratives, `の` possession/pronoun, `そうですか`, `Aですか Bですか`)
  - Verify 46 vocabulary readings and Burmese glosses
  - Verify 24 kanji entries and readings
- [ ] **learn1 Lesson 8** ([learn1_8.json](file:///home/wmoe/Programming/Work/testtake/extracts/learning/learn1_8.json))
  - Verify all 7 grammar points (い-adjectives, な-adjectives, `どうですか`, `どんな`, `どれ`, `〜が〜`)
  - Verify 57 vocabulary readings and Burmese glosses
  - Verify 41 kanji entries and readings
- [ ] **learn1 Lesson 16** ([learn1_16.json](file:///home/wmoe/Programming/Work/testtake/extracts/learning/learn1_16.json))
  - Verify all 6 grammar points (`て`-form verb chaining, `〜てから`, adjective/noun `て`-form, `どうやって`, `どれ`)
  - Verify 46 vocabulary readings and Burmese glosses
  - Verify 42 kanji entries and readings
- [ ] **learn1 Lesson 18** ([learn1_18.json](file:///home/wmoe/Programming/Work/testtake/extracts/learning/learn1_18.json))
  - Verify all 6 grammar points (dictionary form, `ことができます`, `趣味は〜ことです`, `〜前に`, `なかなか`, `ぜひ`)
  - Verify 28 vocabulary readings and Burmese glosses
  - Verify 32 kanji entries and readings

## Phase 4 Safety Checks

- `scripts/overlap_check.py`: **0 flags** after rewriting 42 minor n-gram overlaps across `extracts/learning/` and `curriculum/`.
- `scripts/check_burmese.py`: **0 flags** across all 37 JSONs, 3 master CSVs, and curriculum Markdown files (all Burmese text is valid UTF-8 Unicode with zero Zawgyi codepoints, zero broken combining sequences, and zero escaped Markdown artifacts).
- Confirmed zero dialogues, example sentences, reading passages, or textbook exercises appear in any output file.
