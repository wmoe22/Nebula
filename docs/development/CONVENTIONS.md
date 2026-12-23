# File and folder conventions

Follow existing framework and package conventions first.

- Use lowercase hyphenated names for new general folders. Use snake_case for Python modules, Python packages and Dart files. Use PascalCase for named React component files. Preserve Next.js route filenames such as `page.tsx`.
- Give maintained Markdown guides descriptive uppercase names with underscores. Keep directory entry points named `README.md`. Use `YYYY-MM-DD-short-description.md` for dated changes under [improve](../../improve/README.md).
- Keep current operating instructions under `docs/`. Record decisions, old and new paths, checks and outstanding issues in the improvement history. Update the [project map](../PROJECT_STRUCTURE.md) when ownership changes.
- Keep editable design sources in `design/` and shipped assets inside their apps. Consult the [brand guidelines](../BRAND_GUIDELINES.md) for UI changes.
- Before a move, check imports, CI, shell launchers, Markdown links and data manifests. Preserve archived fixtures and benchmark inputs. Keep a compatible entry point when an old command is still used.
- Keep private books, generated outputs and credentials local. Confirm Git tracking separately because ignore rules do not untrack files. Ask the owner before deleting material.
