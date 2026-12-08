# Unit U0 Review

## Unit Verdict
Unit `U0` (`U0_L01` through `U0_L06`) is structurally complete, strictly adheres to the `lessons.json` character and vocabulary progression, and shows zero Japanese or 5-word overlap with source books. The unit verdict is **REVISE**. One critical **BLOCKER** appears in `U0_L05`, where `common_mistakes` inverts the dot alignment of `シ` and `ツ`, directly contradicting both `U0_L05`'s own main explanation and `U0_L06`. In addition, `U0_L01.json` has a JSON/MD desync on `vocab[9]`, `U0_L05` uses isolated characters (`ヤ`, `ユ`, `ヨ`) instead of word drills, `U0_L02` and `U0_L04` use `အမှုန်` instead of the standardized term `ဝိဘတ်`, and all six lessons contain unnatural particle-less noun mashups (`はは、かさ。`, `カメラ は かばん。`, `かばん は ベッド。`) or hanging `を` phrases caused by writing clauses before particles and verbs are taught. Applying the 19 proposed changes in `proposed_changes.json` will make the entire unit ready for human review.

## Lesson Summary Table

| Lesson | Verdict | Accuracy | Naturalness | Burmese Quality | Teaching Clarity | Originality |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| [U0_L01](file:///home/wmoe/Programming/Work/testtake/content/U0/U0_L01.json) | REVISE | 5 | 4 | 4 | 4 | 5 |
| [U0_L02](file:///home/wmoe/Programming/Work/testtake/content/U0/U0_L02.json) | REVISE | 5 | 2 | 4 | 4 | 5 |
| [U0_L03](file:///home/wmoe/Programming/Work/testtake/content/U0/U0_L03.json) | REVISE | 5 | 3 | 4 | 4 | 5 |
| [U0_L04](file:///home/wmoe/Programming/Work/testtake/content/U0/U0_L04.json) | REVISE | 4 | 3 | 3 | 4 | 5 |
| [U0_L05](file:///home/wmoe/Programming/Work/testtake/content/U0/U0_L05.json) | REVISE | 3 | 3 | 4 | 3 | 5 |
| [U0_L06](file:///home/wmoe/Programming/Work/testtake/content/U0/U0_L06.json) | REVISE | 5 | 3 | 4 | 4 | 5 |

*(Check applicability note. All six lessons in `U0` have `grammar_tags: []` and `kanji: []`, so grammar-pattern and furigana checks are not applicable. Vocab examples and dialogues are present in every lesson and were reviewed.)*

---

## Findings by Severity

### BLOCKER

#### BLOCKER-01
- **Check.** Check C.1 and F.1
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U0_L05`, `script_points[2].common_mistakes[0].right` ([U0_L05.json](file:///home/wmoe/Programming/Work/testtake/content/U0/U0_L05.json#L245))
- **What is wrong.** States `「シ」 (shi) တွင် အစက်များက အလျားလိုက်တန်းပြီး 「ツ」 (tsu) တွင် ဒေါင်လိုက်တန်းသည်ကို ခွဲခြားခြင်း` ("In シ the dots are lined up horizontally, and in ツ vertically"). This is backwards and directly contradicts `U0_L05` `script_points[2].explanation_my` (line 224) and `U0_L06` `script_points[2]` (lines 229 and 251).
- **Why it matters.** Learners will actively misread `シ` as `ツ` and `ツ` as `シ`.
- **Proposed fix.**
  - **Old:** `「シ」 (shi) တွင် အစက်များက အလျားလိုက်တန်းပြီး 「ツ」 (tsu) တွင် ဒေါင်လိုက်တန်းသည်ကို ခွဲခြားခြင်း`
  - **New:** `「シ」 (shi) တွင် အစက်များက အထက်အောက်တန်းပြီး 「ツ」 (tsu) တွင် ဘေးတိုက်တန်းသည်ကို ခွဲခြားခြင်း`

### MAJOR

#### MAJOR-01
- **Check.** Check A.4 and F.3
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U0_L05`, `script_points[7].examples[0..2]` ([U0_L05.json](file:///home/wmoe/Programming/Work/testtake/content/U0/U0_L05.json#L383-L399))
- **What is wrong.** `ヤユヨ` uses isolated single characters (`ヤ`, `ユ`, `ヨ`) with `"ya အသံ (စာလုံးအခြေခံ)"` instead of real Katakana words.
- **Why it matters.** Fails the Can-do goal ("Read basic Katakana characters ... in common loanwords") and Check F.3.
- **Proposed fix.** Replace with decodable Katakana words using only `U0_L05` characters (`タイヤ`, `ユーモア`, `クレヨン`) marked `script_drill_only: true`.

#### MAJOR-02
- **Check.** Check B.1, B.6, and E.6
- **Confidence.** High
- **Lesson / Field / Sentence ID.** Across `U0_L01` through `U0_L06` (see `proposed_changes.json` for exact targets):
  - `U0_L01`: `vocab[9].example` (`あおい かさ、いす、うえ。`) is still in `U0_L01.json` while `U0_L01.md` has `あおい かさ。` (JSON/MD desync).
  - `U0_L02`: `vocab[1]` (`はは、かさ。` -> "Mom's umbrella"), `vocab[6]` (`やま、ゆき。`), `vocab[7]` (`はは、ほん。`), `dialogue[2]` (`やま、さくら？`).
  - `U0_L03`: `vocab[4]` (`かばん、でんわ。` -> "Telephone inside the bag"), `vocab[5]` (`はは、てがみ。` -> "Letter from Mom").
  - `U0_L04`: `vocab[7]` (`しゃしん は かばん。`), `vocab[9]` (`ざっし は いす、うえ。`).
  - `U0_L05`: `vocab[5]` (`カメラ は かばん。`), `vocab[6]` (`メモ は ほん、うえ。`).
  - `U0_L06`: `vocab[2]` (`かばん は ベッド。`).
- **What is wrong.** Comma-joined bare nouns and `X は Y` location shortcuts omit `の` and `に`, resulting in literal meanings like "The camera is a bag" or "The bag is a bed" while Burmese translations invent spatial/possessive grammar.
- **Why it matters.** Native speakers do not say `はは、かさ。` for "Mom's umbrella" or `カメラ は かばん。` for "The camera is in the bag".
- **Proposed fix.** Apply the 10 natural noun-phrase and pointing-utterance replacements in `proposed_changes.json` (using `あおい いぬ。` for `U0_L01` `vocab[9]` so there is no duplicate with `vocab[7]`).

#### MAJOR-03
- **Check.** Check B.1 and B.3
- **Confidence.** Medium
- **Lesson / Field / Sentence ID.** `U0_L04` `script_points[5].examples[0]` (`わたし は ごはん を。`), `U0_L05` `vocab[4].example` (`あさ、コーヒー を。`), `U0_L06` `vocab[5].example` (`あさ、パン を。`), `U0_L06` `vocab[6].example` (`ひる、ジュース を。`)
- **What is wrong.** Four examples end with a hanging object particle `を` and no verb.
- **Why it matters.** Unlike `きょう は がっこう へ？` (which is natural ellipsis in speech), ending a statement with `を` and no verb sounds incomplete and unnatural.
- **Proposed fix.** Flagged for Japanese speaker confirmation; if verbs remain excluded in `U0`, consider replacing hanging `を` examples with `コーヒー！` / `あさ、コーヒー。` or retaining only if explicitly labeled as elliptical drill.

### MINOR

#### MINOR-01
- **Check.** Check C.3
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U0_L02` `script_points[4].explanation_my` ([L295](file:///home/wmoe/Programming/Work/testtake/content/U0/U0_L02.json#L295)), `U0_L04` `title_my`, `can_do.my`, and `script_points[5]` ([L4-L8](file:///home/wmoe/Programming/Work/testtake/content/U0/U0_L04.json#L4-L8), [L326-L348](file:///home/wmoe/Programming/Work/testtake/content/U0/U0_L04.json#L326-L348))
- **What is wrong.** Uses `အမှုန် (particle)` (7 times across `U0_L02` and `U0_L04`) instead of the locked standardized Burmese grammar term `ဝိဘတ်` from [PHASE_1_2_SCHEMA_AND_STYLE_LOCK.md](file:///home/wmoe/Programming/Work/testtake/PHASE_1_2_SCHEMA_AND_STYLE_LOCK.md#L106).
- **Why it matters.** `အမှုန်` literally means "dust/grain" in Burmese, and inconsistent grammar terminology confuses learners moving to Unit 1.
- **Proposed fix.** Replace all 7 occurrences of `အမှုန်` with `ဝိဘတ်`.

#### MINOR-02
- **Check.** Check C.1 and F.2
- **Confidence.** Medium
- **Lesson / Field / Sentence ID.** `U0_L04`, `script_points[1].common_mistakes[0].right` ([U0_L04.json](file:///home/wmoe/Programming/Work/testtake/content/U0/U0_L04.json#L216))
- **What is wrong.** Transcribes `しゃしん` as `「ရှာ့ရှိန်」`, which adds a creaky/glottal tone mark (`့`) and an `-ei-` vowel (`ရှိန်`) not present in `shashin`.
- **Why it matters.** Can mislead Burmese learners into inserting a glottal stop (`っ`) or wrong vowel.
- **Proposed fix.** Change `「ရှာ့ရှိန်」` to `「ရှရှင်း」`.

#### MINOR-03
- **Check.** Check A.1
- **Confidence.** High
- **Lesson / Field / Sentence ID.** `U0_L05` `vocab[8]` (`シャツ`, uses `ャ` before `U0_L06` teaches `キャ〜ピョ`) and `U0_L06` `vocab[9]` (`パーティー`, uses small `ィ`).
- **What is wrong.** Small `ャ` appears in `U0_L05` via `lessons.json` vocab assignment, and small `ィ` appears in `U0_L06` via `パーティー`.
- **Why it matters.** `U0_L05` and `U0_L06` `quality` blocks already document both curriculum assignments, and `U0_L06` explicitly teaches `テ+ィ = ティ`.
- **Proposed fix.** No edit needed in `U0_L06`; note `U0_L05` `シャツ` as a curriculum ordering quirk in `lessons.json`.

---

## Items Needing a Human

### Japanese Speaker
1. Confirm whether hanging `を` phrases (`わたし は ごはん を。`, `あさ、パン を。`, `ひる、ジュース を。`, `あさ、コーヒー を。`) are acceptable as script-only drills or should be replaced.
2. Confirm whether `いいえ + bare noun` (`いいえ、ねこ。`, `いいえ、レストラン へ。`) is acceptable as temporary `U0` speech before `です` is introduced in `U1`.

### Burmese Reader
1. Confirm the 5 Burmese meanings added for empty `lessons.json` entries: `あい` (`ချစ်ခြင်းမေတ္တာ`), `すし` (`ဆူရှီ`), `もり` (`သစ်တော`), `げんき` (`ကျန်းမာရွှင်လန်းခြင်း`), and `メモ` (`မှတ်စု`).
2. Review pronunciation guides for `ふ`, `ら行`, `ん` (`U0_L02`), `ざじずぜぞ`, `ぱぴぷぺぽ` (`U0_L03`), `っ` and `長音` (`U0_L04`), and `シ/ツ`, `ソ/ン` (`U0_L05`, `U0_L06`).
3. Confirm `「ရှရှင်း」` as the Burmese phonetic approximation for `しゃしん` in `U0_L04`.

### Decisions for You
1. Approve applying the 19 edits in [proposed_changes.json](file:///home/wmoe/Programming/Work/testtake/review/U0/proposed_changes.json) across `U0_L01` through `U0_L06` (and syncing all `.md` files).
2. Decide whether the 4 hanging `を` examples (`MAJOR-03`) should be replaced or kept as elliptical drills.

---

## What Is Good
- **Complete coverage.** All `61/61` assigned vocab words and `36/36` `script_targets` are covered with `0` unassigned grammar or kanji.
- **Zero source-book overlap in Japanese.** Across all `1,113` checked fields and `38` source chunk files, there are `0` 5-word matches and `0` Japanese character-ngram overlaps.
- **Strong Burmese phonological contrasts.** Explanations for `う` lip rounding, `ふ` bilabial fricative, `ら行` alveolar tap, `ん` mora timing, `ざ` vs `さ`, and `っ` pause timing are accurate and tailored for Burmese speakers.
- **Honest self-reporting.** Every lesson's `quality` block transparently flags empty `lessons.json` glosses and pre-grammar phrase constraints.

---

## Patterns Noticed Across Lessons
1. **Unnatural particle-less noun mashups.** Every lesson from `U0_L01` to `U0_L06` attempts to express possessive (`の`), location (`に`), or object (`を`) relations using comma-separated nouns or `X は Y` without verbs/copula.
2. **Terminology drift.** `U0_L02` and `U0_L04` use `အမှုန်` instead of `ဝိဘတ်` for "particle".
3. **Isolated character examples.** `U0_L05` `ヤユヨ` still uses isolated characters (`ヤ`, `ユ`, `ヨ`) just as `U0_L01` `たちつてと` originally did.
4. **JSON/MD desync risk.** Manual or partial edits to `U0_L01.json` left `vocab[9]` out of sync with `U0_L01.md`.

---

## Script Statistics (`U0_L01` to `U0_L06`)
- **Plan compliance ([check_plan_compliance.py](file:///home/wmoe/Programming/Work/testtake/review/U0/scripts/check_plan_compliance.py)):**
  - `U0_L01`: `11/11` vocab, `5/5` script targets, `0` disallowed chars/tokens, `1` MD desync (`vocab[9]`).
  - `U0_L02`: `10/10` vocab, `5/5` script targets, `0` disallowed chars/tokens, `0` MD missing strings.
  - `U0_L03`: `10/10` vocab, `5/5` script targets, `0` disallowed chars/tokens, `0` MD missing strings.
  - `U0_L04`: `10/10` vocab, `6/6` script targets, `0` disallowed chars; `は`/`を`/`へ` particle tokens flagged as non-vocab tokens.
  - `U0_L05`: `10/10` vocab, `10/10` script targets, `0` disallowed chars; `は`/`を`/`へ` and `ヤ`/`ユ`/`ヨ` flagged as non-vocab tokens.
  - `U0_L06`: `10/10` vocab, `5/5` script targets, `8` occurrences of `ィ` (from `パーティー`); `は`/`へ`/`を` flagged as non-vocab tokens.
- **Overlap check ([check_overlap.py](file:///home/wmoe/Programming/Work/testtake/review/U0/scripts/check_overlap.py)):**
  - Total fields checked: `1,113` across `38` source files.
  - 5-word matches: `0` across all 6 lessons.
  - Japanese character 12-gram matches: `0` across all 6 lessons.
  - Burmese character 12-gram matches: `79` total (`U0_L01`: 17, `U0_L02`: 3, `U0_L03`: 7, `U0_L04`: 16, `U0_L05`: 27, `U0_L06`: 9), consisting of shared dictionary glosses from `lessons.json` and short generic Burmese phrases.
