# JLPT N5 Burmese Exam-Prep App — Plan & Build Summary

## Product Plan & Architecture

### Goal
Build v1 of an offline-first JLPT N5 exam-prep product for Burmese speakers, combining Duolingo-style short lessons, streaks, and XP with exam-focused readiness scores, a spaced-repetition mistake bank, and timed mock tests.

### Monorepo Structure
- `/mobile`: Flutter app (Android first, iOS compatible) using Riverpod, `go_router`, Drift (SQLite), `just_audio`, and `Noto Sans Myanmar`.
- `/backend`: Python 3.12 + FastAPI service verifying Supabase JWTs and serving unit packs, progress sync, readiness calculation, and mock test generation/scoring.
- `/web`: Next.js (App Router + Tailwind CSS) public landing page with waitlist and protected Admin console.
- `/supabase`: Postgres migrations, Row Level Security policies, `audio` Storage bucket, and placeholder JLPT N5 seed data.

### Offline-First & Security Rules
- Unit content packs (lessons, questions, and listening audio) download once to Drift SQLite and local app storage so lessons, mistake bank reviews, readiness, and mock tests work fully offline.
- Progress is saved locally first and synced to Supabase via `POST /progress/sync` (last-write-wins) when online and signed in.
- Row Level Security is enabled on every Supabase table. All UI strings live in `my`/`en` localization files. All keys come from environment variables.

### V1 Scope Boundaries
- Included: N5 level only, email + Google Auth + Guest mode, 4 exercise types, XP/streak/daily goal, 1/3/7 day spaced-repetition mistake bank, per-skill readiness score, timed mock test, exam countdown, admin CRUD + CSV import + lesson preview, and public waitlist landing page.
- Out of scope for v1: payments/subscriptions, leaderboards, friends, push notifications, other JLPT levels, and AI features.

---

## Step-by-Step Build Summary

### Step 1: Monorepo Setup, Supabase Schema, RLS, and Seed Data
- Created `/mobile`, `/backend`, `/web`, and `/supabase` directories and preserved prior files in `_archive/`.
- Added `supabase/wipe_old_app.sql` to clean the previous movie-app schema and test accounts.
- Created `supabase/migrations/0001_initial_schema.sql` with `profiles`, `units`, `lessons`, `questions`, `lesson_results`, `question_attempts`, `daily_activity`, `mock_tests`, `mock_test_results`, `waitlist_entries`, `audio` storage bucket, role-escalation protection, and RLS policies.
- Created `supabase/seed.sql` with 2 placeholder units, 6 lessons, and 60 questions covering all 4 exercise types and 4 skills.

### Step 2: FastAPI Skeleton, JWT Verification, and Content Endpoints
- Set up Python 3.12 + FastAPI in `/backend` (`pyproject.toml`, `app/config.py`, `app/main.py`).
- Implemented Supabase JWT verification (`app/auth.py`) supporting both JWKS (`RS256`/`ES256`) and `HS256` secrets, plus env aliases for `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY`.
- Built `GET /content/units` and `GET /content/units/{unit_id}/pack` (`app/routers/content.py`) with resolved public audio URLs and `pytest` coverage (`tests/test_auth.py`, `tests/test_content.py`).

### Step 3: Next.js Admin Site (Auth, Content CRUD, Question Editor)
- Scaffolded Next.js App Router + Tailwind CSS + `Noto Sans Myanmar` in `/web` with `my`/`en` localization (`web/lib/i18n/`).
- Built `/admin/login` with Supabase Auth and `profiles.role === 'admin'` verification.
- Built `/admin` with dashboard stats (total users, lessons completed, most-missed questions), Unit/Lesson/Question CRUD, `draft -> reviewed -> published` workflow, `QuestionEditor` with Supabase Storage audio upload, `CsvImportModal`, and interactive `LessonPreviewModal`.

