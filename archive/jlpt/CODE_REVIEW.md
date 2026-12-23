# Comprehensive Code Review — JLPT N5 Prep (Nebula)

**Scope reviewed:** `backend/` (FastAPI), `mobile/lib` + tests (Flutter), `web/` (Next.js 16), `supabase/` (10 migrations), `scripts/` + `content/*.py` pipeline, root/repo hygiene. ~1,050 staged files, 6.5 GB working tree.

**Verification run:**

| Check | Result |
|---|---|
| Backend pytest | **19 passed, 2 failed** — fakes predate entitlement gate (`AttributeError: get_user_entitlement`, `backend/app/routers/mock_tests.py:69`) |
| `ruff check` (backend) | Clean (default rules only; no ruff config/deps pinned) |
| `flutter analyze` | Clean — but only default lints enabled |
| `flutter test` | **41 passed, 1 failed** (`readiness_test.dart:205` expects `100%`, screen now renders `PracticeHubScreen`) |
| `tsc --noEmit` (web) | Clean (strict) |
| `npm run lint` (web) | **1 error** — `react-hooks/set-state-in-effect` at `TutorContentCmsSection.tsx:94` |

**Verdict:** The structure (FastAPI routers / Riverpod features / Supabase RLS) is reasonable and several things fail closed correctly. But the **paywall and answer-key protection fail open at almost every layer** — backend, mobile, web, and RLS each have independent bypasses, so fixing any one layer is not enough. Separately, the git index is currently a liability: HEAD contains only `README.md`, while **1,049 files (~557 MB) are staged but uncommitted**, including copyrighted textbook PDFs.

---

## 🔴 CRITICAL

### Cross-cutting: authorization is client-side everywhere

1. **Unauthenticated open proxy to Supabase** — `backend/app/routers/supabase_proxy.py:47-68`. No auth dependency; all methods (incl. DELETE/PUT/PATCH), any path, any query, headers forwarded verbatim. Anyone can reach `/auth/v1/*` (incl. `admin/*`), `/rest/v1/rpc/*`, storage through your backend, bypassing all backend gating. Your only remaining barrier is RLS — which has its own holes (below). **Fix:** allowlist paths+methods, block `admin/`, `rpc/`, storage writes, strip `Cookie`.
2. **Answer keys ship to clients** — Supabase RLS exposes `correct_answer`/`correct_order`/`listening_script` on published questions to **any authenticated user** (`supabase/migrations/0006:58-67`, `0001:273-286` — even anon), and mobile `question_bank_repository.dart:107-116` selects them directly. The whole answer key is scrapable before answering. **Fix:** split answer keys behind a server-side grading RPC; RLS pays no attention to `is_free_diagnostic` or entitlements (`0006:12` column is decorative).
3. **Entitlements fail open at every layer:**
   - Backend generate ignores expiry: `ent.get("plan_tier") == "pro"` (`mock_tests.py:70`) vs. the correct `is_pro_entitlement()` used at `:207` — expired Pro keeps perpetual access. `mode="diagnostic"` has **no gate at all** (`:73-94`), and submit trusts client-supplied `body.is_diagnostic` (`:186`).
   - Webhook grants lifetime Pro on missing/malformed `expiration_at_ms` (`study_hub.py:37-43,192-207`); `pro` + null expiry = pro forever; no product validation; single static secret, no replay protection.
   - Mobile: `_restore` trusts `SharedPreferences` on any API failure (`entitlement_repository.dart:167-206`), `completePurchase` fires **before** verification succeeds (`:112-127`), free-mock gate is dead code, and any non-200 from remote generation silently falls through to the unlimited local bank (`mock_test_service.dart:287-336`).
   - RLS: migration `0008:36-42` let any user self-upgrade to `pro`; `0010`'s trigger fixes UPDATE only — client can still INSERT with `diagnostic_completed=true` and arbitrary expiry, and the trigger silently resets instead of raising (and lacks `SET search_path`).
