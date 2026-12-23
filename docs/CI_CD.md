# CI/CD

Two workflows live in `.github/workflows/`:

| Workflow | File | Triggers | Purpose |
|---|---|---|---|
| CI | `ci.yml` | push to `main`, PRs, manual | Backend lint+tests, web lint/typecheck/unit/E2E/build, Flutter analyze+tests |
| CD | `cd.yml` | push to `main`, tags `v*.*.*`, PRs, manual | Deploys (below). Every **live-deploy** job is secret-guarded and skips cleanly until its credentials exist — a `configure` job resolves which secrets are present and downstream jobs gate on its outputs. |

## Run CI locally (same commands)

```bash
# backend
cd backend && pip install -e ".[dev]" && ruff check app tests && pytest -q

# web
cd web && pnpm install --frozen-lockfile && pnpm lint && pnpm typecheck && pnpm test && pnpm build
cd web && pnpm exec playwright test          # E2E (builds + serves on :3100)

# mobile
cd mobile && flutter pub get && flutter analyze && flutter test
cd mobile && flutter test integration_test/ -d linux   # smoke (desktop)
```

## Deploy pipelines

### Web → Vercel (`web-vercel` job)
`main` → production deploy, PRs → preview deploy. Uses the Vercel CLI
(`vercel pull/build/deploy --prebuilt`).

Setup once:
1. Import the repo in Vercel, root directory `web/`.
2. Set production env vars in Vercel: `NEXT_PUBLIC_SUPABASE_URL`,
   `NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY`.
3. Add secrets (Settings → Secrets and variables → Actions):
   `VERCEL_TOKEN`, `VERCEL_ORG_ID`, `VERCEL_PROJECT_ID`
   (IDs are in `.vercel/project.json` after `vercel link`; token from
   Vercel account settings).

### Backend → GHCR image + SSH server (`backend-image`, `backend-deploy`)
Every `main` push builds `backend/Dockerfile` and pushes
`ghcr.io/wmoe22/nebula-backend:latest` plus `sha-<commit>` (tags `v*` also
push the version tag). On `main`, if deploy secrets exist, the workflow
copies `deploy/docker-compose.backend.yml` to the server and runs
`docker compose pull && up -d`, then health-checks `GET /health`.

Server setup once:
1. Install Docker + Compose plugin on the host.
2. Create the deploy directory (default `/opt/nebula-backend`, override with
   repo variable `DEPLOY_PATH`) containing a `.env` with production values:
   `SUPABASE_URL`, `SUPABASE_SERVICE_ROLE_KEY`, `SUPABASE_JWT_SECRET`,
   `SUPABASE_ANON_KEY`, `BACKEND_CORS_ORIGINS=https://<your-web-domain>`,
   `BILLING_WEBHOOK_SECRET`, `REVENUECAT_SECRET_KEY`.
3. The compose file binds `127.0.0.1:8000` only — put Caddy/nginx in front
   for TLS, or change the port mapping if the host is single-purpose.
4. If the GHCR package is private, run `docker login ghcr.io` on the server
   once with a read-only token.
5. Add secrets: `DEPLOY_HOST`, `DEPLOY_USER`, `DEPLOY_SSH_KEY` (private key),
   `DEPLOY_PORT` (optional, default 22).

### Supabase migrations (`supabase-migrate` job)
On `main`, links the project and runs `supabase db push`.
Secrets: `SUPABASE_ACCESS_TOKEN` (supabase.com/dashboard/account/tokens),
`SUPABASE_DB_PASSWORD`, `SUPABASE_PROJECT_REF` (project ref from URL).

> Migration `0010` (entitlement hardening) must be applied before any
> client connects to a DB that has `0008` — see the [archived code review](../archive/jlpt/CODE_REVIEW.md) S-H2.
> `supabase db push` applies pending migrations in order.

### Mobile releases (`mobile-release`, `ios-build` jobs — tags only)
Push a version tag to cut a release:

```bash
git tag v1.0.0 && git push origin v1.0.0
```

- Android: builds APK + AAB and attaches both to a GitHub Release.
- iOS: unsigned build uploaded as a workflow artifact (signing/TestFlight
  needs Apple certificates — not wired).

Release signing: without secrets the AAB/APK are **debug-signed**
(installable for testing, not publishable to Play). To sign properly:
```bash
keytool -genkey -v -keystore upload-keystore.jks -keyalg RSA -keysize 2048 \
  -validity 10000 -alias upload
base64 -w0 upload-keystore.jks   # → secret ANDROID_KEYSTORE_BASE64
```
Secrets: `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`,
`ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`. CI writes
`android/key.properties` from them; `build.gradle.kts` uses the release
signing config only when that file exists. **Back up the keystore** —
losing it means you can never update the Play listing.

Release builds also accept repo variables/secrets for `--dart-define`:
`SUPABASE_PUBLISHABLE_KEY` (secret), `SUPABASE_PROXY_URL` and
`API_BASE_URL` (variables). Leave unset for a config-less smoke build.

## Secret checklist

| Secret | Used by | Required for |
|---|---|---|
| `VERCEL_TOKEN`, `VERCEL_ORG_ID`, `VERCEL_PROJECT_ID` | web deploy | web goes live |
| `DEPLOY_HOST`, `DEPLOY_USER`, `DEPLOY_SSH_KEY` (+opt. `DEPLOY_PORT`) | backend deploy | backend goes live |
| `SUPABASE_ACCESS_TOKEN`, `SUPABASE_DB_PASSWORD`, `SUPABASE_PROJECT_REF` | migrations | schema deploys |
| `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD` | mobile release | Play-publishable builds |
| `SUPABASE_PUBLISHABLE_KEY` (secret), `SUPABASE_PROXY_URL`, `API_BASE_URL` (vars) | mobile release | builds pointed at prod |

Nothing above is required for CI or for the GHCR image build.

## Rollback

- **Web**: Vercel dashboard → Deployments → Promote previous deployment.
- **Backend**: `docker compose pull` with an older `sha-…` tag:
  set `BACKEND_IMAGE=ghcr.io/wmoe22/nebula-backend:sha-<old>` in the
  server `.env`, then `docker compose up -d`.
- **Supabase**: migrations are forward-only; write a compensating
  migration. Test locally first: `supabase start && supabase db reset`.
- **Mobile**: ship a new tag with a higher `version:` in `pubspec.yaml`.
