# Pilot linear equations and inequalities in Math

Use the [Math task architecture](../../questionbank/ged_original/MATH_TASKS.md) for new Math production. Preserve the separate unit-rate benchmark hold.

Run one isolated practice pilot for subject `math` and skill `linear-equations`. Measure building and solving linear relationships, then interpreting the result under the conditions in the prompt.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). For supervised authoring, follow the [author instructions](../AUTHOR.md) and study all eligible examples for each assigned task. Keep keys and comparison reports out of the [supervisor’s](../SUPERVISOR.md) blind solve. Preserve any separate frozen experiment protocol.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. The format mix is 4 choice, 2 short. Allow a basic calculator. Use clearly defined variables and supported text notation.

| Slot | Reasoning task | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | ---: | --- |
| LE1 | Write a linear relationship | `choice` | 60 | Identify the equation for a fixed amount and a constant amount per unit. |
| LE2 | Solve a linear equation | `short` | 60 | Find the numeric solution of a one-step linear equation. |
| LE3 | Write a linear relationship | `choice` | 90 | Translate a real minimum or maximum into a one-variable linear inequality. |
| LE4 | Solve a linear equation | `short` | 90 | Solve an equation with the variable on both sides or a distributive step and enter the numeric result. |
| LE5 | Interpret a solution | `choice` | 90 | Connect the numerical solution to a stated context, units, or allowable whole values. |
| LE6 | Interpret a solution | `choice` | 120 | Use two linear rules or a system and identify when a comparison changes under a stated constraint. |

## Specific review checks

- Substitute the answer into the original relation. Check boundary cases for inequalities and any required nonnegative or integer domain.
- Trace wrong choices to an inverse-operation error, a reversed inequality, failure to account for a fixed amount, or an invalid domain value.
- Use this brief for linear relationships. Record quadratic coverage separately under the Math taxonomy gap.

Start with these private sources and check the pretest, full practice test and related lessons for other examples. [06 Equations, Inequalities, and Functions](../../keep/library/Math%20Questions/06%20Equations%2C%20Inequalities%2C%20and%20Functions.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/math-linear-equations/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/math-linear-equations/runs/<run-id>/bank"` after replacing `<run-id>`.

Follow the [blind review procedure](../REVIEW.md). Send only learner materials and allowed tools to a fresh reviewer. Record their solution, shortest defensible route and necessary evidence before revealing the brief or key. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, reasoning steps, inputs combined, passage or visual dependence, app or grading check, and repair status. Report structural fidelity separately from first-pass usability. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
