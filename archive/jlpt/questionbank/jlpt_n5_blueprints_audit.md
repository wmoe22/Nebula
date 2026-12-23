# JLPT N5 Blueprints Audit

This audit evaluates `jlpt_n5_blueprints.md` against `jlpt_questions.json` (901 items across 11 sources).

## Numbered Problems

1. **[CRITICAL] ACCURACY. Sentential Grammar 2 claims `★` is always in slot 3.**
Lines 386 and 415 of `jlpt_n5_blueprints.md` state that `★` is in fixed order (`＿＿＿ ＿＿＿ ★ ＿＿＿`) and instruct writers to `place ★ in slot 3 in every item`. In `jlpt_questions.json`, at least 4 items place `★` in slot 2 (`あの ＿＿＿ ★ ＿＿＿ ＿＿＿ 人は どなたですか。`, `この ＿＿＿ ★ ＿＿＿ ＿＿＿ とき べんりです。`, `私は たんじょうびに ＿＿＿ ★ ＿＿＿ ＿＿＿ 使っています。`, `つぎの ______ ★ ______ ______ まがって ください。`), and 1 item places `★` in slot 4 (`そふの 家の にわ ______ ______ ______ ★ あります。`).
**Fix.** Change Sections 9.1 and 9.7 to allow `★` in slots 2, 3, or 4 (and occasionally slot 1), matching real JLPT N5 exam rotation so test-takers cannot exploit a fixed slot.

2. **[CRITICAL] INVENTED CLAIMS. Listening sections (4, 6, 7, 8) fabricate audio scripts, dialogue turns, and distractor mechanics.**
Line 8 of `jlpt_n5_blueprints.md` notes that all 264 listening items have `"listeningScript": null`. Despite zero audio transcripts in `jlpt_questions.json`, Sections 4.4 to 4.8, 6.4 to 6.8, 7.4 to 7.8, and 8.4 to 8.8 invent speaker counts, multi-step cancellation chains, turn lengths (`1 to 2 sentences`), keyword echo traps, and visual-relationship rules that cannot be verified from the JSON.
**Fix.** Clearly separate JSON-verified facts (choice counts, image presence, text-option syntax) from external JLPT specification assumptions, or transcribe the `.mp3` files before publishing audio rules.

3. **[CRITICAL] ACCURACY. Quick Response and Verbal Expressions misclassify circled-number options as text choices.**
Line 309 claims `6 items have text choices` in Quick Response, and line 348 claims `text choices in 5 items` in Verbal Expressions. In `jlpt_questions.json`, both categories have `0` text-choice items. Those items use circled digits (`['①', '②', '③']` and `['①', '②', '③', '④']`). Similarly, Task-based Comprehension (line 188) claims `41 of 77 items (53.2%) print short Japanese text options`, whereas only 36 have Japanese text options, 39 are numeric (`1` to `4` or `①` to `④`), and 2 are letter-combination choices (`ア イ`, `ア ウ`, `イ ウ`, `ア イ ウ`).
**Fix.** Normalize `1-4`, `１-４`, and `①-④` as number-only options, recount all 4 listening sections, and document the `ア イ` combination pattern in Section 4.

4. **[CRITICAL] N5 SCOPE. Unofficial mock tests leak N4+ grammar and ungrammatical Japanese into blueprint rules.**
Because `jlpt_questions.json` mixes official past exams with unofficial practice tests (`Chinese Practice Test 1`, `Chinese Practice Test 2`, `Korean Practice Test 1`), the blueprint codifies N4+ grammar and errors as N5 standards. Line 55 lists `V-ながら` (N4 grammar, 13 hits from `Chinese Practice Test 1`). Line 68 lists `～ないで` vs `～なくて` (`～なくて` reason/cause is N4) and `のでです` (ungrammatical artifact from `分かりません（ ）` in `Chinese Practice Test 1`). Line 403 cites `ヤマダ では なく タヤマ と` (formal `ではなく` is N4/N3). Line 448 cites `つよかったり` (`い`-adjective `～たり` from `Chinese Practice Test 1`).
**Fix.** Tag unofficial practice sources separately from real JLPT N5 exams, strip `V-ながら`, `～なくて`, `～ではなく`, and `のでです` from N5 grammar targets, and add a strict N5 grammar/kanji whitelist.

5. **[IMPORTANT] ACCURACY. Multiple verifiable counts and script claims contradict the JSON.**
* Line 474 states `9 of 47 choice sets contain kanji with <ruby>` in Paraphrases. Actual `<ruby>` count in Paraphrases choices is `0 of 47`.
* Line 555 states `9 of 22 items have an underlined phrase in the passage` in Mid-size passages. Actual count is `12 of 22` in `passage.html` (and `9 of 22` in `question.html`).
* Lines 99, 145, and 470 report `98`, `85`, and `42` unique stems for Kanji Reading, Contextually-defined Expressions, and Paraphrases. Actual unique stem counts are `99`, `86`, and `44`.
* Line 80 claims polite `です/ます` style in `126 of 148 items (85.1%)` in Sentential Grammar 1. Actual count of stems with polite predicates or requests (`です/ます/てください`) is 142 of 148, with 3 more ending in a blank for a polite predicate.
* Line 237 states `Hiragana/kanji target to Katakana loanword choice` in Orthography. Actual count of kanji in underlined Orthography targets is `0 of 76`.
**Fix.** Re-run automated counting scripts with consistent HTML stripping and update all counts in Sections 1, 2, 3, 5, 11, and 13.

