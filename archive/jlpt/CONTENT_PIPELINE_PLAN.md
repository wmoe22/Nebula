# JLPT N5 Burmese Exam-Prep App — Content & Curriculum Master Plan

## 1. Objective & Core Principles

Build an original, copyright-safe, offline-first **JLPT N5 curriculum for Burmese speakers** (covering *Minna no Nihongo* Lessons 1–25 scope: ~100 kanji, ~800 vocabulary words, and foundational N5 grammar) that plugs directly into the existing Supabase, FastAPI, Next.js Admin, and Flutter mobile stack.

### Guiding Principles

1. **Learn First, Test Second:** Users study concise Burmese explanations, grammar patterns, and vocabulary cards *before* answering graded questions.
2. **Original Content Only:** Extract structural metadata (grammar patterns, vocabulary lists, Burmese grammatical terms, teaching sequence) from the reference PDF, then write **100% original** explanations, example sentences, dialogues, and exam questions.
3. **Burmese-Native Pedagogy:** Leverage structural similarities between Japanese and Burmese (both are **SOV — Subject-Object-Verb** languages using postpositional particles, e.g., `は` / `が` / `を` / `に` mapping naturally to Burmese `က` / `ကို` / `မှာ`).
4. **Divide & Conquer Execution:** Lock schema and style rules first, then process content in small, verifiable batches of **2–3 lessons at a time**.

---

## 2. Target App Architecture Mapping

Every batch of generated content maps directly to your existing database and UI engine:

| App Layer | Entity / Component | Curriculum Role |
| --- | --- | --- |
| **Unit** | `units` table | Maps 1-to-1 to a thematic chapter / *Minna no Nihongo* Lesson (Units 1–25). |
| **Learn Phase** | `lessons` (Study Cards / Intro payload) | Displays grammar rules, abstract patterns, Burmese explanations, and vocabulary/kanji lists prior to exercises. |
| **Practice Phase** | `lessons` (3–4 Micro-Lessons per Unit) | Splits practice into focused sessions:<br>• **Lesson A:** Vocabulary & Kanji<br>• **Lesson B:** Grammar & Particles<br>• **Lesson C:** Sentence Order & Short Reading<br>• **Lesson D:** Listening Comprehension |
| **Question Engine** | `questions` table & Drift SQLite | Supports your 4 Flutter exercise types:<br>1. `multiple_choice` (Vocab, Kanji reading, Grammar)<br>2. `fill_in_blank` (Particles, verb/adjective forms)<br>3. `sentence_reorder` (JLPT ★ Star-style word ordering)<br>4. `listening` (Audio playback + Burmese/JP choices) |
| **Feedback & Mistake Bank** | Explanation field + 1/3/7-day SRS | Every question includes a concise **Burmese explanation** (`why` the answer is correct) shown on answer submission and during Mistake Bank reviews. |
| **Audio Storage** | Supabase `audio` bucket + local cache | Standardized filenames (`u{unit}_l{lesson}_q{num}.mp3`) bundled with unit packs for offline playback. |

---

## 3. The 5-Phase Divide & Conquer Execution Plan

We execute strictly one phase at a time. No content batch is generated until Phases 1 and 2 are locked.

### Phase 1: Schema Lock (Database & CSV Alignment)

* **Goal:** Match the exact column names, data types, and JSON shapes expected by `supabase/migrations/0001_initial_schema.sql` and Next.js `CsvImportModal`.
* **Action:** Inspect `units`, `lessons`, and `questions` schemas and define a strict output template (CSV for bulk Admin upload or SQL/JSON for seeding).
* **Done Criteria:** One validated sample row per question type that imports into `/admin` and renders in Flutter `LessonScreen` without errors.

### Phase 2: Pedagogy & Formatting Rules (Style Guide Lock)

* **Goal:** Standardize how Japanese, readings, and Burmese explanations are written across all 25 units.
* **Action:** Lock decisions on:
  * **Furigana format:** e.g., `私(わたし)は 学生(がくせい)です` vs. hiragana-only in early units.
  * **Burmese grammar terminology:** Maintain a consistent glossary (e.g., နာမ် = Noun, ကြိယာ = Verb, နာမဝိသေသန = Adjective, ဝိဘတ် = Particle).
  * **Lesson micro-structure:** Exact card count for the "Learn" view and exact question count/mix (10–15 questions) per micro-lesson.
* **Done Criteria:** Written 1-page Style Guide approved before Batch 1 begins.

### Phase 3: Syllabus & Teaching-Style Extraction (Batch by Batch)

