# Pilot scientific quantitative reasoning in Science

Use the [Science architecture](../../questionbank/ged_original/SCIENCE_TASKS.md) for new Science production. Plan the content topic, scientific practice and depth together.

Run one isolated practice pilot for subject `science` and skill `quantitative-reasoning`. Measure choosing measurements, carrying out a calculation, and interpreting its scientific meaning and units.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). For supervised authoring, follow the [author instructions](../AUTHOR.md) and study all eligible examples for each assigned task. Keep keys and comparison reports out of the [supervisor’s](../SUPERVISOR.md) blind solve. Preserve any separate frozen experiment protocol.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. The format mix is 2 short, 4 choice. Allow a basic calculator. Supply any specialized formula and constants required by the task.

| Slot | Reasoning task | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | ---: | --- |
| QR1 | Calculate using measurements | `short` | 60 | Calculate a single rate or proportion from two explicitly stated measurements. |
| QR2 | Interpret a number and unit | `choice` | 60 | Identify what a given measurement or rate represents in the investigation. |
| QR3 | Calculate using measurements | `short` | 90 | Select relevant measurements from a labeled table and calculate with an explicit unit conversion or rounding rule. |
| QR4 | Apply a quantitative relation | `choice` | 90 | Use a supplied formula and select the result with the correct units. |
| QR5 | Interpret a number and unit | `choice` | 90 | Compare two measurements or rates on a common basis and choose the supported conclusion. |
| QR6 | Apply a quantitative relation | `choice` | 120 | Combine two steps from supplied measurements or relationships to compare outcomes under a stated condition. |

## Specific review checks

- Independently recompute each result and track unit cancellation. State precision and accepted numeric equivalents.
- Check that any conversion slot actually changes units. A denominator change within the same units measures normalization.
- Keep the scientific conclusion tied to the calculation. Trace alternatives to choosing a wrong measurement, conversion, or denominator.

Start with these private sources and check the pretest, full practice test and related lessons for other examples. [Science Practices](../../keep/library/Science%20Questions/Science%20Practices.md) · [Physical Science](../../keep/library/Science%20Questions/Physical%20Science.md) · [Pretest](../../keep/library/Science%20Questions/Pretest.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/sci-quantitative-reasoning/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/sci-quantitative-reasoning/runs/<run-id>/bank"` after replacing `<run-id>`.

Follow the [blind review procedure](../REVIEW.md). Send only learner materials and allowed tools to a fresh reviewer. Record their solution, shortest defensible route and necessary evidence before revealing the brief or key. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, reasoning steps, inputs combined, passage or visual dependence, app or grading check, and repair status. Report structural fidelity separately from first-pass usability. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