6. **[IMPORTANT] MISSING PATTERNS. Image-based non-listening items and irregular blanking formats are omitted from templates and rules.**
* Section 3 (line 145) mentions `q_img` in 4 items (`はこに りんごが（　）あります`, `めがねは つくえの（　）に あります`) but provides no template, skill rule, or difficulty rule for picture-supported spatial/quantifier vocabulary.
* Section 12 (Short passages) omits the 2 items with `q_img` (`今の へやは どれですか。` with 4 room-layout images).
* Section 14 (Information Retrieval) states `passage, 0 to 348 characters` (line 598) without noting that 2 of 10 passages are image-only flyers/timetables with `plainText == ""`, which contradicts Section 15's claim (line 646) that an image-only flyer makes Section 15's single item "mislabeled".
* Section 10 (Text Grammar) omits the `Korean Practice Test 1` bare-number blank format (`14` without brackets, 4 items) and the 4-item test missing `[25]` (`[22]..[24],[26]`).
* Section 1 omits plain-form noun-modifying clauses and imperative/request endings (`～てください`).
**Fix.** Add picture-assisted templates to Sections 3 and 12, document image-only `passage.html` items in Section 14, and note scraped blank-numbering quirks in Section 10.

7. **[IMPORTANT] DISTRACTOR QUALITY. Several distractor rules risk creating two valid answers.**
* Section 1 (lines 53 to 60) and Section 1.5 list competing particles (`は/が`, `に/で`) without specifying syntactic disambiguators. For example, `に` vs `で` is ambiguous with verbs like `住む` or `ある/いる` unless the stem forces action location vs existence.
* Section 3 (line 164) recommends `same-part-of-speech semantic field neighbors` without banning collocational overlap (for example, `くつを はく` vs `くつしたを はく` in a generic sentence).
* Section 11 (line 485) cites `きれい = じょうず for handwriting` as an Easy 1-to-1 synonym. In isolation, `きれいです` and `じょうずです` are not interchangeable without a skill context like `字が`.
**Fix.** Add explicit disambiguation checklists to Sections 1.7, 3.7, and 11.7 requiring writers to test each distractor in the exact stem and prove why it is ungrammatical or factually false.

8. **[IMPORTANT] DIFFICULTY. Easy/Medium/Hard definitions are subjective and mix incompatible criteria.**
In Section 1.4 (lines 66 to 68), Easy is defined by character count (`28 characters or fewer`), Medium by `29+ character stems`, and Hard by `48+ character dialogues` OR `N5 traps`. A 25-character sentence testing `～ないで` vs `～なくて` meets both Easy (length) and Hard (trap) criteria. Sections 2.4, 3.4, 5.4, 9.4, 10.4, 11.4, 12.4, 13.4, and 14.4 also assign `approx. 35% / 40% / 25%` splits even though line 7 admits `jlpt_questions.json` has no difficulty tags and no answer keys.
**Fix.** Remove fabricated difficulty percentage splits where no ground-truth difficulty exists, and replace overlapping length/grammar rules with a single unambiguous rubric per section (for example, number of clauses plus target grammar tier).

9. **[MINOR] USABILITY. Scraped typos and raw JSON quirks are copied into writer-facing instructions.**
Lines 39, 189, and 388 copy scraped typos (`いちば` for `いちばん`, `書いて` for `聞いて`, `ひといちばん` for `いちばん`) directly into the `Instructions` field. Line 349 leaves a literal `rn` newline artifact (`ください。rn→`). Line 87 warns against `どこえ` and `せんぶ`, while line 403 invents a non-existent JSON example (`パーティー を やって いる ので`, whereas the actual JSON has `となりは ＿＿＿ ＿＿＿ ★ ＿＿＿ ちょっと うるさいです。` with `['いる', 'パーティー', 'ので', 'を やって']`).
**Fix.** Separate `Observed Scraped Instruction` from `Canonical Writer Instruction`, strip `rn` and typos from canonical templates, and verify every quoted example verbatim against `jlpt_questions.json`.

10. **[IMPORTANT] RISKS. AI generators using this blueprint will fail silently in predictable ways.**
* **Fixed `★` slot exploitation.** Following line 415, an AI will put `★` in slot 3 for 100% of Section 9 items.
* **N4+ drift.** Following lines 55, 68, 403, and 448, an AI will generate N4 grammar (`～ながら`, `～なくて`, `～ではなく`, `Adj-かったり`) while believing it is N5.
* **Broken `<ruby>` and spacing.** Line 84 requires `word spacing` and `<ruby> on all kanji`, which contradicts Section 2.7 (`DON'T put <ruby> on the underlined target word`) and Section 5.7 (`DON'T include <ruby> in the choices`). Without per-section HTML rules, an AI will leak answers via furigana on target kanji.
* **Hallucinated audio and missing visuals.** Because Sections 4, 6, 7, 8, and 15 rely on `.mp3` and `.png` assets absent from JSON, an AI will invent invalid picture-free or script-free outputs unless image/audio specs are authored separately.

## Verdict: NEEDS REVISION

**3 Most Important Changes.**
1. **Correct factual and structural errors.** Fix the Section 9 `★` slot rule (allow slots 2, 3, and 4), fix the Listening choice-type miscounts (`①-④` vs text), and recount Paraphrases `<ruby>`, Mid-size underlines, and unique stems.
2. **Quarantine non-N5 and unofficial test artifacts.** Separate unofficial practice tests from official JLPT exams, remove N4+ grammar (`V-ながら`, `～なくて`, `～ではなく`) and scraped typos (`のでです`, `書いて`, `いちば`) from writer rules, and add an explicit N5 syllabus boundary.
3. **Mark unverified audio claims and align difficulty rubrics.** Flag Listening audio rules (Sections 4, 6, 7, 8) as external/unverified until `.mp3` scripts exist, remove fabricated difficulty percentages, and make Easy/Medium/Hard criteria mutually exclusive.
