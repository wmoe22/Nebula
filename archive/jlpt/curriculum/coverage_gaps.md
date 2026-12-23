# Coverage Gaps and Scope Decisions

Every item below is marked **needs my decision** for inclusion, deferral to N4, or custom authoring.

## 1. Script and Orthography Gaps
- **Hiragana and Katakana mastery unit**: `learn1` assumes kana literacy from day one, while `learn2` places kana only in supplementary reading/writing notes without structured app drills for dakuten, handakuten, yoon, sokuon, and long vowels. **needs my decision**
- **Kanji scope (core ~103 N5 vs. 514 textbook kanji)**: `master_kanji.csv` contains 514 unique characters because `learn1` introduces kanji forms for most vocabulary. Decide whether the N5 app tests reading/recognition only for the ~103 core N5 kanji and shows furigana for the rest. **needs my decision**

## 2. Grammar and Functional Gaps (Common in JLPT N5, Weak or Missing in One/Both Books)
- **Excessive degree (`〜すぎる`)**: Covered in `learn2` L12 (`excessive_stem_sugiru`) but absent in `learn1`. **needs my decision**
- **Attemptive (`〜てみる`) and manner (`Vます-stem + かた`)**: Frequently tested on N5/N4 boundary but absent from both books. **needs my decision**
- **Conjecture (`〜でしょう` / `〜でしょうか`)**: Covered in `learn1` L21 and `learn2` L12, but often tested in N5 listening/reading; confirm target depth. **needs my decision**
- **Unified counter drills**: Counters such as `〜匹`, `〜台`, `〜階`, `〜冊`, `〜杯`, and `〜か月` appear unevenly across lessons and need consolidated sound-change (rendaku/sokuon) practice. **needs my decision**
- **JLPT N5 exam-format skills**: Neither book includes explicit drills for reading short notices, timetables, or listening particle-omission cues. **needs my decision**

## 3. Beyond-N5 Items Found in Sources (Defer to N4 or Keep as Bonus?)
- **Conditionals and concessives (`〜たら`, `〜ても`, `もし`, `いくら`)** from `learn1` L25: Typically classified as N4. **needs my decision**
- **Giving and receiving favors (`〜てあげる`, `〜てもらう`, `〜てくれる`)** from `learn1` L24: Typically classified as N4. **needs my decision**
- **Temporal/conditional `〜とき` and natural consequence `〜と`** from `learn1` L23: Borderline N5/N4. **needs my decision**
- **Relative clause noun modification (`Plain-Form Clause + Noun`)** from `learn1` L22 and `learn2` L09: Borderline N5/N4. **needs my decision**
- **Explanatory `〜んです`, `〜ので`, and advice `〜ほうがいいです`** from `learn2` L12: Borderline N5/N4. **needs my decision**
- **Quoted speech (`〜と思います`, `〜と言いました`)** from `learn1` L21 and `learn2` L08/L09: Borderline N5/N4. **needs my decision**

## 4. Burmese Gloss Disagreements
- **125 vocabulary items** in `master_vocab.csv` have `gloss_diff_flagged` where `learn1` and `learn2` differ in Burmese phrasing or register; native Burmese editorial selection is required. **needs my decision**
