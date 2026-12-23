# Status: Done vs. Next Steps

_Last reviewed December 8, 2026. Companion docs are `CODE_REVIEW.md`,
`UI_UX_REVIEW.md`, and `docs/CI_CD.md`._

## Immediate next step

The curriculum and app are in local commits `1a60b15` and `8d49a28`.
The CI and deployment configuration are committed with this handoff. Run the
first GitHub checks on a draft pull request. The private repository had no
repository secrets at review time. Landing on `main` requires approval because
the push publishes the backend image to GHCR under `latest`.

Local verification passed for backend Ruff and pytest (49 tests), web lint,
typecheck and Vitest (33 tests), Flutter analyze and tests (52 tests), and
curriculum validation (zero errors and warnings). A webpack production build
and all eight Playwright tests passed with both public Supabase variables
empty. The default Turbopack build hit a local socket permission error.
Docker is unavailable here, so the image and migration checks remain open.

The first GitHub run passed the web job, including the default Turbopack
build and Playwright. Backend lint and Flutter analysis failed after CI
selected newer tools than the local baseline. The follow-up pins Ruff to
`0.15.14` and Flutter to `3.44.0` so GitHub can retest that baseline.

Deliberately excluded from any commit so far (decide explicitly):
`.tmp_gen6/`, `.tmp_gen9/` (scratch generators), `dark.png`, `exampletheme.jpg`,
`finger_counter.py` (orphan — its model file doesn't exist),
`mobile/android/build/` (build output), `mcp-code-review/` (the `run mcp`
tool — commit-worthy, but its `.mcp.json` has a hardcoded local path).

---

## ✅ Done

### Reviews (deliverables in repo)
- `CODE_REVIEW.md` — full code review (backend, mobile, web, Supabase, scripts)
- `UI_UX_REVIEW.md` — full UI/UX review (mobile, web, design system, a11y)

### Admin dashboard upgrade (all HIGH findings from the UI/UX review)
- Shared accessible `Modal`/`ConfirmDialog` (Escape, backdrop, focus trap +
  return, scroll-lock, sticky footer) used by every admin dialog
- All mutations surface Supabase errors (no more silent "success" closes),
  toast feedback, per-action busy states (no double-submit duplicates)
- Named delete confirmations with scope (unit shows lesson count); guide
  delete confirms; mini-lesson delete added
- `QuestionEditor`: per-field validation (`lib/questionValidation.ts`),
  correct-answer radios tied to options, ≥2-option rule, audio guards
  (save blocked mid-upload, 10 MB cap, remove, input reset)
- CSV import rewritten on a pure parser (`lib/csv.ts`): per-row skip reasons
  with line numbers, enum whitelists, template download, preview, chunked
  insert, imports always land as Draft
- `StudyCardsModal`: schema validation (`lib/studyCards.ts`), accidental-wipe
  protection, overwrite confirm, download-current
- Dashboard honesty: true report counts, capped-sample labels ("latest 200
  attempts", "30+"), question pager (50/page) with totals; unit/lesson nav is
  real `<button>`s with `aria-current`; filter selects labelled
- Landing: app-preview mockups, footer, OG/Twitter metadata + share image

### Tests (all green at last full run)
| Suite | Result |
|---|---|
| Backend pytest + ruff | 39 passed (fixed 2 pre-existing failures + added gating/scoring/webhook/proxy tests) |
| Web Vitest (new) | 30 passed (csv/studyCards/questionValidation units; Modal/QuestionEditor/CsvImport components) |
| Web Playwright E2E (new) | 8/8 passed (desktop + mobile viewports) |
| Flutter analyze + test | 52 passed |
| Flutter integration smoke (new) | 2/2 passed (real Linux-built app) |

### Bugs found by the review and fixed along the way
- **Backend**: expired Pro kept mock access (expiry ignored in generate);
  repeat diagnostic was an ungated free mock; optional-auth endpoints 401'd
  on expired tokens; billing webhook minted lifetime Pro on missing expiry
  and 500'd on malformed JSON (now fail-closed); open Supabase proxy gated
  to an allowlist (auth endpoints + read-only REST, 403 on admin/RPC/storage/
  writes, traversal rejection, header stripping, 1 MB body cap)
- **Mobile**: auth listener ignored sign-out/expiry (stayed "authenticated"
  forever); signup without a session was treated as authenticated;
  `AuthState.copyWith` could never clear errors; sync made testable
  (injected token provider); direct `user_entitlements` upsert removed
  (backend owns diagnostic state)
- **Web**: CSV template shipped with invalid quoting

### CI/CD (`docs/CI_CD.md` has the operator manual)
- `.github/workflows/ci.yml` — backend (ruff+pytest), web
  (lint/typecheck/unit/build/Playwright), mobile (analyze+test);
  validated with actionlint
- `.github/workflows/cd.yml` — secret-guarded deploys that skip cleanly
  until credentials exist: web → Vercel, backend Docker image → GHCR +
  SSH/compose deploy with health check, Supabase `db push`,
  mobile APK/AAB on tags + GitHub Release, unsigned iOS artifact
- `backend/Dockerfile` + `deploy/docker-compose.backend.yml` created
- Android release signing wired (`key.properties` → release config,
  debug fallback with warning)

### Git hygiene
- Index went from 1,049 staged files (~557 MB) to ~450 (~9 MB): book PDFs,
  OCR dumps, font library, generated `work/`, egg-info/tsbuildinfo untracked
  (files remain on disk, now gitignored)
- `.gitignore` fixed (`.env.example` contradiction resolved, broad patterns);
  `.env.example` synced with keys the code actually reads

### Already in tree from parallel work (migrations 0011–0015)
Found during this session — **written and backend-wired, but not yet
verified against a database**:
- `0011` — client writes to `profiles`/`user_entitlements`/
  `question_reports`/`mock_tests` revoked; idempotent
  `record_mock_test_submission` RPC (service-role only); backend calls it
  (`mock_tests.py:210`) with `generated_mode`/`completed_response`
- `0012` — practice sets (38–40) separated from answer-key-private exam sets
- `0013` — `apply_billing_entitlement` RPC (billing can't touch diagnostic flag)
- `0014` — progress sync idempotency (`client_id` unique per user)
- `0015` — question reports support bank questions, exactly-one-question check

---

## Next steps (in suggested order)

1. **Watch the first GitHub Actions runs.** Confirm the default web build and
   Playwright on the draft pull request. The Docker image build runs on `main`
   after approval. Fix any failures that GitHub reports.
2. **Verify migrations 0011–0015 against a real database.**
   `supabase start && supabase db reset` locally (needs Docker), then run
   attacker-JWT checks: free user reading premium exam sets, client writes
   to entitlements/profiles/reports, duplicate sync submissions, resubmitted
   mock returning the stored response. Also confirm 0010 is applied on the
   hosted project (the `0008 → 0010` window was self-upgrade exploitable).
3. **Check historical credential exposure.** The current `.env.local` and
   the three seeding and audio scripts use private variable names for service
   credentials. No public service-role or secret variable names remain in
   those files. Rotate credentials if a prior web build exposed them.
4. **Content QA (product-critical).** Burmese translation
   accuracy, wrong "correct" answers, Zawgyi-encoding leftovers, duplicates
   in master CSVs, coverage vs `questionbank/jlpt_n5_blueprints_audit.md`.
   `scripts/validate_curriculum.py` passed. The Burmese Unicode scan of 48
   files flagged likely Zawgyi or inconclusive segments in source extracts,
   curriculum data, and progress logs. Review the segments before converting
   text. Use `logs/qa_report.md` and `curriculum/coverage_gaps.md` for context.
5. **JWT hardening** (`backend/app/auth.py`): pin `algorithms` allowlist
   (today `alg` is attacker-controlled), add `issuer`, require `exp`.
   Add tests for the ES256/JWKS branch (currently HS256-only coverage).
6. **Backend hardening leftovers**: SupabaseRestClient has zero direct
   tests; PostgREST filter-value escaping (`supabase_client.py` f-strings);
   sampling is deterministic (no shuffle) and drops non-standard skills;
   pass-probability/readiness calibration (1 attempt = 100%); unbounded
   request bodies; add logging (currently none anywhere); disable
   `/docs` in prod; validate CORS origins (no `*` with credentials);
   rate limiting on unauthenticated endpoints (reports, proxy auth).
7. **Mobile leftovers**: sync pull-merge + triggers on login/mock submit
   (push-only, full-history today); spinner-forever error states and the
   missing download/offline UI; sentence-reorder by index in the lesson
   engine (web preview fixed, mobile not); listening player states;
   kanji hint/feedback; deadline-based timers; bundle Geist instead of
   runtime fetch; `Semantics` pass (6 sites in the whole app), contrast
   fixes, reduced-motion, platform-adaptive behaviour instead of forced
   iOS on Android; delete dead code (`downloadAndCacheUnit`, unused
   getters/flags listed in `UI_UX_REVIEW.md`).
8. **Web medium leftovers**: true server-side pagination (pager today is
   honest but capped at first 1000 fetched), IA breadcrumb/context bar,
   remaining empty/loading states, Tutor CMS i18n (still English),
   security headers in `next.config.ts`, dark mode, landing as a server
   component (currently ships supabase-js for one form submit).
9. **Scripts/pipeline hardening**: `--dry-run` + env guards on the three
   prod writers; pipeline-order footgun (`merge_master_tables` silently
   undoes `clean_master_data`); `work/chunk_index.json` two-schema
   collision; validators that traceback instead of reporting; `run mcp`
   publicly tunnels the code-review MCP with `--disable-host-check`;
   pinned `requirements.txt` per script group; delete `wipe_old_app.sql`
   or guard it; seed as draft, not published.
10. **Release/legal**: generate the Android upload keystore for real and
    back it up; Supabase hosted-project audit (auth signup/confirmation,
    JWT expiry, rate limits, backups/PITR — none codified in
    `config.toml`); dependency CVE audit (`pip-audit`, `pnpm audit`,
    `flutter pub outdated`); privacy policy + account deletion
    (store-mandatory); font/book licensing review (`allfonts/` has no
    license files; book-derived content needs a rights decision before
    any public release).
11. **Add the secrets** from the `docs/CI_CD.md` checklist (Vercel, SSH
    deploy host, Supabase tokens, keystore) so CD jobs stop skipping —
    and do the one-time server prep (Docker host + `/opt/nebula-backend/.env`).

## Explicitly not done / accepted risks

- Lesson-content answer keys still ship to clients — required for offline
  grading; the private surface is now the premium exam sets (0012). Free
  lesson answers remain scrapable by any authenticated user; accepted
  unless server-side lesson grading is built.
- Docker image build unverified locally (no daemon); first GitHub run is
  the real test.
- `mobile/linux/` platform scaffold was generated to run integration
  tests on desktop; it's gitignored and can be deleted freely.
