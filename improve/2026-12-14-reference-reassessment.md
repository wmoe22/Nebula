# Checking GED reference labels · 14 December 2026

The [first pass](2026-12-14-reference-coverage.md) assigned 2,018 examples and left 301 uncertain. The owner will check the original assignments. One GPT-6.2 Sol reviewer at high reasoning effort was assigned the 301 uncertain examples. No generated questions enter either collection.

## Owner review

Open `work/ged-coverage/review.html` locally. The **Already classified** collection puts the 125 full practice test examples and 105 pretest examples first. Select **Both tests** to limit the queue to those 230. Of those, 40 are Social Studies, 43 Science, 67 Math and 80 Language Arts.

Judge the operation the student must perform. Select **Yes**, **No** or **Unsure**. A replacement type is optional. A separate checkbox flags a broken or questionable example even when the assigned type fits. Use the feedback field for a correction or explanation. Saving a review advances to the next unreviewed item in the current filters. Skipping leaves it open.

Use the shared passage where available. The initial PDF page is an estimate unless a reviewer location is shown. Check nearby pages or open the PDF if the question, figure or answer choices run over a page boundary. The extracted Markdown sometimes merges multiple exercises on one line. The record number on that line can differ from the printed question number.

The **Originally uncertain** collection shows the initial suggestion, agent decision and rationale. Use **Agent changed label** to see differences, including exclusions and holds. The source files, initial match counts, original suggestions, second review, owner judgments and PDF-verified catalog remain separate.

Progress is stored locally in the browser. Export JSON before changing browsers or clearing stored data. The export includes drafts and saved decisions across both collections, identified by file, line and part. Imports prompt before replacing overlapping entries. Files remain private under `work/ged-coverage/` unless the owner exports them elsewhere.

## Second review of uncertain examples

The reviewer used the library context and the original PDF pages to check what operation each exercise requires. The reviewer saw the first suggestions. Agreement here cannot estimate the error rate among the 2,018 initial matches.

| Subject | Same type | Different type | Outside the list | Invalid | Unresolved |
|---|---:|---:|---:|---:|---:|
| Math | 174 | 5 | 3 | 0 | 0 |
| Language Arts | 3 | 0 | 3 | 1 | 2 |
| Science | 48 | 4 | 0 | 0 | 1 |
| Social Studies | 52 | 2 | 1 | 0 | 2 |
| Total | 277 | 11 | 7 | 1 | 5 |

The agent assigned 288 of 301 examples to project types. It corrected 38 estimated page locations. The five unresolved items were format examples with missing information. An instructional example that discussed an essay prompt without assigning an essay was excluded as invalid.

The photographs and the preceding caption on pages 53–54 of the Social Studies PDF chunk support type 55, evaluating historical evidence. This gives provisional coverage of 58 of 62 types. Types 03, 18, 38 and 54 still lack a clear primary example. A classification alone cannot establish a complete transcription, correct answer or suitability for authoring.

## Verification

The private review evidence is in `work/ged-coverage/reassessment/`. See `decisions.csv`, `comparison.csv` and `NOTES.md`. The integration script checked all original location keys, decision types, subject assignments and available page previews. Chromium checks covered both collections, filters, notes, flags, reload, previous saved reviews, JSON export and import, and mobile layout across all 2,319 items. The repository checks passed, including all 131 unit tests. The initial files in `keep/` and the verified catalog remain unchanged.
