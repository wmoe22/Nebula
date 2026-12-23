# Application overview

[Flutter main](../../mobile/lib/main.dart) starts the learner app. [FastAPI](../../backend/app/main.py) registers the API routes. [Next.js](../../web/app/) serves the website and administration workspace. [Supabase](../../supabase/) holds database migrations and authentication configuration.

## Flutter GED

Paths below are relative to [mobile/lib/features/ged](../../mobile/lib/features/ged/). Start at `ged_app.dart` for navigation and `ged_account_gate.dart` for account access.

| Folder | Responsibility |
| --- | --- |
| catalog | Read practice data, preview references and handle missing references |
| practice | Select sets, run sessions, capture responses and resume saved runs |
| progress | Record progress and synchronize exposure |
| study | Plan study, give topic feedback and support unit rates |
| presentation | Render figures and tab pages |
| reminders | Manage reminders |

Some widgets are Dart parts of the app library. Keep the owning library's `part` and the child's `part of` directives in sync. Import `catalog/ged_catalog.dart` in new code. The former path exports it for recorded pilots.

## Web and backend

Keep route files under `web/app/`, shared UI under `web/components/` and reusable logic under `web/lib/`. For an API change, trace the router in `backend/app/routers/`, request and response types in `schemas.py`, then the service or Supabase client. Check [backend tests](../../backend/tests/) and consumers before changing a response.

The shared apps still support JLPT. Package identifiers, persisted values and migration names can outlive product names. See the [archive notes](../../archive/README.md).
