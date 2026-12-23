# Percent-change first-pass editorial review

The independent reviewer was a separate Codex GPT-6 agent with default inherited settings. The blind solve ran from 2026-12-11 08:17:54 to 08:18:01 UTC. The editorial review ran from 08:18:54 to 08:19:30 UTC after the key and calibration sources were revealed. The blind answers and qualitative difficulty estimates were locked before reveal. [Blind solves](blind-solves.json) · [Original submission](../../bank/batches/submission.json)

The validator counted six Math percent-change drafts. The six slots match the intended skill, difficulty, format, time estimates, and practice placement. The six blind answers agree with the keys, and the six blind difficulty ratings agree with the assigned labels. These are editorial estimates. The app checks are pending in this record. [Run brief](../../brief.md) · [Validator output](../../verification/bank-validator.txt) · [Editorial rubric](../../../../../../GENERATION_PILOT.md) · [Math rollout](../../../../../../MATH_ROLLOUT.md)

| Slot | Intended skill | Correctness | Choices or response instructions | Stimulus and format | Explanation | Originality | Editorial verdict |
| --- | --- | --- | --- | --- | --- | --- | --- |
| PC1 · easy / easy | Pass | Pass | Pass | Text passes, numeric scorer pending | Pass | Pass | Pass |
| PC2 · medium / medium | Pass | Pass | Pass | Labeled rows pass editorial review, phone rendering pending | Pass | Pass | Pass |
| PC3 · medium / medium | Pass | Pass | Pass | Text passes | Pass | Pass | Pass |
| PC4 · hard / hard | Pass | Pass | Pass | Text passes, numeric scorer pending | Pass | Pass | Pass |
| PC5 · easy / easy | Pass | Pass | Pass | Text passes | Pass | Pass | Pass |
| PC6 · medium / medium | Pass | Pass | Pass | Text passes | Pass | Pass | Pass |

## Evidence by slot

- **PC1** asks for an exact signed change from a positive starting count of 240. The explanation correctly uses `(204 − 240) ÷ 240 × 100 = −15`. Both `-15` and `-15%` comply with the directions. Use `15` as a foreseeable wrong response for the scorer check.
- **PC2** requires choosing the two small-kiln rows and using the 144-therm Week 1 baseline. The exact decrease is 25%, which is displayed as `25.0%` under the requested rounding. The distractor `20.0%` comes from computing the percent decrease for the large kiln, `(150 − 120) ÷ 150 × 100`. The distractor `33.3%` comes from dividing the 36-therm drop by the ending 108 therms and rounding. The distractor `75.0%` comes from reporting `108 ÷ 144 × 100`, the share of initial use that remains. All choices are distinct at one decimal place. The four rows repeat the week, kiln label, and unit, so each row is understandable if its text wraps. Phone rendering remains pending.
- **PC3** requires reversing an 18% increase. The explanation divides 295 by 1.18 and correctly checks that `250 × 1.18 = 295`. The distractor `$241.90` comes from subtracting 18% of the final amount. The distractor `$277.00` comes from treating 18 as a dollar amount and subtracting it. The distractor `$348.10` comes from applying the increase to the final amount. All choices are distinct at cent precision. A learner can test choices by applying the increase, which still requires modeling the change.
- **PC4** requires undoing two changes with different bases. The explanation recovers Tuesday as `736 ÷ 0.80 = 920` and Monday as `920 ÷ 1.15 = 800`. Applying the changes gives `800 × 1.15 × 0.80 = 736`. Adding the signed rates would give a 5% decrease and the incorrect starting amount `736 ÷ 0.95 ≈ 774.74`. Both `800` and `800 gallons` communicate the exact amount in the requested units. Use the intermediate `920` as a foreseeable wrong response for the scorer check.
- **PC5** asks for a rise in percentage points on the same measure. The correct difference is `58 − 47 = 11` points. The distractor `19.0 percentage points` comes from `11 ÷ 58 × 100` rounded to one decimal, combining use of the ending base with the wrong measure. The distractor `23.4 percentage points` is `11 ÷ 47 × 100` rounded to one decimal and mislabeled as points. The distractor `58.0 percentage points` comes from reporting the final share as the size of the rise. The matching decimal precision across choices leaves one correct difference.
- **PC6** supplies a positive 32% May base and asks for positive amounts. The options express the absolute drop in percentage points and the relative drop in percent. The explanation gives `32 − 24 = 8` points and `8 ÷ 32 × 100 = 25.0%`. The distractor `8 percentage points and 33.3%` uses June as the denominator. The distractor `8 percentage points and 8.0%` reuses the point difference as a relative percent. The distractor `25 percentage points and 8.0%` puts the two computed magnitudes in the opposite units. All choices remain distinct after rounding. The repeated eight-point first component makes the relative decrease decisive among three choices, and recognizing the point difference rules out the reversed pair.

## Originality and calibration

All six rows declare in-house origin and use distinct scenario families. The author confirmed that the scenarios and data were invented and the wording and explanations were written for this run from the abstract brief and template. The author had no access to the private calibration material during drafting. The six drafts use text only.

The private calibration chapter supports the expected level of standard percent-change and reversal reasoning. Practice 6 Questions 11–15 illustrate choosing the original amount and reading from a table. Chapter review Questions 4 and 13 illustrate recovering an original amount from one factor. The chapter provided no close example for reversing two successive changes or contrasting percentage points with relative percent change. This was a qualitative calibration pass. [Private calibration chapter](../../../../../../../Math%20Questions/03%20Ratio%2C%20Proportion%2C%20and%20Percent.md)

PC2's 144 and 108 therms are three times the amounts in the private chapter's Practice 6 Question 12 on PDF page 163. Both have a 25% decrease and a 75% remaining-value distractor. PC2 uses a different setting and wording, supplies a second series of values, and requires identifying the requested rows. Its wrong-series distractor follows from that extra data. The independently documented origin and added row-selection requirement support passing originality despite the shared ratio.

Six drafts pass editorial review. No editorial repairs are required. Final first-pass acceptance depends on phone and scorer checks.
