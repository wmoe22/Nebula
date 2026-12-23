# From pilot to reviewed practice

Use the [Social Studies architecture](../questionbank/ged_original/SOCIAL_STUDIES_TASKS.md) for new production. Verify provenance and source-dependent reasoning.

Use the [Science architecture](../questionbank/ged_original/SCIENCE_TASKS.md) for new Science production. Plan the content topic, scientific practice and depth together.

Use the [Math task architecture](../questionbank/ged_original/MATH_TASKS.md) for new Math production. Preserve the separate unit-rate benchmark hold.

For new Language Arts drafts, commission complete sets under the [Language Arts architecture](../questionbank/ged_original/LANGUAGE_ARTS_SETS.md). Its passage ranges and set sizes supersede individual pilot slots for production.

Use the [pilot audit](PILOT_AUDIT.md) for the initial evidence and the [generation plan](../questionbank/ged_original/GENERATION_PILOT.md) for acceptance rules. A completed pilot records a decision about that run. It does not authorize a new batch or publication.

For any future authoring assignment, include the [category guide and verified examples](README.md#what-the-author-must-see-before-drafting) in the author's packet. Historical pilot briefs alone are insufficient.

## Before assigning a draft

1. Identify the learner decision and what can be given in the stem. Include the [question design instructions](QUESTION_DESIGN.md) in every author packet, even when using a standalone subject brief. Remove inherited choice patterns that force a giveaway. Keep private owner comments, old drafts and reviewer findings with the coordinator.
2. Compare the proposed situation and decisive evidence with the bank and earlier trial inventory before investing in prose or artwork. Check the actual quantities, graph coordinates, events, routes and source passages. A shared skill alone is fine. For a close repeat, give the author a fresh constraint without showing prior answers. Still run the full originality check on the submission.
3. Test whether the required format can express the skill. For example, matching the ratio of two proposed products can reveal the only possible row without using the outside multiplier. Try hiding the multiplier. If the template forces this result, change the choice design or flag the format conflict before commissioning. Preserve the intended operation.
4. For linked sets, map the evidence used by each question. A statement can serve one sibling and be background for another. When a passage works but a question needs revision, preserve the passage and recheck affected siblings.

Keep owner decisions and free-text notes together. A Keep with a request to revise deserves follow-up on the named part. Record this separately from independent verdicts, originality holds and approval. Use the [owner feedback procedure](OWNER_FEEDBACK.md) to compare judgments and track which siblings blocked a set.

## Diagnostic planning

The [24-slot diagnostic](../improve/question-generation/DIAGNOSTIC_24.md) requires separate owner authorization. Its double review and independent audit apply only to this diagnostic. Do not start either experiment from these notes.

## Earlier calibration proposal

The [Science trials](../improve/question-generation/v3/SE6.md), [three-family confirmation](../improve/question-generation/v3/CONFIRMATION.md) and [SA6 follow-up](../improve/question-generation/v3/SA6.md) are complete. For the next calibration, test two new RE6 stories. Require an inference across scenes. Give independent readers each scene separately and a version with one changed late event. Keep choices fixed. Check whether the changed event supports a different interpretation and preserve each reader’s reason. Record the shortest defensible route.

Use the [reference calibration](../improve/question-generation/reference/v1/RESULTS.md) to specify the operation before commissioning. Freeze the evidence a solver must use and the rival answer that survives when it is hidden. In comparative work, match on the required reasoning, response and stimulus before revealing keys. Keep distinct reviewer judgments if challenge or coverage is disputed.

## Screen new batches

Run `python3 scripts/ged_bank.py --bank "$RUN/bank" --check-content` on each new submission and revision. Preserve the original result in the run log. Use [production packet creation](REVIEW.md) to repeat the screen before blind review. Keep failed slots in the first-pass denominator. Return flagged fields to the author for inspection and verify the next revision.

## Audit answer positions

Before blind review and after changes, run `python3 scripts/ged_bank.py --bank "$RUN/bank" --check-content --positions`. Save the report privately. Review each subject and placement across the intended form, including small batches that will be combined. Follow the [position checks](../questionbank/ged_original/README.md#answer-position-audit). Keep the report away from blind reviewers.

## Decision sequence

Use the [AI difficulty guide](DIFFICULTY.md) in new production reviews. Bank difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. Report structural fidelity separately from usability.

1. **Plan coverage.** Record the subject, skill, task, representation, inputs combined, passage or visual dependence, placement, available distinct scenarios, target and remaining gap. Count shared stimuli and close variants once for fresh inventory. Separate approved items from drafts, diagnostic and reserve inventory. Use the [form plan](../questionbank/ged_original/FORM_PLANNING.md) for reserve needs. Keep the [unit-rate hold](../questionbank/ged_original/MATH_ROLLOUT.md) in place.
2. **Confirm affected tasks.** Use two or three fresh drafts per affected type. Freeze the brief and apply [independent review](REVIEW.md). Require every targeted check to pass, verified keys and skills, and zero critical failures. Retry affected slots only. Pause the type if the same cause survives two targeted retries.
3. **Decide whether to commission more.** Record the first-pass denominator including invalid and omitted slots. For a 12-slot round the existing starting rule is at least 10 first-pass acceptances, zero critical failures and no unresolved recurring causes. Keep the smaller confirmation decision separate. Record cost and review time per distinct accepted scenario when available. Do not extrapolate a pass from a repaired batch.
4. **Consider intake individually.** The editor identifies the exact accepted revision, checks review independence, resolves pending application checks, verifies provenance and checks for duplicate families across batches. Retain the original first-pass evidence. Only after authorization follow the [bank intake rules](../questionbank/ged_original/README.md), record the independent answer and reviewer, and run `python3 scripts/ged_bank.py` against the main bank. Report rejected and pending items separately.
5. **Calibrate with learners.** Follow the [learner plan](../docs/product/GED_PREP_PRODUCT_VALIDATION.md). Once learner responses, timing and distractor selections are available, compare any estimates with first attempts on unseen items. Report sample size and follow-up transfer. Investigate disagreements before changing labels. Keep formal source comparisons under the [benchmark procedure](../questionbank/ged_original/REFERENCE_BENCHMARK.md).

Log new confirmation and production runs separately from the frozen [first pilot index](finish/finish.md). Include the frozen brief, validated bank, blind answers, app evidence, defects, repairs, reviewer decisions and next action. A recommendation is a proposal for the next assignment.
