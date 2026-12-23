# Unit U5 Report: 存在・位置・数え方 (Existence, Spatial Positions & Counters)

## 1. Lesson Summary Table

| Lesson ID | Title (JA) | Vocab | Grammar | Kanji (New) | Sentences / Lines | Confidence |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| `U5_L01` | います・あります | 11 | 2 | 3 | 23 | `high` |
| `U5_L02` | 〜は〜に・上・下・中・隣 | 10 | 2 | 4 | 21 | `high` |
| `U5_L03` | 〜や〜など・数量詞の位置 | 10 | 2 | 0 | 22 | `high` |
| `U5_L04` | 〜本・〜冊・〜匹・〜杯・〜人 | 11 | 2 | 0 | 22 | `high` |
| `U5_L05` | 〜枚・いくつ・どのくらい | 11 | 2 | 0 | 22 | `high` |
| `U5_L06` | 期間・頻度・だけ・たくさん | 11 | 2 | 1 | 22 | `high` |
| **Total** | **6 Lessons** | **64** | **12** | **8** | **132** | `high` |

---

## 2. Low-Confidence & Medium-Confidence Items

- **Low-confidence items:** None (`0` items).
- **Medium-confidence items:**
  1. `U5_L02` `下手［な］`: `わたしは いけ花(ばな)が 下手(へた)です。` uses `が` + `な-adj` ahead of formal coverage in `U6_L05`.
- **Curriculum-order notes:**
  - `U5_L01.vocab` omits `います` as a standalone entry while teaching `existence_verbs_imasu_arimasu`; `います` is taught in grammar and examples.
  - `U5_L05` grammar 2 example 3 uses `かかります` (formally listed in `U5_L06`).

---

## 3. Items for Human Reviewers

### For Native Japanese Speaker
- **U5_L01 – U5_L06:** Verify naturalness of all 6 dialogues, especially `U5_L04` (counter sound shifts) and `U5_L06` (duration + frequency per period).

### For Native Burmese Reader
- Review Burmese explanations for `います` vs `あります`, `Place に` vs `Place で`, spatial position nouns (`Reference の Position に`), `や〜など` vs `と`, quantifier placement before verbs, `h`-counter sound shifts (`本・匹・杯`), `ひとり/ふたり/よにん`, `〜枚`, `いくつ / 何〜 / どのくらい`, duration + `かかります`, and `Period に Number 回`.

---

## 4. Self-Check Results

All 6 lessons were verified with `check_lesson.py` after the final edit:
1. **Allowed-content check:** Passed (`0` violations across `U5_L01`–`U5_L06`). Untaught kanji in vocab headwords (`達`, `公`, `園`, `喫`, `茶`, `隣`, `近`, `冊`, `匹`, `杯`, `台`, `枚`, `回`, `封`, `筒`, `荷`, `物`, `飛`, `機`, `阪`, `郵`, `便`, `局`, `図`, `館`, `全`, `美`, `術`) are written in kana in all sentences.
2. **Furigana check:** Passed (`0` bare kanji; every kanji uses `漢字(かな)` format).
3. **Duplicate check:** Passed (`0` within-lesson duplicates, `0` cross-lesson duplicates across all `132` sentences/dialogue lines in `U5`).
4. **Coverage check:** Passed (`64/64` assigned vocab words and `12/12` assigned grammar tags covered; `0` unassigned items).
5. **Length check:** Passed (`10–11` words, `2` grammar points, and `21–23` sentences/dialogue lines per lesson, realistic for 4–5 minute sessions).
