# Pilot graphs and functions in Math

Run one isolated practice pilot for subject `math` and skill `graphs-and-functions`. Test whether learners can interpret a function and move between a table, graph, equation, and verbal rule.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). Give the author the abstract slot brief and the bank fields. Keep reference questions and keys in the reviewer context.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. The mix is 2 easy, 3 medium, 1 hard, with 4 choice, 2 short. Allow a basic calculator. Include one original coordinate graph and one compact labeled table.

| Slot | Reasoning task | Difficulty | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | --- | ---: | --- |
| GF1 | Read a representation | easy | `choice` | 60 | Identify a function value at a stated input on a labeled graph or simple table. |
| GF2 | Read a representation | easy | `short` | 60 | Read a single numeric value from a compact one-rule table. |
| GF3 | Connect representations | medium | `choice` | 90 | Match an equation to a table by checking more than one corresponding pair. |
| GF4 | Connect representations | medium | `short` | 90 | Use two labeled graph or table observations to find a numeric rate of change. |
| GF5 | Interpret a parameter | medium | `choice` | 90 | Identify what a slope or intercept represents in the scenario and its units. |
| GF6 | Interpret a parameter | hard | `choice` | 120 | Compare rules shown in different representations when the starting amounts and rates differ. |

## Specific review checks

- Supply relevant coordinates and axis units in a text equivalent. Verify the PNG against the source data and inspect the display at phone width.
- Check the easiest graph interval. Verify the rate or intercept from actual values and inspect shortcuts such as dividing a total by its input, reading a single tick, or assuming the line starts at zero.
- Keep the skill focused on translating representations or interpreting a function. For a comparison, check that the stated assumptions determine the result uniquely.

Use this private material for editorial calibration. [06 Equations, Inequalities, and Functions](../../questionbank/Math%20Questions/06%20Equations%2C%20Inequalities%2C%20and%20Functions.md) · [04 Data, Statistics, and Probability](../../questionbank/Math%20Questions/04%20Data%2C%20Statistics%2C%20and%20Probability.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/math-graphs-and-functions/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/math-graphs-and-functions/runs/<run-id>/bank"` after replacing `<run-id>`.

Have an independent reviewer solve each item and estimate difficulty before seeing the key or assigned label. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, intended and reviewed difficulty, app or grading check, and repair status. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
