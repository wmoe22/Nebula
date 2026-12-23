# Pilot geometry and measurement in Math

Run one isolated practice pilot for subject `math` and skill `geometry-measurement`. Measure choosing relevant dimensions and formulas, determining a measure, and interpreting units or constraints.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). Give the author the abstract slot brief and the bank fields. Keep reference questions and keys in the reviewer context.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. The mix is 2 easy, 3 medium, 1 hard, with 4 choice, 2 short. Allow a basic calculator. Give the relevant formula in the prompt where the slot depends on formula access. Record that access for the reviewer.

| Slot | Reasoning task | Difficulty | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | --- | ---: | --- |
| GM1 | Use measurements | easy | `choice` | 60 | Choose a relevant measure or unit for a stated task such as covering a floor or enclosing a space. |
| GM2 | Use measurements | easy | `short` | 60 | Compute one perimeter or area from explicit dimensions and enter the result. |
| GM3 | Choose a formula | medium | `choice` | 90 | Select an applicable area, volume, or perimeter calculation from a labeled diagram. |
| GM4 | Choose a formula | medium | `short` | 90 | Use the stated formula with simple dimensions and one necessary unit conversion. |
| GM5 | Interpret a geometric constraint | medium | `choice` | 90 | Infer a required missing dimension from an explicitly stated geometric relationship. |
| GM6 | Interpret a geometric constraint | hard | `choice` | 120 | Combine or subtract component measures of a composite figure under a stated context. |

## Specific review checks

- Use original diagrams with each essential dimension and unit visible. Describe the arrangement and dimensions in text. State when the diagram is not to scale.
- Recompute the measure independently. Check squared and cubed units, mixed units, radius versus diameter, relevant rounding, and whether a diagram implies any unstated relationship.
- Use wrong choices that come from a specific geometric error, such as using perimeter where area is required. Give any approximation for pi needed by the item.

Use this private material for editorial calibration. [07 Geometry](../../questionbank/Math%20Questions/07%20Geometry.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/math-geometry-measurement/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/math-geometry-measurement/runs/<run-id>/bank"` after replacing `<run-id>`.

Have an independent reviewer solve each item and estimate difficulty before seeing the key or assigned label. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, intended and reviewed difficulty, app or grading check, and repair status. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
