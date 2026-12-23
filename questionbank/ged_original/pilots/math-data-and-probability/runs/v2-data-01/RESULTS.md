# Math V2 · Data and probability

**Four of six first attempts were usable.** Two fresh AI reviewers accepted the targeted repairs. The [final practice set](final/batches/practice.json) contains six drafts across five scenarios. DP1 and DP3 share a chart. Count them together for exposure. The hard probability slot remains open.

[Brief](brief.md) · [Submission](bank/batches/submission.json) · [Author notes](author-notes.md) · [Blind comparisons](review/blind.md) · [Editorial decisions](review/editorial.md) · [Scores](review/ratings.csv)

GPT-6.2 Sol authored at medium reasoning. A separate GPT-6.2 Sol reviewer at high reasoning inspected the figures and solved all 12 under neutral labels before the keys were revealed. Every answer matched. Overall pair preferences were summarized after reveal from the locked reasoning and readability judgments. The comparison uses a historical baseline. Changing scenarios and display formats limits attribution to prompt changes alone.

| Slot | V2 side | Original score | Comparison | Decision |
| --- | --- | ---: | --- | --- |
| DP1 | 1B | 74 | Tradeoff | Replace an extreme bar that gave away the answer by rank |
| DP2 | 5A | 79 | Tie | Keep the range calculation as easy practice |
| DP3 | 3B | 80 | V2 preferred | Keep comparison across stations and days |
| DP4 | 2A | Blocked | V2 preferred but both flawed | Replace the table before use |
| DP5 | 6B | 82 | V2 preferred | Keep overlap so 12 must be counted just once |
| DP6 | 4A | 78 | Tradeoff | Keep the updated totals and relabel medium based on the blind estimate |

## What the experiment established

**DP4.** In V1 the middle label alone earned credit. In V2 the middle label failed but the median of the visitor counts was also 4. With revised counts 1, 3, 2, 5, 7 the two middle visitors both brought 4 items. The median of the count column is 3, the middle row count is 2, and the mode is 5. Rounding the mean could still produce 4, but the prompt calls for an exact median. [Revised table](repairs/bank/batches/attempt-1.json) · [Blind recheck](repairs/review/blind.md) · [Decision](repairs/review/decision.md)

**DP6.** Removing tiles changes both denominators. The updated fractions are 6/15 and 8/20, both 40%. Keeping both old denominators favors A. Keeping only A’s favors B, and keeping only B’s favors A. This tests the required operation but the arithmetic is manageable. Do not claim hard coverage.

**DP1.** The shortest bar paired with the smallest option let a learner skip the scale. The repaired item asks for Alder on Sunday, an interior value of 16. Chart bytes and DP3 are unchanged. [Revision](repairs/chart/bank/batches/attempt-1.json) · [Blind recheck](repairs/chart/review/blind.md) · [Decision](repairs/chart/review/decision.md)

## Verification

[Arithmetic probes](verification/check_math.py) use transcribed source data. [V1](verification/v1-widget.txt), [initial V2](verification/v2-widget.txt) and [final V2](verification/final-widget.txt) each passed six simulated Flutter practice submissions at 320 logical pixels. The test loads a single question at a time, opens figure descriptions and checks scoring. The final run also checked decimal equivalents and adjacent wrong integers. The test harness now supplies the image bundle above the navigator. No app assets were replaced. [Validated final inventory](verification/final.txt)

From mobile, run:

```sh
flutter test --no-pub --dart-define=PILOT_BANK=../questionbank/ged_original/pilots/math-data-and-probability/runs/v2-data-01/final/batches/practice.json test/ged_science_pilot_test.dart
```

No human review, learner calibration, physical-device test or public intake occurred. Review time and cost were unavailable.
