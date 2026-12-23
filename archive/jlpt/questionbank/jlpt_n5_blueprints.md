# JLPT N5 Question-Writing Blueprints (All 15 Question Types)

This document provides writer-ready blueprints for all **15 question types** in `questionbank/jlpt_questions.json` (**901 total questions** across **11 sources**).

## Dataset-Wide Notes, Scope, and Gaps

* **Missing answer keys and difficulty tags.** Every item in `questionbank/jlpt_questions.json` has `"answer": null`, `"explanation": null`, and no difficulty field. Because no ground-truth difficulty labels exist in the JSON, difficulty rubrics below define **mutually exclusive structural tiers** (Easy, Medium, Hard) without fabricated percentage splits.
* **Missing listening scripts.** All 264 listening items across the 4 listening categories have `"listeningScript": null` and rely on external `.mp3` audio (and `.png` images). Each listening section below separates **JSON-Verified Facts** from **External JLPT N5 Specification Assumptions (Unverified in JSON)**.
* **Official vs. unofficial sources and N5 syllabus boundary.** The 11 sources mix 7 JLPT N5 mock tests (2010 to 2011, Dec 2012, July 2013, July 2017, Dec 2021, July 2024, July 2025) and 1 workbook (Vol. 2, 2018) with **3 unofficial regional practice tests** (`Chinese Practice Test 1`, `Chinese Practice Test 2`, `Korean Practice Test 1`). Unofficial tests leak N4+ grammar (`V-ながら`, `～なくて` reason/cause, `ではなく`, `い`-adjective `～たり` like `つよかったり`) and scraping errors (`のでです`). Writers must follow the **N5-only grammar and kanji whitelist** and exclude those leaked forms.
* **Per-section `<ruby>` furigana rule.** Never apply a blanket "put `<ruby>` on all kanji" rule. Section 2 (`Kanji Reading`) must omit `<ruby>` on the underlined target kanji and all hiragana choices. Section 5 (`Orthography`) must omit `<ruby>` on all kanji choices. Sections 1, 3, 9, 10, 11, 12, 13, 14, and 15 use `<ruby>` on stem/passage kanji (and non-target kanji) as specified per section.
* **Duplicate mock test items.** The July 2017 mock test shares exact stems with the 2010 to 2011 mock test across multiple categories. Both raw counts and unique-stem counts are reported.

## Index of Question Types

| # | Category | Count | Section |
| ---: | :--- | ---: | :--- |
| 1 | Sentential Grammar 1 (Selecting grammar form) | 148 | Grammar |
| 2 | Kanji Reading | 108 | Vocabulary |
| 3 | Contextually-defined Expressions | 94 | Vocabulary |
| 4 | Task-based Comprehension | 77 | Listening |
| 5 | Orthography | 76 | Vocabulary |
| 6 | Comprehension of Key Points | 66 | Listening |
| 7 | Quick Response | 66 | Listening |
| 8 | Verbal Expressions | 55 | Listening |
| 9 | Sentential Grammar 2 (Sentence composition) | 51 | Grammar |
| 10 | Text Grammar | 51 | Grammar / Reading |
| 11 | Paraphrases | 47 | Vocabulary |
| 12 | Comprehension (Short passages) | 29 | Reading |
| 13 | Comprehension (Mid-size passages) | 22 | Reading |
| 14 | Information Retrieval | 10 | Reading |
| 15 | Comprehension (Longer passages) | 1 | Reading |

---

## 1. Sentential Grammar 1 (Selecting grammar form) (n = 148)

### 1.1 FORMAT
* **Stem structure.** Single sentence (85 of 148, 57.4%) or 2- to 3-turn dialogue in `「...」` quotes (63 of 148, 42.6%). Fifteen dialogues (10.1%) open with a parenthetical scene tag like `(デパートで)`.
* **Options.** Strictly **4 choices** (`1` to `4`) in 148 of 148 items (131 unique whitespace-stripped stems).
* **Blank style.** Full-width `（　）` (135 of 148, 91.2%), half-width `( )` (11 of 148, 7.4%), or paired double blank `（　）...（　）` (2 of 148, 1.4%). Mid-sentence in 135 items (91.2%) and utterance-final in 13 items (8.8%).
* **Instructions.**
  * *Canonical Writer Instruction:* `もんだい１ （ ）に 何を 入れますか。１・２・３・４から いちばん いい ものを 一つ えらんで ください。` (HTML adds `<ruby>` on `何`, `入`, `一`).
  * *Observed Scraped Instruction:* `いちば` appears as a typo for `いちばん` in all 148 scraped items.
* **Script.** 137 of 148 stems (92.6%) contain kanji with word spaces (`分かち書き`). 84 of 148 (56.8%) include `<ruby>` furigana on all stem kanji (4 plain-HTML mock tests omitted `<ruby>`). 21 of 148 choice sets (14.2%) contain kanji, and 8 (5.4%) have `<ruby>` in choices.

### 1.2 SKILL TESTED
* Particle choice (case, topic, spatial, range, listing, approximation) (71 of 148, 48.0%).
* Verb conjugation, tense/aspect, polarity, plain-form noun modification, and imperative/request endings (`～てください`) (17 of 148, 11.5%).
* Speech-act and pragmatic expression selection (17 of 148, 11.5%).
* Adverb meaning and polarity/tense agreement (11 of 148, 7.4%).
* Demonstrative and interrogative selection (11 of 148, 7.4%).
* Predicate conjugation and reason/negation forms (9 of 148, 6.1%).
* Clause linking and nominalizers (9 of 148, 6.1%).
* Temporal and sequential expressions (3 of 148, 2.0%).

### 1.3 TOPIC DISTRIBUTION
* Case & spatial/relational particles (`が・を・に・で・へ・の・と`): 53 (35.8%)
* Communicative functions & giving/receiving (`～ましょうか・～ませんか・あげる/もらう`): 17 (11.5%)
* Verb conjugation, tense, polarity & aspect (`V-て・V-ない・V-ている・V-てください・V-plain + N`): 17 (11.5%)
* Adverbs (`もう・まだ・あまり・ぜんぜん・ずっと・たぶん`): 11 (7.4%)
* Demonstratives & interrogatives (`こそあど・疑問詞`): 11 (7.4%)
* Topic, contrast & inclusive particles (`は・も・でも・は／は`): 10 (6.8%)
* Adjective/noun predicates & reason (`な-adj・じゃない・～からです`): 9 (6.1%)
* Nominalizers & clause connectors (`こと・の・まえに・あとで・ほうが・とき`): 9 (6.1%)
* Approximation & listing particles (`ぐらい・ごろ・など・や`): 6 (4.1%)
* Time & sequence expressions (`それから・来週`): 3 (2.0%)
* Comparison & range particles (`より・から～まで`): 2 (1.4%)
* **Non-N5 / Scraped Artifacts to Exclude.** `V-ながら` (N4, 1 hit in Workbook), `～なくて` reason/cause (N4, in `Chinese Practice Test 1`), and `のでです` (ungrammatical distractor in `Chinese Practice Test 1`). Do not author new N5 items targeting these forms.

