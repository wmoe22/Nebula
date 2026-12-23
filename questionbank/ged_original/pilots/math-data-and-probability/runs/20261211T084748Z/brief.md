# Pilot data and probability in Math

Run one isolated practice pilot for subject `math` and skill `data-and-probability`. Measure interpretation of displays, use of summary statistics, and probability reasoning with explicitly defined data.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). Give the author the abstract slot brief and the bank fields. Keep reference questions and keys in the reviewer context.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. The mix is 2 easy, 3 medium, 1 hard, with 4 choice, 2 short. Allow a basic calculator. Include one original chart and one compact labeled table. Use a supplied formula if a calculation requires one outside the brief.

| Slot | Reasoning task | Difficulty | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | --- | ---: | --- |
| DP1 | Read data | easy | `choice` | 60 | Read one value from a labeled chart and match the value to the correct category and unit. |
| DP2 | Summarize data | easy | `short` | 60 | Calculate a stated summary such as a mean or range for a small set. |
| DP3 | Read data | medium | `choice` | 90 | Make a supported comparison after reading multiple groups or observations from one display. |
| DP4 | Summarize data | medium | `short` | 90 | Find a numerical mean, median, or range from a compact table and use the correct observations. |
| DP5 | Reason about probability | medium | `choice` | 90 | Identify the probability of an event from an explicitly defined finite set of equally likely outcomes. |
| DP6 | Reason about probability | hard | `choice` | 120 | Compare event probabilities across groups with different totals and choose the supported conclusion. |

## Specific review checks

- Check chart scales, categories, units, data totals, and the text alternative against the source numbers.
- State the sample space and any equal-likelihood assumptions. Verify the denominator after restricting to a group.
- Trace wrong choices to choosing the wrong category, using a total in place of a proportion, or confusing the specified statistic with another measure.

Use this private material for editorial calibration. [04 Data, Statistics, and Probability](../../questionbank/Math%20Questions/04%20Data%2C%20Statistics%2C%20and%20Probability.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/math-data-and-probability/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/math-data-and-probability/runs/<run-id>/bank"` after replacing `<run-id>`.

Have an independent reviewer solve each item and estimate difficulty before seeing the key or assigned label. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, intended and reviewed difficulty, app or grading check, and repair status. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
