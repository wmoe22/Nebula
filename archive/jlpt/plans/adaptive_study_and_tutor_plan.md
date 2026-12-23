# Adaptive Study Plan, AI Tutor, and Diagnostic Roadmap

This plan upgrades `testtake` from static practice into a closed-loop JLPT N5 prep platform modeled on high-performing test-prep workflows. Every requirement below builds on the existing `questionbank` schema, FastAPI backend, and Flutter mobile app.

---

## 1. Core Domain Data Shapes

Name the data shapes first before writing any UI or API logic.

### 1.1 Question-Level Distractor & Cause Metadata (`questionbank.questions`)
Extend `questionbank.questions` with two structured columns so every question carries pre-reviewed distractor rationales and failure-cause tags:

```sql
alter table questionbank.questions
  add column if not exists distractor_explanations jsonb not null default '{}'::jsonb,
  add column if not exists error_cause_map jsonb not null default '{}'::jsonb;
```

* **`distractor_explanations`**: Maps each choice order (`"1"` to `"4"`) to `{ "why_tempting": "...", "why_wrong": "..." }` (plus Burmese translations when ready).
* **`error_cause_map`**: Maps each wrong choice order to a canonical cause tag from `{ "wrong_particle", "misread_kanji", "orthography_trap", "vocab_confusion", "grammar_pattern", "reading_trap", "listening_detail", "ran_out_of_time" }`.

### 1.2 Attempt & Cause Tracking (`localQuestionAttempts` + `public.question_attempts`)
Record the selected choice and elapsed seconds on every attempt so the backend and mobile app diagnose **causes**, not just **topics**:

* `selected_choice` (`text`)
* `error_cause` (`text`, derived from `error_cause_map[selected_choice]`, or `"ran_out_of_time"` when timed out)
* `elapsed_seconds` (`integer`)

### 1.3 Admin-Managed Study Guides (`public.study_guides`)
Store admin-authored strategy cards in Supabase so the team can publish and update guides without shipping a new app binary:

```sql
create table if not exists public.study_guides (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  category text not null check (category in (
    'elimination', 'distractor_patterns', 'time_management', 'guessing', 'skip_strategy', 'section_tips'
  )),
  title_en text not null,
  title_my text not null,
  summary_en text not null,
  summary_my text not null,
  body_md_en text not null,
  body_md_my text not null,
  sort_order integer not null default 0,
  is_published boolean not null default true,
  updated_at timestamptz not null default now()
);
```

### 1.4 Dynamic Study Plan State & Entitlements (`AdaptiveStudyPlan`, `UserEntitlement`)
Computed deterministically from recent attempts, diagnostic baseline, exam date, and daily goal:

* `baseline_completed` (`bool`)
* `weakest_skill` (`SkillType`)
* `top_error_causes` (`List<({String cause, int count})>`)
* `recommended_drills` (`List<DrillRecommendation>`: targeted skill + cause + question count)
* `pacing_alerts` (`List<String>`, e.g., `"You spend too long on reading (avg 62s/Q)"`)

Track subscription/access state in `public.user_entitlements` (`user_id`, `plan_tier` `'free' | 'pro'`, `diagnostic_completed`, `expires_at`) and admin role via Supabase `app_metadata.role == 'admin'`.

---

## 2. Feature Architecture & Phases

### Phase 1: First-Time Sign-Up Diagnostic Test, Paywall, and Admin-Only Question Bank
**Goal:** Know every learner's baseline on day one, gate paid prep behind a post-diagnostic paywall, and keep the raw Question Bank restricted to admins.