### 1.4 DIFFICULTY LEVELS
* **Easy.** Single-clause statement with no embedded modifier and 1 target grammar slot testing core N5 particles (`を`, `に`, `で`, `の`, `へ`) or basic polite endings (`です/ます/ました`).
* **Medium.** Two-clause sentence or 2-turn dialogue testing verb/adjective conjugations, plain-form noun modification (`昨日 買った かばん`), adverbs with polarity (`あまり～ません`), demonstratives, or single-blank `は/が` and `に/で` contrasts.
* **Hard.** Three-turn dialogue, paired double blank (`は／は`), or N5 structural traps (`V-dict + まえに` vs `N + のまえに`, `～たい` vs `ほしい` person constraint, `あげる/もらう/くれる` directionality, `もう` vs `まだ` in `～ていません` contexts).

### 1.5 DISTRACTOR PATTERNS
* Wrong particle (competing case/topic/spatial): 63 questions (42.6%).
* Wrong conjugation, tense, polarity, or connection form of same stem: 40 questions (27.0%).
* Semantically incompatible or polarity-mismatched adverb/time word: 14 questions (9.5%).
* Wrong approximation or listing particle: 9 questions (6.1%).
* Wrong speech-act or pragmatic expression: 8 questions (5.4%).
* Wrong demonstrative or interrogative: 8 questions (5.4%).
* Wrong nominalizer or clause-linker form: 6 questions (4.1%).

### 1.6 SENTENCE CONTEXTS
* **Length.** 13 to 80 characters (average 34.5, median 30).
* **Style.** **143 of 148** stems (96.6%) contain polite predicates (`です/ます/ました/ません/でした/ましょう/ください`), and **145 of 148** (98.0%) are polite in stem or choices. Plain-form predicates appear inside embedded clauses (`食べる まえに`, `買った かばん`).
* **Domains.** General daily life/weather/time: 30 (20.3%), School & study: 27 (18.2%), Shopping/dining/food: 25 (16.9%), Travel/transport/directions: 22 (14.9%), Social/leisure/phone/health: 20 (13.5%), Family & home: 18 (12.2%), Work & office: 6 (4.1%).

### 1.7 DO / DON'T RULES
* **DO** use 4 choices (`1` to `4`), word spacing (`分かち書き`), and `<ruby>` furigana on all stem kanji.
* **DO** run a **disambiguation check** on every distractor in the exact stem: prove why each wrong option is ungrammatical or pragmatically impossible. When contrasting `に` vs `で`, pair with a verb that forces one reading (e.g., `駅で 待つ` for action location vs `駅に 着く` for arrival point; avoid ambiguous `住む` or `ある` unless context disambiguates).
* **DO** keep grammar strictly within the official JLPT N5 syllabus.
* **DON'T** introduce N4+ grammar (`V-ながら`, `～なくて`, `～ではなく`) or ungrammatical distractors (`のでです`, `どこえ`, `せんぶ`).

### 1.8 TEMPLATE
* **Template 1 (Case/Spatial Particle):** `[Subject/Time] は [Place/Tool] （　） [Object/Partner] を／に [Polite Verb]。`
* **Template 2 (Noun-Modifying / Clause Connector):** `[Person] は [Clause 1: V-plain / Adj / Noun] （　） [Clause 2: Main Polite Predicate]。`
* **Template 3 (Pragmatic Dialogue):** `（[Scene]）[A]「[Prompt]」[B]「[Reaction]。（　）。」[A]「[Follow-up]」`

---

## 2. Kanji Reading (n = 108)

### 2.1 FORMAT
* **Stem structure.** Single short sentence (108 of 108, 100.0%; **99 unique raw stems**, 98 whitespace-stripped). No dialogues.
* **Options.** Strictly **4 choices** (`1` to `4`) in all-hiragana (108 of 108).
* **Underline style.** Target kanji word wrapped in underline span in 108 of 108 items (1 kanji in 67 items, 62.0%; 2 kanji in 39 items, 36.1%; 3 kanji in 2 items, 1.9%).
* **Instructions.** `もんだい１ ＿＿＿の ことばは ひらがなで どう かきますか。１・２・３・４から いちばん いい ものを ひとつ えらんで ください。`
* **Script.** 108 of 108 stems contain kanji; 18 of 108 (16.7%) include `<ruby>` on non-target kanji. **Never** place `<ruby>` on the underlined target word or in the hiragana choices.

### 2.2 SKILL TESTED
* Mapping N5 kanji (standalone, compound, numeral/counter, or verb/adjective stem with okurigana) to its exact hiragana reading in context.
* Noun/compound/time-numeral readings: 90 of 108 (83.3%). Verb/adjective readings: 18 of 108 (16.7%).

### 2.3 TOPIC DISTRIBUTION
* 1-kanji nouns, verbs, and adjectives (including okurigana stems): 67 (62.0%)
* 2-kanji Sino-Japanese compounds (`英語`, `卒業`, `大学`) and time words: 39 (36.1%)
* 3-kanji compounds (`高等学校`, etc.): 2 (1.9%)

### 2.4 DIFFICULTY LEVELS
* **Easy.** Single high-frequency N5 kanji (`山`, `川`, `人`, `本`) with a single standard reading in context.
* **Medium.** 2-kanji compounds or verbs/adjectives where distractors test long vowels (`う` vs `お`/`え`) or voicing (`だくてん`).
* **Hard.** Irregular readings, euphonic sound changes (`っ`, `ん`), or multi-reading kanji (`日`, `生`, `分`, `上`, `下`) disambiguated only by sentence context.

### 2.5 DISTRACTOR PATTERNS
* Long-vowel or mora-length variation (`えいご` vs `ええご`, `そつぎょう` vs `そつぎょ`): 42 questions (38.9%).
* On/kun reading or consonant/vowel confusion: 36 questions (33.3%).
* Voicing (`dakuten`/`handakuten`) plus phoneme swap (`えいご` vs `えいこ`): 30 questions (27.8%).

### 2.6 SENTENCE CONTEXTS
* **Length.** 10 to 29 characters (average 16.3).
* **Style.** Simple declarative or polite `です/ます` statements covering school, time/calendar, family, daily actions, and directions.

### 2.7 DO / DON'T RULES
* **DO** underline exactly one word per sentence and keep all 4 choices in pure hiragana with identical okurigana.
* **DO** build distractors as phonological minimal pairs (voicing, vowel length, geminate `っ`, or alternate reading of the same kanji).
* **DON'T** put `<ruby>` on the underlined target word, and **DON'T** allow two readings of the underlined kanji to both fit the sentence.

### 2.8 TEMPLATE
* **Template 1 (2-Kanji Compound Noun):** `[Time/Topic] は <u>[K1][K2]</u> [Particle] [Simple Predicate]。`
* **Template 2 (Verb/Adjective with Okurigana):** `[Subject] が <u>[K1][Okurigana]</u> [Auxiliary/Ending]。`
* **Template 3 (Time/Counter Expression):** `[Numeral]<u>[K1]</u> [Particle] [Place] へ [Motion Verb]。`

---

## 3. Contextually-defined Expressions (n = 94)

