# JLPT N5 Quality, Syllabus, Mock Test, and Readiness Plan

This plan maps each requirement to concrete changes across Supabase, FastAPI (`backend/`), the Next.js Admin Console (`web/`), and the Flutter app (`mobile/`).

## Phase 1: Zero-Tolerance Quality & User Problem Reporting

- **Database (`supabase/migrations/`)**
  - Add `question_reports` table (`id`, `question_id`, `user_id`, `reason`, `note`, `status` in `open | resolved | dismissed`, `created_at`, `resolved_at`).
  - Add `reviewed_by` and `reviewed_at` columns to `public.questions`.
- **Backend (`backend/app/routers/`)**
  - Add `POST /questions/{question_id}/report` so authenticated and guest learners can flag bad prompts, wrong answers, or broken audio.
- **Mobile (`mobile/lib/features/lesson/`, `mobile/lib/features/mock_test/`)**
  - Add a **Report a problem** action on the lesson feedback sheet and mock-test review screen with quick reason chips (`Wrong answer`, `Unclear Burmese`, `Audio issue`, `Typo`).
- **Admin (`web/app/admin/page.tsx`)**
  - Add an **Open Reports** queue in the Admin Dashboard that opens the flagged question directly in `QuestionEditor`.
  - Add a `content/audit_questions.py` check for duplicate options, empty explanations, and `kanji_draw` single-character validation.

## Phase 2: N5 Syllabus Checklist & Admin Coverage Dashboard

- **Database (`supabase/migrations/`)**
  - Add `syllabus_items` table (`id`, `category` in `grammar | vocab | kanji`, `tag`, `title_ja`, `title_my`, `unit_sort_order`, `target_question_count`).
  - Seed every grammar point, vocabulary item, and kanji from `batch0.md` through `batch13.md` into `syllabus_items`.
- **Admin (`web/app/admin/page.tsx`)**
  - Add a **Syllabus Coverage** view showing per-tag counts and gaps (e.g., `は vs が: 14 questions, 2 weak points not yet covered`), clickable to filter or create missing questions.
- **Burmese Contrastive Grammar**
  - Extend `StudyCard` and `explanation_my` authoring guidelines with a `burmese_contrast` section comparing Japanese `SOV + particles` (`は`, `が`, `を`, `に`, `で`) against Burmese postpositions (`သည်/က`, `ကို`, `မှာ/တွင်`, `ဖြင့်`).

## Phase 3: Official-Format, Harder JLPT N5 Mock Tests

- **Fix Immediate Bug**
  - Exclude `type = 'kanji_draw'` in `backend/app/mock_test_service.py` and `mobile/lib/features/mock_test/mock_test_service.dart` so unanswerable drawing prompts never appear in mock tests.
- **Difficulty & Section Metadata**
  - Add `difficulty` (`1` = standard, `2` = exam, `3` = stretch) and `mock_section` (`vocab | grammar_reading | listening`) to `public.questions`.
  - Bias mock-test sampling toward `difficulty >= 2` (confusable distractors, longer reading passages, natural-speed audio) so exam day feels easier.
- **Official 3-Section Exam Flow (`MockTestScreen`)**
  - Support **Full N5 Mock** (3 timed sections matching official JLPT N5 structure and timing: Vocabulary, Grammar & Reading, Listening) alongside **Quick 20-Q Mini Mock**.
  - Enforce section transitions and per-section timers.

## Phase 4: Full Spaced Repetition & Calibrated Readiness Score

- **Full Spaced Repetition (`mobile/lib/features/mistakes/`, `app_database.dart`)**
  - Schedule SRS intervals (`1d`, `3d`, `7d`, `14d`, `30d`, capped before `exam_date`) for **all** practiced vocab and grammar items, not only missed questions.
  - Guard the debug `Time control` menu in `mistake_bank_screen.dart` behind `kDebugMode` so it never ships to end users.
- **Calibrated Readiness (`backend/app/readiness.py`, `mobile/lib/features/progress/`)**
  - Replace the flat 30-attempt average with a weighted model: Mock Test performance (50%), Syllabus Tag Mastery (30%), and Recent Timed Practice (20%), plus JLPT sectional-minimum pass checks.
  - Add `exam_outcomes` table (`user_id`, `exam_date`, `predicted_readiness`, `passed`, `section_scores`) and a post-exam **"Report Your JLPT Result"** prompt in the app.
  - Add an Admin calibration view comparing predicted readiness against testers' actual JLPT results so weights can be tuned.
- **Deliberate Practice Loop (After Mock Tests)**
  - **Mistake & Error-Type Tagging**
    - Record `skill`, `grammar_tag`, and `error_type` (e.g., `chose_wa_instead_of_ga`, `wrong_te_form`, `particle_ni_vs_de`) on every missed question attempt and mock-test answer (`question_attempts.error_type`, `option_error_tags` on `questions`).
  - **Weakness Priority Scoring**
    - Score each learner weakness using `priority = error_rate * exam_weight * recency`, where `exam_weight` comes from syllabus frequency counts in `syllabus_items`.
  - **Targeted Next-Session Mix (`60 / 25 / 15`)**
    - Build post-mock practice sessions with ~60% top weaknesses, ~25% items due for spaced review, and ~15% new or stretch items (starting ratios tuned from real learner outcome data).
  - **Blueprint-Generated Fresh Items**
    - Attach structured question blueprints per `grammar_tag` / `error_type` so the app/backend serves fresh, unseen variations for the learner's top weaknesses instead of repeating memorized questions.
  - **Retest, Mastery Graduation & Mock Recheck**
    - Schedule retests in 1 to 2 days, mark a weakness as fixed after 3 correct answers across 3 distinct days, and prompt a follow-up mock test to measure readiness score movement.

## Phase 5: Natural-Speed, Multi-Voice & Real Listening Audio

- **Multi-Voice & Natural Speed (`content/generate_audio.py`)**
  - Update `generate_audio.py` to stitch alternating male/female speakers for `dialogue_mf` tracks and generate natural `1.0` speed audio for exam-style listening (keeping `0.85` only for Unit 0).
  - Add official JLPT N5 listening question styles (`task-based`, `key-point`, `verbal expressions`, `quick response`).
- **Native Speaker Recordings**
  - Record native Japanese speakers for Mock Test and core listening lessons, and bulk-upload `.mp3` replacements to the Supabase `audio` bucket using the same filenames.
