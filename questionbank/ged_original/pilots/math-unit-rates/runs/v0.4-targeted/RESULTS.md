# v0.4 targeted Math unit-rates results

**All six v0.4 drafts cleared editorial and app verification. The next 12-item batch remains on hold.** All six original keys agreed with their independent blind solves, with zero critical content failures. I2 initially triggered a figure-control diagnostic. The frozen item cleared the post-fix recheck.

| Slot and question type | First pass | Targeted evidence | Item repair status |
| --- | --- | --- | --- |
| C1 · Calculate from a prompt | Pass | 96 visitors ÷ 8 tours = 12 visitors/tour. Each wrong option follows from the stated numbers through a distinct error. | None needed |
| C2 · Calculate from labeled data | Pass | Read 57 lb and 12 bags in the South row. All three rows remain legible at 320 logical px. The app accepts the exact rate of 4.75 lb/bag. | None needed |
| P1 · Compare rates in the same units | Pass | The higher total is Route Oak, 132 vs 104. Pine is faster, at 13 vs 11 letters/min. One wrong option ranks totals after finding a valid rate, and another reports a total as a rate. | None needed |
| P2 · Compare rates with conversion | Pass | The reviewer canceled grams with 1 kg per 1,000 g, yielding 0.30 vs 0.40 kg/min. Comparing 300 g/min with 0.40 kg/min as bare numbers reverses the decision. | None needed |
| I1 · Interpret a labeled table | Pass | A drop of 18 books in 3 hours and a drop of 24 in 4 hours both mean 6 fewer books for each additional hour. The three rows remain readable at 320 logical px. | None needed |
| I2 · Interpret a nonzero-start graph | Editorial pass, initial app diagnostic | The closest marked pair is (10, 30) and (30, 70). A rise of 40 cars in 20 minutes means 2 more cars/min. One tick by one tick gives 1 car/min, and no single observed total over time gives the key. The graph, expandable description and score were verified. | App fix verified with the frozen draft. |

## Brief changes and evidence

- **Plain-text passage rows.** After the two raw-Markdown failures, v0.4 required local labels and units in each row. The beach and library questions rendered as legible text in the app at phone width. The saved stamp-pad and pressure repairs also displayed legibly on the same route. [C2](verification/C2.png) · [I1](verification/I1.png) · [Saved repair rechecks](review/repairs/format-verification.md)
- **A real unit conversion and a misleading raw ranking.** Calibration confirmed that the original plotter draft only normalized batch size. Its saved repair requires converting microliters into milliliters. The fresh hopper item also requires reconciling physical units and reverses the raw ranking. The postal sorting item separately tests normalization in the same units. [Blind solves](review/first-pass/blind-solves.json)
- **Easiest graph interval and tick-ratio checks.** A prior freight-locker item could be solved from one grid step on each axis. The hoist calibration case showed that even a two-tick-by-two-tick pair can leave that shortcut intact. The new graph uses two horizontal and four vertical steps for the nearest marked pair, an unequal later interval, and an unplotted nonzero starting amount of 10 cars. The reviewer also found a shorter unmarked line interval that still requires reading a 20-car change in 10 minutes. [Graph](verification/I2-figure.png) · [Calibration](review/calibration/debrief.md)
- **Distractor errors trace to the givens.** The old wax problem assumed a sixth elapsed minute from clock readings it never displayed. The repaired item uses the stated mass and duration for all three wrong operations. The new C1 options use the tour attendance and tour count, and the graph choices capture one-cell slope, total-over-time, and sign errors. [Saved repair sign-off](review/repairs/sign-off.json) · [New verdicts](review/first-pass/editorial-verdicts.json)

## Time, verification, and stopping point

- **Authoring** took 3 min 18 s from dispatch to frozen submission with GPT-6.2 Sol at medium reasoning. The archived results contain six original scenario IDs and no regenerated items.
- **New-batch editorial review** took 2 min 04 s from blind dispatch to locked verdicts, or about 25 s per scenario cleared at that point. Review through the pre-fix app checks took 7 min 58 s wall time, including tool waits and both graph reruns, or about 1 min 36 s per scenario cleared at that point. The calibration and historical editorial recheck took approximately another 3 min 29 s. Five scenarios had cleared at that point. The post-fix rerun cleared I2. All six remain drafts in the isolated bank. Model billing and per-run cost were unavailable.
- **Verification** covered seven independent saved-repair sign-offs, the isolated bank validator, all six blind solves and answer keys, six short-answer scoring probes, the five unfiltered non-graph app cases and one graph-only end-to-end pass with the diagnostic recorded separately. Before the widget fix, the figure-description tile emitted a Flutter debug diagnostic about its ink feedback. Both graph reruns used the original draft. The final rerun confirmed the image, description and score while recording the diagnostic separately. [App findings and logs](review/first-pass/app-findings.md)
- **Reference quality remains pending.** The frozen benchmark still has seven unmatched slots. This round is a targeted commissioning check. The next 12 remain on hold pending commissioning approval.

[Revised brief](brief-v0.4.md) · [Drafts](bank/batches/submission.json) · [Author evidence](author-notes.json) · [Bank validator](verification/bank-validator.txt) · [Integrity checks](verification/integrity.txt)

## App recheck after the widget fix

The frozen I2 item passed the unfiltered Flutter check at 320 logical pixels after the figure description control received its own Material surface. The graph rendered, the description opened and collapsed, and the answer scored correctly. The reported run passed all 12 headless widget tests, including Burmese dark mode at 1.3× text size, and the Nebula brand check passed. All six v0.4 items now have headless app verification. The 12-item batch is on hold pending commissioning approval. [Widget fix](../../../../../../mobile/lib/features/ged/ged_figure.dart) · [Interactive regression test](../../../../../../mobile/test/ged_interactive_test.dart)
