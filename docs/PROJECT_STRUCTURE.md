# Where things live

Start with the task you have in mind. For the previous locations see the [December move log](../improve/2026-12-13-codebase-cleanup.md).

| I want to… | Start here |
| --- | --- |
| Run the project | [Setup](development/SETUP.md) and [commands](development/COMMANDS.md) |
| Change the learner experience | [Flutter entry point](../mobile/lib/main.dart) and [GED feature map](architecture/OVERVIEW.md) |
| Change the website or editor | [Next.js routes](../web/app/) and [components](../web/components/) |
| Change an endpoint or database policy | [FastAPI routers](../backend/app/routers/) and [Supabase migrations](../supabase/migrations/) |
| Work on GED content | [Reference workflow](development/DATA_PIPELINE.md), [author instructions](../agent_prompts/README.md) and [original bank](../questionbank/ged_original/README.md) |
| Reproduce a benchmark | [Script guide](../scripts/README.md) and [experiment history](../improve/README.md) |
| Find a design | [Brand guidelines](BRAND_GUIDELINES.md), [source artwork](../design/branding/), [references](../design/references/) and [prototype](../design/prototypes/redesign.html) |
| Understand a decision | [Product plans](product/), [reviews](reviews/) and [improvement history](../improve/README.md) |
| Review or deploy code | [Local review tool](../tools/mcp-code-review/README.md), [CI and delivery](CI_CD.md) and [deployment files](../deploy/) |
| Prepare a GED mobile release | [Release checklist](development/RELEASE_CHECKLIST.md) |
| Find older materials | [JLPT archive](../archive/README.md) and [experiments](../archive/experiments/) |

## Local files

- `keep/` is the curated private GED collection. The local `saved` link points into it. Treat both paths as read-only.
- `work/` holds job outputs, checkpoints and recovery files. Inspect them before cleanup. Some are the only record of a run.
- `design/fonts/` and `archive/legacy/` hold local collections. A fresh Git checkout may lack these folders.
- Build caches belong to their applications. See [conventions](development/CONVENTIONS.md) before moving anything.