### 3.1 FORMAT
* **Stem structure.** Single sentence or short 2-turn dialogue with one blank (**86 unique raw stems**, 85 whitespace-stripped). **4 of 94 items** include a stem illustration (`q_img=4`, e.g., `はこに りんごが（　）あります`, `めがねは つくえの（　）に あります`).
* **Options.** Strictly **4 choices** (`1` to `4`). Zero `<ruby>` in choices, zero kanji in choices (all-hiragana or all-katakana options).
* **Blank style.** `（　）` or `( )` in 94 of 94 items.
* **Instructions.** `もんだい３ （ ）に なにが はいりますか。１・２・３・４から いちばん いい ものを ひとつ えらんで ください。`
* **Script.** 21 of 94 stems (22.3%) contain kanji; 20 of 94 (21.3%) have `<ruby>` in HTML. Word spacing is used throughout.

### 3.2 SKILL TESTED
* Lexical meaning, collocation, and semantic fit in a sentence context (or matching a spatial/quantifier word to an accompanying illustration in picture-assisted items).

### 3.3 TOPIC DISTRIBUTION
* Verbs (everyday actions, collocations): 56 (59.6%)
* Nouns, `な`-adjectives, adverbs, and spatial/quantifier words: 16 (17.0%)
* `い`-adjectives and degree adverbs: 13 (13.8%)
* Katakana loanwords (`テーブル`, `ネクタイ`, `エレベーター`): 9 (9.6%)

### 3.4 DIFFICULTY LEVELS
* **Easy.** Concrete physical nouns, spatial words with picture support, or high-contrast verbs where 3 distractors fail basic semantic logic.
* **Medium.** Collocation-bound verbs (`電話を かける`, `かさを さす`) or same-category nouns (`しつもん` vs `もんだい`) requiring context clues.
* **Hard.** Confusable katakana loanwords, transitive/intransitive pairs, or subtle `な`-adjective/adverb nuances in 2-turn dialogues.

### 3.5 DISTRACTOR PATTERNS
* Same-part-of-speech semantic field neighbors (4 body parts, 4 school nouns, 4 spatial positions `うえ/した/なか/そと`).
* Phonologically or visually similar N5 words (`じょうぶ` vs `じょうず`).
* Collocationally incompatible verbs sharing the same inflectional ending.

### 3.6 SENTENCE CONTEXTS
* **Length.** 15 to 39 characters (average 23.6).
* **Domains.** Daily routines, body/health, school/study, shopping/home objects, spatial relations, and hobbies.

### 3.7 DO / DON'T RULES
* **DO** keep all 4 choices in the exact same part of speech and inflectional form.
* **DO** run a **collocational disambiguation check** on every distractor: verify that no distractor forms a valid collocation with the stem's noun or verb (for example, do not put `くつ` and `くつした` together in `（　）を はきます` without a distinguishing clue like `外へ 出る とき`).
* **DO** write choices in hiragana (or katakana for loanwords) with zero `<ruby>`.
* **DON'T** include two near-synonyms that both make the sentence true.

### 3.8 TEMPLATE
* **Template 1 (Collocation Verb):** `[Subject] は [Instrument/Place] で [Noun] を （　） [Auxiliary/Polite Ending]。`
* **Template 2 (Semantic-Field Noun):** `[Situation/Modifier] の とき、（　） を [Action Verb]。`
* **Template 3 (Picture-Supported Spatial/Quantifier):** `[Image showing object position/count]` + `[Item] は [Reference Object] の （　） に あります／が （　） あります。`

---

## 4. Task-based Comprehension (Listening) (n = 77)

### 4.1 FORMAT (JSON-Verified Facts)
* **Stem structure.** Item number label only (`1番`, `2番`, etc., 0 to 3 characters; 23 unique labels across 77 items). Audio carries the spoken dialogue (`audio=77`, `listeningScript=null`).
* **Options.** Strictly **4 choices** (`1` to `4`). After normalizing `1-4`, `１-４`, and `①-④` as number-only:
  * **35 of 77** items (45.5%) print short Japanese text options.
  * **40 of 77** items (51.9%) use number-only options (`1` to `4` or `①` to `④`).
  * **2 of 77** items (2.6%) use katakana-letter combination options (`ア イ`, `ア ウ`, `イ ウ`, `ア イ ウ`).
  * **42 of 77** items (54.5%) include an illustration (`q_img=42`). **14 of 77** include kanji and `<ruby>` in text choices.
* **Instructions.**
  * *Canonical Writer Instruction:* `もんだい1では、はじめに 質問を 聞いて ください。それから はなしを 聞いて、もんだいようしの 1から4の なかから、いちばん いい ものを ひとつ 選んで ください。`
  * *Observed Scraped Instruction:* `書いて` appears as a typo for `聞いて` in all 77 scraped items.

### 4.2 SKILL TESTED
* *JSON-verified:* Selecting 1 of 4 printed text options, 4 numbered picture options, or 4 `ア/イ/ウ` letter combinations based on spoken audio.
* *External JLPT N5 Specification (Unverified in JSON):* Listening for concrete task outcomes (next action, item, place, time) after filtering out rejected or modified options.

### 4.3 TOPIC DISTRIBUTION
* *JSON-verified:* Text-choice items cover actions (`台所で 歌います`), schedules/events (`スポーツが あります`), and object handling (`箱に 入れます`). Exact audio topic shares cannot be measured because `listeningScript` is `null`.

### 4.4 DIFFICULTY LEVELS (External JLPT N5 Specification, Unverified in JSON)
* **Easy.** Single-turn instruction or direct agreement where the first mentioned option is confirmed.
* **Medium.** Two-speaker dialogue where one option is proposed and then modified by time, price, or preference.
* **Hard.** Multi-step cancellation/substitution or subtle negative/conditional endings (`～ないで`, `～てから`).

### 4.5 DISTRACTOR PATTERNS
* *JSON-verified (from 35 text-choice sets):* 2x2 polarity/location matrices (`台所で 歌います` / `台所で 歌いません` / `そとで 歌います` / `そとで 歌いません`), parallel 4-action lists, and 4-combination subsets (`ア イ` / `ア ウ` / `イ ウ` / `ア イ ウ`).
* *External JLPT N5 Specification (Unverified in JSON):* Mentioned-then-rejected options and wrong speaker attribution in the spoken script.

### 4.6 SENTENCE CONTEXTS
* *JSON-verified:* Printed choices are under ~15 characters. Audio transcripts and durations are absent from the JSON.

### 4.7 DO / DON'T RULES
* **DO** keep printed text choices parallel in structure and scannable before audio starts.
* **DO** use `ア`, `イ`, `ウ` labels on visual/list items when testing 2- or 3-item combinations.
* **DON'T** treat unverified audio-script rules as measured from `jlpt_questions.json`; author external `.mp3` scripts separately.

### 4.8 TEMPLATE
* **Template 1 (2x2 Matrix Text Choices):** `1: [Place A] + [Affirmative] / 2: [Place A] + [Negative] / 3: [Place B] + [Affirmative] / 4: [Place B] + [Negative]`
* **Template 2 (Picture-Panel Selection):** `[Image showing 4 numbered scenes/objects 1-4]` + Choices `1` / `2` / `3` / `4`.
* **Template 3 (Combination `ア/イ/ウ` Selection):** `[Image/List labeling items ア, イ, ウ]` + Choices `1: ア イ` / `2: ア ウ` / `3: イ ウ` / `4: ア イ ウ`.

---

## 5. Orthography (n = 76)

