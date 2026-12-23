# GED reference counts by task · 14 December 2026

The [project list](../agent_prompts/tasks.txt) defines 62 reasoning tasks. Each independently answered prompt has one primary classification. Separate blanks in a single exercise can have different tasks. Different questions using the same passage count separately. Worked demonstrations and short drills count as examples. Compare the test columns for examples at test length.

**Clear** means the operation could be identified from the library. **Possible** marks additional candidates requiring clarification. Neither count certifies the extraction or usability of an item. Full test means the practice test in the book.

| Subject | Clear | Possible or unclear | Outside list | Nonquestions | Duplicates | Tasks with matches |
|---|---:|---:|---:|---:|---:|---:|
| Math | 1198 | 182 | 425 | 2 | 2 | 22/24 |
| Language | 511 | 9 | 117 | 56 | 5 | 13/14 |
| Science | 144 | 53 | 92 | 1 | 0 | 12/12 |
| Social Studies | 165 | 57 | 84 | 4 | 0 | 10/12 |
| Total | 2018 | 301 | 718 | 63 | 7 | 57/62 |

All 37 subject files were included. The reviewers accounted for 2,382 indexed starts plus 725 additional records, including separately numbered prompts on fused lines. Counts may miss items obscured by OCR or duplicates across different presentations.

## Where references are thin

No clear primary match was found for 03 (Interpret a unit rate), 18 (Interpret a parameter), 38 (Address a competing interpretation), 54 (Compare accounts), 55 (Evaluate evidence). A zero describes the available text and classification boundaries. It does not rule out related material in an explanation, a missing image or a different book.

For example, calculating a rate from a graph counts as 01. The Math chapter 06 worked examples at lines 1846 and 1896 explain rates in their solutions. Neither asks the learner to explain the rate as their answer. Treat them as related examples for 03 and 18.

The Language Arts candidate for 38 permits discussion of a counterargument but does not require it. The Social Studies candidate for 54 summarizes opposing positions rather than supplying two accounts. The candidate for 55 depends on missing photographic evidence. Check those sources before seeking more books.

## How the count was built

GPT-6.2 Sol high reviewers examined each subject. Chapters 05 and 07 in Math were mapped separately and cross-checked by an additional high-effort reviewer. Sources include the format guides, chapters, pretests and full practice tests. Each counted row has a file and line locator. Headings, answer fragments and repeated examples are separated from clear matches. Outside-list questions can still be legitimate practice, including vocabulary lookup, standalone proportional scaling and polynomial classification.

Only 230 clear examples come from the two test sections per subject. 13 tasks have no clear example in those sections. A high exercise count may reflect many short calculations.

## Math

| ID | Task | Pretest | Full test | Exercises | Worked | Formats | Clear | Possible |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| 01 | Calculate a unit rate | 0 | 1 | 21 | 6 | 0 | 28 | 2 |
| 02 | Compare unit rates | 0 | 0 | 2 | 2 | 0 | 4 | 0 |
| 03 | Interpret a unit rate | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 04 | Calculate a percent change | 1 | 1 | 21 | 6 | 0 | 29 | 0 |
| 05 | Find the original amount | 0 | 0 | 2 | 2 | 0 | 4 | 0 |
| 06 | Interpret a change in a percentage | 0 | 0 | 2 | 0 | 0 | 2 | 0 |
| 07 | Compare and order | 3 | 1 | 32 | 4 | 0 | 40 | 0 |
| 08 | Compute and estimate | 3 | 2 | 316 | 48 | 1 | 370 | 37 |
| 09 | Apply operations in context | 3 | 6 | 48 | 2 | 0 | 59 | 0 |
| 10 | Translate to an expression | 0 | 0 | 38 | 1 | 0 | 39 | 1 |
| 11 | Evaluate an expression | 1 | 2 | 38 | 4 | 0 | 45 | 21 |
| 12 | Simplify or identify equivalence | 2 | 4 | 139 | 16 | 0 | 161 | 35 |
| 13 | Write a linear relationship | 0 | 1 | 9 | 0 | 1 | 11 | 0 |
| 14 | Solve a linear equation | 1 | 2 | 49 | 9 | 0 | 61 | 34 |
| 15 | Interpret a solution | 0 | 0 | 13 | 4 | 1 | 18 | 0 |
| 16 | Read a representation | 0 | 0 | 13 | 1 | 0 | 14 | 0 |
| 17 | Connect representations | 3 | 5 | 56 | 14 | 0 | 78 | 0 |
| 18 | Interpret a parameter | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 19 | Use measurements | 1 | 0 | 18 | 17 | 0 | 36 | 33 |
| 20 | Choose a formula | 3 | 3 | 3 | 1 | 0 | 10 | 0 |
| 21 | Interpret a geometric constraint | 5 | 3 | 43 | 8 | 1 | 60 | 19 |
| 22 | Read data | 4 | 1 | 52 | 9 | 0 | 66 | 0 |
| 23 | Summarize data | 1 | 2 | 24 | 4 | 1 | 32 | 0 |
| 24 | Reason about probability | 1 | 1 | 24 | 5 | 0 | 31 | 0 |

## Language

