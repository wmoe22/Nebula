# Step 1 · Inventory local GED assessment visuals

You are the independent guide author. Start here and follow the [11-step plan](GED_VISUAL_GUIDE_AUTHOR.md). Use only existing local references throughout the workflow. Deliver a verified inventory that another researcher can inspect without repeating your discovery work. Do not write style rules, rate coverage, collect external examples, edit questions or render artwork yet.

## Resume safely

Read `AGENTS.md` and its starting documents, [reference procedures](REFERENCE_GUIDES.md), [visual workflow](VISUALS.md), [originality rules](ORIGINALITY.md) and [data workflow](../docs/development/DATA_PIPELINE.md). Keep books, scans and private notes local. Use read-only access to sources and shared indexes.

Work under `work/ged-visual-guides/research/inventory/`. Preserve the existing `work/ged-visual-guides/research/reference-index.json`. First record its hash, timestamp and counts. At handoff it contained 92 groups, 2,306 candidates and 62 catalog previews. Recount on startup. Retain group IDs and verified notes, checking their page evidence before accepting them. Use separate versioned files for additions and corrections. Never erase another agent’s progress.

## Build the inspection queue

1. Read the [task map](tasks.txt), `work/ged-guides/guides/NN.md`, `work/ged-coverage/locations.csv` and every two-digit file under `work/ged-coverage/visual-index/`. Join by file, line and part. Cross-check the read-only `work/ged-guides/references.sqlite3`. Report discrepancies instead of forcing totals.
2. The starting index has 741 inspect, 376 nearby and 1,189 unknown entries. These are search signals. They do not count confirmed figures. Work through all three, including unknown. Batch by book and page to avoid redundant inspection.
3. Make a page manifest for every local reference book, test, exercise section and format guide. Reconcile page ranges with the source library. Check pages outside the task index for missed figures, including picture choices, legends on adjacent pages, worked examples and shared stimuli. Record out-of-scope pages and held-out exclusions with reasons. Never expose reserved material. Distinguish question figures, solution-only illustrations and unrelated page decoration.
4. Use a vision-capable inspection pass. Open the actual scans under `work/ged-coverage/review-pages/` or read the relevant PDF pages under `keep/chunks of original in pdf/`. Verify estimated pointers against printed page, question number, wording and nearby pages. Inspect the whole display, stem and all choices. Follow shared material across page breaks. A filename, caption, OCR text or image placeholder alone cannot verify a visual. If a page cannot be read, record the blocker and continue elsewhere.

## Write four linked ledgers

Use JSON Lines, one record per line. Use stable unique IDs and a short data dictionary. A page can contain several visuals. A visual can serve several questions with different roles. Keep visual facts separate from item-specific reasoning.

| File | Required fields |
| --- | --- |
| `pages.jsonl` | Source ID, source class, local path, PDF page index with indexing convention, printed page, inspection method, date, status, exclusions or blockers |
| `candidates.jsonl` | Original candidate ID or a new discovery ID, signal, task IDs or unmapped reason, page IDs, group ID, question number, disposition, linked visual IDs, duplicate target if any |
| `visuals.jsonl` | Visual ID, group and page IDs, location on page, type, subtype, placement, panel count, factual visual description, style observations, accessibility or legibility issues, verification status |
| `uses.jsonl` | Question ID, visual ID, learner task, required evidence, information supplied in text, role, cover-test result, option-level distractor analysis, reasoning demand, uncertainty and source locator |

Keep a controlled type list with definitions and examples. Start with charts, plots, number lines, geometry, apparatus, scientific models, maps, timelines, cartoons, source documents, tables and illustrations. Add types when supported by evidence. For compound figures, describe panels and their relationship. Link repeated uses to a canonical figure. Count separate choice images as distinct components of one answer set where appropriate.

For style observations record visible typography, relative sizes, color or grayscale, stroke hierarchy, ticks, scale, units, grid, label placement, title, legend, alignment, whitespace and density. Use unknown or not applicable with a reason. Distinguish scan damage from design. Record what is visible without prescribing what future art should look like.

## Classify the relationship to each question

Cover the visual while keeping the original learner text and choices. For image choices cover only their visual content. Ask what evidence is lost and whether a unique answer is still justified.

- **Essential** means the learner loses evidence needed to answer or perform the intended visual operation. Note any unintended shortcut separately.
- **Helpful** means the learner can still justify the answer, but the display supports a specific comparison, orientation or reasoning step.
- **Decorative** means removal changes neither evidence nor reasoning. Record why.
- **No visual** is a candidate disposition for confirmed text-only items. **Unresolved** is a temporary inspection state. Neither is a visual role.

For each distractor record the option identifier, the plausible misreading and the feature that could cause it. Mark inference as inference. Use “no visual dependency” when an error is purely conceptual. For written responses record likely evidence errors instead of inventing options. Avoid inferring official difficulty from visual complexity alone.

**Illustrative annotation, not source evidence.** A two-series line chart uses solid and dashed lines on a shared axis. The learner must find the first month one series exceeds the other. Covering the plot removes the monthly relationship, so the chart is essential. One distractor picks the month the series are equal. Another picks the largest gap. A second question on the same page may need only the dates given in prose. Assign its role independently.

## Verify and stop

Checkpoint after each source section with the next page and outstanding issues. Write a local validator and run it. Deliver `validation.json`, `inventory-summary.md`, `data-dictionary.md` and a list of unresolved records beside the ledgers.

- Reconcile every indexed ID exactly once, plus separately identified discoveries. Require page coverage for every eligible source range. Explain exclusions and duplicate relationships.
- Check unique IDs, valid links, confirmed page locations, type and style fields, and every eligible question–visual relationship. An unlinked visual needs an explicit reason. Review all conflicts with earlier notes.
- Report unique figures, shared groups, question uses, confirmed text-only items and unresolved cases separately. Break down by source, subject, task, type and role. State denominators. Never sum linked uses as unique visuals.
- Mark Step 1 complete only when every eligible page is accounted for, all eligible visuals have been visually verified and classified, all linked tasks and distractor effects are recorded, and no unresolved inventory blocker remains. Otherwise report partial coverage, the precise blockers and the resume point.

Return the output path, counts, checks, caveats and next action to the owner. Leave Step 2 for the next assignment.