### 5.1 FORMAT
* **Stem structure.** Single short sentence (11 to 28 characters, average 17.6; 67 unique stems).
* **Options.** Strictly **4 choices** (`1` to `4`) in kanji (70 of 76, 92.1%) or katakana (6 of 76, 7.9%). **Zero `<ruby>`** in choices.
* **Underline style.** Target hiragana word wrapped in underline span in 76 of 76 items. **0 of 76** underlined targets contain kanji.
* **Instructions.** `もんだい２ ＿＿＿の ことばは どう かきますか。１・２・３・４から いちばん いい ものを ひとつ えらんで ください。`
* **Script.** 15 of 76 stems (19.7%) contain non-target kanji with `<ruby>`; the remaining 61 stems are pure hiragana/katakana.

### 5.2 SKILL TESTED
* Recognizing the correct kanji (or katakana) orthography for an underlined hiragana word in context.

### 5.3 TOPIC DISTRIBUTION
* Hiragana target to Kanji choice: 70 of 76 (92.1%).
* Hiragana target to Katakana loanword choice: 6 of 76 (7.9%).

### 5.4 DIFFICULTY LEVELS
* **Easy.** 1-kanji core words (`土`, `火`, `水`, `木`) or high-frequency katakana words with clear visual contrast.
* **Medium.** 2-kanji compounds where 1 kanji is correct and 1 is a semantic/visual near-miss (`意味` vs `意思` vs `音味`).
* **Hard.** Visually confusable katakana (`シ` vs `ツ`, `ソ` vs `ン`), okurigana boundary errors, or homophone kanji pairs disambiguated only by sentence meaning.

### 5.5 DISTRACTOR PATTERNS
* Compound kanji swap (1 kanji right + 1 wrong, or okurigana mismatch): 53 questions (69.7%).
* Single-kanji homophone or semantic-radical confusion: 13 questions (17.1%).
* Katakana visual/phonetic confusion (`シ/ツ`, `ソ/ン`, voicing): 6 questions (7.9%).
* Okurigana / kanji-length mismatch: 4 questions (5.3%).

### 5.6 SENTENCE CONTEXTS
* **Length.** 11 to 28 characters (average 17.6).
* **Domains.** Everyday nouns, days of the week, food (`おかし`), school (`字引き`), and basic adjectives/verbs.

### 5.7 DO / DON'T RULES
* **DO** keep the underlined word in hiragana (never kanji) when testing kanji or katakana selection.
* **DO** ensure all 4 choices are visually plausible at N5 level.
* **DON'T** include `<ruby>` in any choice.

### 5.8 TEMPLATE
* **Template 1 (2-Kanji Compound):** `[Modifier/Topic] に <u>[hiragana word]</u> が [Existence/Action Verb]。`
* **Template 2 (Single Kanji + Okurigana):** `[Subject] は <u>[hiragana stem]</u>[okurigana] [Polite Ending]。`
* **Template 3 (Katakana Loanword):** `[Place] で <u>[hiragana loanword]</u> を [Action Verb]。`

---

## 6. Comprehension of Key Points (Listening) (n = 66)

### 6.1 FORMAT (JSON-Verified Facts)
* **Stem structure.** Item number label (`1番`, `2番`, etc., 0 to 3 characters; 20 unique labels across 66 items). Audio carries the dialogue and question (`audio=66`, `listeningScript=null`).
* **Options.** Strictly **4 choices** (`1` to `4`). After normalizing `1-4` and `①-④`:
  * **43 of 66** items (65.2%) have text choices (reasons, facts, quantities, schedules).
  * **23 of 66** items (34.8%) have number-only choices paired with images (`q_img=23`).
  * **12 of 66** items include kanji and `<ruby>` in text choices.
* **Instructions.**
  * *Canonical Writer Instruction:* `もんだい2では、はじめに 質問を 聞いて ください。それから はなしを 聞いて、もんだいようしの 1から4の なかから、いちばん いい ものを ひとつ 選んで ください。`
  * *Observed Scraped Instruction:* `書いて` appears as a typo for `聞いて`.

### 6.2 SKILL TESTED
* *JSON-verified:* Selecting 1 of 4 printed text options or 4 picture options based on spoken audio.
* *External JLPT N5 Specification (Unverified in JSON):* Identifying a specific reason (`～からです`), key detail, quantity, time, or state stated or implied in a short spoken conversation.

### 6.3 TOPIC DISTRIBUTION
* *JSON-verified:* Text choices show frequent `～からです` reason clauses, state/condition contrasts, and numeric/time facts. Exact audio topic proportions cannot be verified because `listeningScript` is `null`.

### 6.4 DIFFICULTY LEVELS (External JLPT N5 Specification, Unverified in JSON)
* **Easy.** Direct fact or reason stated once without contradiction.
* **Medium.** Two candidate reasons/times are mentioned; one applies to a different person or past event.
* **Hard.** Reason is implied indirectly or requires simple schedule/numeric deduction.

### 6.5 DISTRACTOR PATTERNS
* *JSON-verified (from 43 text-choice sets):* Parallel `～からです` clauses sharing one grammatical frame with swapped nouns/adjectives, and polarity flips (`いいです` vs `よく ないです`).
* *External JLPT N5 Specification (Unverified in JSON):* Reason/fact mentioned in the audio for the wrong person or wrong day.

### 6.6 SENTENCE CONTEXTS
* Audio transcripts are absent from the JSON. Text choices reflect everyday plans, health excuses, shopping, school schedules, and hobbies.

### 6.7 DO / DON'T RULES
* **DO** make all 4 `～からです` or fact options grammatically parallel.
* **DO** author external `.mp3` scripts separately with a clear pre-question focus.
* **DON'T** claim audio dialogue statistics without transcribing the `.mp3` files.

### 6.8 TEMPLATE
* **Template 1 (Reason `～からです`):** `1: [Reason A]からです / 2: [Reason B]からです / 3: [Reason C]からです / 4: [Reason D]からです`
* **Template 2 (Contrastive Fact):** `1: [Item A] は [Positive] / 2: [Item B] は [Positive] / 3: [Both] [Positive] / 4: [Both] [Negative]`
* **Template 3 (Visual/Number Key Point):** `[Image of 4 times/prices/objects]` + Choices `1` / `2` / `3` / `4`.

---

## 7. Quick Response (Listening) (n = 66)

### 7.1 FORMAT (JSON-Verified Facts)
* **Stem structure.** Item number label only (`1番`, `2番`, etc.; 14 unique labels across 66 items). No images (`q_img=0`), no text prompt, audio only (`audio=66`, `listeningScript=null`).
* **Options.** Strictly **3 choices** (`1` to `3`) in 66 of 66 items (100.0%). After normalizing `1-3` and `①-③`: **66 of 66** items (100.0%) use number-only options (`0` text-choice items).
* **Instructions.**
  * *Canonical Writer Instruction:* `もんだい4は、えなどが ありません。文を 聞いて、1から3の なかから、いちばん いい ものを ひとつ 選んで ください。`
  * *Observed Scraped Instruction:* `書いて` appears as a typo for `聞いて`.

### 7.2 SKILL TESTED
* *JSON-verified:* Selecting 1 of 3 audio-only options with no visual or printed-text support.
* *External JLPT N5 Specification (Unverified in JSON):* Selecting the pragmatically appropriate spoken reply to a single short utterance (greetings, apologies, invitations, requests, thanks).

