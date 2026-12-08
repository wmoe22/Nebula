# Unit U1 Review

## Unit Verdict
Unit `U1` (`U1_L01` through `U1_L04`) is high quality overall. All 44 assigned vocabulary words, 8 grammar points, and 19 kanji are covered with 100% plan compliance, zero bare kanji in examples/dialogues, zero 5-word source-book overlaps, and clear Burmese explanations contrasting Japanese SOV word order and honorifics with Burmese. The unit verdict is **REVISE**. There are `0` BLOCKERs, `3` MAJOR naturalness/consistency issues (`U1_L01` dialogue uses `わたしは せんせいです` right after warning not to; `U1_L02` has `コーヒーは いいえ、けっこうです。` and addresses Yamada as `きょうしですか`), and `4` MINOR issues (`4` occurrences of `အမှုန်` instead of `ဝိဘတ်`, plus one bare untaught kanji `違` in `U1_L04` `common_mistakes`). Applying the 8 fixes in `proposed_changes.json` will make Unit `U1` ready for human review.

## Lesson Summary Table

| Lesson | Verdict | Accuracy | Naturalness | Burmese Quality | Teaching Clarity | Originality |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| [U1_L01](file:///home/wmoe/Programming/Work/testtake/content/U1/U1_L01.json) | REVISE | 5 | 4 | 4 | 5 | 5 |
| [U1_L02](file:///home/wmoe/Programming/Work/testtake/content/U1/U1_L02.json) | REVISE | 5 | 3 | 4 | 5 | 5 |
| [U1_L03](file:///home/wmoe/Programming/Work/testtake/content/U1/U1_L03.json) | APPROVE | 5 | 5 | 5 | 5 | 5 |
| [U1_L04](file:///home/wmoe/Programming/Work/testtake/content/U1/U1_L04.json) | REVISE | 4 | 5 | 4 | 5 | 5 |

---

## Findings by Severity

### BLOCKER
None.

### MAJOR

#### MAJOR-01
- **Check.** Check B.1 and E.1
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U1_L01`, `dialogue[2]` ([U1_L01.json](file:///home/wmoe/Programming/Work/testtake/content/U1/U1_L01.json#L271))
- **What is wrong.** Satou introduces herself as `わたしは せんせいです。`, which directly contradicts `U1_L01` `grammar[0].explanation_my` (line 176), where learners are warned that `せんせい` is for addressing others and `教師` (`きょうし`) is used for one's own job.
- **Why it matters.** Contradicts the lesson's own pragmatic rule on the same screen.
- **Proposed fix.** Change Satou's line to `わたしは 日本人(にほんじん)です。` (`"ကျွန်မက ဂျပန်လူမျိုးပါ။"`).

#### MAJOR-02
- **Check.** Check B.1
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U1_L02`, `vocab[7].example` ([U1_L02.json](file:///home/wmoe/Programming/Work/testtake/content/U1/U1_L02.json#L121))
- **What is wrong.** `コーヒーは いいえ、けっこうです。` forces a topic phrase and a refusal formula into one ungrammatical/unnatural sentence.
- **Why it matters.** Native speakers do not say `コーヒーは いいえ、けっこうです。`.
- **Proposed fix.** Simplify to `いいえ、けっこうです。` (`"ဟင့်အင်း၊ တော်ပါပြီ။"`).

#### MAJOR-03
- **Check.** Check B.1 and B.6
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U1_L02`, `dialogue[2]` and `dialogue[3]` ([U1_L02.json](file:///home/wmoe/Programming/Work/testtake/content/U1/U1_L02.json#L276-L283))
- **What is wrong.** Hla asks Yamada `やまださんは きょうしですか。`. Calling a listener `きょうし` directly to their face is unnatural (`せんせいですか` is used when addressing a teacher, while `きょうし` is for self/neutral classification).
- **Why it matters.** Learners may copy `〜さんは きょうしですか` when speaking to teachers.
- **Proposed fix.** Change Hla's question to `やまださんは 会社(かいしゃ)いんですか。` and Yamada's reply to `いいえ、会社(かいしゃ)いんじゃありません。けんきゅうしゃです。`.

### MINOR

#### MINOR-01
- **Check.** Check C.3
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U1_L01` `grammar[0].common_mistakes[0].why` ([L203](file:///home/wmoe/Programming/Work/testtake/content/U1/U1_L01.json#L203)), `U1_L01` `exam_note` ([L282](file:///home/wmoe/Programming/Work/testtake/content/U1/U1_L01.json#L282)), `U1_L02` `grammar[0].common_mistakes[0].why` ([L203](file:///home/wmoe/Programming/Work/testtake/content/U1/U1_L02.json#L203)), `U1_L04` `grammar[0].explanation_my` ([L171](file:///home/wmoe/Programming/Work/testtake/content/U1/U1_L04.json#L171))
- **What is wrong.** Four occurrences of `အမှုန်` instead of the locked Burmese grammar term `ဝိဘတ်`.
- **Why it matters.** Terminology inconsistency across units.
- **Proposed fix.** Replace all 4 occurrences of `အမှုန်` with `ဝိဘတ်`.

#### MINOR-02
- **Check.** Check A.1 and B.2
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U1_L04`, `grammar[1].common_mistakes[1].wrong` ([U1_L04.json](file:///home/wmoe/Programming/Work/testtake/content/U1/U1_L04.json#L237))
- **What is wrong.** Uses untaught bare kanji `違` (`違います`) without furigana.
- **Why it matters.** Violates the zero-bare-kanji rule for `U1`.
- **Proposed fix.** Replace `違います` with `ちがいます`.

#### MINOR-03
- **Check.** Check B.1 and A.1
- **Confidence.** Medium
- **Lesson / Field / Sentence ID.** `U1_L02` `vocab[3].example` (`大学(だいがく)は がっこうです。`) and `U1_L03` `vocab[9].example` (`スウさんは 22さいです。`)
- **What is wrong.** `大学は がっこうです` is a slightly stiff truism, and `22さい` uses Arabic numerals before numbers are taught in `U2_L05`.
- **Why it matters.** Already transparently flagged in `unit_report.md` and `quality` blocks; no urgent edit required.

---

## Items Needing a Human

### Japanese Speaker
1. Confirm `日本(にほん)は あさです。` (`U1_L01`), `大学(だいがく)は がっこうです。` (`U1_L02`), and `ね`/`よ` naturalness in `U1_L04` dialogue (`インドの 大学(だいがく)の けんきゅうしゃですよ。`).
2. Confirm the proposed dialogue replacement in `U1_L02` (`会社(かいしゃ)いんですか` / `けんきゅうしゃです`).

### Burmese Reader
1. Review Burmese explanations for `は` (`wa`) vs `は` (`ha`), `〜さん/〜ちゃん` suffix order vs Burmese prefix, `じゃありません` vs `ではありません`, `も` replacing `は`, `Noun1 の Noun2`, SOV order, and `ね` vs `よ`.

### Decisions for You
1. Approve applying the 8 edits in [proposed_changes.json](file:///home/wmoe/Programming/Work/testtake/review/U1/proposed_changes.json) across `U1_L01`, `U1_L02`, and `U1_L04`.

---

## What Is Good
- **Strict kanji & furigana discipline.** Untaught kanji in vocab headwords (`員`, `医`, `者`, `初`, `方`, `教`, `師`, `研`, `究`, `失`, `礼`, `市`, `民`, `韓`, `歳`, `英`) are consistently written in kana in every sentence, and all taught kanji use `漢字(かな)` furigana.
- **Natural Burmese-contrast pedagogy.** Explanations clearly contrast `〜さん` suffix placement vs Burmese prefix (`ကို/မ`), SOV word order, `は` dropping when self-referring, and `ね` (`နော်`) vs `よ`.
- **Originality.** Zero 5-word overlaps; Japanese 12-char n-gram matches are only fixed curriculum greetings (`どうぞよろしくおねがいします` and `しつれいですがおなまえは`).

---

## Patterns Noticed Across Lessons
1. **Remaining `အမှုန်` drift.** `U1_L01`, `U1_L02`, and `U1_L04` each still had 1–2 instances of `အမှုန်` instead of `ဝိဘတ်`.
2. **`common_mistakes` outside automated kanji checks.** `U1_L04` had one untaught bare kanji (`違`) inside `common_mistakes[1].wrong` because the generator's `check_lesson.py` only checked `examples` and `dialogue`.

---

## Script Statistics (`U1_L01` to `U1_L04`)
- **Plan compliance ([check_plan_compliance.py](file:///home/wmoe/Programming/Work/testtake/review/U1/scripts/check_plan_compliance.py)):**
  - `U1_L01`–`U1_L04`: `44/44` vocab, `8/8` grammar tags, `19/19` kanji, `0` bare kanji in examples/dialogue, `0` disallowed kanji, `0` MD missing strings.
  - Bare kanji in `common_mistakes`: `1` (`違` in `U1_L04`).
  - `အမှုန်` occurrences: `4` (`U1_L01`: 2, `U1_L02`: 1, `U1_L03`: 0, `U1_L04`: 1).
- **Overlap check ([check_overlap.py](file:///home/wmoe/Programming/Work/testtake/review/U1/scripts/check_overlap.py)):**
  - Total fields checked: `576` across `38` source files.
  - 5-word matches: `0` across all 4 lessons.
  - Japanese character 12-gram matches: `32` total (`U1_L01`: 0, `U1_L02`: 20, `U1_L03`: 8, `U1_L04`: 4), all from fixed curriculum greetings `どうぞよろしくおねがいします` and `しつれいですがおなまえは`.
