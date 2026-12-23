# Independent AI editorial review of DP6 retry 1

Run `v3-confirm-01`, retry 1, author Codex. The run specifies GPT-6.2 Sol at medium reasoning for authoring and high reasoning for review. The independent reviewer used only the two shuffled learner items and a basic calculator for the solve. The blind answers and calibration judgments were saved before the keys and defect register were opened. The calibration distinguished the frequency and final-leader controls that permit a bypass from their repaired versions. [Blind answers](full.md) · [Calibration](calibration.md) · [Defect register](../../../../../../../../improve/question-generation/DEFECT_REGISTER.md) · [Retry brief](../brief.md) · [Frozen submission](../bank/batches/submission.json) · [Mapping](round-1/private-map.json)

| Slot and stable item ID | Retry learner answer | Intended and reviewed difficulty | Original verdict | Retry verdict |
| --- | --- | --- | --- | --- |
| DP6A · `ged.math.v3-confirm-01.dp6a` · Q002 | C · Pouch A by 3.0 percentage points | Hard · moderate | Block for bypass | Hold for the evidence requirement |
| DP6B · `ged.math.v3-confirm-01.dp6b` · Q001 | C · Box R by 4.2 percentage points | Hard · moderate | Block for bypass | Hold for the evidence requirement |

The revisions close the fast original bypasses and have unique, accurate keys. An additional evidence-removal check exposes a route in each retry that skips one group’s favorable evidence. The route works backward from the choices and takes more arithmetic than the direct solve. The ratings record a material reasoning limitation. The reverse route still uses probability differences, so it does not trigger the override for a complete skill bypass. [Original decisions](../../review/editorial.md) · [Ratings](ratings.csv) · [Answers](answers.json)

## DP6A · Art fair tile additions

- **Direct solve and correctness.** Add two stars and three tiles to A for 13/31. Add three stars and eleven tiles to B for 23/59. The exact gap is (5400/1829) percentage points in favor of A. It rounds from 2.95243 to 3.0. The equally likely draws, sample spaces, result and requested precision are explicit. The keyed text matches the blind selection and appears once.
- **Original bypass.** The original A probability was 8/20 before and 12/30 after, so it stayed at 2/5. The original B total of 18 supported a simplified denominator of 2 but excluded 5. The retry changes A from 11/28 to 13/31, and the choices contain gaps instead of candidate denominators. The original route stops working. Even when tested against implied counts, all four retry choices are possible with just the new totals.
- **Distractors and corrections.** A in the learner packet (B by 6.0) uses B’s 48 starting tiles with B’s 23 updated stars. Divide by 59. B (A by 7.4) divides A’s 13 updated stars by 28 starting tiles. Divide by 31. D (B by 1.5) uses both old totals. Use 31 and 59. Each distractor matches a distinct stale-total mistake and has the correct direction for that mistake.
- **Fast routes and precision.** Updated raw star counts and added-star counts both favor B. Keeping both original groups also favors B. Choosing A leaves C and B. Estimating A at 42% and B at 39% still uses both groups, but it is sufficient for the available choices. Rounding each probability first to one decimal yields 41.9% and 39.0%, a 2.9-point gap. Dividing the exact difference by B’s probability instead yields a relative increase of about 7.6%. Neither is a listed answer.
- **Feedback and family.** The explanation shows both updates, compares the correct fractions, and explains why 48 overstates B’s chance. Its general rule applies to uniformly sampled groups. The fictional art-fair scenario is a new revision of the same item. Its nearest earlier neighbor, `ged.math.dp-v2-data-01-striped-tile-comparison`, also changes two marked-tile populations before comparing chances. The difference between additions and removals affects the update step. No new family credit is warranted for the retry. [V2 practice pilot](../../../v2-data-01/final/batches/practice.json)

## DP6B · Reading night envelope transfer

- **Direct solve and correctness.** Move two prize slips in four envelopes from R to L. L becomes 16/49 and R becomes 7/19. The exact gap is (3900/931) percentage points in favor of R. It rounds from 4.18904 to 4.2. The uniform draw, direction of transfer, result and precision are clear. The unique keyed text matches the blind selection.
- **Original bypass.** The original updated totals of 39 and 13 selected the only choice that listed both, even with the original prize counts and transfer mix hidden. The retry’s new totals 49 and 19 leave two options possible when all favorable counts are hidden, C (R by 4.2, counts 16 and 7) and D (R by 1.3, counts 20 and 8). Mere compatibility with the new totals no longer identifies the key.
- **Distractors and corrections.** A in the learner packet (L by 2.2) uses R’s starting denominator 23 with the updated 7 prize envelopes. Divide by 19. B (L by 5.1) uses both starting denominators. Use 49 and 19. D (R by 1.3) uses L’s starting denominator 45 with 16 updated prizes. Divide by 49. Each result is arithmetically coherent for its distinct stale-total mistake.
- **Fast routes and precision.** Comparing the updated raw prize counts or the gain in prize envelopes picks L. The initial rates favor R, and identifying R alone leaves C and D. Whole-percent estimates of 37% and 33% still use both groups and suffice to select C. Rounding the individual probabilities to 36.8% and 32.7% first gives 4.1 points. Dividing the exact difference by L’s probability yields about 12.8% relative increase. Neither result is listed.
- **Feedback and family.** The explanation traces the opposed updates, shows the rounded margin, and distinguishes R’s actual lead from the smaller apparent lead under L’s old denominator. It gives a rule for another transfer. The nearest item is `ged.math.festival-jar-odds-margin`, another transfer with a rounded comparison between groups. A mix of winning and empty envelopes gives this context a different count update. This retry keeps its original family. [Earlier practice repair](../../../20261211T084748Z/repairs/bank/batches/attempt-1.json)

