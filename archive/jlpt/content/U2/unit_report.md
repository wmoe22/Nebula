# Unit U2 Report: これ・ここ・数と買い物 (Pointing Out Things, Places, Numbers & Shopping)

## 1. Lesson Summary Table

| Lesson ID | Title (JA) | Vocab | Grammar | Kanji (New) | Sentences / Lines | Confidence |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| `U2_L01` | これ・それ・あれ | 11 | 2 | 3 | 24 | `high` |
| `U2_L02` | この〜・だれの〜 | 11 | 2 | 4 | 24 | `high` |
| `U2_L03` | ここ・そこ・あそこ | 10 | 2 | 2 | 22 | `high` |
| `U2_L04` | どこ・どちら・だれの | 11 | 2 | 2 | 23 | `high` |
| `U2_L05` | 数（１〜１０,０００） | 12 | 1 | 12 | 20 | `high` |
| `U2_L06` | いくらですか・〜をください | 11 | 2 | 3 | 24 | `high` |
| `U2_L07` | 〜ですか、〜ですか・お〜 | 11 | 2 | 0 | 23 | `high` |
| **Total** | **7 Lessons** | **77** | **13** | **26** | **160** | `high` |

---

## 2. Low-Confidence & Medium-Confidence Items

- **Low-confidence items:** None (`0` items).
- **Medium-confidence items:**
  1. `U2_L05` `四日`: `四日(よっか)は がっこうじゃありません。` substitutes for "school holiday" because `休み` is not yet taught.
  2. **Curriculum-order notes:** `U2_L01` assigns `この〜`/`その〜` ahead of `U2_L02`; `U2_L02` and `U2_L06` dialogues use `どうぞ` and `じゃあ` ahead of `U2_L07`; `U2_L05` assigns calendar day counters (`二日`–`十日`) alongside `百` and `千`.

---

## 3. Items for Human Reviewers

### For Native Japanese Speaker
- **U2_L01 – U2_L07:** Verify naturalness of all 7 dialogues, especially `U2_L05` (`四日(よっか)は がっこうじゃありません。`) and `U2_L06`–`U2_L07` shopping exchanges.

### For Native Burmese Reader
- Review Burmese explanations for `これ/それ/あれ` vs `この/その/あの`, `ここ/そこ/あそこ`, `どこ` vs `どちら`, `だれの`, irregular hundred/thousand sound shifts (`さんびゃく`, `ろっぴゃく`, `はっぴゃく`, `さんぜん`, `はっせん`, `いちまん`), `いくらですか`, `〜をください`, alternative questions (`〜ですか、〜ですか`), and `お〜` prefixes.

---

## 4. Self-Check Results

All 7 lessons were verified with `check_lesson.py` after the final edit:
1. **Allowed-content check:** Passed (`0` violations across `U2_L01`–`U2_L07`). Untaught kanji in vocab headwords (`辞`, `計`, `鉛`, `筆`, `帳`, `刺`, `教`, `室`, `堂`, `事`, `務`, `所`, `議`, `受`, `付`, `階`, `段`, `自`, `動`, `販`, `売`, `機`, `靴`, `地`, `図`, `机`, `産`, `酒`, `茶`, `万`) are written in kana in all sentences.
2. **Furigana check:** Passed (`0` bare kanji; every kanji uses `漢字(かな)` format).
3. **Duplicate check:** Passed (`0` within-lesson duplicates, `0` cross-lesson duplicates across all `160` sentences/dialogue lines in `U2`).
4. **Coverage check:** Passed (`77/77` assigned vocab words and `13/13` assigned grammar tags covered; `0` unassigned items).
5. **Length check:** Passed (`10–12` words, `1–2` grammar points, and `20–24` sentences/dialogue lines per lesson, realistic for 4–5 minute sessions).