1. **Trigger:** After sign-up and onboarding (exam date + daily goal), check whether the user has completed a diagnostic (`diagnostic_completed` in `public.user_entitlements` / `mock_test_results`).
2. **Diagnostic Set:** Serve a balanced 20-question diagnostic drawn from `questionbank.exam_sets` where `is_free_diagnostic = true` (5 Vocab, 5 Grammar, 5 Reading, 5 Listening) with a 20-minute timer.
3. **Post-Diagnostic Paywall:**
   * Allow completing the first diagnostic test for free.
   * Immediately after submission, show the **Paywall** before revealing the full diagnostic score breakdown, personalized weak-area report, and unlocking further practice sessions, mocks, and AI Tutor.
   * Gate further practice (`PracticeHubScreen` drills, `LessonScreen`, `MockTestScreen`) behind `isPro` entitlement, routing free users to the Paywall after the diagnostic.
4. **Admin-Only Question Bank (Debug Section):**
   * Remove the `Questions` bottom tab and `/question-bank` access for regular learners so users cannot browse the raw bank.
   * Expose Question Bank strictly as an admin/debug section (visible only when `app_metadata.role == 'admin'`, e.g., via an Admin Debug entry in Profile or `web/app/admin/`).

### Phase 2: Automatically Adapting Study Plan
**Goal:** Recompute the learner's daily plan after every practice or mock session.