| ID | Task | Pretest | Full test | Exercises | Worked | Formats | Clear | Possible |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| 25 | Identify the central idea | 4 | 3 | 22 | 6 | 0 | 35 | 0 |
| 26 | Find supporting evidence | 2 | 2 | 13 | 7 | 0 | 24 | 0 |
| 27 | Infer from evidence | 9 | 18 | 60 | 18 | 0 | 105 | 2 |
| 28 | Compare claims | 1 | 2 | 1 | 1 | 0 | 5 | 0 |
| 29 | Evaluate support | 1 | 0 | 6 | 1 | 0 | 8 | 0 |
| 30 | Assess reasoning | 0 | 3 | 7 | 3 | 0 | 13 | 0 |
| 31 | Apply a convention | 8 | 5 | 108 | 0 | 1 | 122 | 2 |
| 32 | Resolve a context-dependent form | 3 | 4 | 55 | 0 | 0 | 62 | 0 |
| 33 | Edit a sentence boundary | 4 | 1 | 47 | 0 | 0 | 52 | 1 |
| 34 | Improve clarity | 0 | 3 | 17 | 0 | 0 | 20 | 0 |
| 35 | Improve cohesion | 2 | 3 | 34 | 1 | 0 | 40 | 0 |
| 36 | Revise for purpose | 1 | 0 | 20 | 0 | 0 | 21 | 0 |
| 37 | Evaluate competing evidence | 0 | 1 | 1 | 1 | 1 | 4 | 3 |
| 38 | Address a competing interpretation | 0 | 0 | 0 | 0 | 0 | 0 | 1 |

## Science

| ID | Task | Pretest | Full test | Exercises | Worked | Formats | Clear | Possible |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| 39 | Identify a design element | 2 | 3 | 6 | 0 | 0 | 11 | 1 |
| 40 | Evaluate a comparison | 1 | 1 | 5 | 0 | 0 | 7 | 0 |
| 41 | Improve an investigation | 0 | 0 | 0 | 2 | 0 | 2 | 0 |
| 42 | Read a value | 1 | 5 | 7 | 0 | 0 | 13 | 9 |
| 43 | Compare observations | 1 | 6 | 6 | 0 | 0 | 13 | 12 |
| 44 | Draw an inference | 2 | 2 | 3 | 0 | 0 | 7 | 5 |
| 45 | Connect evidence to a claim | 3 | 1 | 9 | 1 | 1 | 15 | 0 |
| 46 | Evaluate a conclusion or prediction | 2 | 4 | 34 | 1 | 0 | 41 | 15 |
| 47 | Identify a limitation | 1 | 0 | 4 | 0 | 0 | 5 | 0 |
| 48 | Calculate using measurements | 0 | 2 | 4 | 2 | 0 | 8 | 7 |
| 49 | Interpret a number and unit | 1 | 1 | 7 | 0 | 0 | 9 | 0 |
| 50 | Apply a quantitative relation | 3 | 1 | 7 | 2 | 0 | 13 | 4 |

## Social Studies

| ID | Task | Pretest | Full test | Exercises | Worked | Formats | Clear | Possible |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| 51 | Identify purpose or point of view | 2 | 3 | 11 | 1 | 0 | 17 | 2 |
| 52 | Identify supporting evidence | 1 | 0 | 3 | 1 | 0 | 5 | 0 |
| 53 | Use sourcing information | 1 | 1 | 1 | 0 | 0 | 3 | 1 |
| 54 | Compare accounts | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| 55 | Evaluate evidence | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| 56 | Reason about related events | 1 | 3 | 31 | 0 | 0 | 35 | 2 |
| 57 | Apply a civic concept | 5 | 1 | 24 | 0 | 0 | 30 | 0 |
| 58 | Interpret a policy or institution | 5 | 8 | 19 | 0 | 0 | 32 | 0 |
| 59 | Evaluate a civic claim | 3 | 0 | 3 | 1 | 0 | 7 | 0 |
| 60 | Read data | 1 | 2 | 6 | 2 | 0 | 11 | 10 |
| 61 | Compare groups or trends | 0 | 0 | 7 | 1 | 0 | 8 | 19 |
| 62 | Assess a claim against data | 2 | 1 | 13 | 1 | 0 | 17 | 21 |

## Private evidence

Open `work/ged-coverage/review.html` in a local browser to check the original matches and inspect the [second review](2026-12-14-reference-reassessment.md). Export reviews as JSON for backup. Suggested PDF pages are approximate. Rebuild the private page data and previews with `python3 work/ged-coverage/build_review.py` after regenerating the CSV files. Then run `python3 work/ged-coverage/integrate_review.py` to validate and attach the second review. Browser decisions stay separate from the catalog. Open `work/ged-coverage/index.html` for the local task browser or filter `locations.csv` in the same folder by task, status and source. Line numbers use the original library Markdown, starting at 1. The part field distinguishes rows on a shared line. The reason column carries reviewer notes. The `counts.csv` file contains all 62 totals. Run `python3 work/ged-coverage/report.py` from the repository root to reproduce the aggregates.

Use these as discovery leads. Inspect the complete source group, verify the original PDF and exclude held-out material before following [the packet procedure](../agent_prompts/AUTHOR.md). The existing verified catalog is unchanged.
