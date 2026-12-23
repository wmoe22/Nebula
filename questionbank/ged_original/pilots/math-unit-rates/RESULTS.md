# GED Prep Math unit-rates pilot results

**v0.3 failed the internal quality gate. The reference verdict is pending.** Both validation batches met the minimum first-pass acceptance count and had zero critical failures. Batch B repeated a stimulus-format failure in two items. The same five reference anchors were scored in all four batches. Seven slots lack a credible anchor.

| Batch | First-pass acceptances | Critical failures | Comparable or stronger | Unmatched |
| --- | ---: | ---: | ---: | ---: |
| v0.1 baseline | 10/12 | 0 | 2 of 5 | 7 |
| v0.2 development | 10/12 | 0 | 3 of 5 | 7 |
| v0.3 A | 11/12 | 0 | 5 of 5 | 7 |
| v0.3 B | 10/12 | 0 | 4 of 5 | 7 |

The comparable-or-stronger counts consist of 2, 3, 5, and 4 stronger judgments, respectively. The remaining matched pairs were weaker. All 48 drafts were submitted. The 20 matched pairs cover C1, C2, C3, I2, and I4. The reference gate calls for 12 scored pairs and at least 10 comparable-or-stronger judgments in each validation batch. [Frozen benchmark and gaps](benchmark-private/anchors.json)

## Changes and observed effects

- **v0.1** established the fixed slot matrix. The trail resurfacing table provided three interpretable errors, including using measurements from different rows. The key-copy item’s remainder distractors and the kiln item’s swapped labels provided weaker diagnostic information. The rain-barrel and prepaid-card graphs had simpler rate calculations than their anchors. [Brief](briefs/v0.1.md) · [First-pass review](runs/v0.1-baseline/review/first-pass.json) · [Pair judgments](runs/v0.1-baseline/review/reference-pairs.json)
- **v0.2** required authors to work through each distractor, gave P1 a normalization step, and refined graph scales and point placement. The vegetable-box item made the team with the larger total the slower team. The timber graph required a noninteger rate from two marked points. The captioning choices regressed by substituting unrelated actions such as cutting footage. The freight-locker graph’s nearest pair still supplied the two changes in one grid step. [Brief](briefs/v0.2.md) · [First-pass review](runs/v0.2-development/review/first-pass.json) · [Pair judgments](runs/v0.2-development/review/reference-pairs.json)
- **v0.3** required distractors grounded in specific features of the stimulus, a check of the easiest graph interval, and asymmetric constraints in hard comparisons. The audiobook and orchard items offered parallel choices built around different denominators. The hoist and propane items required reading a non-origin interval and interpreting a decrease. In A’s stage-lighting item, the wattage limit lets four bars of one model fit and only two of the other, reversing the ranking based on a single bar. A’s plotter comparison regressed to normalizing identical units and skipped the required conversion. B’s stamp-pad and tank-pressure tables appeared as raw Markdown in the app’s plain-text stimulus area, with headers wrapping at phone width. [Brief](briefs/v0.3.md) · [A first-pass review](runs/v0.3-a/review/first-pass.json) · [A pair judgments](runs/v0.3-a/review/reference-pairs.json) · [B first-pass review](runs/v0.3-b/review/first-pass.json) · [B pair judgments](runs/v0.3-b/review/reference-pairs.json)

## Gate decision

The original A and B submissions met 10/12 or better, with no critical failures in either batch. The repeated raw-Markdown cause is unresolved at the brief level. Local repairs are saved outside the original banks. They have editorial rechecks and bank validation, with independent blind sign-off pending. The pilot stopped at v0.3. The canonical blueprint and main bank remain available for user review.

## Verification and limits

All four original banks passed the validator. The app’s Dart solution parser and grader passed 48/48 probes across the 16 short answers. The PNGs and their descriptions were reviewed at a 280 px content width. The estimates for ordinary learner pacing remain unvalidated. Key-free packet elapsed wall times were about 15, 17, 19, and 16 seconds in run order. These include tool and writing overhead. Per-item timed solves and full-device rendering are pending.

The primary reviewer had already verified the anchor keys during benchmark setup. The generated responses were recorded before opening their keys. An additional reviewer would be needed for anchor familiarity to be masked. Five scored anchors, four fresh scenario sets, and one reviewer support observations about these submissions only. [Review method](review-method.md) · [Verification output](verification.txt)