4. **Service-role key is the default for everything, with browser-exposable aliases** — `backend/app/supabase_client.py:14-19` uses service-role (RLS-bypassing) for all reads/writes; `backend/app/config.py:29-30` accepts `NEXT_PUBLIC_SERVICE_ROLE_KEY`/`NEXT_PUBLIC_SECRET_KEY`. Those names are inlined into Next.js browser bundles — and `.env.local` (untracked, not leaked, but a design hazard) already uses them, consumed as service-role by three scripts. Any missed `user_id` filter anywhere = cross-user leak with no safety net. **Fix:** delete `NEXT_PUBLIC_` service-role aliases everywhere; anon key for public reads, propagate caller JWT.
5. **Profile-insert privilege escalation (latent)** — `0001:221-223`: insert policy `auth.uid() = id` with no role restriction; `prevent_role_escalation` fires only on UPDATE. Any authenticated user *without* a profiles row can insert `{role:'admin'}` and pass both RLS `is_admin()` and the web gate. **Fix:** trigger-only profile creation, or `role='user'` forced on INSERT.
6. **`supabase/wipe_old_app.sql:13` — `delete from auth.users;`** unguarded: no transaction, env/project check, or confirmation. Run against the wrong linked project it wipes all users + cascaded data. **Fix:** delete the script or add a project-ref guard that raises.
7. **Copyrighted PDFs staged for commit** — `n5books/learn/` + `practice/`: Genki (×2 copies), Minna no Nihongo, Try N5, Sou Matome, JFZ1 = **373 MB of 518 MB staged `n5books/`**, plus 138 MB of derived OCR page images. HEAD is clean (README only), so removal is still cheap. **Fix:** `git rm --cached`, gitignore `*.pdf`, store originals outside the repo.

### Mobile correctness (user-facing breakage)

8. **Release builds silently misroute to an emulator** — `app_config.dart:15-18` defaults `API_BASE_URL` to `http://10.0.2.2:8000`; effective Supabase URL becomes `$apiBaseUrl/supabase`, `hasSupabase` ≈ "key present". A misconfigured release sends tokens cleartext to a dev address. **Fix:** fail closed in release (require HTTPS, gate emulator default behind `kDebugMode`).
9. **Remote mock fallback scores everyone 0** — answers are blanked (`mock_test_service.dart:304-305`), fallback cache is a never-populated `const {}` (`:344`), so local scoring always yields 0/180 and records *no* attempts (`:486-490`). Any transient network failure fabricates a failing result. Related: "retry missed" for remote mocks is unpassable, and remote misses never enter the mistake bank/SRS. **Fix:** hydrate from local DB (the dead `getAllCachedQuestions` at `app_database.dart:500-503` is the intended source) or show a "could not score — retry" state.

---

## 🟠 HIGH (grouped by theme)

### Backend

- JWT: attacker-controlled `alg` (`auth.py:29-30,60`), no `issuer`, no required `exp` — a leaked no-expiry token never dies. Pin algorithms + issuer + `require: exp/aud/sub`.
- Entitlement read-modify-write races (`supabase_client.py:212-252`): concurrent webhook/verify can downgrade payers or resurrect revoked Pro. Use column-scoped upserts + event-timestamp checks.
- Progress sync not idempotent (`supabase_client.py:488-518`): client item ids dropped, plain INSERTs, 4 non-atomic sequential writes — retries duplicate unboundedly. Needs unique constraint + upsert on client id.
- Mock submit (`mock_tests.py:162-184`, `mock_test_service.py:138`): scores against whatever `in.()` returns (shrunken/reordered denominator), not idempotent, and review reveals correct answers while resubmission is allowed — free score farming.
- PostgREST filter injection (`supabase_client.py:269-332`): user values f-stringed into `eq./in./or=`; only commas stripped from `q`.
- Config fails open (`config.py`, `main.py:17-33`): boots healthy with empty env, `/docs` exposed in prod, CORS `allow_credentials` + `*` + any-localhost regex (`main.py:22-29`). No rate limiting anywhere (unauthenticated report spam, proxy abuse).
- Deterministic sampling, no shuffle (`mock_test_service.py:53-67`) — same test every time; non-standard `skill` values silently dropped → spurious 404.
- No input bounds (`schemas.py:88-271`): unbounded `answers` dicts, sync lists (100k-row POST), negative `xp`/`duration_seconds`.

### Mobile