### 7.3 TOPIC DISTRIBUTION
* Cannot be verified from `jlpt_questions.json` because `listeningScript` is `null` and all 66 items use number-only choices.

### 7.4 DIFFICULTY LEVELS (External JLPT N5 Specification, Unverified in JSON)
* **Easy.** Formulaic pair (`すみません` -> `いいえ、どういたしまして`).
* **Medium.** Question requiring tense, person, or politeness alignment in the reply.
* **Hard.** Indirect refusal (`ちょっと...`), `あげる/もらう` perspective, or phonetic trap between similar-sounding short phrases.

### 7.5 DISTRACTOR PATTERNS (External JLPT N5 Specification, Unverified in JSON)
* Correct topic with wrong speech-act or politeness direction.
* Keyword echo trap (repeating a prompt word in a non-sequitur reply).
* Wrong tense or person perspective.

### 7.6 SENTENCE CONTEXTS
* Audio transcripts are absent from the JSON. Designed as picture-free, text-free spoken exchanges.

### 7.7 DO / DON'T RULES
* **DO** use strictly **3 number-only choices** (`1`, `2`, `3` or `①`, `②`, `③`), never 4, and **0 images**.
* **DON'T** publish audio-script length or turn rules as JSON-verified facts without transcribing the `.mp3` files.

### 7.8 TEMPLATE (External Audio Structure)
* **Template 1 (Invitation/Offer):** `[Audio Prompt: ～ませんか / ～ましょうか]` -> Spoken `1: [Natural accept/decline] / 2: [Non-sequitur] / 3: [Wrong tense/act]`
* **Template 2 (Social Formula):** `[Audio Prompt: Apology/Thanks/Greeting]` -> Spoken `1: [Misaligned formula] / 2: [Natural response] / 3: [Wrong addressee]`
* **Template 3 (Information Question):** `[Audio Prompt: Wh-question]` -> Spoken `1: [Yes/No mismatch] / 2: [Wrong wh-category] / 3: [Direct N5 answer]`

---

## 8. Verbal Expressions (Listening) (n = 55)

### 8.1 FORMAT (JSON-Verified Facts)
* **Stem structure.** Item number label (`1番`, `2番`, etc.; 17 unique labels) paired with an illustration (`q_img=55`, 100.0%). Audio provides the spoken options (`audio=55`, `listeningScript=null`).
* **Options.** After normalizing `1-3` and `①-④`: **55 of 55** items (100.0%) use number-only choices (**0** text-choice items). **50 of 55** items (90.9%) have **3 choices**; **5 of 55** (9.1%) have **4 choices**.
* **Instructions.**
  * *Canonical Writer Instruction:* `もんだい3では、えを みながら 質問を 聞いて ください。→ (やじるし) の ひとは なんと いいますか。1から3の なかから、いちばん いい ものを ひとつ 選んで ください。`
  * *Observed Scraped Instruction:* Contains `書いて` typo and literal `rn` newline artifact (`ください。rn→`).

### 8.2 SKILL TESTED
* *JSON-verified:* Selecting 1 of 3 (or 4) audio options for an illustrated scene marked with `→`.
* *External JLPT N5 Specification (Unverified in JSON):* Selecting the right communicative expression (`挨拶`, request, permission, apology, offer) for the speaker marked by `→`.

### 8.3 TOPIC DISTRIBUTION
* Cannot be verified from `jlpt_questions.json` because `listeningScript` is `null` and all 55 items use number-only choices.

### 8.4 DIFFICULTY LEVELS (External JLPT N5 Specification, Unverified in JSON)
* **Easy.** Iconic set phrase tied to an unmistakable scene (entering a room, starting a meal).
* **Medium.** Choosing between request (`～てください`) and permission (`～てもいいですか`) based on who holds `→`.
* **Hard.** Directionality or politeness contrasts (`貸してください` vs `借りてください`, `見せてください` vs `見てください`).

### 8.5 DISTRACTOR PATTERNS (External JLPT N5 Specification, Unverified in JSON)
* Wrong speaker perspective (speaking as the listener instead of the `→` person).
* Wrong directionality verb (`貸す` vs `借りる`, `あげる` vs `もらう`).
* Wrong politeness or directness for the social relationship in the illustration.

### 8.6 SENTENCE CONTEXTS
* Illustrated scenes paired with audio (`q_img=55`). Audio transcripts are absent from the JSON.

### 8.7 DO / DON'T RULES
* **DO** include an illustration with a clear `→` arrow on one speaker and use **3 number-only choices** (`1` to `3`) as standard.
* **DON'T** omit the illustration spec when generating items for this section.

### 8.8 TEMPLATE (External Audio + Visual Structure)
* **Template 1 (Permission Scene):** `[Image: → person asking to use/do X]` -> Spoken `1: [Command to listener] / 2: [～ても いいですか] / 3: [Past statement]`
* **Template 2 (Request/Service Scene):** `[Image: → customer/guest asking staff]` -> Spoken `1: [Staff greeting] / 2: [～を ください / おねがいします] / 3: [Offer ～ましょうか]`
* **Template 3 (Offer/Help Scene):** `[Image: → person seeing someone with heavy bags]` -> Spoken `1: [～ましょうか] / 2: [～ないで ください] / 3: [～ました]`

---

## 9. Sentential Grammar 2 (Sentence composition) (n = 51)

### 9.1 FORMAT
* **Stem structure.** Single sentence or short 2-turn dialogue containing **3 underline slots (`＿＿＿` or `______`) and 1 star slot (`★`)** across 4 positions. All 51 items are unique.
* **Star (`★`) slot distribution.** Slot 3 in **46 of 51** items (90.2%), slot 2 in **4 of 51** items (7.8%, e.g., `あの ＿＿＿ ★ ＿＿＿ ＿＿＿ 人は どなたですか。`), and slot 4 in **1 of 51** items (2.0%, `そふの 家の にわ ______ ______ ______ ★ あります。`).
* **Options.** Strictly **4 choices** (`1` to `4`), representing the 4 chunks that fill the 4 slots. Test-taker selects the chunk that lands on `★`.
* **Instructions.**
  * *Canonical Writer Instruction:* `もんだい２ ★ に 入る ものは どれですか。１・２・３・４から いちばん いい ものを 一つ えらんで ください。`
  * *Observed Scraped Instruction:* Contains typo `ひといちばん` for `いちばん`.
* **Script.** 43 of 51 stems (84.3%) and 34 of 51 choice sets (66.7%) contain kanji. 26 of 51 stems (51.0%) and 21 of 51 choice sets (41.2%) include `<ruby>` furigana.

### 9.2 SKILL TESTED
* Japanese word order, syntactic constituency, particle-to-noun attachment, and modifier placement across a 4-chunk sequence.

### 9.3 TOPIC DISTRIBUTION
* Noun modification (`N + の + N`, `Adj + N`, `V-plain + N`).
* Clause linking & reason/time (`～ので`, `～から`, `～てから`).
* Particle + verb/predicate ordering (`に/で/と` + verb).
* Polite dialogue frames & offer chunks (`～は いかが でしょうか`).
* **Non-N5 / Scraped Artifact to Exclude.** `ヤマダ では なく タヤマ と` (formal `ではなく` is N4/N3, from `Chinese Practice Test 1`). Do not author new N5 items targeting `ではなく`.

