# JLPT N5 Question Generation Guide for Agents

This guide tells future agents how to generate, validate, and store new original **91-question JLPT N5 practice tests** using the blueprints and MCP tools in this repository.

Use the [media generation guidelines](../docs/CONTENT_MEDIA_GUIDELINES.md) when preparing listening scripts, audio, or images. Keep spoken turns and visual directions separate in the production manifest.

## 1. Key Files and Locations

* **Blueprints (source of truth):** `questionbank/jlpt_n5_blueprints.md`
* **Reference bank (deduplication only, never copy):** `questionbank/jlpt_questions.json`
* **Output directory:** `questionbank/gen/`
* **Reference generated test:** `questionbank/gen/jlpt_n5_generated_test_1.json` and `questionbank/gen/jlpt_n5_generated_test_1.md`

## 2. MCP Tools Available

When connected to `code-review-mcp` (via `./run mcp` or stdio), use these tools to read blueprints and write generated files inside the repository:

* **Read and inspect:** `list_files`, `read_file_lines`, `search_code`
* **Create and update:** `write_file` (`mode="create"`, `"overwrite"`, or `"append"`), `edit_file` (exact target replacement)

Always write both a `.json` file and a `.md` file into `questionbank/gen/` (for example, `questionbank/gen/jlpt_n5_generated_test_2.json` and `questionbank/gen/jlpt_n5_generated_test_2.md`).

## 3. Target 91-Question Distribution