1. **Auto-Refresh Hook:** Invalidate `adaptivePlanProvider` alongside `readinessProvider` and `mistakeBankProvider` after every `LessonScreen` completion and `MockTestScreen` submission.
2. **Adaptation Rules:**
   * Rank the 4 skills by recent accuracy (last 30 attempts per skill) and pacing alerts.
   * Rank the user's top 2 error causes (for example, `wrong_particle` and `misread_kanji`).
   * Surface 3 daily action cards on [practice_hub_screen.dart](file:///home/wmoe/Programming/Work/testtake/mobile/lib/features/home/practice_hub_screen.dart):
     1. **Due Mistake Review** (when `dueItems.isNotEmpty`).
     2. **Weakest Skill + Cause Drill** (for example, `"Fix Wrong Particles · 8 Qs"`).
     3. **Pacing / Section Mock** (when a section average exceeds its JLPT target pace).

### Phase 3: Pre-Generated Distractor Explanations & Per-Question AI Tab
**Goal:** Give every wrong choice a clear explanation and offer an interactive AI tutor when static notes are not enough.

1. **Pre-Generated Bank Explanations:**
   * Update the question generation prompt and validator so every generated item includes `distractor_explanations` for all wrong options (why each distractor is tempting and why it is wrong) plus a short test-taking tip.
   * Update [lesson_screen.dart](file:///home/wmoe/Programming/Work/testtake/mobile/lib/features/lesson/lesson_screen.dart), [mock_test_screen.dart](file:///home/wmoe/Programming/Work/testtake/mobile/lib/features/mock_test/mock_test_screen.dart), and [question_bank_screen.dart](file:///home/wmoe/Programming/Work/testtake/mobile/lib/features/question_bank/question_bank_screen.dart) to render both why the correct choice is right and why the user's selected wrong choice fails (plus expandable cards for the remaining distractors).
2. **Per-Question AI Tutor Tab:**
   * Add a dedicated **AI Tutor** tab/sheet inside question feedback and question review views (`"Still confused? Ask AI"`).
   * Add `POST /tutor/explain` on the FastAPI backend (`backend/app/routers/tutor.py`) receiving `{ question_id, user_choice, user_question }` and returning a Socratic, N5-scoped explanation grounded in the stored `prompt_ja`, `choices`, `correct_answer`, and `distractor_explanations`.
   * Rate-limit per user and cache common `(question_id, user_choice)` follow-ups to control LLM cost.

### Phase 4: Study Guide Card & Admin-Authored Strategy Hub
**Goal:** Teach test-taking craft (elimination, distractor patterns, time management, guessing, skipping) alongside content.

1. **Home Entry Card:** Add a clean **Study Guide** card on [practice_hub_screen.dart](file:///home/wmoe/Programming/Work/testtake/mobile/lib/features/home/practice_hub_screen.dart) showing the featured strategy tip and navigating to `/study-guides`.
2. **Study Guides Page (`StudyGuidesScreen`):**
   * Fetch published cards from `public.study_guides` (grouped by category: `Elimination`, `Distractor Patterns`, `Time Management`, `Guessing & Skipping`).
   * Tapping any card opens a clean reader sheet with concrete JLPT N5 examples.
3. **Admin CMS Support (`web/`):** Add a Study Guides editor in the Next.js admin panel (`web/app/admin/`) so the admin team can create, edit, and publish guides without code changes.
4. **Post-Mock Strategy Tips:** After every mock test, display 1 to 2 context-aware strategy tips matched to the learner's session behavior (for example, `"You spent 64s/Q on Reading. Practice skimming questions before reading the passage"` or `"You left 3 items blank. Never leave N5 blanks empty in the final 2 minutes"`).

### Phase 5: Exam-Faithful Full & Section Mocks + Section Pacing Feedback
**Goal:** Match real JLPT N5 structure, audio, timing, and pacing diagnostics.

1. **Mock Modes in [mock_test_screen.dart](file:///home/wmoe/Programming/Work/testtake/mobile/lib/features/mock_test/mock_test_screen.dart):**
   * **Full JLPT N5 Mock (91 Qs):** Match official 3-section flow and timers (Section 1 Vocabulary 20m, Section 2 Grammar & Reading 40m, Section 3 Listening 30m).
   * **Section Mocks:** Allow launching standalone timed mocks for `Vocabulary (35 Qs · 20m)`, `Grammar & Reading (32 Qs · 40m)`, and `Listening (24 Qs · 30m)`.
2. **Audio Playback:** Upload generated `.mp3` files to Supabase Storage (`audio_url`) and enforce single-play / JLPT-authentic listening controls in mock mode.
3. **Section-Level Pacing Feedback:**
   * Compute per-section average seconds per question (`vocab_avg`, `grammar_avg`, `reading_avg`, `listening_avg`).
   * Surface concrete warnings on the result screen when any section exceeds its target pace (for example, `"You spend too long on Reading (75s/Q vs 45s target)"`).

### Phase 6: Cause-Diagnosed Spaced Repetition Mistake Bank
**Goal:** Resurface mistakes just before forgetting and diagnose root causes across hundreds of attempts.

1. **SRS Tuning:** Keep 1 / 3 / 7 / 14-day intervals in `AppDatabase.computeNextReview` and prioritize overdue items in targeted mistake drills.
2. **Cause Analytics:** Aggregate `error_cause` counts across all attempts and display a **"Why You Miss Questions"** breakdown on the Profile / Readiness view (for example, `"42% Wrong Particle · 28% Misread Kanji · 18% Ran Out of Time"`).
3. **Targeted Cause Drills:** Allow tapping any error cause chip in the Mistake Bank or Study Plan to launch a focused 10-question drill targeting that exact failure cause.

### Phase 7: Just-in-Time Mini-Lessons & Concept Dependency Remediation
**Goal:** Teach missing foundations inline when a learner stalls without turning the app into a passive textbook.

1. **Concept & Dependency Graph (`concept_id` + `prerequisite_concepts`):**
   * Tag every `questionbank.questions` item with a `concept_id` (for example, `particle_ni_de`, `te_form_request`, `time_expressions`) and encode prerequisite edges from the book curriculum (for example, `te_form_request -> verb_groups -> basic_particles`).
   * Store mini-lessons in `public.mini_lessons` (`concept_id`, `title_en`, `body_md_en`, `examples_json`, plus `title_my` / `body_md_my` for Burmese rollout; author in English first, keeping Burmese fields schema-ready).
2. **Just-in-Time Trigger During Practice:**
   * When a learner misses 2 questions on the same `concept_id` (or misses a question tagged with a knowledge-gap `error_cause`), pause and present a 30-second **Mini-Lesson Sheet** showing the grammar point or word group in sentence context.
   * Immediately follow the mini-lesson with **2 to 3 `easy` warm-up questions** on that concept before returning the learner to exam-level (`medium` / `hard`) items.
3. **Prerequisite Backtracking:**
   * If a learner repeatedly fails questions whose `concept_id` depends on a prerequisite (for example, failing complex grammar due to `basic_particles`), the adaptive study plan automatically inserts a foundational prerequisite sprint before unlocking harder sets.

### Phase 8: Exam-Driven Vocabulary, Flashcards, and Kanji Draw System
**Goal:** Turn [vocabulary.md](file:///home/wmoe/Programming/Work/testtake/vocabulary.md) (1,350+ N5 words) into an exam-weighted, in-context vocabulary and kanji engine linked to mocks and mistakes.

1. **Vocabulary Table (`questionbank.vocab_entries`):**
   * Seed from [vocabulary.md](file:///home/wmoe/Programming/Work/testtake/vocabulary.md) with `word_ja`, `reading_kana`, `meaning_en`, `meaning_my`, `exam_weight` (frequency across JLPT N5 tests so high-yield words appear first), `example_sentence_ja`, `example_sentence_en` / `example_sentence_my`, `confusable_group_id` (pairing look-alikes and near-synonyms such as `先生 / 教師` or `会社員 / 社員`), `audio_url` (supporting 1.0x and 0.75x slow playback via `just_audio`), and `memory_tip_en` / `memory_tip_my` (noting Japanese vs. Burmese differences and non-equivalent usages).
2. **Spaced Repetition & Mock Mistake Link:**
   * Track per-word intervals in `local_vocab_reviews` (hard/missed words return sooner).
   * Link `questionbank.questions` to `vocab_ids` so any vocabulary word missed in a mock test or practice drill is automatically queued in the learner's vocabulary SRS review.
3. **In-Context & JLPT-Format Drills:**
   * Present words in short sentences rather than isolated word lists, rotating through the three JLPT vocabulary formats: kanji reading, context-fit blank, and near-synonym paraphrase, plus dedicated **Confusable Pairs** drills.
4. **Flashcards & Kanji Draw Modes:**
   * Surface **Vocab Flashcards** (reusing `StudyCardVocabItem` with normal/slow audio and memory tips) and **Kanji Draw** (reusing existing `ExerciseType.kanjiDraw` and [kanji_matcher.dart](file:///home/wmoe/Programming/Work/testtake/mobile/lib/features/lesson/kanji_matcher.dart)) as quick-access modes inside the Vocabulary / Questions experience.

---

## 3. Recommended Delivery Sequence

1. **Schema & Bank Enrichment:** Add `0008_adaptive_tutor_and_guides.sql` (`distractor_explanations`, `error_cause_map`, `concept_id`, `vocab_ids`, `error_cause` on attempts, `public.study_guides`, `public.mini_lessons`, `questionbank.vocab_entries`), then backfill existing `questionbank.gen` items and seed [vocabulary.md](file:///home/wmoe/Programming/Work/testtake/vocabulary.md).
2. **Cause Tracking + Post-Mock Pacing & Tips:** Record `error_cause` and `elapsed_seconds` on attempts; compute section pacing alerts and post-mock strategy tips.
3. **Study Guides Feature:** Ship `public.study_guides`, the Home Study Guide card, `StudyGuidesScreen`, and admin CRUD in `web/`.
4. **First-Time Diagnostic, Paywall, Admin-Only Question Bank, Dependency Map & Adaptive Plan:** Wire the 20-question onboarding diagnostic, post-diagnostic paywall + `public.user_entitlements`, admin-only Question Bank gating, prerequisite backtracking, and auto-updating Home plan cards.
5. **Just-in-Time Mini-Lessons & Per-Question AI Tutor Tab:** Ship inline mini-lessons + easy warm-up bridge and `POST /tutor/explain` on FastAPI.
6. **Vocabulary SRS, Flashcards, Kanji Draw & Audio:** Enable exam-weighted vocab drills, confusable pairs, mock-to-vocab mistake linking, flashcards, Kanji Draw mode, and normal/slow audio playback.
