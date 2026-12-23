# GED Markdown cleanup guide

## Assignment for the cleaning agent

Clean the formatting of the existing private GED reference Markdown. The owner will review accuracy, completeness, question quality and benchmark suitability. Preserve every question as written, including apparent mistakes. When a change requires interpretation, leave the text alone and flag it in your final report.

## Files to work on

Use the files the owner assigns. If assigned the entire GED reference collection, work only on `.md` files in these four directories under `questionbank/`.

- `Language Questions/`
- `Math Questions/`
- `Science Questions/`
- `Social Studies Questions/`

Leave the parallel `Questions Copy` directories untouched as backups. Exclude `.md.save` files, PDFs, visual assets, generated indexes, `ged_original/`, prompts, scripts and app data. Do not rename, move, merge or delete files. Do not create a second cleaned collection.

## Safe edits

- Remove stray spaces at the ends of ordinary prose lines. Preserve Markdown hard breaks made with two trailing spaces or a backslash.
- Collapse repeated blank lines between ordinary paragraphs to one blank line. Keep paragraph boundaries intact.
- Add a missing space after an existing heading marker when the text is clearly a section heading. For example, `##Practice Questions` becomes `## Practice Questions`. Keep the heading level and wording.
- Restore blank lines around clearly marked sections where needed for Markdown rendering. Preserve list nesting, question numbering and the relationship between a passage and its questions.
- Save edited files as UTF-8. Avoid changing line endings across the entire file.

Skip any edit that could change how a learner reads or answers the question. A file that needs no safe edits can stay unchanged.

## Leave these for the owner

| What you encounter | What to do |
| --- | --- |
| Possible OCR error, typo, broken word or unusual grammar | Keep the original characters. Grammar mistakes may be the point of the question. |
| Missing, repeated or out-of-order question numbers or choices | Keep the sequence. Flag the location. Numbering may restart in a new exercise. |
| Suspected duplicate question or passage | Report both locations. Preserve both copies. |
| Missing answer, conflicting key or unclear explanation | Leave it as found. Do not solve, correct or supply an answer. |
| Missing chart, equation, image or source page | Preserve the placeholder and source citation exactly. Do not reconstruct the missing material. |
| Unclear heading, passage boundary or connection between questions and answers | Preserve the existing structure and flag the uncertainty. |

Do not paraphrase, translate, grade, classify difficulty, assign skills, select benchmark items or generate new content. Do not insert review comments, flags or metadata into the reference files.

## Protect formatting that carries meaning

- Leave fenced blocks, including `~~~text` blocks, and indented text unchanged. Math files often use spacing to align columns and expressions.
- Preserve tables, formulas, signs, fractions, superscripts, units, blanks, underlining, emphasis, quotations, paragraph numbers and answer labels. Never apply a global punctuation or whitespace replacement.
- Preserve source filenames, PDF viewer page numbers, citations, links, anchors and every line beginning with `> Visual needed`. A marker can serve several questions. Keep it beside the same material.
- Preserve passages shared by multiple questions, worked examples, directions, calculator restrictions and answer sections in their original order.

## Workflow and handoff

1. Check the assigned files for existing edits. Save a temporary before-copy outside the repository so you can compare your work even for untracked files. Never overwrite someone else's changes.
2. Clean one file first and inspect the full diff. Continue in small batches using only the safe edits above.
3. Compare every edited file with its before-copy. Verify that the only differences are permitted formatting changes. Check all protected blocks, source references and visual markers for exact preservation. Undo any questionable edit you introduced.
4. From the repository root, run `python3 scripts/index_ged_reference_visuals.py --check` before and after cleanup. This check is read-only. If line numbers shift and the index becomes stale, report it for a separate refresh. Leave the index untouched.
5. Return a short report in chat. Include files inspected, files changed, formatting fixes, checks run and any unresolved issues. Use the final filename and line number, plus the printed question number when available. Group repeated issues and give representative locations. No separate report file is needed.

### Example handoff entry

`<file>.md:<line>` — Practice 4, question 3. Choice C appears twice. Preserved both labels for owner review.

**Done means the formatting is cleaner and the source content is preserved. The owner makes every quality decision.**
