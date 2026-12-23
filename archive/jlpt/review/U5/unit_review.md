# Unit U5 Review

## Unit Verdict
Unit `U5` (`U5_L01` through `U5_L06`) is ready for human review with only minor polish items. All 64 assigned vocabulary words, 12 grammar tags, and 8 new kanji are covered with 100% plan compliance, `0` bare kanji in examples, dialogues, or `common_mistakes` (except `U5_L04` `common_mistakes[0].right` counter glosses), `0` disallowed kanji, `0` missing MD strings, and natural dialogues and Burmese explanations. The unit verdict is **APPROVE** (with 5 optional MINOR fixes in `proposed_changes.json`: replacing 2 occurrences of `အမှုန်` with `ဝိဘတ်` in `U5_L01` and `U5_L03`, and adding `memory_hook` furigana/kana in `U5_L02`, `U5_L04`, and `U5_L05`).

## Lesson Summary Table

| Lesson | Verdict | Accuracy | Naturalness | Burmese Quality | Teaching Clarity | Originality |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| [U5_L01](file:///home/wmoe/Programming/Work/testtake/content/U5/U5_L01.json) | APPROVE | 5 | 5 | 4 | 5 | 5 |
| [U5_L02](file:///home/wmoe/Programming/Work/testtake/content/U5/U5_L02.json) | APPROVE | 5 | 5 | 5 | 5 | 5 |
| [U5_L03](file:///home/wmoe/Programming/Work/testtake/content/U5/U5_L03.json) | APPROVE | 5 | 5 | 4 | 5 | 5 |
| [U5_L04](file:///home/wmoe/Programming/Work/testtake/content/U5/U5_L04.json) | APPROVE | 5 | 5 | 5 | 5 | 5 |
| [U5_L05](file:///home/wmoe/Programming/Work/testtake/content/U5/U5_L05.json) | APPROVE | 5 | 5 | 5 | 5 | 5 |
| [U5_L06](file:///home/wmoe/Programming/Work/testtake/content/U5/U5_L06.json) | APPROVE | 5 | 5 | 5 | 5 | 5 |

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
- **Lesson / Field / Sentence ID.** `U5_L01` `grammar[1].common_mistakes[0].why` ([L241](file:///home/wmoe/Programming/Work/testtake/content/U5/U5_L01.json#L241)), `U5_L03` `grammar[1].explanation_my` ([L192](file:///home/wmoe/Programming/Work/testtake/content/U5/U5_L03.json#L192))
- **What is wrong.** Two occurrences of `အမှုန်` instead of the locked Burmese grammar term `ဝိဘတ်`.
- **Why it matters.** Terminology consistency across units.
- **Proposed fix.** Replace both occurrences of `အမှုန်` with `ဝိဘတ်`.

#### MINOR-02
- **Check.** Check B.2 and A.1
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U5_L02` `grammar[1].memory_hook` ([L225](file:///home/wmoe/Programming/Work/testtake/content/U5/U5_L02.json#L225)), `U5_L04` `grammar[0].memory_hook` ([L204](file:///home/wmoe/Programming/Work/testtake/content/U5/U5_L04.json#L204)), `U5_L05` `grammar[1].memory_hook` ([L239](file:///home/wmoe/Programming/Work/testtake/content/U5/U5_L05.json#L239))
- **What is wrong.** `memory_hook` omits furigana on `上・下・中` (`U5_L02`) and `何` (`U5_L05`), and uses untaught kanji `匹・杯` (`U5_L04`).
- **Why it matters.** Minor consistency with early-unit furigana rules.
- **Proposed fix.** Add furigana and use kana for untaught kanji (see `proposed_changes.json`).

---

## Items Needing a Human

### Japanese Speaker
1. Verify naturalness of all 6 dialogues, especially `U5_L04` (counter sound shifts) and `U5_L06` (duration + frequency per period).

### Burmese Reader
1. Review Burmese explanations for `います` vs `あります`, `Place に` vs `Place で`, spatial position nouns, `や〜など` vs `と`, quantifier placement, `h`-counter sound shifts (`本・匹・杯`), `ひとり/ふたり/よにん`, `〜枚`, `いくつ / 何〜 / どのくらい`, duration + `かかります`, and `Period に Number 回`.

### Decisions for You
1. Optional: apply the 5 minor fixes in [proposed_changes.json](file:///home/wmoe/Programming/Work/testtake/review/U5/proposed_changes.json).

---

## What Is Good
- **Consistent quality across all 6 lessons.** `0` BLOCKERs, `0` MAJORs, and natural dialogues throughout.
- **Accurate Burmese explanations.** Complex N5 points (`います` vs `あります`, `Place に` vs `Place で`, `h`-counter `p`/`b` shifts, `二時間` vs `一週間に二回`) are taught clearly.

---

## Patterns Noticed Across Lessons
- Same two minor patterns as `U4`: stray `အမှုန်` (2 occurrences) and missing furigana in `memory_hook` (3 occurrences).

---

## Script Statistics (`U5_L01` to `U5_L06`)
- **Plan compliance ([check_plan_compliance.py](file:///home/wmoe/Programming/Work/testtake/review/U5/scripts/check_plan_compliance.py)):**
  - `64/64` vocab, `12/12` grammar tags, `8/8` new kanji (`81` cumulative).
  - `0` bare kanji in examples/dialogue, `0` disallowed kanji, `0` MD missing strings.
  - `2` `အမှုန်` occurrences (`U5_L01`: 1, `U5_L03`: 1); `3` `memory_hook` bare-kanji items (`U5_L02`, `U5_L04`, `U5_L05`).
- **Overlap check ([check_overlap.py](file:///home/wmoe/Programming/Work/testtake/review/U5/scripts/check_overlap.py)):**
  - Total fields checked: `861` across `38` source files.
  - 5-word matches: `1` (`U5_L04` Burmese `my` field).
  - Japanese 12-char matches: `2` (`U5_L01` `vocab[1].reading`, `U5_L06` `vocab[7].example.ja`).
