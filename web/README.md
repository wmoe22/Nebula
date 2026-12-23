# Nebula web

## Setup

```bash
cd web
pnpm install
cp .env.example .env.local
```

## Run

```bash
pnpm dev
```

On localhost:3000 the root opens the admin workspace. To preview the public landing page locally, run `pnpm dev -p 3100` and open http://localhost:3100. Public deployments redirect admin routes to the landing page. The GED Prep pages are at `/study-guide`, `/support`, `/privacy` and `/terms`.

## GED Prep admin

Sign in at `/admin/login` with a Supabase account that has the admin role. The GED editorial workspace is at `/admin`. Apply the Supabase migrations to the development project to enable shared drafts, saved skill specifications, and the private figure bucket.

Use the blueprint to set practice and reserve targets and record writing instructions and review criteria by skill. Create an original draft from an incomplete preview slot, or start a new question. A second editor can solve the item and approve it after review.

The [online practice catalog](../docs/development/DATA_PIPELINE.md#online-ged-practice) reads approved practice and diagnostic questions from Supabase. Reserved items stay private. Export is optional for archival review.

The blueprint supports draft JSON import and skill specification export. Regenerate the web skill map and incomplete-question metadata with `python3 scripts/export_ged_admin_metadata.py` from the repository root after changing the skill map or regenerating the private preview catalog.

The previous JLPT workspace is available at `/admin/jlpt`.

### Local GED blind review

Open **Blind review** in the GED admin workspace. The four sets require the private archive and persistent local storage described in [owner review](../improve/2026-12-13-owner-review.md). Start the local server from this directory with `pnpm exec next dev --turbopack -H 127.0.0.1 -p 3000`.
