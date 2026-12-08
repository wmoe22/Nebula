# Unit U1 Report: はじめまして・自己紹介 (Introducing Yourself & Basic Identity)

## 1. Lesson Summary Table

| Lesson ID | Title (JA) | Vocab | Grammar | Kanji (New) | Sentences / Lines | Confidence |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| `U1_L01` | わたしは〜です | 11 | 2 | 9 | 22 | `high` |
| `U1_L02` | 〜じゃありません・〜ですか | 11 | 2 | 3 | 24 | `high` |
| `U1_L03` | 〜も・〜の〜 | 11 | 2 | 6 | 24 | `high` |
| `U1_L04` | 語順と〜ね・〜よ | 11 | 2 | 1 | 23 | `high` |
| **Total** | **4 Lessons** | **44** | **8** | **19** | **93** | `high` |

---

## 2. Low-Confidence & Medium-Confidence Items

- **Low-confidence items:** None (`0` items).
- **Medium-confidence items (curriculum-order constraints):**
  1. `U1_L01` `あなた` example (`あなたは せんせいです。`): noted in grammar that `あなた` is avoided when the listener's name is known.
  2. `U1_L02` `大学` (`大学(だいがく)は がっこうです。`) and `いいえ、けっこうです` (`コーヒーは いいえ、けっこうです。`): simplified without offer questions or location particles not yet taught.
  3. `U1_L03` `〜歳` (`スウさんは 22さいです。`): uses Arabic numerals ahead of formal number instruction in `U2_L05`.

---

## 3. Items for Human Reviewers

### For Native Japanese Speaker
- **U1_L01:** Verify `日本(にほん)は あさです。` and the 4-line self-introduction dialogue.
- **U1_L02:** Verify `大学(だいがく)は がっこうです。` and the 5-line university dialogue.
- **U1_L03 – U1_L04:** Verify naturalness of the 5-line dialogues, especially `ね` and `よ` usage in `U1_L04`.

### For Native Burmese Reader
- Review Burmese explanations for `は` (wa) vs `は` (ha), `〜さん/〜ちゃん` (suffix order vs Burmese prefix), `教師` vs `先生`, `じゃありません` vs `ではありません`, `も` replacing `は`, `Noun1 の Noun2`, SOV order, and `ね` vs `よ`.

---

## 4. Self-Check Results

All 4 lessons were verified with `check_lesson.py` after the final edit:
1. **Allowed-content check:** Passed (`0` violations across `U1_L01`–`U1_L04`). Untaught kanji in vocab headwords (`員`, `医`, `者`, `初`, `方`, `教`, `師`, `研`, `究`, `失`, `礼`, `市`, `民`, `韓`, `歳`, `英`) are written in kana in all sentences.
2. **Furigana check:** Passed (`0` bare kanji; every kanji uses `漢字(かな)` format).
3. **Duplicate check:** Passed (`0` within-lesson duplicates, `0` cross-lesson duplicates across all `93` sentences/dialogue lines in `U1`).
4. **Coverage check:** Passed (`44/44` assigned vocab words and `8/8` assigned grammar tags covered; `0` unassigned items).
5. **Length check:** Passed (`11` words, `2` grammar points, and `22–24` sentences/dialogue lines per lesson, realistic for 4–5 minute sessions).
