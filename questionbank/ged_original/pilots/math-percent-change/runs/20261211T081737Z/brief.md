# Pilot percent change in Math

Run one isolated practice pilot for subject `math` and skill `percent-change`. Measure whether a learner can choose the right base, reverse a percent change, and interpret a difference between percentages.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). Give the author the abstract slot brief and the bank fields. Keep reference questions and keys in the reviewer context.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. The mix is 2 easy, 3 medium, 1 hard, with 2 short, 4 choice. Allow a basic calculator. Use labeled text rows for PC2.

| Slot | Reasoning task | Difficulty | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | --- | ---: | --- |
| PC1 | Calculate a percent change | easy | `short` | 60 | Find the change between two stated values and express it as a percentage of the starting value. |
| PC2 | Calculate a percent change | medium | `choice` | 90 | Select the starting and ending values from labeled rows, then calculate the requested percent increase or decrease. |
| PC3 | Find the original amount | medium | `choice` | 90 | Recover the starting amount from the ending amount and one stated increase or decrease. |
| PC4 | Find the original amount | hard | `short` | 120 | Recover the starting amount after two successive percent changes. State that the second applies to the updated amount. |
| PC5 | Interpret a change in a percentage | easy | `choice` | 60 | Find the change in percentage points between two stated percentages. |
| PC6 | Interpret a change in a percentage | medium | `choice` | 90 | Distinguish the percentage-point change from the relative change based on the starting percentage. |

## Specific review checks

- Use positive starting values for relative changes. State whether the learner should enter a signed change or the positive amount of a decrease.
- For reverse items, apply the stated change to the recovered base and verify the given result. For PC4, check that adding the two percentages would give a different result.
- Trace distractors to errors such as using the ending value as the base, reversing direction, or confusing percent with percentage points. Check that rounding leaves one defensible answer.
- Use the slot mix in the Math rollout note. Verify phone readability for PC2 and numeric grading for PC1 and PC4.

Use this private material for editorial calibration. [03 Ratio, Proportion, and Percent](../../questionbank/Math%20Questions/03%20Ratio%2C%20Proportion%2C%20and%20Percent.md) · [Math rollout note](../../questionbank/ged_original/MATH_ROLLOUT.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/math-percent-change/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/math-percent-change/runs/<run-id>/bank"` after replacing `<run-id>`.

Have an independent reviewer solve each item and estimate difficulty before seeing the key or assigned label. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, intended and reviewed difficulty, app or grading check, and repair status. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