## Stale and mixed calculations

The following exact-fraction checks use the displayed row and column values and round the difference once. Cells show the higher group and gap in percentage points. In each matrix the correct result occurs only in the top-left cell. All three original-total routes produce assigned distractors. Keeping a whole group unchanged or retaining any original favorable count always misses the key, including when errors are combined. [Arithmetic check](../../../../../../../../improve/question-generation/v3/math_routes.py)

| DP6A · A probability | B updated, 23/59 | B old total, 23/48 | B unchanged, 20/48 | B old stars, 20/59 |
| --- | --- | --- | --- | --- |
| Updated, 13/31 | A 3.0 | B 6.0 | A 0.3 | A 8.0 |
| Old total, 13/28 | A 7.4 | B 1.5 | A 4.8 | A 12.5 |
| Unchanged, 11/28 | A 0.3 | B 8.6 | B 2.4 | A 5.4 |
| Old stars, 11/31 | B 3.5 | B 12.4 | B 6.2 | A 1.6 |

| DP6B · L probability | R updated, 7/19 | R old total, 7/23 | R unchanged, 9/23 | R old prizes, 9/19 |
| --- | --- | --- | --- | --- |
| Updated, 16/49 | R 4.2 | L 2.2 | R 6.5 | R 14.7 |
| Old total, 16/45 | R 1.3 | L 5.1 | R 3.6 | R 11.8 |
| Unchanged, 14/45 | R 5.7 | L 0.7 | R 8.0 | R 16.3 |
| Old prizes, 14/49 | R 8.3 | R 1.9 | R 10.6 | R 18.8 |

## Favorable evidence removal

With both updated totals known, take each choice as a signed left-minus-right probability difference. The claimed percentage-point gap becomes a probability difference by dividing by 100. Use the known count and total on one side to solve for the other count. Rounding to the nearest tenth of a percentage point admits a tolerance of 0.0005 in probability, scaled by the missing group’s total. The result must admit an integer count. In both items the key survives whichever group’s favorable count is hidden.

| Slot and learner choice | Implied right count with left known | Implied left count with right known |
| --- | ---: | ---: |
| DP6A, A · B by 6.0 | 28.282 | 10.225 |
| DP6A, B · A by 7.4 | 20.376 | 14.379 |
| DP6A, C · A by 3.0 | **22.972** | **13.015** |
| DP6A, D · B by 1.5 | 25.627 | 11.620 |
| DP6B, A · L by 2.2 | 5.786 | 19.131 |
| DP6B, B · L by 5.1 | 5.235 | 20.552 |
| DP6B, C · R by 4.2 | **7.002** | **15.995** |
| DP6B, D · R by 1.3 | 6.451 | 17.416 |

DP6A also yields only A by 3.0 over the feasible integer pairs when the two added-star counts are hidden. The original favorable counts and addition sizes merely constrain A to 11–14 and B to 20–31 stars. DP6B yields possible gaps of R by 18.8, R by 11.5, R by 4.2, L by 3.1, and L by 10.4 if the starting counts and four-envelope transfer are given while the transferred prize count ranges from zero to four. The choices then pick R by 4.2 without using the stated two prize envelopes. These checks show the difference between making an unchanged-count error and omitting that evidence entirely.

## App evidence and decision

The bank validator reports two drafts. A 320 × 720 logical-pixel Flutter simulation passed for both items. The shared test opens the plain-text passage and prompt, verifies all choice labels, selects each bank key, and confirms `1 of 1 correct`. The test exercises the usual choice flow. Physical-device, screen-reader and learner difficulty evidence remain pending. The intended 120 seconds is an estimate. [Bank validation](../verification/validator.txt) · [Widget log](../verification/widget.txt) · [Widget test](../../../../../../../../mobile/test/ged_science_pilot_test.dart)

Hold both for hard DP6 confirmation. Both variants use the intended skill in their shortest solution and fix the obvious original cues. The additional removal tests fail the retry brief’s strict requirement that the probability calculation for each group matter. A further revision would need a live rival with each group’s favorable count hidden or a response that requires demonstrating both updated proportions. Original failure records remain in the original run. No intake or learner validation was attempted.
