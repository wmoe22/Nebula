# Codebase cleanup · 2026-12-13

The [project map](../docs/PROJECT_STRUCTURE.md) is the starting point for future work. [AGENTS.md](../AGENTS.md) links to the map, naming guidance, checks and this record.

## Move record

| Previous location | Current location |
| --- | --- |
| `Logo.svg`, `Logosec.svg` | `design/branding/logo.svg`, `design/branding/logo-secondary.svg` |
| `brand_guide.pdf`, `themeguide.pdf` | `design/branding/brand-guide.pdf`, `design/branding/theme-guide.pdf` |
| `dark.png`, `exampletheme.jpg`, `reference.png` | `design/references/` with `example-theme.jpg` renamed |
| `redesign.html`, `allfonts/` | `design/prototypes/redesign.html`, local `design/fonts/` |
| `plans/ged_*.md` | [Product plans](../docs/product/) with uppercase filenames |
| `PROJECT_REVIEW.md` | [Original review](../docs/reviews/PROJECT_REVIEW.md) |
| `_archive/`, `finger_counter.py` | local `archive/legacy/`, `archive/experiments/finger_counter.py` |
| `mcp-code-review/` | [Review tool](../tools/mcp-code-review/) with the launcher and local MCP configuration updated |
| Standalone Python and shell scripts | [Grouped implementations](../scripts/README.md) with relative links at the old paths |
| Flat Flutter GED feature directory | [Six responsibility folders](../docs/architecture/OVERVIEW.md) plus the app, account gate and compatibility export |

The new [setup](../docs/development/SETUP.md), [commands](../docs/development/COMMANDS.md), [conventions](../docs/development/CONVENTIONS.md) and [data workflow](../docs/development/DATA_PIPELINE.md) separate current instructions from historical reports. The mobile and backend README headings now identify Nebula. Existing web routes, API routers, package identifiers, app assets and dependencies remain in place.

## Compatibility and local state

- Updated Dart imports and parts, mobile tests, the brand baseline and current pilot tooling. The old catalog path re-exports the moved library for older fixtures.
- Existing script commands depend on symlink support. The Bash launchers resolve their own location using `realpath`. Four Modal packages retain their module paths.
- The previously empty local `saved/` directory is preserved in recovery. Its replacement is a relative alias to `keep/chunks of original in pdf/` for historical checks. **Writes through the alias change the source files.** Keep output in `work/`.
- Added ignore rules for private GED sources, local fonts, legacy material and the relocated tool environment. Recreated the review environment offline with Python 3.12.
- The private local recovery directory is `work/recovery/2026-12-13-layout/`. It contains a pre-move ZIP of selected files, path mappings, checksums and the previous tool environment. It includes local configuration. Keep it private. For recovery, extract only the needed files into a separate directory and compare them with current work.

## Verification

- `make check` checks maintained navigation, script links, relative GED Dart references, brand rules and 73 Python tests.
- Flutter passed 76 tests. The optional pilot skipped without a bank. A separate run with the Math `v2-data-01/final/batches/practice.json` bank passed six cases at 320 logical pixels.
- Web passed 37 tests and type checking. Backend passed 52 tests with a Starlette TestClient deprecation warning. The review tool passed 21 tests. Backend and tool tests required a rerun outside the restricted sandbox.
- Bank validation, admin metadata, 165 frozen files, 24 blind comparisons, 24 reference sources and 1,814 visual markers verified. Both cleaner status commands worked locally.
- Verified the JLPT snapshot with 5,446 archived entries and 297 shared files. Compared pre-move checksums for 164 private GED files, 24,410 legacy entries and 86 font files. Moved Dart files matched the originals after excluding imports, exports, part directives and blank lines.
- No paid generation, production deployment or publication ran. Browser end-to-end tests and physical-device testing were outside this cleanup.