### Step 4: Flutter Setup, Theme, Localization, Burmese Font, and Auth
- Created the Flutter app in `/mobile` with `flutter_riverpod`, `go_router`, `supabase_flutter`, `google_fonts`, `shared_preferences`, and `flutter_localizations`.
- Configured rounded Duolingo-style theme (`app_theme.dart`), `Noto Sans Myanmar` typography, and `my`/`en` localization (`app_localizations.dart`).
- Implemented email sign-in/sign-up, Google OAuth, and local Guest mode (`auth_controller.dart`, `auth_screen.dart`).

### Step 5: Content Download Manager, Drift Cache, and Lesson Engine
- Added `drift`, `drift_flutter`, `just_audio`, `http`, `path_provider`, and `path`.
- Built Drift `CachedUnits`, `CachedLessons`, and `CachedQuestions` tables (`app_database.dart`) and `ContentRepository` (`content_repository.dart`) to cache unit packs and audio files locally.
- Built `DownloadManagerScreen` (`/downloads`) and `LessonScreen` (`/lesson/:lessonId`) supporting `multiple_choice`, `fill_in_blank`, `sentence_reorder`, and `listening` with instant Burmese feedback.
- Added root `./run` script and `Makefile` (`./run mobile`, `./run backend`, `./run web`).

### Step 6: Home Path, XP, Streak, and Daily Goal
- Upgraded Drift to `schemaVersion = 2` with `LocalLessonResults` and `LocalDailyActivity`.
- Implemented `computeStreak`, sequential lesson unlock states (`locked`, `unlocked`, `completed`), and `homeProgressProvider` (`progress_repository.dart`).
- Built `HomePathScreen` with the Streak/XP/Daily Goal header and vertical unit-and-lesson path.

### Step 7: Mistake Bank and Spaced Repetition
- Upgraded Drift to `schemaVersion = 3` with `LocalQuestionAttempts`.
- Implemented `AppDatabase.computeNextReview` for 1, 3, and 7 day spaced repetition and graduation after 3 correct reviews.
- Wired `LessonScreen` to record attempts and built `MistakeBankScreen` (`/mistakes`) to review due mistakes.

### Step 8: Readiness Score and Progress Screen
- Added `GET /readiness` (`backend/app/readiness.py`, `backend/app/routers/readiness.py`) computing per-skill and overall accuracy from recent attempts.
- Added `computeLocalReadiness` (`readiness_repository.dart`) and `ProgressScreen` (`/progress`) in `/mobile`.

### Step 9: Mock Test (Backend + Flutter UI)
- Added `POST /mock-tests/generate` and `POST /mock-tests/{id}/submit` (`backend/app/mock_test_service.py`, `backend/app/routers/mock_tests.py`).
- Built `MockTestRepository` and `MockTestScreen` (`/mock-test`) with a live countdown timer, JLPT-like no-peek flow, offline local fallback, and skill score breakdown.

### Step 10: Onboarding, Exam Countdown, and Progress Sync
- Added `POST /progress/sync` (`backend/app/routers/progress_sync.py`) with last-write-wins upserts for `profiles` and `daily_activity`.
- Built `OnboardingScreen` (`/onboarding`) for N5 level, exam date, and 5/10/15 minute daily goals.
- Added the Exam Countdown banner and `SyncService` (`sync_service.dart`) on `HomePathScreen`.

### Step 11: Public Landing Page with Waitlist
- Built the mobile-first landing page (`web/app/page.tsx`) with Hero, features, 3-step guide, screenshot placeholders, `my`/`en` toggle, and waitlist email signup into Supabase `waitlist_entries`.

### Step 12: Low-End Android Verification & Summary
- Verified small-screen (320x568) layout rendering without overflows in Flutter widget tests, built the Android debug APK (`flutter build apk --debug`), and verified all backend (`pytest`) and web (`pnpm build && pnpm lint`) suites.

---

## Quick Start Commands

```bash
# Backend (FastAPI on port 8000)
./run backend

# Web (Next.js landing + /admin on port 3000)
./run web

# Mobile (Flutter with .env.local keys injected automatically)
./run mobile
```
