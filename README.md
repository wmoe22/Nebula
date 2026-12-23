# Nebula GED Prep

[Project map](docs/PROJECT_STRUCTURE.md) · [Setup](docs/development/SETUP.md) · [Commands](docs/development/COMMANDS.md) · [GED data workflow](docs/development/DATA_PIPELINE.md)

For product context see the [GED product plan](docs/product/GED_PREP_PRODUCT_PLAN.md), [project review](docs/reviews/PROJECT_REVIEW.md) and [improvement history](improve/README.md).

- [Mobile](mobile/) contains the Flutter app. The default entry point opens GED Prep.
- [Backend](backend/) provides the FastAPI services.
- [Web](web/) contains the Next.js site and admin workspace.
- [Supabase](supabase/) contains database migrations and seed data.
- [Question bank](questionbank/ged_original/README.md) documents original GED items and practice bundles.

The private source library lives locally under `keep/library/`. Do not publish the source books or chapter exports.

The [JLPT archive](archive/README.md) preserves the earlier curriculum, test sets, tools and planning files. The shared application still supports JLPT.
