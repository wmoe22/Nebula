# Unit U2 Review

## Unit Verdict
Unit `U2` (`U2_L01` through `U2_L07`) is strong overall. All 77 assigned vocabulary words, 13 grammar tags, and 26 new kanji are covered with 100% plan compliance, `0` occurrences of `အမှုန်` (every lesson consistently uses `ဝိဘတ်`), `0` bare kanji in examples or dialogues, and `0` copied textbook sentences. The unit verdict is **REVISE**. There are `0` BLOCKERs, `3` MAJOR naturalness issues (`ロビーの あそこですよ。` in `U2_L03`, `ロビーの あちらですよ。` in `U2_L04`, and `四日(よっか)は がっこうじゃありません。` in `U2_L05`), and `2` MINOR furigana issues (inverted `ほん(本)` in `U2_L01` `common_mistakes` and untaught bare kanji in `U2_L07` `memory_hook`). Applying the 5 fixes in `proposed_changes.json` will make Unit `U2` ready for human review.

## Lesson Summary Table

| Lesson | Verdict | Accuracy | Naturalness | Burmese Quality | Teaching Clarity | Originality |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| [U2_L01](file:///home/wmoe/Programming/Work/testtake/content/U2/U2_L01.json) | REVISE | 4 | 5 | 5 | 5 | 5 |
| [U2_L02](file:///home/wmoe/Programming/Work/testtake/content/U2/U2_L02.json) | APPROVE | 5 | 5 | 5 | 5 | 5 |
| [U2_L03](file:///home/wmoe/Programming/Work/testtake/content/U2/U2_L03.json) | REVISE | 5 | 4 | 5 | 5 | 5 |
| [U2_L04](file:///home/wmoe/Programming/Work/testtake/content/U2/U2_L04.json) | REVISE | 5 | 4 | 5 | 5 | 5 |
| [U2_L05](file:///home/wmoe/Programming/Work/testtake/content/U2/U2_L05.json) | REVISE | 5 | 4 | 5 | 5 | 5 |
| [U2_L06](file:///home/wmoe/Programming/Work/testtake/content/U2/U2_L06.json) | APPROVE | 5 | 5 | 5 | 5 | 5 |
| [U2_L07](file:///home/wmoe/Programming/Work/testtake/content/U2/U2_L07.json) | REVISE | 4 | 5 | 5 | 5 | 5 |

---

## Findings by Severity

### BLOCKER
None.

### MAJOR

#### MAJOR-01
- **Check.** Check B.1 and B.6
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U2_L03`, `dialogue[3]` ([U2_L03.json](file:///home/wmoe/Programming/Work/testtake/content/U2/U2_L03.json#L257))
- **What is wrong.** `ロビーの あそこですよ。` ("over there of the lobby") is unnatural Japanese because `あそこ` cannot be modified by `Noun の` in this way.
- **Why it matters.** Learners may copy `Place の あそこ`.
- **Proposed fix.** Change to `いいえ、おてあらいは あそこですよ。` (`"ဟင့်အင်း၊ သန့်စင်ခန်းက ဟိုနေရာမှာပါဗျ။"`).

#### MAJOR-02
- **Check.** Check B.1 and B.6
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U2_L04`, `dialogue[1]` ([U2_L04.json](file:///home/wmoe/Programming/Work/testtake/content/U2/U2_L04.json#L261))
- **What is wrong.** `ロビーの あちらですよ。` ("that way of the lobby") has the same unnatural `Place の あちら` construction.
- **Why it matters.** Unnatural directional phrasing in a core facility-direction dialogue.
- **Proposed fix.** Change to `あちらですよ。` (`"ဟိုဘက်မှာပါဗျ။"`).

#### MAJOR-03
- **Check.** Check B.1 and E.6
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U2_L05`, `vocab[3].example` ([U2_L05.json](file:///home/wmoe/Programming/Work/testtake/content/U2/U2_L05.json#L61))
- **What is wrong.** `四日(よっか)は がっこうじゃありません。` literally means "The 4th is not a school" rather than "school holiday".
- **Why it matters.** Confuses learners about how dates and negated nouns work.
- **Proposed fix.** Replace with `四日(よっか)は サッカーです。` (`"၄ ရက်နေ့က ဘောလုံးပွဲပါ။"`).

### MINOR

#### MINOR-01
- **Check.** Check B.2
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U2_L01`, `grammar[0].common_mistakes[0].wrong` ([U2_L01.json](file:///home/wmoe/Programming/Work/testtake/content/U2/U2_L01.json#L199))
- **What is wrong.** Inverted furigana `ほん(本)` instead of `本(ほん)`.
- **Why it matters.** Breaks furigana format consistency.
- **Proposed fix.** Change `ほん(本)` to `本(ほん)`.

#### MINOR-02
- **Check.** Check A.1 and B.2
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U2_L07`, `grammar[1].memory_hook` ([U2_L07.json](file:///home/wmoe/Programming/Work/testtake/content/U2/U2_L07.json#L238))
- **What is wrong.** Lists `「お名前・お国・お茶・お酒・お土産・お手洗い」` using untaught bare kanji (`茶`, `酒`, `産`, `洗`) without furigana.
- **Why it matters.** Beginners cannot read untaught bare kanji in a memory hook.
- **Proposed fix.** Change to `「お名前(なまえ)・お国(くに)・おちゃ・おさけ・おみやげ・おてあらい」`.

---

## Items Needing a Human

### Japanese Speaker
1. Verify naturalness of all 7 dialogues, especially `U2_L06` and `U2_L07` shopping exchanges.

### Burmese Reader
1. Review Burmese explanations for `これ/それ/あれ` vs `この/その/あの`, `ここ/そこ/あそこ`, `どこ` vs `どちら`, irregular hundred/thousand shifts (`さんびゃく`, `ろっぴゃく`, `はっぴゃく`, `さんぜん`, `はっせん`, `いちまん`), `いくらですか`, `〜をください`, and `お〜` prefixes.

### Decisions for You
1. Approve applying the 5 edits in [proposed_changes.json](file:///home/wmoe/Programming/Work/testtake/review/U2/proposed_changes.json) across `U2_L01`, `U2_L03`, `U2_L04`, `U2_L05`, and `U2_L07`.

---

## What Is Good
- **Consistent `ဝိဘတ်` terminology.** `0` occurrences of `အမှုန်` across all 7 lessons (`14` files).
- **Zero bare kanji in examples/dialogues.** All untaught kanji (`辞`, `計`, `鉛`, `筆`, `帳`, `刺`, `教`, `室`, `堂`, `事`, `務`, `所`, `議`, `受`, `付`, `階`, `段`, `自`, `動`, `販`, `売`, `機`, `靴`, `地`, `図`, `机`, `産`, `酒`, `茶`, `万`) are cleanly written in kana.
- **Strong `U2_L02`, `U2_L06`, and `U2_L07` dialogues.** Realistic, natural shopping and lost-item exchanges.

---

## Patterns Noticed Across Lessons
1. **`Place の あそこ/あちら` pattern.** Appeared in both `U2_L03` (`ロビーの あそこですよ。`) and `U2_L04` (`ロビーの あちらですよ。`) when trying to specify a sub-location before spatial nouns (`そば`, `となり`, `うしろ`) are taught in `U5`.
2. **Furigana edge cases outside `examples`/`dialogue`.** `U2_L01` `common_mistakes` had `ほん(本)` inverted and `U2_L07` `memory_hook` had untaught bare kanji.

---

## Script Statistics (`U2_L01` to `U2_L07`)
- **Plan compliance ([check_plan_compliance.py](file:///home/wmoe/Programming/Work/testtake/review/U2/scripts/check_plan_compliance.py)):**
  - `77/77` vocab, `13/13` grammar tags, `26/26` new kanji (`45` cumulative).
  - `0` bare kanji in examples/dialogue, `0` disallowed kanji, `0` MD missing strings, `0` `အမှုန်` occurrences.
  - `1` inverted furigana in `common_mistakes` (`U2_L01`).
- **Overlap check ([check_overlap.py](file:///home/wmoe/Programming/Work/testtake/review/U2/scripts/check_overlap.py)):**
  - Total fields checked: `1,001` across `38` source files.
  - 5-word matches: `11` (`U2_L01` `grammar[0].pattern`, `U2_L02` `grammar[0].pattern`, `U2_L05` number glosses from `lessons.json`).
  - Japanese 12-char matches: `26` (`U2_L01`: 4, `U2_L02`: 2, `U2_L04`: 15, `U2_L07`: 5), all from standard fixed phrases (`ありがとうございます`, `どうぞよろしくおねがいします`, `しつれいですがおなまえは`, `これはなんですか`).