### 9.4 DIFFICULTY LEVELS
* **Easy.** Simple single-clause `NP + particle + NP + V` order where each chunk has a distinct grammatical role.
* **Medium.** Embedded noun modifier (`わたしの 家の となりに 高い ビルが`) or `て`-form sequence where two orders look superficially plausible.
* **Hard.** Multi-clause reason/dialogue structures or split compound predicates (`となりは ＿＿＿ ＿＿＿ ★ ＿＿＿ ちょっと うるさいです。` with `いる` / `パーティー` / `ので` / `を やって`).

### 9.5 DISTRACTOR PATTERNS
* All 4 choices belong to the **same** sentence, so distractors are the 3 chunks landing in the non-`★` slots.
* Trap potential comes from ensuring at least two chunks can plausibly follow the left context or precede the right context if the solver ignores global syntax.

### 9.6 SENTENCE CONTEXTS
* **Length.** 21 to 89 characters (average 44.2).
* **Domains.** Daily life, neighborhoods, shopping, dining, travel, school, and family.

### 9.7 DO / DON'T RULES
* **DO** rotate `★` across **slots 2, 3, and 4** (and occasionally slot 1) so test-takers cannot exploit a fixed slot.
* **DO** verify that **only one** grammatically natural ordering of the 4 chunks exists (avoid two interchangeable adverbs or time phrases).
* **DON'T** put `★` in slot 3 for 100% of items, and **DON'T** use N4+ `ではなく`.

### 9.8 TEMPLATE
* **Template 1 (`★` in Slot 2, Noun-Modified Topic):** `[Demonstrative] ＿＿＿ ★ ＿＿＿ ＿＿＿ [Noun] は [Predicate]。` (`[Adj/N+の] / [V-plain] / [Place+に] / [N]`)
* **Template 2 (`★` in Slot 3, Reason/Action Sequence):** `[Subject] は ＿＿＿ ＿＿＿ ★ ＿＿＿ [Main Clause]。` (`[N] / [を+V-て] / [いる] / [ので/から]`)
* **Template 3 (`★` in Slot 4, Existence/Location):** `[Person] の [Place] ＿＿＿ ＿＿＿ ＿＿＿ ★ あります。` (`[に] / [きれいな] / [花] / [が]`)

---

## 10. Text Grammar (n = 51)

### 10.1 FORMAT
* **Stem structure.** A connected passage (`passage` field, 232 to 414 characters, average 332.8; **11 unique passages** for 51 questions) with numbered blanks (`[14]` to `[17]` in newer 4-question tests, `[22]` to `[26]` in older 5-question tests). The `question.plainText` field is empty (`""`).
* **Scraped numbering quirks.** `Korean Practice Test 1` uses bare numbers (`14`, `15`, `16`, `17`) without brackets; one 4-item test uses `[22]`, `[23]`, `[24]`, `[26]` (skipping `[25]`). Canonical authoring should use bracketed `[14]` to `[17]` (or `[1]` to `[4]`).
* **Options.** Strictly **4 choices** (`1` to `4`) per blank.
* **Instructions.** `もんだい3 [14]から[17]に 何を 入れますか。ぶんしょうのいみを かんがえて、1・2・3・4から いちばん いい ものを 一つ えらんで ください。` (or `[22]から[26]`).
* **Script.** Passages use kanji with word spaces and `<ruby>` furigana in newer sources; 16 of 51 choice sets contain kanji (7 with `<ruby>`).

### 10.2 SKILL TESTED
* Discourse-level grammar: choosing sentence connectors, tense/aspect across a narrative, cohesive particles, and sentence-ending forms that fit the surrounding paragraph.

### 10.3 TOPIC DISTRIBUTION
* Verb, adjective, predicate, and sentence-ending forms (tense, `て`-form, `～たり`, aspect): 33 of 51 (64.7%).
* Conjunctions and sentence connectors (`ですから`, `そして`, `また`, `しかし`): 11 of 51 (21.6%).
* Particles in discourse context: 7 of 51 (13.7%).
* **Non-N5 / Scraped Artifact to Exclude.** `い`-adjective `～たり` (`つよかったり`, `よわかったり` in `Chinese Practice Test 1`). Restrict `～たり` to verbs at N5.

### 10.4 DIFFICULTY LEVELS
* **Easy.** Local particle or verb form solvable from the single sentence containing the blank.
* **Medium.** Conjunction (`ですから` vs `しかし`) or tense shift requiring reading the preceding and following sentences.
* **Hard.** Anaphoric reference (`それ`, `この`), verb `て`-form vs `たり`-form contrast, or discourse-level `んです` alignment across 3+ sentences.

### 10.5 DISTRACTOR PATTERNS
* Locally grammatical options that contradict the **prior or next sentence** (e.g., `ですから` when the next sentence contrasts and requires `しかし`).
* Same-stem verb/adjective inflections with wrong tense or clause-linking form.
* Competing particles that alter the discourse role.

### 10.6 SENTENCE CONTEXTS
* **Length.** 232 to 414 characters per passage (4 to 5 blanks each).
* **Genres.** Short personal essays, family introductions, student diaries, emails/letters, and daily-routine descriptions in polite `です/ます` style.

### 10.7 DO / DON'T RULES
* **DO** write a coherent 230 to 400 character passage with 4 bracketed blanks (`[14]` to `[17]`) spaced across separate sentences.
* **DO** require cross-sentence reading for at least half of the blanks.
* **DON'T** make later blanks depend on guessing an earlier blank correctly, and **DON'T** use `い`-adjective `～たり`.

### 10.8 TEMPLATE
* **Template 1 (Passage Opening + Conjunction Blank):** `[Background sentence 1]. [Event sentence 2]. [14], [Contrasting/Result sentence 3].`
* **Template 2 (Mid-Passage Predicate Blank):** `[Topic] は [State A (V-て/Adj-て)]、[15] です。`
* **Template 3 (Closing Summary Blank):** `[Summary sentence] から、[16] と 思います。`

---

## 11. Paraphrases (n = 47)

### 11.1 FORMAT
* **Stem structure.** Single short sentence (10 to 30 characters, average 19.0; **44 unique raw stems**, 42 whitespace-stripped).
* **Options.** Strictly **4 choices** (`1` to `4`), each a complete sentence of similar length and structure.
* **Underline style.** Target phrase or whole stem is underlined (`underline=47` in HTML).
* **Instructions.** `もんだい４ ＿＿＿の ぶんと だいたい おなじ いみの ぶんが あります。１・２・３・４から いちばん いい ものを ひとつ えらんで ください。`
* **Script.** 9 of 47 stems and 9 of 47 choice sets contain kanji; 9 of 47 stems have `<ruby>`, and **0 of 47** choice sets have `<ruby>`.

### 11.2 SKILL TESTED
* Recognizing semantic equivalence across N5 vocabulary and simple syntax (synonymy, antonym-negation equivalence, location/occupation implication, and time expressions).

