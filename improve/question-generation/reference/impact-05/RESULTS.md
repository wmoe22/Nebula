# Impact 05 · hold the 500-question pilot

**Two of five engineering targets were met.** The submission path preserved every fresh draft and bounded repair cleared the historical threshold in both branches. Fresh acceptance, reviewer agreement and independent audit missed their targets. Keep the pilot on hold.

[First attempts](FIRST_PASS.md) · [Historical recovery](RECOVERY.md) · [Audit decisions](audits.csv) · [Execution and verification](RUN.md)

| Decision criterion | Target | Observed | Result |
| --- | ---: | --- | --- |
| Best fresh first pass | ≥20/24 | Both checks 17/24 (70.8%) | Miss |
| Historical yield in one branch | ≥87/96 | Medium 94/96, extra high 96/96 | Met |
| Valid fresh submissions | 96/96 | 96/96 raw and final | Met |
| Fresh reviewer agreement | ≥90% | 82/96 (85.4%), five agreements short | Miss |
| Critical findings in independent audit | 0 | 3/174 audited records | Miss |

## A · Encoding

The same [tested intake](test_intake.py) processed all three cohorts. All 96 new drafts and all 52 repair attempts were valid on arrival. Historical strict validity was 87/96. Escaping literal control characters without changing text restored validity to 96/96 on copies. Original key, option order, wording and blind permutations matched in every case. Six format-only recoveries (U026, U034, U037, U053, U059, U060) raised the starting yield from 68 to 74. The three overlapping failures stayed in the paired study. No uncertain input was needed. The 95% Wilson interval for 96/96 fresh validity is 96.2–100%.

## B · Fresh editorial performance

Baseline passed 14/24, shortcut guidance 13/24, distractor guidance 14/24 and both 17/24. Across conditions 58/96 passed. All 192 solves matched, but the readers split on 14 decisions. Even the leading condition had four bypass flags. Its two author batches passed 11/12 and 6/12. The [matched comparisons](FIRST_PASS.md) give no stable basis for adopting a new default.

## C · Historical recovery

Of the same 22 rejected items, medium recovered 16 after one attempt and 20 after two. Extra high recovered 20 then 22. Extra high used 24 attempts against 28 for medium. The final difference rests on two parents. No billing data support a monetary comparison. Keep medium U002 and U066 quarantined. [Repair results](RECOVERY.md) show regressions, effort and disagreement. Neither historical branch incorporates fresh outcomes or borrows a pass from its counterpart.

## Independent audit

Thirteen separate high-effort auditors covered 174/174 accepted records. The 74 shared historical passes were inspected once. Each successful repair branch and fresh pass was inspected independently of its authors and graders. Audit findings remain separate from the original ratings.

| Cohort | Audited | Critical | Originality concerns | Unresolved |
| --- | ---: | ---: | ---: | ---: |
| Carried historical passes including format recoveries | 74/74 | 2 | 0 | 0 |
| Medium repairs | 20/20 | 0 | 0 | 0 |
| Extra-high repairs | 22/22 | 0 | 0 | 0 |
| Fresh passes | 58/58 | 1 | 0 | 0 |

- **U078 · bypass.** Only one follow-up varies humidity while fixing light. The learner can skip identifying the confound in the original experiment.
- **U093 · ambiguous.** Comparing signed oxygen changes yields 3.4 mg/L. Comparing magnitudes yields another offered answer, 2.0 mg/L. Explicitly specifying the direction of change would distinguish the readings.
- **DH3 · bypass.** Quorum and the denominator eliminate all three rivals without testing the required two-thirds threshold.

Withhold those three records from any proposed pilot. Excluding the audit findings leaves 57 fresh passes and historical yields of 92/96 and 94/96 respectively. These are sensitivity counts only. The audit covers visible originality, with no unrelated exact stem match. It cannot establish source independence. The descriptive 95% interval for three findings in 174 records is 0.6–4.9%. Even zero findings in 42 accepted repairs gives an upper bound of 8.4%. Repeated scenarios, selected passes and shared model behavior limit these intervals.

## Before reconsidering scale

Keep deterministic serialization. Focus the next small evaluation on tasks where one source, one rate or one rule can identify the key, and on wrong answers with no reproducible learner error. Calibrate reviewers on disputed live cases outside the next test set. Then measure first pass, bounded repair and independent audit on the same new cohort. This study applied repair only to historical failures, so it cannot establish end-to-end fresh yield. No pilot was launched.
