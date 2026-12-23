# Pilot graphs and functions in Math

Use the [Math task architecture](../../questionbank/ged_original/MATH_TASKS.md) for new Math production. Preserve the separate unit-rate benchmark hold.

Run one isolated practice pilot for subject `math` and skill `graphs-and-functions`. Test whether learners can interpret a function and move between a table, graph, equation, and verbal rule.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). For supervised authoring, follow the [author instructions](../AUTHOR.md) and study all eligible examples for each assigned task. Keep keys and comparison reports out of the [supervisor’s](../SUPERVISOR.md) blind solve. Preserve any separate frozen experiment protocol.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. The format mix is 4 choice, 2 short. Allow a basic calculator. Include one original coordinate graph and one compact labeled table.

| Slot | Reasoning task | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | ---: | --- |
| GF1 | Read a representation | `choice` | 60 | Identify a function value at a stated input on a labeled graph or simple table. |
| GF2 | Read a representation | `short` | 60 | Read a single numeric value from a compact one-rule table. |
| GF3 | Connect representations | `choice` | 90 | Match an equation to a table by checking more than one corresponding pair. |
| GF4 | Connect representations | `short` | 90 | Use two labeled graph or table observations to find a numeric rate of change. |
| GF5 | Interpret a parameter | `choice` | 90 | Identify what a slope or intercept represents in the scenario and its units. |
| GF6 | Interpret a parameter | `choice` | 120 | Compare rules shown in different representations when the starting amounts and rates differ. |

## Specific review checks

- Supply relevant coordinates and axis units in a text equivalent. Verify the PNG against the source data and inspect the display at phone width.
- Check the easiest graph interval. Verify the rate or intercept from actual values and inspect shortcuts such as dividing a total by its input, reading a single tick, or assuming the line starts at zero.
- Keep the skill focused on translating representations or interpreting a function. For a comparison, check that the stated assumptions determine the result uniquely.

Start with these private sources and check the pretest, full practice test and related lessons for other examples. [06 Equations, Inequalities, and Functions](../../keep/library/Math%20Questions/06%20Equations%2C%20Inequalities%2C%20and%20Functions.md) · [04 Data, Statistics, and Probability](../../keep/library/Math%20Questions/04%20Data%2C%20Statistics%2C%20and%20Probability.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/math-graphs-and-functions/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/math-graphs-and-functions/runs/<run-id>/bank"` after replacing `<run-id>`.

Follow the [blind review procedure](../REVIEW.md). Send only learner materials and allowed tools to a fresh reviewer. Record their solution, shortest defensible route and necessary evidence before revealing the brief or key. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, reasoning steps, inputs combined, passage or visual dependence, app or grading check, and repair status. Report structural fidelity separately from first-pass usability. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