### 11.3 TOPIC DISTRIBUTION
* Action, location, and noun-phrase synonyms (`げんかん` -> `うち`, `けいかん` -> `こうばん`): 42 of 47 (89.4%).
* Time, calendar, and frequency paraphrases (`まいにち` -> `あさ`): 4 of 47 (8.5%).
* Adjective, evaluation, and degree paraphrases: 1 of 47 (2.1%).

### 11.4 DIFFICULTY LEVELS
* **Easy.** Direct 1-to-1 lexical synonym in an explicit context (`字が きれい` -> `字を じょうずに 書きました`).
* **Medium.** Situational or occupational implication (`けいかんに なりました` -> `こうばんで はたらいて います`).
* **Hard.** Negation-antonym paraphrase (`高く ない` = `安い`) or time/direction reversal (`Aは Bの まえ` = `Bは Aの うしろ`).

### 11.5 DISTRACTOR PATTERNS
* Parallel sentence frame substituting 3 semantically related or opposite words (`うち` vs `みち` vs `そば` vs `そと`; `だいがく` vs `ぎんこう` vs `こうばん` vs `かいしゃ`).
* Antonym trap (`へたに` when stem says `きれい`).
* Quantity/degree mismatch (`たくさん` / `すこし` when stem is qualitative).

### 11.6 SENTENCE CONTEXTS
* **Length.** 10 to 30 characters (average 19.0).
* **Domains.** Home, jobs/places, school, daily actions, weather, and simple evaluations.

### 11.7 DO / DON'T RULES
* **DO** keep all 4 choice sentences structurally parallel, differing only in the paraphrased element.
* **DO** provide explicit context when words only overlap in a specific domain (for example, `きれい` and `じょうず` are NOT interchangeable in isolation; they require a skill context like `書いた 字は きれいですね`).
* **DON'T** introduce new facts in the correct choice that are not implied by the stem.

### 11.8 TEMPLATE
* **Template 1 (Location/Occupation Implication):** `[Person] は [Place/Role A] で／に [Verb]。` -> `1-4: [Person] は [Place/Role B1..B4] で はたらいて／います。`
* **Template 2 (Contextual Evaluation Synonym):** `書いた [Noun] は [Adj A] ですね。` -> `1-4: [Noun] は [Adv/Adj B1..B4] [Verb] ました。`
* **Template 3 (Negation/Opposite Swap):** `[Subject] は [Adj/Verb A (affirmative/negative)]。` -> `1-4: [Subject] は [Opposite/Parallel B1..B4]。`

---

## 12. Comprehension (Short passages) (n = 29)

### 12.1 FORMAT
* **Stem structure.** A short passage (78 to 320 characters, average 156.1; **29 unique passages**, 1 question per passage) plus a comprehension question (9 to 38 characters, average 23.1). **2 of 29 items** include an image (`q_img=2`, e.g., `今の へやは どれですか。` with 4 room-layout images).
* **Options.** Strictly **4 choices** (`1` to `4`), complete sentences, noun phrases, or numbered image labels (`1` to `4`).
* **Instructions.** `もんだい4 つぎの (1)から (3)の 文章を 読んで、質問に こたえて ください。こたえは、1・2・3・4から いちばん いい ものを 一つ 選んで ください。`
* **Script.** 29 of 29 stems contain kanji (21 with `<ruby>`); 25 of 29 choice sets contain kanji (20 with `<ruby>`).

### 12.2 SKILL TESTED
* Extracting a single explicit fact, action sequence, reason, possession state, or spatial layout match from a 1-paragraph text.

### 12.3 TOPIC DISTRIBUTION
* Main idea, detail, or true-statement check (`～は 何ですか`, `何を しましたか`): 10 of 29 (34.5%).
* Specific fact (`だれ`, `どこ`, `いつ`, `何時`): 5 of 29 (17.2%).
* Other detail, ownership transfer, or visual layout match: 14 of 29 (48.3%).

### 12.4 DIFFICULTY LEVELS
* **Easy.** Fact stated directly in one sentence with minimal rewording.
* **Medium.** Tracking subject/object across 2 to 3 sentences (e.g., who currently holds a borrowed book) or matching 2 spatial clues to a room-layout image.
* **Hard.** Negated condition, time-order trap (`～前に` vs `～てから`), or paraphrase between passage and correct choice.

### 12.5 DISTRACTOR PATTERNS
* True detail from the passage attached to the **wrong person, time, or place**.
* Misread ownership/direction (`すずきさん` vs `すずきさんの おとうさん`).
* Partial truth (one clause matches the passage, the second clause contradicts it) or room-layout image with 1 swapped furniture item.

### 12.6 SENTENCE CONTEXTS
* **Length.** Passage 78 to 320 characters (average 156.1); question 9 to 38 characters.
* **Genres.** Short memos/notes, personal anecdotes, product descriptions, room/direction descriptions, and notices.

### 12.7 DO / DON'T RULES
* **DO** write **1 question per short passage** (around 120 to 200 characters).
* **DO** paraphrase the correct answer slightly so it cannot be solved by pure string matching.
* **DON'T** include external world knowledge requirements beyond the text.

### 12.8 TEMPLATE
* **Template 1 (Action/Event Recall):** `[Passage: 3 to 5 sentences about yesterday's activity]` -> `この 人は [Time] 何を しましたか。`
* **Template 2 (Note/Memo Tracking):** `[Passage: Short memo to Person A about Object X moving from B to C]` -> `今、[Object X] は だれが 持って いますか。`
* **Template 3 (Picture-Matched Description):** `[Passage: 3 to 4 sentences describing changed furniture/positions]` + `[Image showing 4 layouts 1-4]` -> `今の [Place] は どれですか。`

---

## 13. Comprehension (Mid-size passages) (n = 22)

### 13.1 FORMAT
* **Stem structure.** A mid-size passage (277 to 383 characters, average 341.7; **11 unique passages**, strictly **2 questions per passage**) plus a question (13 to 36 characters, average 23.0). **12 of 22** items have an underlined phrase in `passage.html` (and **9 of 22** in `question.html`).
* **Options.** Strictly **4 choices** (`1` to `4`).
* **Instructions.** `もんだい5 つぎの 文章を 読んで、質問に こたえて ください。こたえは、1・2・3・4から いちばん いい ものを 一つ 選んで ください。`
* **Script.** 14 of 22 questions and 20 of 22 choice sets contain kanji (10 and 13 with `<ruby>` respectively).

### 13.2 SKILL TESTED
* Multi-sentence reading comprehension: tracking chronological sequences, identifying causes/reasons (`どうして`), resolving underlined references, and synthesizing a person's profile across paragraphs.

### 13.3 TOPIC DISTRIBUTION
* Reason / cause (`どうして・なぜ`): 9 of 22 (40.9%).
* Main idea / character profile / true statement (`どう いう 人ですか`): 4 of 22 (18.2%).
* Specific fact (`どこ`, `だれ`, `いつ`): 2 of 22 (9.1%).
* Chronological order / underlined-reference inference: 7 of 22 (31.8%).

### 13.4 DIFFICULTY LEVELS
* **Easy.** Direct reason or fact located in a clearly signaled sentence.
* **Medium.** Chronological ordering (`～すぐ 前に 行った ところは どこですか`) across 4 to 5 locations.
* **Hard.** Underlined-reference interpretation (`passage.html` underline) or distinguishing past state from current goal.