- Auth lifecycle: listener ignores sign-out/expiry (`auth_controller.dart:23-31`), signup without session marked authenticated (`:62-70`), sign-out clears neither entitlements nor the shared-per-user Drift DB — user B inherits user A's progress on one device.
- "Offline-first" isn't: question bank requires live session, unbounded uncached select (`question_bank_repository.dart:102-122`); lesson/mock/practice loads have no error state — failures strand users on a permanent spinner (`lesson_screen.dart:172-197`, `mock_test_screen.dart:63-84`).
- Sync is push-only, full-history, single-batch, triggered only on lesson completion/onboarding (`sync_service.dart:20-91`) — second device never converges, stale snapshots overwrite newer totals, mock/review attempts never sync.
- Content auto-sync blocks Home load, one bad pack poisons the rest, and re-saving strips previously downloaded audio paths (`content_repository.dart:102-117`, `app_database.dart:190-191`); the manual download APIs are dead code.
- `IndexedStack` builds all 5 tabs eagerly — opening Home generates a mock exam and fetches the question bank (`main_tab_shell.dart:29-45`).
- Fire-and-forget DB writes with "saved" flags set before success, post-await `ref` use without `mounted` (`lesson_screen.dart:115-169`). 30 bare `catch (_)` blocks; zero logging anywhere.
- Kanji matcher: trace-the-hint passes (no stroke check), target/user scale mismatch, stale "match" can be checked after drawing a bad stroke (`kanji_matcher.dart`, `exercise_widgets.dart:380-470`). Sentence-reorder breaks on repeated words (value-based selection, `lesson_controller.dart:49-55`).

### Web + Supabase

- Admin gate is client-only (`admin/page.tsx:1,205-224`): no middleware/server gate, `getSession()` instead of `getUser()`. Mitigated only by RLS — which has the profile-escalation hole above.
- Admin mutations swallow Supabase errors and close as "success" (`admin/page.tsx:304-378`, `TutorContentCmsSection.tsx:130-175`, delete-guide with no confirm) — silent data loss. Loaders likewise zero out the dashboard on error.
- CSV import (`CsvImportModal.tsx`): unchecked enum casts, no `correct_answer ∈ options` check, silent row drops, honors CSV-supplied `status='published'` (bypasses review workflow), no size limits, formula-injection values stored verbatim. `StudyCardsModal` persists any JSON shape verbatim → poisons mobile clients.
- `question_reports` INSERT `with check (true)` + anon grant (`0005:29-45`): forged `user_id`, pre-`resolved` status hides reports from admins. Same pattern: waitlist spam (`0001:356`), blanket `select,insert,update,delete` grants to `authenticated` on all tables (`0003:6`).
- `seed.sql` publishes 60 `[PLACEHOLDER]` questions — running against prod publishes junk. Users can fabricate their own progress rows (`0001:301-353`); `mock_test_results` can reference *another user's* test (`:350-353`).

### Scripts / pipeline / hygiene

- Prod writers with no guardrails: `seed_questionbank.py`, `backfill_and_seed_tutor_data.py`, `content/generate_audio.py` POST to whatever `SUPABASE_URL` is set, publish immediately (`is_published=True` hard-coded), pay ElevenLabs per run — no `--dry-run`, no env check. Partial failure publishes empty exam sets.
- `run mcp` tunnels the code-review MCP publicly via trycloudflare with `--disable-host-check`, no auth (`run:69-90`) — and that MCP server has FS/exec tools. Port-busy false positives; `$MCP_PORT` interpolated into `python -c`.
- Pipeline data loss: `clean_master_data.py` truncates masters in place; re-running `merge_master_tables.py` silently discards cleaning; `work/chunk_index.json` written with two incompatible schemas by two scripts (`build_chunk_index.py:54` vs `chunk_index.py:165`) — running one breaks `parse_lessons.py`.
- `.env.example` is gitignore-self-contradicted (`.gitignore:44-46` overrides `!.env.example`) and diverged from `.env.local` (`ELEVENLABS_API_KEY` undocumented). Gitignore gaps: `**/__pycache__`, `node_modules` (only `web/`), `*.egg-info`, `*.tsbuildinfo` — all currently staged. Duplicated trees (`learn1/` vs `work/learn1/`, `extracts/` vs `work/parsed/`), 86 fonts/29.9 MB while apps use one (triplicated byte-identical), `run` shell-sources `.env.local` (evaluates values, exports all secrets to every child).

