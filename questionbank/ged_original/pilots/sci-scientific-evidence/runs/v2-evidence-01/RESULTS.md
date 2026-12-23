# Scientific evidence · V2 experiment 01

[Brief](brief.md) · [First submission](bank/batches/submission.json) · [Author notes](author-notes.md) · [Validator](verification/validator.txt)

GPT-6.2 Sol authored at medium reasoning. An independent GPT-6.2 Sol reviewer at high reasoning solved [six shuffled pairs](review/pairs.json) before opening the [private mapping](review/mapping.json). The historical comparator used original V1 items. Authoring contexts and scenarios changed, so score differences cannot be attributed solely to prompt wording. Cost and active review minutes were unavailable.

[Locked blind judgments](review/blind.md) · [Editorial reasoning](review/editorial.md) · [First ratings](review/ratings.csv) · [Ratings after widget checks](verification/checked-ratings.csv)

| Slot | Pair and V2 side | Points | Blind comparison | First decision | Action |
| --- | --- | ---: | --- | --- | --- |
| SE1 | 1B | 83 | Tie | Accept | Preserve direct measurement |
| SE2 | 3A | 75 | Tradeoff | Accept | Simpler reading at the cost of less comparison |
| SE3 | 5B | 73 | Tradeoff | Repair | Require comparing speaker output and room readings across two tests |
| SE4 | 6A | 89 | V2 win | Accept | Keep both boundary conditions. Blind estimate easy |
| SE5 | 2B | 74 | Tradeoff | Repair | Remains easy after repair. Reassign to easy practice |
| SE6 | 4A | 91 | Tradeoff | Accept | Both tests matter. Blind estimate medium |

All 12 answers matched. Four of six V2 originals passed editorial review, compared with three of six in the prior V1 report. That difference alone cannot establish improvement. V2 estimated demand was below the intended level on SE3–SE6. SE4 and SE6 retained the required evidence despite lighter demand.

[Two revisions](repairs/bank/batches/attempt-1.json) · [Fresh blind solve](repairs/review/blind.md) · [Final AI decisions](repairs/review/decision.md)

The first repair made SE3’s larger drop a credible lure. SE5’s extra light is still the only real difference offered as an alternative explanation. Preserve it as easy practice. Keep the medium task open. Existing pilot files remain frozen. No public bank changes.

## Verification

[Initial six](verification/widget-results.txt) and [six after revisions](verification/widget-recheck.txt) passed the [Flutter practice check](../../../../../../mobile/test/ged_science_pilot_test.dart) at 320 logical pixels. The test loads one question at a time, locates its answer choices, submits the keyed choice and checks the score. The harness needed scrolling for offscreen widgets. These are simulated checks, not physical-device tests.

[Final practice candidates](final/batches/practice.json) differ from the rechecked fixture only in SE5’s difficulty metadata. [Validator](verification/final-validator.txt) confirmed six isolated drafts. To repeat from mobile, run:

```sh
flutter test --no-pub --dart-define=SCIENCE_BANK=../questionbank/ged_original/pilots/sci-scientific-evidence/runs/v2-evidence-01/final/batches/practice.json test/ged_science_pilot_test.dart
```