### 13.5 DISTRACTOR PATTERNS
* Out-of-order location/time from the same narrative (`本屋` / `映画館` / `喫茶店` / `デパート`).
* Conflating past background with present motivation.
* Attributing another character's trait to the target person.

### 13.6 SENTENCE CONTEXTS
* **Length.** Passage 277 to 383 characters (average 341.7); question 13 to 36 characters.
* **Genres.** Student profiles, weekend outing diaries, cultural comparisons, and personal letters.

### 13.7 DO / DON'T RULES
* **DO** write **2 independent questions per passage** (typically 1 detail/sequence/underline question and 1 reason/profile question).
* **DO** keep passage length around 300 to 380 characters using N5 grammar.
* **DON'T** let Question 2 depend on Question 1's answer.

### 13.8 TEMPLATE
* **Template 1 (Profile + Reason Pair):** `[Passage: 320-char story about Person X]` -> `Q1: [Person X] は どう いう 人ですか。` / `Q2: [Person X] は どうして [Action] したんですか。`
* **Template 2 (Chronological Outing):** `[Passage: 340-char itinerary with 4 places connected by それから / ～あとで]` -> `Q1: [Action] の すぐ 前に 行った ところは どこですか。`
* **Template 3 (Underlined Reference):** `[Passage: ...<u>それ／この こと</u>...]` -> `Q: <u>[Underlined phrase]</u> は 何／どう いう ことですか。`

---

## 14. Information Retrieval (n = 10)

### 14.1 FORMAT
* **Stem structure.** A structured notice, flyer, timetable, route table, or questionnaire (`passage.plainText`, 0 to 348 characters, average 203.0; 9 unique passages) plus a scenario-driven question (17 to 118 characters, average 65.1). **2 of 10** passages have `plainText == ""` because `passage.html` embeds an **image-only flyer or timetable** (`<img>`). One item has a blank `（ ）` inside a form.
* **Options.** Strictly **4 choices** (`1` to `4`) naming an option (`サクラ会社`), route number (`①` to `④`), date pair, or category label.
* **Instructions.** `もんだい6 右の ページを 見て、下の 質問に こたえて ください。こたえは、1・2・3・4から いちばん いい ものを 一つ 選んで ください。`
* **Script.** 10 of 10 questions contain kanji (6 with `<ruby>`); 7 of 10 choice sets contain kanji (4 with `<ruby>`).

### 14.2 SKILL TESTED
* Scanning structured real-world documents (text tables or image flyers/timetables) to filter 4 candidates against **2 or 3 explicit constraints** (price, time, distance, days off, age/category).

### 14.3 TOPIC DISTRIBUTION
* Job/service/store comparison against constraints: 5 of 10 (50.0%).
* Transit/route/schedule selection: 3 of 10 (30.0%).
* Form/survey completion or notice rule check: 2 of 10 (20.0%).

### 14.4 DIFFICULTY LEVELS
* **Easy.** Single-constraint scan or matching a form header to its sub-questions.
* **Medium.** Two-constraint filtering (e.g., fare <= 200 yen AND shortest time).
* **Hard.** Three-constraint filtering with negative preferences (`休みが すくないのは 困ります`) or exception notes (`※`).

### 14.5 DISTRACTOR PATTERNS
* Candidate satisfies Constraint 1 (high salary) but violates Constraint 2 (few days off).
* Candidate satisfies Constraint 2 (low fare) but violates Constraint 1 (wrong departure station) or is slower than the winner.
* Misreading `※` footnote exceptions or `～まで` upper bounds.

### 14.6 SENTENCE CONTEXTS
* **Length.** Question 17 to 118 characters (average 65.1); text passage up to 348 characters (or image-only flyer/timetable).
* **Genres.** Job ads, transit routes, store sale flyers, event schedules, and customer surveys.

### 14.7 DO / DON'T RULES
* **DO** design a 4-row/4-option table (or flyer image) where each distractor fails at least one stated constraint in the scenario.
* **DO** state the protagonist's constraints explicitly in the question stem.
* **DON'T** require math beyond simple N5 comparison (`多いほう`, `200円まで`, `みじかいほう`).

### 14.8 TEMPLATE
* **Template 1 (Multi-Constraint Selection):** `[Scenario: Person P wants X. Constraint 1 + Constraint 2.]` + `[Table/Image of 4 Named Options]` -> `Pさんは どの [Option] を えらびますか。`
* **Template 2 (Transit Route Choice):** `[Scenario: Go from A or B to C. Budget <= Y yen, shortest time.]` + `[Routes ①-④ with time, fare, transfers]` -> `どの 行き方で 行きますか。`
* **Template 3 (Form Section Heading):** `[Survey with numbered sub-questions and a blank header （　）]` -> `下の （　） に 何を 入れますか。`

---

## 15. Comprehension (Longer passages) (n = 1)

### 15.1 FORMAT
* **Stem structure.** In `questionbank/jlpt_questions.json`, this category has only **1 item**, and it uses the **same `もんだい6` instruction** and **image-only flyer** format (`passage.plainText == ""`, `passage.html` contains `<img>` for `あらきや` store flyer) seen in 2 of the 10 Information Retrieval items in Section 14. The question stem is 49 characters.
* **Options.** **4 choices** (`1` to `4`) listing date pairs (`６月11日（月）と 12日（火）`, etc.).
* **Script.** Both the question and choices contain kanji with `<ruby>` furigana.

### 15.2 SKILL TESTED
* Cross-referencing multiple item categories and sale dates on a visual store flyer to find a single overlapping date window.
* Note: Because `n = 1` and the item shares the exact `もんだい6` image-flyer format of Section 14, prose "longer passage" rules cannot be inferred from this dataset.

### 15.3 TOPIC DISTRIBUTION
* Store sale flyer date-overlap lookup: 1 of 1 (100.0%).

### 15.4 DIFFICULTY LEVELS
* **Observed item (Hard tier for N5).** Requires intersecting 3 product types (`トイレットペーパー`, `にく`, `やさい`) across a multi-day sale calendar.

### 15.5 DISTRACTOR PATTERNS
* Date pairs where 1 or 2 of the 3 target items are on sale, but not all 3 on the same day.

### 15.6 SENTENCE CONTEXTS
* **Length.** Question 49 characters; flyer content is image-only (`passage.html` `<img>`).
* **Domain.** Supermarket/drugstore sale advertisement.

### 15.7 DO / DON'T RULES
* **DO** treat this `n = 1` bucket as an image-based Information Retrieval (`もんだい6`) item when matching this dataset's schema, or merge it into **Section 14** for production authoring.
* **DON'T** extrapolate prose "longer passage" rules from this single flyer item.

### 15.8 TEMPLATE
* **Template 1 (3-Item Sale Overlap):** `[Flyer image with Item A/B/C discount dates]` + `[Person] は [Item A] と [Item B] と [Item C] を 同じ 日に 買いたいです。いつが 安いですか。`
* **Template 2 (Event Schedule Overlap):** `[Calendar image with Event A/B dates and times]` + `[Person] は [Day] に [Event A] と [Event B] に 行きたいです。何時に 行けば いいですか。`
* **Template 3 (Coupon Condition Check):** `[Flyer image with price rules and exclusions]` + `[Person] は [Item] を [Count] つ 買います。いくらですか。`