* **Goal:** Extract clean structural blueprints from the reference Burmese PDF in batches of 2–3 lessons.
* **Action:** For each lesson in the batch, output:
  * `lesson_number` & `functional_topic`
  * `grammar_points` (abstract pattern, 1-line English function, `snake_case` tag)
  * `vocabulary` (Japanese, reading, concise Burmese gloss)
  * `kanji_introduced` (character, readings, Burmese meaning)
  * `burmese_terminology` (glossary list of grammar terms used)
  * `teaching_notes` (summary of pedagogical approach, Burmese word-order contrasts, and common learner errors—no verbatim book text)
* **Done Criteria:** Batch syllabus reviewed and approved.

### Phase 4: Digital Lesson & Question Generation (Batch by Batch)

* **Goal:** Transform the approved Phase 3 syllabus into original, app-ready digital content.
* **Action:** Generate:
  1. **Learn Cards:** Burmese grammar breakdowns + original example sentences with Burmese translations.
  2. **Practice Questions:** 10–15 original questions per micro-lesson across `multiple_choice`, `fill_in_blank`, `sentence_reorder`, and `listening`, each with Burmese feedback explanations.
  3. **Status Flag:** Output marked as `draft` or `reviewed` ready for Next.js Admin preview (`LessonPreviewModal`) and publishing.
* **Done Criteria:** Batch imported into Supabase and verified in Admin preview.

### Phase 5: Listening Audio Manifest & Asset Production (Batch by Batch)

Use the [media generation guidelines](docs/CONTENT_MEDIA_GUIDELINES.md) to prepare scripts, choose voices, and review listening audio and images.

* **Goal:** Produce clean audio assets for all `listening` questions.
* **Action:** Export an Audio Manifest table per batch containing:
  * `question_id` / `audio_filename` (e.g., `u01_l04_q01.mp3`)
  * `speaker_gender` & `speech_rate` (N5 exam pace)
  * `japanese_script` (clean kana/kanji script for TTS or voice recording)
* **Done Criteria:** MP3 files generated, uploaded to the Supabase `audio` bucket, and verified offline in the Flutter Download Manager.

---

## 4. Batch Schedule Overview (25 Lessons → ~10 Batches)

| Batch | Textbook Scope | Core N5 Milestones |
| --- | --- | --- |
| **Batch 0** | Unit 0 (Pre-Lesson 1) | Japanese Writing System: Hiragana (46 + dakuten/yoon/sokuon), Katakana (46 + loanwords), and pronunciation rules |
| **Batch 1** | Lessons 1–2 | Copula (`です`), particles (`は`, `も`, `の`, `か`), demonstratives (`これ/それ/あれ`) |
| **Batch 2** | Lessons 3–4 | Locations (`ここ/そこ/あそこ`), time (`〜時〜分`), basic verb tense (`ます / ました`) |
| **Batch 3** | Lessons 5–6 | Movement verbs (`行きます/来ます/帰ります`), transitive verbs (`〜を食べます`), particles (`へ`, `で`, `を`) |
| **Batch 4** | Lessons 7–8 | Giving/receiving (`あげます/もらいます`), tool particle (`で`), `い`-adjectives & `な`-adjectives |
| **Batch 5** | Lessons 9–10 | Likes/skills (`が分かります/が好きです`), existence verbs (`います/あります`), spatial positions |
| **Batch 6** | Lessons 11–13 | Counters & duration, past adjectives, desires (`〜たいです`), purpose (`〜に行きます`) |
| **Batch 7** | Lessons 14–16 | **て-form** mastery: requests (`〜てください`), progressive (`〜ています`), permission/prohibition, chaining actions |
| **Batch 8** | Lessons 17–19 | **ない-form** (`〜ないでください`, `〜なければなりません`), **Dictionary form** (`〜ことができます`), **た-form** (`〜たことがあります`) |
| **Batch 9** | Lessons 20–22 | **Plain style** (casual vs. polite), quoting/opinions (`〜と思います`, `〜と言いました`), noun modification |
| **Batch 10** | Lessons 23–25 | Temporal clauses (`〜とき`), conditionals (`〜と`, `〜たら`), giving/receiving favors (`〜てあげます/くれます/もらいます`) |

---

## 5. Immediate Next Step (Resume Point)

To kick off **Phase 1 (Schema Lock)**, paste the table definitions for `units`, `lessons`, and `questions` from `supabase/migrations/0001_initial_schema.sql` (or your `CsvImportModal` column headers). Once locked, we move directly to Phase 2 and Batch 1.
