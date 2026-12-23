# Repository instructions

Start with the [project map](docs/PROJECT_STRUCTURE.md), [conventions](docs/development/CONVENTIONS.md) and [December cleanup record](improve/2026-12-13-codebase-cleanup.md). Use the [command guide](docs/development/COMMANDS.md) for component tests.

## Maintaining the layout

- Keep app entry points and documented script commands working. Edit the source behind script links. Preserve frozen benchmark evidence.
- When moving files, update callers and links, run `make check` and test affected components. Record paths, reasons and verification under `improve/` and update its index.
- Treat `keep/` and its `saved/` PDF alias as private, read-only materials. Check the [data workflow](docs/development/DATA_PIPELINE.md) before touching job outputs. Ask before deleting files.

## Interface changes

Follow the [Nebula brand guidelines](docs/BRAND_GUIDELINES.md) for mobile and web UI changes. Use shared theme roles, typography, spacing, and logo assets. Run `python3 scripts/check_brand.py` from the repository root before handing off UI changes.

## Subagents

- Use GPT-6.2 Sol (`gpt-6.2-sol`) with high reasoning for supervision, quality reviews, blind solves and reviewer calibration. For the independent human-style editor use GPT-6.3 Astra (`gpt-6.3-astra`) at medium effort. For [visual tasks](agent_prompts/VISUALS.md), the author specifies the evidence and a separate visual creator renders it only when requested.
- Use medium reasoning for routine GED question authoring. For [Impact 05](improve/HANDOFF.md), keep fresh authors at medium and use the assigned effort (`medium` or `xhigh`) for the paired repair experiment only. Record the model and effort for each assignment. Keep reviewer effort fixed at high. Flag unavailable settings instead of silently substituting another model or effort.
- For Impact 05, use fresh subagent contexts without inherited conversation history (`fork_turns="none"`). Give each agent only its assigned material. Keep authors, blind reviewers and calibration panels separate. Never let an agent review its own drafts. Keep the handoff itself with the separate agent session the owner selects.
