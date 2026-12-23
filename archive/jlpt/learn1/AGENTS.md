# Agent Instructions for Content Batches

## Current Status
- Batches 0 through 7 (Units 0 through 14, *Minna no Nihongo* Lessons 1–14) are validated, seeded, and published in Supabase.
- Remaining syllabus batches are Batch 8 (Lessons 15–16, Units 15–16) through Batch 12 (Lessons 23–24, Units 23–24), plus Batch 13 (Lesson 25, Unit 25).

## Standard Workflow for `batch<N>.md`
When the user provides `batch<N>.md`, generate, validate, seed, and publish it without asking for confirmation unless the user explicitly requests a review first.

1. **Read the Syllabus**
   - Read `batch<N>.md` in full from the repository root.
   - Identify the two unit numbers (`<U1>`, `<U2>`) matching the *Minna no Nihongo* lesson numbers (or `<U1>` only for Batch 13).

2. **Create `content/batch<N>/` Files**
   - `unit<U>_learn_cards.json` for each unit:
     - Top-level keys: `unit_sort_order` (integer `<U>`), `unit_title_ja`, `unit_title_my`, `cards` (6 cards).
     - Each card: `id` (`u{U:02d}_c01`..`c06`), `card_type` (`grammar | vocab | culture`), `title_ja`, `title_my`, `grammar_pattern`, `grammar_tag`, `body_my`, `examples` (`[{"ja": "...", "my": "..."}]`).
   - Four practice CSVs per unit:
     - `u{U:02d}_l01_vocab_kanji.csv` (10 rows: 8 `multiple_choice` + 2 `kanji_draw` for key N5 kanji from the lesson)
     - `u{U:02d}_l02_grammar.csv` (10 rows: `multiple_choice` and `fill_in_blank`)
     - `u{U:02d}_l03_reorder_reading.csv` (8 rows: 5 `sentence_reorder` + 3 `multiple_choice` reading)
     - `u{U:02d}_l04_listening.csv` (6 rows: `listening` referencing `u{U:02d}_l04_q01.mp3`..`q06.mp3`)
   - `batch<N>_audio_manifest.csv`:
     - 12 rows (6 for `<U1>`, 6 for `<U2>`) matching `u{U:02d}_l04_listening.csv`.

## Strict CSV and Validation Rules
All files must pass `content/validate_batch.py`. Follow these rules to pass on the first run:
- **Exact CSV Header (10 columns)**:
  `type,skill,grammar_tag,prompt_ja,prompt_my,options,correct_answer,explanation_my,audio_path,status`
- **No Unquoted ASCII Commas**: Never place ASCII `,` inside any field (numbers, lists, or Burmese clauses). Use `・`, `、`, or Burmese `၊` instead.
- **`sentence_reorder` Tokens**:
  - Pipe-separated tokens in `options` must all be unique.
  - Do not put ASCII spaces inside a single token.
  - `correct_answer` must be the exact same tokens joined by a single ASCII space (`" "`).
- **`kanji_draw` Rows**:
  - Set `options` to empty (`""`) and `correct_answer` to the single target kanji character (e.g. `川`, `牛`, `見`, `名`).
- **`listening` Rows**:
  - Set `audio_path` to `u{U:02d}_l04_q{Q:02d}.mp3`. Leave `audio_path` empty for all non-listening rows.
- **Audio Manifest Header**:
  `audio_filename,unit,lesson,question_num,speaker_gender,speech_rate,japanese_script,burmese_context`
  - Never include furigana parentheses `(` or `（` inside `japanese_script`.

## Validate, Seed, Publish, and Verify
Run these commands from `/home/wmoe/Programming/Work/testtake`:

1. **Validate and generate seed SQL**:
   ```bash
   python3 content/validate_batch.py content/batch<N> && python3 content/seed_batch.py content/batch<N>
   ```
2. **Seed into Supabase and publish immediately**:
   ```bash
   supabase db query --linked -f content/batch<N>/seed_batch<N>.sql && \
   supabase db query --linked "begin; update public.units set published = true where sort_order in (<U1>, <U2>) and title_ja not like '[PLACEHOLDER]%'; update public.questions set status = 'published' where lesson_id in (select l.id from public.lessons l join public.units u on u.id = l.unit_id where u.sort_order in (<U1>, <U2>) and u.title_ja not like '[PLACEHOLDER]%'); commit;"
   ```
3. **Verify live backend**:
   ```bash
   curl -sS https://8000-12d8766c-6532-466f-b0d8-d2636987391c.daytonaproxy01.eu/content/units | \
   python3 -c "import sys,json; d=json.load(sys.stdin); print('units:', len(d)); [print(u.get('sort_order'), u.get('title_ja')) for u in d]"
   ```
   - If the Daytona sandbox `jlpt-n5-backend` is stopped, start it with `daytona sandbox start jlpt-n5-backend` and launch `uvicorn app.main:app --host 0.0.0.0 --port 8000`.

## Project Guardrails
- Do not run `flutter build apk` unless the user explicitly asks for an APK build.
- Treat `content/validate_batch.py` and `content/seed_batch.py` as the source of truth for schema details.
