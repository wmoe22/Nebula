# Unit U4 Review

## Unit Verdict
Unit `U4` (`U4_L01` through `U4_L06`) is ready for human review with only two minor polish items. All 63 assigned vocabulary words, 12 grammar tags, and 8 new kanji are covered with 100% plan compliance, `0` bare kanji across examples, dialogue, `common_mistakes`, and `memory_hook`, `0` 5-word overlaps, and natural everyday Japanese dialogues and Burmese explanations. The unit verdict is **APPROVE** (with 2 optional MINOR fixes in `proposed_changes.json`: replacing 1 occurrence of `အမှုန်` with `ဝိဘတ်` in `U4_L01`, and changing `ナイフで さかなを 食(た)べます。` to `ナイフと フォークで さかなを 食(た)べます。` in `U4_L04`).

## Lesson Summary Table

| Lesson | Verdict | Accuracy | Naturalness | Burmese Quality | Teaching Clarity | Originality |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| [U4_L01](file:///home/wmoe/Programming/Work/testtake/content/U4/U4_L01.json) | APPROVE | 5 | 5 | 4 | 5 | 5 |
| [U4_L02](file:///home/wmoe/Programming/Work/testtake/content/U4/U4_L02.json) | APPROVE | 5 | 5 | 5 | 5 | 5 |
| [U4_L03](file:///home/wmoe/Programming/Work/testtake/content/U4/U4_L03.json) | APPROVE | 5 | 5 | 5 | 5 | 5 |
| [U4_L04](file:///home/wmoe/Programming/Work/testtake/content/U4/U4_L04.json) | APPROVE | 5 | 4 | 5 | 5 | 5 |
| [U4_L05](file:///home/wmoe/Programming/Work/testtake/content/U4/U4_L05.json) | APPROVE | 5 | 5 | 5 | 5 | 5 |
| [U4_L06](file:///home/wmoe/Programming/Work/testtake/content/U4/U4_L06.json) | APPROVE | 5 | 5 | 5 | 5 | 5 |

---

## Findings by Severity

### BLOCKER
None.

### MAJOR
None.

### MINOR

#### MINOR-01
- **Check.** Check C.3
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U4_L01`, `exam_note` ([U4_L01.json](file:///home/wmoe/Programming/Work/testtake/content/U4/U4_L01.json#L254))
- **What is wrong.** Uses `အမှုန် (particle)` instead of the locked Burmese grammar term `ဝိဘတ်`.
- **Why it matters.** Terminology consistency across units.
- **Proposed fix.** Replace `အမှုန်` with `ဝိဘတ်`.

#### MINOR-02
- **Check.** Check B.1
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U4_L04`, `vocab[2].example` ([U4_L04.json](file:///home/wmoe/Programming/Work/testtake/content/U4/U4_L04.json#L47))
- **What is wrong.** `ナイフで さかなを 食(た)べます。` ("eat fish with a knife") sounds slightly unnatural on its own.
- **Why it matters.** Learners eat Western-style fish with a knife and fork (`ナイフと フォークで`).
- **Proposed fix.** Change to `ナイフと フォークで さかなを 食(た)べます。` (`"ဓားနဲ့ ခက်ရင်းသုံးပြီး ငါးစားပါတယ်။"`).

---

## Items Needing a Human

### Japanese Speaker
1. Verify naturalness of all 6 dialogues, especially `U4_L05` (`あげます` vs `もらいます`) and `U4_L06` (`もう〜ましたか` / `まだです`).

### Burmese Reader
1. Review Burmese explanations for `を`, `Noun + します`, `Place で` vs `Tool で`, `〜ませんか` vs `〜ましょう`, `あげます/かします/おしえます` vs `もらいます/かります/ならいます`, `もう〜ました / まだです`, and frequency adverb polarity (`よく` vs `あまり/ぜんぜん`).

### Decisions for You
1. Optional: apply the 2 minor fixes in [proposed_changes.json](file:///home/wmoe/Programming/Work/testtake/review/U4/proposed_changes.json).

---

## What Is Good
- **Zero bare kanji anywhere.** Examples, dialogues, `common_mistakes`, and `memory_hook` all follow `漢字(かな)` for taught kanji and kana for untaught kanji.
- **Natural, realistic dialogues.** Every dialogue (`U4_L01`–`U4_L06`) flows naturally and reinforces the lesson's grammar target without forced placeholders.
- **Clear Burmese contrasts.** Giving/receiving direction (`あげます` vs `もらいます`), `何(なに)` vs `何(なん)`, and polarity rules (`あまり`/`ぜんぜん` + negative) are explained accurately.

---

## Patterns Noticed Across Lessons
- Quality improved markedly from `U0` to `U4`. Only 1 stray `အမှုန်` remained in `U4_L01` `exam_note`.

---

## Script Statistics (`U4_L01` to `U4_L06`)
- **Plan compliance ([check_plan_compliance.py](file:///home/wmoe/Programming/Work/testtake/review/U4/scripts/check_plan_compliance.py)):**
  - `63/63` vocab, `12/12` grammar tags, `8/8` new kanji (`73` cumulative).
  - `0` bare kanji (examples, dialogue, `common_mistakes`, `memory_hook`), `0` disallowed kanji, `0` MD missing strings.
  - `1` `အမှုန်` occurrence (`U4_L01` `exam_note`).
- **Overlap check ([check_overlap.py](file:///home/wmoe/Programming/Work/testtake/review/U4/scripts/check_overlap.py)):**
  - Total fields checked: `841` across `38` source files.
  - 5-word matches: `0` across all 6 lessons.
  - Japanese 12-char matches: `13` (`U4_L01`: 1, `U4_L02`: 12, `U4_L03`–`U4_L06`: 0), all from fixed curriculum expressions (`これからおせわになります`, `どうぞよろしくおねがいします`, `しゃしんをとります`).
