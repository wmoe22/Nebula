# GED boundary pilot · December 13, 2026

[Plan](README.md) · [Inventory](V1_AUDIT.md) · [Modal run](https://modal.com/apps/wmoe22/main/ap-c7fRdH8vLljEcqOkKJxQvN)

## Question

Can isolated PDF crops help separate joined questions without rewriting the source? This is a development sample with 25 starts per subject. It deliberately includes hard cases. It cannot estimate the prevalence of defects across the library.

## Evidence

The [crop builder](../../scripts/ged_refinement/crops.py) verifies the pinned pilot and PDF hashes. It finds numbered rows, expands the top to include aligned equation images and combines candidate page continuations. Requiring the marker to start a line excludes the number 14 in directions on Science page 43.

The three ambiguous locations were resolved locally. Language row 2089 starts on PDF page 93 and continues on 94. Math row 10292 is exercise 19 on page 351. Math row 1924 combines exercises 4 and 5 on page 72. Keep separate crops for these two exercises, with the second outside the denominator of 100. No source lines were replaced.

The [worker](../../scripts/ged_refinement/remote.py) receives a randomized six-digit image control, source row identifiers and checksum-pinned images. The model receives only the images and transcription instructions. The worker uses the existing Qwen4 35B A3B vision deployment, one A100 80 GB and a single local reservation with a 1,500-second function timeout. No answer book, Markdown, expected question numbers or local credentials enter the model prompt. A failed image control or three consecutive missing numbers stops the pass. No automatic second GPU run is configured.

## Local review

Run from the repository root. The following commands use local files only. Preparation requires Poppler and Pillow.

```bash
python3 -m scripts.ged_refinement.crops
python3 -m scripts.ged_refinement.continuations
python3 -m scripts.ged_refinement.status
python3 -m scripts.ged_refinement.report
python3 -m scripts.ged_refinement.proposals
```

The report and proposals require all 101 responses. Under ignored `work/ged-refinement/`, `v2-pilot/` stores the crops and raw responses. Versioned folders under `v2-reports/` contain comparisons and a Markdown review sheet. `v2-proposals/` contains reversible source line ranges and a separate hold list. The paid launcher is isolated in [pilot.py](../../scripts/ged_refinement/pilot.py).

The [comparison](../../scripts/ged_refinement/report.py) checks the printed number, labels, model flags and ordered tokens from PDF text, Markdown and Qwen. It normalizes common quotation styles, whitespace and Markdown formatting. Math signs, decimal points and separate numbers matter. The text representations share a common source. Agreement alone cannot establish accuracy, context completeness or educational validity.

The [proposal builder](../../scripts/ged_refinement/proposals.py) retains complete source lines, unconsumed material and the original group ID. A matching prefix that ends mid-line stays in review. Every proposal remains unapproved.

## Known limitations

The local check of open-ended crops found four short continuations absent from the initial evidence. Expanded images are saved separately for Language row 4058, Math rows 10453 and 12167, and tests row 3793. The first-pass outputs for these cases stay on hold. A short continuation can contain one final word, a complete set of options, a graph or only option D. Check adjacent pages even when the six-token search has no match.

A question crop alone cannot validate an earlier shared passage or diagram. Preserve context links, check response formats before assuming four choices and recover remaining questions from the tails. Keep this pilot out of held-out evaluation.

## Results

All 101 image responses were saved and Modal shut down. From the worker timer, model startup through the control took 579.2 seconds and the last response arrived at 761.0 seconds. Processing after the control took about 182 seconds. These figures exclude queue time and do not establish the billed cost.

| Subject | Three-way text match | Reversible split suggestion | Held |
| --- | ---: | ---: | ---: |
| Language | 3 | 0 | 22 |
| Math | 3 | 0 | 22 |
| Science | 10 | 3 | 12 |
| Social Studies | 10 | 0 | 15 |
| Total | 26 | 3 | 71 |

Of the 71 holds, 49 had explicit flags. For the remaining 22, five matched Markdown alone, three matched PDF text alone and 14 matched neither. Flags overlap. There were 19 adjacent-content signals, 16 number mismatches, 16 incomplete readings, seven visual signals, six format checks and four local continuation holds. Some printed digits appear partly obscured even with a second renderer. Unlabeled dropdown options require a format-aware review.

All three proposed cuts end immediately before another numbered question after a blank line. The retained ranges are pretest 2105–2110, Science 1410–1415 and Science 1471–1476. Every remaining line is preserved in the proposal. The private review edition is `v2-reports/050b33b9029b2f1c/` and the proposed ranges are in `v2-proposals/d58388edfc985736/`, both relative to `work/ged-refinement/`. The extra exercise remains held separately. No case was approved for generation or benchmarking.

### Spot checks and next experiment

- The pretest row 557 crop recovered a missing fraction. A wider rendering confirmed 3/5. Both source text representations missed it. A disagreement can expose a genuine repair.
- The additional division exercise on Math PDF page 72 visibly shows 28.8 divided by 8. Qwen returned 8.8 divided by 8 with no uncertainty flag. It stayed out of the proposals. A confident reading can silently change a problem.
- The Math row 12004 image preserved exponents flattened by native text. Qwen recovered the powers but misread the item number.

The next experiment should test whether wider vertical margins, short continuation checks and separate numeric verification improve fidelity on the held cases. Use the four expanded crops as explicit regressions. Check each disputed digit against original pixels. Keep keys and question numbers anchored to their source locations. Preserve these first-pass results for comparison and test fresh cases before scaling.
