# Pilot number operations in Math

Use the [Math task architecture](../../questionbank/ged_original/MATH_TASKS.md) for new Math production. Preserve the separate unit-rate benchmark hold.

Run one isolated practice pilot for subject `math` and skill `number-operations`. Test whether a learner can compare and compute with signed numbers, fractions, and decimals in useful contexts.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). For supervised authoring, follow the [author instructions](../AUTHOR.md) and study all eligible examples for each assigned task. Keep keys and comparison reports out of the [supervisor’s](../SUPERVISOR.md) blind solve. Preserve any separate frozen experiment protocol.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. The format mix is 4 choice, 2 short. Plan these as calculator-free practice. Choose numbers that keep handwritten computation manageable.

| Slot | Reasoning task | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | ---: | --- |
| NO1 | Compare and order | `choice` | 60 | Order signed values on a common scale. Include a negative value whose absolute size can mislead the learner. |
| NO2 | Compute and estimate | `short` | 60 | Carry out one operation with whole numbers or terminating decimals and state the required units. |
| NO3 | Compare and order | `choice` | 90 | Compare fractions and decimals representing the same measure by finding a common representation or benchmark. |
| NO4 | Compute and estimate | `short` | 90 | Perform an operation with fractions or decimals and enter an exact equivalent or a stated rounded result. |
| NO5 | Apply operations in context | `choice` | 90 | Choose which operation and result fit a short situation with one irrelevant quantity. |
| NO6 | Apply operations in context | `choice` | 120 | Track two related changes or constraints and decide which result is reasonable using more than one operation. |

## Specific review checks

- Use comparable units and make directions or signs meaningful in context. Keep the arithmetic within the allowed tools.
- Check distractors for sign mistakes, place-value shifts, numerator or denominator reversals, and irrelevant values. Verify that different methods produce the same canonical result.
- Specify exact versus rounded answers. Accept only supported equivalents and confirm any fractions or decimal forms in the scorer.

Start with these private sources and check the pretest, full practice test and related lessons for other examples. [01 Number Sense and Problem Solving](../../keep/library/Math%20Questions/01%20Number%20Sense%20and%20Problem%20Solving.md) · [02 Decimals and Fractions](../../keep/library/Math%20Questions/02%20Decimals%20and%20Fractions.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/math-number-operations/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/math-number-operations/runs/<run-id>/bank"` after replacing `<run-id>`.

Follow the [blind review procedure](../REVIEW.md). Send only learner materials and allowed tools to a fresh reviewer. Record their solution, shortest defensible route and necessary evidence before revealing the brief or key. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, reasoning steps, inputs combined, passage or visual dependence, app or grading check, and repair status. Report structural fidelity separately from first-pass usability. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
