# Unit U3 Review

## Unit Verdict
Unit `U3` (`U3_L01` through `U3_L06`) is very solid. All 63 assigned vocabulary words, 11 grammar tags, and 20 new kanji are covered with 100% plan compliance, `0` occurrences of `အမှုန်` (consistent `ဝိဘတ်`), `0` bare kanji in examples or dialogues, `0` 5-word source-book overlaps, and clear Burmese explanations of irregular hours/minutes, `ます` conjugations, time particle `に`, motion verbs (`へ`/`で`), and total negation (`〜も`). The unit verdict is **REVISE** due to `2` MAJOR unnatural date-predicate examples in `U3_L02` (`一月 一日は さくらですか。` and `八月 八日は 病院じゃありません。`), plus `4` MINOR items (missing space in `U3_L05` `dialogue[0]` causing JSON/MD mismatch, and missing furigana in `memory_hook` in `U3_L04`–`U3_L06`). Applying the 6 fixes in `proposed_changes.json` will make Unit `U3` ready for human review.

## Lesson Summary Table

| Lesson | Verdict | Accuracy | Naturalness | Burmese Quality | Teaching Clarity | Originality |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| [U3_L01](file:///home/wmoe/Programming/Work/testtake/content/U3/U3_L01.json) | APPROVE | 5 | 5 | 5 | 5 | 5 |
| [U3_L02](file:///home/wmoe/Programming/Work/testtake/content/U3/U3_L02.json) | REVISE | 5 | 3 | 5 | 5 | 5 |
| [U3_L03](file:///home/wmoe/Programming/Work/testtake/content/U3/U3_L03.json) | APPROVE | 5 | 5 | 5 | 5 | 5 |
| [U3_L04](file:///home/wmoe/Programming/Work/testtake/content/U3/U3_L04.json) | REVISE | 5 | 5 | 5 | 4 | 5 |
| [U3_L05](file:///home/wmoe/Programming/Work/testtake/content/U3/U3_L05.json) | REVISE | 5 | 5 | 5 | 4 | 5 |
| [U3_L06](file:///home/wmoe/Programming/Work/testtake/content/U3/U3_L06.json) | REVISE | 5 | 5 | 5 | 4 | 5 |

---

## Findings by Severity

### BLOCKER
None.

### MAJOR

#### MAJOR-01
- **Check.** Check B.1 and E.6
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U3_L02`, `vocab[0].example` ([U3_L02.json](file:///home/wmoe/Programming/Work/testtake/content/U3/U3_L02.json#L19))
- **What is wrong.** `一月(いちがつ) 一日(ついたち)は さくらですか。` ("Is January 1st cherry blossoms?") is semantically unnatural and off-season.
- **Why it matters.** Uses an odd noun predicate on a calendar date.
- **Proposed fix.** Replace with `一月(いちがつ) 一日(ついたち)は 休(やす)みです。` (`"ဇန်နဝါရီ ၁ ရက်နေ့က အားလပ်ရက်ပါ။"`).

#### MAJOR-02
- **Check.** Check B.1 and E.6
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U3_L02`, `vocab[7].example` ([U3_L02.json](file:///home/wmoe/Programming/Work/testtake/content/U3/U3_L02.json#L117))
- **What is wrong.** `八月(はちがつ) 八日(ようか)は 病院(びょういん)じゃありません。` ("August 8th is not a hospital") is unnatural.
- **Why it matters.** Negating a building noun as a date predicate confuses learners.
- **Proposed fix.** Replace with `八月(はちがつ) 八日(ようか)は パーティーじゃありません。` (`"ဩဂုတ်လ ၈ ရက်နေ့က ပါတီပွဲ မဟုတ်ပါဘူး။"`).

### MINOR

#### MINOR-01
- **Check.** Check A.1 and B.2
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U3_L05`, `dialogue[0].ja` ([U3_L05.json](file:///home/wmoe/Programming/Work/testtake/content/U3/U3_L05.json#L257))
- **What is wrong.** `きょうは何(なん)で` omits the space after `は` (`きょうは 何(なん)で` in `U3_L05.md`).
- **Why it matters.** Causes a JSON/MD mismatch and inconsistent word spacing.
- **Proposed fix.** Add the space after `は` in `U3_L05.json` (`きょうは 何(なん)で`).

#### MINOR-02
- **Check.** Check B.2
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U3_L04` `grammar[0].memory_hook` ([L200](file:///home/wmoe/Programming/Work/testtake/content/U3/U3_L04.json#L200)), `U3_L05` `grammar[0].memory_hook` ([L209](file:///home/wmoe/Programming/Work/testtake/content/U3/U3_L05.json#L209)), `U3_L06` `grammar[0].memory_hook` ([L190](file:///home/wmoe/Programming/Work/testtake/content/U3/U3_L06.json#L190))
- **What is wrong.** Taught kanji in `memory_hook` (`毎日`, `行きます・来ます・帰ります`, `一人`) omit `漢字(かな)` furigana.
- **Why it matters.** Minor inconsistency with early-unit furigana rules.
- **Proposed fix.** Add `(かな)` furigana in those three `memory_hook` fields (see `proposed_changes.json`).

---

## Items Needing a Human

### Japanese Speaker
1. Verify naturalness of all 6 dialogues, especially `U3_L01` (`毎(まい)あさ、コーヒーです。`) and `U3_L06` weekend plans dialogue.

### Burmese Reader
1. Review Burmese explanations for irregular hours (`よじ`, `しちじ`, `くじ`), minutes (`ふん/ぷん`), months (`しがつ`, `しちがつ`, `くがつ`), the 4 polite `ます` forms, time particle `に` vs zero-particle words, `へ` vs `で` vs `歩いて`, and `どこへも / だれとも / 何も` + negative.

### Decisions for You
1. Approve applying the 6 edits in [proposed_changes.json](file:///home/wmoe/Programming/Work/testtake/review/U3/proposed_changes.json) across `U3_L02`, `U3_L04`, `U3_L05`, and `U3_L06`.

---

## What Is Good
- **Clean `U3_L01` and `U3_L03` lessons.** Both are ready for human review (`APPROVE`).
- **Consistent `ဝိဘတ်` terminology and zero bare kanji in examples/dialogues.** `0` `အမှုန်` across all 6 lessons and `0` disallowed kanji.
- **Zero copied sentences.** `0` 5-word matches and `0` Japanese 12-char matches in `U3_L02`–`U3_L06`.

---

## Patterns Noticed Across Lessons
1. **Unnatural noun predicates on dates.** `U3_L02` (`一月一日は さくらですか`, `八月八日は 病院じゃありません`) repeated the same date-predicate pattern seen in `U2_L05` (`四日は がっこうじゃありません`).
2. **Missing furigana in `memory_hook`.** `U3_L04`–`U3_L06` omitted furigana on taught kanji in `memory_hook`.

---

## Script Statistics (`U3_L01` to `U3_L06`)
- **Plan compliance ([check_plan_compliance.py](file:///home/wmoe/Programming/Work/testtake/review/U3/scripts/check_plan_compliance.py)):**
  - `63/63` vocab, `11/11` grammar tags, `20/20` new kanji (`65` cumulative).
  - `0` bare kanji in examples/dialogue, `0` disallowed kanji, `0` `အမှုန်` occurrences.
  - `1` JSON/MD spacing mismatch (`U3_L05` `dialogue[0]`); `3` `memory_hook` bare-kanji items (`U3_L04`–`U3_L06`).
- **Overlap check ([check_overlap.py](file:///home/wmoe/Programming/Work/testtake/review/U3/scripts/check_overlap.py)):**
  - Total fields checked: `849` across `38` source files.
  - 5-word matches: `0` across all 6 lessons.
  - Japanese 12-char matches: `1` (`U3_L01` `dialogue[0].ja`, length 12 chars).
