# Pilot algebraic expressions in Math

Use the [Math task architecture](../../questionbank/ged_original/MATH_TASKS.md) for new Math production. Preserve the separate unit-rate benchmark hold.

Run one isolated practice pilot for subject `math` and skill `algebraic-expressions`. Measure translation, substitution, and simplification while preserving the meaning of the original quantities.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). For supervised authoring, follow the [author instructions](../AUTHOR.md) and study all eligible examples for each assigned task. Keep keys and comparison reports out of the [supervisor’s](../SUPERVISOR.md) blind solve. Preserve any separate frozen experiment protocol.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. The format mix is 4 choice, 2 short. Use text notation the app can render. Supply variable meanings and any notation needed by the learner.

| Slot | Reasoning task | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | ---: | --- |
| AE1 | Translate to an expression | `choice` | 60 | Represent a relationship with a variable and one operation. |
| AE2 | Evaluate an expression | `short` | 60 | Substitute a stated value into a short expression and report a number. |
| AE3 | Translate to an expression | `choice` | 90 | Represent a fixed amount plus a variable amount. Make the units of each term clear. |
| AE4 | Evaluate an expression | `short` | 90 | Substitute values with a meaningful negative sign, parentheses, or an exponent and use the correct order of operations. |
| AE5 | Simplify or identify equivalence | `choice` | 90 | Distribute a factor and combine like terms in an expression. |
| AE6 | Simplify or identify equivalence | `choice` | 120 | Select an equivalent expression after two structural steps, such as distributing a negative factor and collecting terms. |

## Specific review checks

- Verify symbolic choices algebraically. Check sample substitutions as a secondary check against equivalent distractors.
- Make each wrong expression follow a plausible distribution, sign, exponent, or order-of-operations mistake.
- Use numeric short answers for the current scorer. Use choice when the expected evidence is an equivalent symbolic expression.

Start with these private sources and check the pretest, full practice test and related lessons for other examples. [05 Algebra Basics, Expressions, and Polynomials](../../keep/library/Math%20Questions/05%20Algebra%20Basics%2C%20Expressions%2C%20and%20Polynomials.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/math-algebraic-expressions/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/math-algebraic-expressions/runs/<run-id>/bank"` after replacing `<run-id>`.

Follow the [blind review procedure](../REVIEW.md). Send only learner materials and allowed tools to a fresh reviewer. Record their solution, shortest defensible route and necessary evidence before revealing the brief or key. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, reasoning steps, inputs combined, passage or visual dependence, app or grading check, and repair status. Report structural fidelity separately from first-pass usability. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