Match the full JLPT N5 91-question structure across the 14 active sections (treat Section 15's single image-flyer item as part of Information Retrieval):

| Order | Category | Count | Choices | Notes |
| :--- | :--- | ---: | ---: | :--- |
| Q1 to Q12 | `Kanji Reading` | 12 | 4 | Hiragana choices, no `<ruby>` on underlined target or choices |
| Q13 to Q20 | `Orthography` | 8 | 4 | Underlined target is hiragana/katakana, no `<ruby>` in choices |
| Q21 to Q30 | `Contextually-defined Expressions` | 10 | 4 | Same-POS semantic neighbors, no `<ruby>` in choices |
| Q31 to Q35 | `Paraphrases` | 5 | 4 | Situational/contextual equivalence, no `<ruby>` in choices |
| Q36 to Q51 | `Sentential Grammar 1 (Selecting grammar form)` | 16 | 4 | N5 grammar only, word spacing, `<ruby>` on stem kanji |
| Q52 to Q56 | `Sentential Grammar 2 (Sentence composition)` | 5 | 4 | Rotate `★` across slots 2, 3, and 4; unique parse only |
| Q57 to Q61 | `Text Grammar` | 5 | 4 | 1 passage (~250 to 380 chars), blanks `[22]` to `[26]` |
| Q62 to Q64 | `Comprehension (Short passages)` | 3 | 4 | 3 separate passages, 1 question each |
| Q65 to Q66 | `Comprehension (Mid-size passages)` | 2 | 4 | 1 passage (~300 to 380 chars), 2 independent questions |
| Q67 | `Information Retrieval` | 1 | 4 | Structured table/notice with 2 to 3 explicit constraints |
| Q68 to Q74 | `Task-based Comprehension` | 7 | 4 | Include `listeningScript` (and visual spec if image-based) |
| Q75 to Q80 | `Comprehension of Key Points` | 6 | 4 | Include `listeningScript` (and visual spec if image-based) |
| Q81 to Q85 | `Verbal Expressions` | 5 | 3 | Number-only choices `1` to `3`, include `→` scene in `listeningScript` |
| Q86 to Q91 | `Quick Response` | 6 | 3 | Number-only choices `1` to `3`, no image, include `listeningScript` |

## 4. Required JSON Schema

Follow the schema in `questionbank/gen/jlpt_n5_generated_test_1.json`. Top-level keys:

* `generatedAt` (ISO-8601 timestamp)
* `blueprint` (`"questionbank/jlpt_n5_blueprints.md"`)
* `totalQuestions` (`91`)
* `categoryCounts` (object mapping category names to counts)
* `difficultyCounts` (object mapping `"easy"`, `"medium"`, and `"hard"` to counts)
* `questions` (array of 91 question objects)

Each question object must include:

* `id` (unique string, e.g., `"gen-n5-t2-001"`)
* `order` (`1` through `91`)
* `title`, `category`, `subsection` (`id` and canonical `instruction.plainText` + `instruction.html`)
* `passage` (`null` or `{plainText, annotatedText, html, images}`)
* `audio` (`null` until `.mp3` assets are produced)
* `question` (`{plainText, annotatedText, html, images}`)
* `choices` (array of 4 objects, or 3 objects for `Verbal Expressions` and `Quick Response`, each with `order`, `value`, `plainText`, `annotatedText`, `html`, `images`)
* `answer` (`"1"` to `"4"`, or `"1"` to `"3"`)
* `difficulty` (`"easy"`, `"medium"`, or `"hard"` assigned using the section's structural rubric in `jlpt_n5_blueprints.md`)
* `listeningScript` (`null` for written items; full Japanese spoken script and visual scene description for listening items)
* `explanation` (concise rationale explaining why the answer is right and distractors fail)

**Critical schema rule for Text Grammar.** Always populate `question.plainText`, `question.annotatedText`, and `question.html` with the blank label (`"[22]"` through `"[26]"`) so renderers do not have to parse `title`.

## 5. Non-Negotiable Quality and N5 Rules

1. **Strict N5 syllabus only.** Exclude N4+ leaks observed in unofficial practice tests (`V-ながら`, `～なくて` reason/cause, `ではなく`, `い`-adjective `～たり`, and ungrammatical `のでです`).
2. **Per-section `<ruby>` furigana.**
   * `Kanji Reading` (Q1 to Q12): Put `<ruby>` only on **non-target** kanji. Never put `<ruby>` on the underlined target word or in choices.
   * `Orthography` (Q13 to Q20): Keep the underlined target in hiragana/katakana. Never put `<ruby>` in choices.
   * Grammar and Reading sections: Include `<ruby>` on stem and passage kanji in `html` and inline `漢字(かんじ)` in `annotatedText` and Markdown.
3. **Rotate `★` slots in Sentential Grammar 2.** Place `★` across slots 2, 3, and 4 (never slot 3 for all 5 items). Verify that only **one** grammatical word order exists for the 4 chunks (avoid interchangeable adverbs or time phrases).
4. **Disambiguate every distractor.** Test all 3 wrong options inside the exact stem:
   * In `Sentential Grammar 1`, pair `に` vs `で` with verbs that force one reading (e.g., `駅で 待つ` vs `駅に 着く`).
   * In `Contextually-defined Expressions`, use same-domain semantic neighbors (e.g., kitchenware `スプーン / ナイフ / コップ / おさら`), never absurd physical mismatches, and ensure no distractor forms an equally valid collocation.
   * In `Paraphrases`, provide situational context rather than mechanical tautologies.
5. **Use canonical instructions.** Fix scraped typos (`いちばん` not `いちば`, `聞いて` not `書いて`, and strip literal `rn`).
6. **Zero copying.** Never copy or lightly re-skin stems from `questionbank/jlpt_questions.json` or earlier files in `questionbank/gen/`.

## 6. Agent Workflow and Pre-Save Checklist

1. **Read** `questionbank/jlpt_n5_blueprints.md` and the latest test in `questionbank/gen/` (to check existing IDs and avoid duplicate stems).
2. **Draft** all 91 items following the category counts and templates in `questionbank/jlpt_n5_blueprints.md`.
3. **Write** `questionbank/gen/jlpt_n5_generated_test_<N>.json` and `questionbank/gen/jlpt_n5_generated_test_<N>.md` via `write_file`.
4. **Verify** before reporting done:
   * `totalQuestions == 91` and category counts match `12, 8, 10, 5, 16, 5, 5, 3, 2, 1, 7, 6, 5, 6`.
   * Every item has `difficulty` in `{"easy", "medium", "hard"}` matching `difficultyCounts`.
   * Every `Text Grammar` item has `question.plainText` matching `\[\d+\]`.
   * Zero `<ruby>` on underlined targets in `Kanji Reading`, zero kanji on underlined targets in `Orthography`, zero `<ruby>` in `Orthography` choices.
   * `Verbal Expressions` and `Quick Response` have 3 choices; all other sections have 4 choices.
   * `Sentential Grammar 2` rotates `★` across at least slots 2, 3, and 4.
   * Zero N4+ leaked forms in target answers.
   * Zero stem overlap with `questionbank/jlpt_questions.json` and prior `questionbank/gen/*.json` files.
