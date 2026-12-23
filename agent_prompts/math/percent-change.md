# Pilot percent change in Math

Use the [Math task architecture](../../questionbank/ged_original/MATH_TASKS.md) for new Math production. Preserve the separate unit-rate benchmark hold.

Run one isolated practice pilot for subject `math` and skill `percent-change`. Measure whether a learner can choose the right base, reverse a percent change, and interpret a difference between percentages.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). For supervised authoring, follow the [author instructions](../AUTHOR.md) and study all eligible examples for each assigned task. Keep keys and comparison reports out of the [supervisor’s](../SUPERVISOR.md) blind solve. Preserve any separate frozen experiment protocol.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. The format mix is 2 short, 4 choice. Allow a basic calculator. Use labeled text rows for PC2.

| Slot | Reasoning task | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | ---: | --- |
| PC1 | Calculate a percent change | `short` | 60 | Find the change between two stated values and express it as a percentage of the starting value. |
| PC2 | Calculate a percent change | `choice` | 90 | Select the starting and ending values from labeled rows, then calculate the requested percent increase or decrease. |
| PC3 | Find the original amount | `choice` | 90 | Recover the starting amount from the ending amount and one stated increase or decrease. |
| PC4 | Find the original amount | `short` | 120 | Recover the starting amount after two successive percent changes. State that the second applies to the updated amount. |
| PC5 | Interpret a change in a percentage | `choice` | 60 | Find the change in percentage points between two stated percentages. |
| PC6 | Interpret a change in a percentage | `choice` | 90 | Distinguish the percentage-point change from the relative change based on the starting percentage. |

## Specific review checks

- Use positive starting values for relative changes. State whether the learner should enter a signed change or the positive amount of a decrease.
- For reverse items, apply the stated change to the recovered base and verify the given result. For PC4, check that adding the two percentages would give a different result.
- Trace distractors to errors such as using the ending value as the base, reversing direction, or confusing percent with percentage points. Check that rounding leaves one defensible answer.
- Use the slot mix in the Math rollout note. Verify phone readability for PC2 and numeric grading for PC1 and PC4.

Start with these private sources and check the pretest, full practice test and related lessons for other examples. [03 Ratio, Proportion, and Percent](../../keep/library/Math%20Questions/03%20Ratio%2C%20Proportion%2C%20and%20Percent.md) · [Math rollout note](../../questionbank/ged_original/MATH_ROLLOUT.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/math-percent-change/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/math-percent-change/runs/<run-id>/bank"` after replacing `<run-id>`.

Follow the [blind review procedure](../REVIEW.md). Send only learner materials and allowed tools to a fresh reviewer. Record their solution, shortest defensible route and necessary evidence before revealing the brief or key. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, reasoning steps, inputs combined, passage or visual dependence, app or grading check, and repair status. Report structural fidelity separately from first-pass usability. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
