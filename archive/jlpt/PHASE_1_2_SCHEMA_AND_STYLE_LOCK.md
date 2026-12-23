# Phase 1 & Phase 2 Lock: Schema, App-Shaping Plan, and Style Guide

This document locks **Phase 1 (Schema & App Alignment)** and **Phase 2 (Pedagogy & Formatting Style Guide)** for the JLPT N5 Burmese curriculum pipeline defined in [CONTENT_PIPELINE_PLAN.md](file:///home/wmoe/Programming/Work/testtake/CONTENT_PIPELINE_PLAN.md).

---

## 1. Phase 1: Schema Lock (Current Codebase Contract)

All content generated in Phase 4 must conform strictly to the existing schema in `supabase/migrations/0001_initial_schema.sql`, `web/components/CsvImportModal.tsx`, `backend/app/schemas.py`, and `mobile/lib/features/lesson/lesson_controller.dart`.

### 1.1 Database Tables

#### `public.units`
| Column | Type | Constraints / Notes |
| --- | --- | --- |
| `id` | `uuid` | Primary key (`gen_random_uuid()`) |
| `level` | `text` | Must be `'N5'` |
| `sort_order` | `integer` | `1` to `25` (maps 1-to-1 to *Minna no Nihongo* Lessons 1–25) |
| `title_ja` | `text` | Japanese unit title (e.g. `第1課：自己紹介と所属`) |
| `title_my` | `text` | Burmese unit title (e.g. `သင်ခန်းစာ ၁ - မိတ်ဆက်ခြင်းနှင့် အလုပ်အကိုင်`) |
| `version` | `integer` | `>= 1`, bump when content updates for offline cache invalidation |
| `published` | `boolean` | `false` during draft/review, `true` when ready for mobile |

#### `public.lessons`
| Column | Type | Constraints / Notes |
| --- | --- | --- |
| `id` | `uuid` | Primary key |
| `unit_id` | `uuid` | FK to `public.units(id)` |
| `sort_order` | `integer` | `1` (Vocab & Kanji), `2` (Grammar & Particles), `3` (Sentence Order & Reading), `4` (Listening) |
| `title_ja` | `text` | Micro-lesson Japanese title |
| `title_my` | `text` | Micro-lesson Burmese title |

#### `public.questions`
| Column | Type | Constraints / Notes |
| --- | --- | --- |
| `id` | `uuid` | Primary key |
| `lesson_id` | `uuid` | FK to `public.lessons(id)` |
| `sort_order` | `integer` | `1..N` within the micro-lesson |
| `type` | `text` | `'multiple_choice' \| 'fill_in_blank' \| 'sentence_reorder' \| 'listening'` |
| `skill` | `text` | `'vocab' \| 'grammar' \| 'reading' \| 'listening'` |
| `grammar_tag` | `text` | `snake_case` tag matching Phase 3 syllabus (e.g. `noun_copula_affirmative`) |
| `prompt_ja` | `text` | Japanese prompt (with `___` for `fill_in_blank`) |
| `prompt_my` | `text` | Burmese instruction/question prompt |
| `options` | `jsonb` | JSON array of strings (`string[]`) |
| `correct_answer` | `text` | Exact string match against `options` (or space-joined tokens for `sentence_reorder`) |
| `explanation_my` | `text` | Concise Burmese explanation shown after checking and in Mistake Bank |
| `audio_path` | `text \| null` | Relative path in Supabase `audio` bucket: `u{unit}_l{lesson}_q{num}.mp3` |
| `status` | `text` | `'draft' \| 'reviewed' \| 'published'` |

### 1.2 `CsvImportModal.tsx` Exact Header & Engine Rules

`web/components/CsvImportModal.tsx` parses CSV files with the following headers:
```csv
type,skill,grammar_tag,prompt_ja,prompt_my,options,correct_answer,explanation_my,audio_path,status
```

Critical engine constraints observed in `LessonPreviewModal.tsx` and `lesson_controller.dart`:
1. **`options` format:** Either pipe-separated (`A|B|C|D`) or a JSON array (`["A","B","C","D"]`). Pipe-separated is preferred for CSV readability when options contain no `|`.
2. **`sentence_reorder` token constraint:** Both Flutter (`reorderedWords.join(' ')`) and Next.js (`wordOrder.join(" ")`) compare `submitted.trim() == correct_answer.trim()`, and `toggleWord(word)` uses `contains(word)` / `includes(word)`. Therefore:
   - Every token in `options` for `sentence_reorder` **must be unique** (never repeat the same particle or word twice in one reorder bank).
   - `correct_answer` **must** join the tokens with a single ASCII space (`"わたし は がくせい です"`).
3. **`status` gate:** All generated questions enter as `draft`. Human reviewers promote to `reviewed` and then `published` in `/admin`.

### 1.3 Validated Sample Rows (1 per Question Type)

```csv
type,skill,grammar_tag,prompt_ja,prompt_my,options,correct_answer,explanation_my,audio_path,status
multiple_choice,vocab,greeting_hajimemashite,初めまして (はじめまして),အောက်ပါစကားလုံး၏ မြန်မာအဓိပ္ပာယ်ကို ရွေးပါ။,တွေ့ရတာဝမ်းသာပါတယ်|ကျေးဇူးတင်ပါတယ်|တောင်းပန်ပါတယ်|မင်္ဂလာနံနက်ခင်းပါ,တွေ့ရတာဝမ်းသာပါတယ်,初めまして သည် ပထမဆုံးအကြိမ် တွေ့ဆုံနှုတ်ဆက်ရာတွင် သုံးသော စကားဖြစ်သည်။,,draft
fill_in_blank,grammar,noun_copula_affirmative,私(わたし)___ 会社員(かいしゃいん)です。,ကွက်လပ်တွင် မှန်ကန်သော ဝိဘတ်ကို ဖြည့်ပါ။,は|を|に|へ,は,ဝါကျ၏ အဓိကအကြောင်းအရာ (Topic) ကို ပြရန် は ကို သုံးသည်။,,draft
sentence_reorder,grammar,noun_modifier_no_affiliation,___ ___ ___ ___。,စကားလုံးများကို မှန်ကန်သော ဂျပန်ဝါကျဖြစ်အောင် စီပါ။ (မိမိသည် Sakura တက္ကသိုလ်မှ ကျောင်းသားဖြစ်သည်),さくら大学(だいがく)の|わたしは|です|学生(がくせい),わたしは さくら大学(だいがく)の 学生(がくせい) です,Topic (わたしは) ကို ရှေ့ဆုံးတွင်ထားပြီး の ဖြင့် တက္ကသိုလ်နှင့် ကျောင်းသားကို ဆက်ကာ です ဖြင့် အဆုံးသတ်သည်။,,draft
listening,listening,question_particle_ka,အသံဖိုင်ကို နားထောင်ပြီး မှန်ကန်သော အဖြေကို ရွေးပါ။,ပြောသူသည် မည်သည့်အလုပ်အကိုင် ဖြစ်သနည်း။,ဆရာဝန်|ကျောင်းသား|ဘဏ်ဝန်ထမ်း|အင်ဂျင်နီယာ,ဆရာဝန်,အသံဖိုင်တွင် 医者(いしゃ) ဟု ပြောသွားသောကြောင့် ဆရာဝန် ဖြစ်သည်။,u01_l04_q01.mp3,draft
```

---

## 2. App-Shaping Roadmap (Making the Current App Compatible)

The current app only models **Practice Questions** inside `lessons` and has no **Learn Phase** (Study Cards / Grammar Intro) or **Unit-level Learn View**. To align the app with Principle 1 (*Learn First, Test Second*), we will shape the app in small, verifiable steps:

1. **Database & API (`supabase/` + `backend/`):**
   - Add `study_cards jsonb not null default '[]'::jsonb` to `public.lessons` (or a dedicated `lesson_cards` structure on Lesson 1 / each micro-lesson).
   - Expose `study_cards` in `backend/app/schemas.py` (`LessonPack`) and `backend/app/routers/content.py`.
2. **Offline Cache & Mobile UI (`mobile/`):**
   - Add `studyCardsJson` column to `CachedLessons` in `mobile/lib/core/db/app_database.dart` (bump `schemaVersion`).
   - Add a **Learn Phase** carousel/card view at the start of `LessonScreen` (or a dedicated "Learn" tab/step before "Start Practice") displaying:
     - Grammar pattern & Burmese explanation
     - Vocabulary / Kanji cards with readings & Burmese gloss
     - Original example sentences with Burmese translations
3. **Admin Console (`web/`):**
   - Add a `StudyCardsEditor` and `study_cards` JSON/table preview in `/admin` (`LessonPreviewModal.tsx`) so human reviewers can verify both Learn Cards and Practice Questions together.

---

## 3. Phase 2: Pedagogy & Formatting Style Guide

### 3.1 Japanese Orthography & Furigana
- **Inline Furigana Format:** Use `漢字(かな)` for kanji introduced in the current or earlier units when shown in Learn Cards, `prompt_ja`, and `options` (e.g., `私(わたし)は 学生(がくせい)です`).
- **Early Units (Units 1–5):** Include furigana on all kanji outside pure kana words.
- **Audio Scripts (`japanese_script`):** Never include parentheses furigana in TTS scripts. Write clean natural Japanese (`私は学生です。`) so TTS pronounces it cleanly.

### 3.2 Standardized Burmese Grammar Terminology
All Burmese explanations (`explanation_my` and Learn Cards) must use consistent terms:
- **နာမ်** — Noun
- **ကြိယာ** — Verb
- **နာမဝိသေသန** — Adjective
- **ဝိဘတ်** — Particle (`は`, `が`, `を`, `に`, `へ`, `で`, `の`, `も`, `か`)
- **အဓိကအကြောင်းအရာ** — Topic (`は`)
- **ကတ္တားပုဒ်** — Subject (`が`)
- **ဝါစက** — Predicate
- **အမေးစကားလုံး** — Question word (`だれ`, `なん`, `どこ`)
- **အဟုတ်ဝါကျ / အငြင်းဝါကျ** — Affirmative / Negative sentence
- **ယဉ်ကျေးသောပုံစံ** — Polite form (`です / ます`)

### 3.3 Unit & Micro-Lesson Structure
Each *Minna no Nihongo* Lesson maps to **1 Unit** containing **4 Micro-Lessons**:
1. **Lesson 1 (`Vocab & Kanji`):** 10–12 `multiple_choice` questions (JP→MY meaning, Kanji reading, MY→JP).
2. **Lesson 2 (`Grammar & Particles`):** 10–12 `fill_in_blank` & `multiple_choice` questions testing every `grammar_tag` in the unit.
3. **Lesson 3 (`Sentence Order & Short Reading`):** 8–10 `sentence_reorder` & `multiple_choice` short reading comprehension questions.
4. **Lesson 4 (`Listening Comprehension`):** 6–8 `listening` questions with `u{unit}_l04_q{num}.mp3` audio paths.

**Learn Phase:** 4–6 Study Cards per Unit (covering key grammar patterns, SOV Burmese particle parallels, common traps, and core vocabulary/kanji summary).

### 3.4 Human Review Gate
Before any batch moves from `draft` to `published`, a human reviewer checks:
1. Naturalness and accuracy of Burmese translations and `explanation_my`.
2. Furigana accuracy and absence of textbook-copied sentences.
3. `sentence_reorder` token uniqueness and `correct_answer` exact match.
4. Listening audio clarity and N5 exam pacing.
