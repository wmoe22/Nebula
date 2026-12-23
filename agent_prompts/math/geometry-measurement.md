# Pilot geometry and measurement in Math

Use the [Math task architecture](../../questionbank/ged_original/MATH_TASKS.md) for new Math production. Preserve the separate unit-rate benchmark hold.

Run one isolated practice pilot for subject `math` and skill `geometry-measurement`. Measure choosing relevant dimensions and formulas, determining a measure, and interpreting units or constraints.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). For supervised authoring, follow the [author instructions](../AUTHOR.md) and study all eligible examples for each assigned task. Keep keys and comparison reports out of the [supervisor’s](../SUPERVISOR.md) blind solve. Preserve any separate frozen experiment protocol.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. The format mix is 4 choice, 2 short. Allow a basic calculator. Give the relevant formula in the prompt where the slot depends on formula access. Record that access for the reviewer.

| Slot | Reasoning task | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | ---: | --- |
| GM1 | Use measurements | `choice` | 60 | Choose a relevant measure or unit for a stated task such as covering a floor or enclosing a space. |
| GM2 | Use measurements | `short` | 60 | Compute one perimeter or area from explicit dimensions and enter the result. |
| GM3 | Choose a formula | `choice` | 90 | Select an applicable area, volume, or perimeter calculation from a labeled diagram. |
| GM4 | Choose a formula | `short` | 90 | Use the stated formula with simple dimensions and one necessary unit conversion. |
| GM5 | Interpret a geometric constraint | `choice` | 90 | Infer a required missing dimension from an explicitly stated geometric relationship. |
| GM6 | Interpret a geometric constraint | `choice` | 120 | Combine or subtract component measures of a composite figure under a stated context. |

## Specific review checks

- Use original diagrams with each essential dimension and unit visible. Describe the arrangement and dimensions in text. State when the diagram is not to scale.
- Recompute the measure independently. Check squared and cubed units, mixed units, radius versus diameter, relevant rounding, and whether a diagram implies any unstated relationship.
- Use wrong choices that come from a specific geometric error, such as using perimeter where area is required. Give any approximation for pi needed by the item.

Start with these private sources and check the pretest, full practice test and related lessons for other examples. [07 Geometry](../../keep/library/Math%20Questions/07%20Geometry.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/math-geometry-measurement/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/math-geometry-measurement/runs/<run-id>/bank"` after replacing `<run-id>`.

Follow the [blind review procedure](../REVIEW.md). Send only learner materials and allowed tools to a fresh reviewer. Record their solution, shortest defensible route and necessary evidence before revealing the brief or key. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, reasoning steps, inputs combined, passage or visual dependence, app or grading check, and repair status. Report structural fidelity separately from first-pass usability. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