## 🟡 MEDIUM (highlights)

- **Statistics are wrong by construction, in 3 places:** backend readiness (1 attempt = 100%, `readiness.py:15-35`), mobile readiness/pass-line (80/180 defined-but-unused vs 60% gate vs linear scaling), backend pass-probability maps the real N5 pass mark (~44%) to "28%" (`mock_test_service.py:141-155`). Dashboard "most missed" ranks an arbitrary unordered 200-row sample (`admin/page.tsx:76-80`).
- No pagination anywhere: backend lists unpaginated w/ silent 300-row caps (questions 301+ unsamplable), web fetches everything (PostgREST truncates at 1000 silently), mobile loads whole Drift tables, no indexes on `lessonId`/`questionId`.
- Accessibility: all web modals lack dialog semantics/focus-trap/Escape; `div onClick` selectors; placeholder-only labels. No security headers in `next.config.ts`. Google Fonts fetched at runtime contradicts offline-first.
- Timers are tick-counted, not deadline-based (backgrounding exploits/pauses exams); lesson timeout still awards +20 XP.
- Vocabulary search: request per keystroke, cache-forever family providers, offline fallback ignores the query and returns first 120 rows.
- Validators traceback instead of reporting (`validate_batch.py`, `validate_curriculum.py`); OCR failures recorded but never acted on, no subprocess timeouts (`ocr_pdf.py:87-102`).

## 🟢 What's done well

- RLS enabled on **every** table; content writes admin-only; `SECURITY DEFINER` functions pin `search_path`; FK cascades/`SET NULL` choices are thoughtful (`0001`, `0005`).
- Backend fails *closed* on missing secrets (auth 500, RevenueCat/webhook 503), webhook secret via `hmac.compare_digest`, ownership enforced via JWT `user_id`, mock generation never sends `correct_answer`, timeouts on all outbound HTTP.
- No service-role key in web client code; no `dangerouslySetInnerHTML`; web `tsc` strict-clean; Drift has a real `onUpgrade` (no destructive fallback); audio/timers disposed correctly; seed scripts are genuinely upsert-idempotent (UUID5 + `ON CONFLICT`).

---

## Prioritized fix roadmap

### P0 — before committing anything

1. `git rm --cached` the PDFs/`n5books/_work` (and `allfonts`, generated junk); fix `.gitignore`; unstage or clean the 1,049-file index deliberately. If those PDFs were ever pushed, history-purge + rotate any exposed keys.
2. Rename `NEXT_PUBLIC_*SERVICE_ROLE*`/`SECRET` keys; rotate if ever bundled. Delete/guard `wipe_old_app.sql`.
3. Gate or remove `supabase_proxy.py`; add INSERT-side profile-role + entitlement triggers; verify `0010` is actually applied on the hosted DB with an attacker-JWT test.

### P1 — before release

4. Server-side grading: strip `correct_answer` from all client-readable paths (backend + RLS + mobile bank select); record attempts from server reviews; fix the 0-score remote fallback.
5. One entitlement source of truth: fix `mock_tests.py:70`, gate `diagnostic`, validate webhook product/expiry (fail closed), stop completing IAP purchases pre-verification, enforce free limits before local fallback.
6. Fail-closed config: release-mode HTTPS validation in mobile, startup validation + `/ready` in backend, server-side admin gate + error-surfacing in web admin, CSV import validation + force `draft`.
7. Fix the 3 red tests (backend entitlement fakes, flutter readiness expectation, web lint) and add the missing coverage: sync idempotency, remote mock submit, entitlement restore, HS256-vs-JWKS auth, `SupabaseRestClient` URL construction.

### P2 — hardening

8. Sync redesign (dirty flags, chunking, pull-merge, single-flight); content-sync off the Home critical path; lazy tab construction.
9. Rate limiting, pagination everywhere, indexes for admin aggregates, bucket MIME/size limits, security headers, focus-trapped dialogs.
10. Recalibrate readiness/pass-probability with minimum-sample weighting; unify the pass model; shuffle mock sampling; bound all request schemas.
