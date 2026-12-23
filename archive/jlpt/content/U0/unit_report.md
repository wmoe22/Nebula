# Unit U0 Report: ひらがな・カタカナ (Script-First Foundation)

## 1. Lesson Summary Table

| Lesson ID | Title (JA) | Vocab | Grammar | Script Points | Sentences / Lines | Confidence |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| `U0_L01` | ひらがな１（あ行〜な行） | 11 | 0 | 5 | 15 | `medium` |
| `U0_L02` | ひらがな２（は行〜ん） | 10 | 0 | 5 | 14 | `medium` |
| `U0_L03` | 濁音・半濁音 | 10 | 0 | 5 | 14 | `medium` |
| `U0_L04` | 拗音・促音・長音・助詞 | 10 | 0 | 6 | 14 | `medium` |
| `U0_L05` | カタカナ１（基本46文字） | 10 | 0 | 10 | 14 | `medium` |
| `U0_L06` | カタカナ２（濁音・拗音・識別チェック） | 10 | 0 | 5 | 14 | `medium` |
| **Total** | **6 Lessons** | **61** | **0** | **36** | **85** | `medium` |

---

## 2. Low-Confidence & Medium-Confidence Items

- **Low-confidence items:** None (`0` items).
- **Medium-confidence items (structural / curriculum constraints):**
  1. **Empty `my` fields filled in `lessons.json`:** `あい` (ချစ်ခြင်းမေတ္တာ), `すし` (ဆူရှီ) in `U0_L01`; `もり` (သစ်တော) in `U0_L02`; `げんき` (ကျန်းမာရွှင်လန်းခြင်း) in `U0_L03`; `メモ` (မှတ်စု) in `U0_L05`.
  2. **Particle-less / verb-less minimal phrases:** Because `U0` has `grammar_tags: []`, vocab examples and dialogues use short pointing/naming phrases and elliptic particle phrases (`きょう は がっこう へ。`, `あさ、パン を。`) without copula (`です`) or verbs.
  3. **Curriculum overlap in `U0_L05`:** Assigned vocab `シャツ` contains small `ャ` before Katakana yoon (`キャ〜ピョ`) is taught in `U0_L06`.

---

## 3. Items for Human Reviewers

### For Native Japanese Speaker
- **U0_L01 – U0_L03:** Verify whether particle-less minimal utterances (e.g., `いぬ、うえ。`, `わたし、いぬ。`, `ともだち、げんき！`) are acceptable as beginner pointing/naming speech.
- **U0_L04 – U0_L06:** Verify whether elliptic particle phrases without verbs/copula (e.g., `わたし は ごはん を。`, `あさ、コーヒー を。`, `あさ、パン を。`) are acceptable for script-only reading practice.

### For Native Burmese Reader
- **Missing `lessons.json` glosses:** Confirm the 5 added Burmese meanings (`あい`, `すし`, `もり`, `げんき`, `メモ`).
- **Pronunciation & script explanations:** Review Burmese phonetic descriptions for `う` (`U0_L01`), `し/ち/つ` (`U0_L01`, `U0_L06`), `ふ`, `ら行`, `ん` (`U0_L02`), `ざじずぜぞ`, `ぱぴぷぺぽ` (`U0_L03`), `っ` and `長音` (`U0_L04`), and `シ/ツ`, `ソ/ン` (`U0_L05`, `U0_L06`).

---

## 4. Self-Check Results

All 6 lessons were verified with `check_lesson.py` after the final edit:
1. **Allowed-content check:** Passed (`0` violations across `U0_L01`–`U0_L06`). Phonetic reading drills in `script_points[].examples` use only characters taught up to that lesson (approved exception for `U0`).
2. **Furigana check:** Passed (`0` bare kanji; `U0` has `0` kanji).
3. **Duplicate check:** Passed (`0` within-lesson duplicates, `0` cross-lesson duplicates across all `85` sentences/dialogue lines in `U0`).
4. **Coverage check:** Passed (`61/61` assigned vocab words and `36/36` assigned `script_targets` covered; `0` unassigned grammar points).
5. **Length check:** Passed (`10–11` words, `5–10` script points, and `14–15` short phrases/dialogue lines per lesson, realistic for 4–5 minute sessions).
