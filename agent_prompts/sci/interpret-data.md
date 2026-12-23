# Pilot interpreting scientific data in Science

Use the [Science architecture](../../questionbank/ged_original/SCIENCE_TASKS.md) for new Science production. Plan the content topic, scientific practice and depth together.

Run one isolated practice pilot for subject `science` and skill `interpret-data`. Measure reading values, comparing trends, and drawing a bounded inference from scientific data.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). For supervised authoring, follow the [author instructions](../AUTHOR.md) and study all eligible examples for each assigned task. Keep keys and comparison reports out of the [supervisor’s](../SUPERVISOR.md) blind solve. Preserve any separate frozen experiment protocol.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. The format mix is 2 short, 4 choice. Allow a basic calculator for numeric comparisons. Use at least one original chart and one compact labeled table.

| Slot | Reasoning task | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | ---: | --- |
| ID1 | Read a value | `short` | 60 | Read one requested value from labeled rows and return the number in the stated unit. |
| ID2 | Read a value | `choice` | 60 | Identify the correct observation, category, and unit from a small display. |
| ID3 | Compare observations | `choice` | 90 | Use multiple observations to identify the stated trend, difference, or reversal. |
| ID4 | Compare observations | `short` | 90 | Find a numeric change between two explicitly identified observations and state requested precision. |
| ID5 | Draw an inference | `choice` | 90 | Choose a conclusion supported by the measured conditions and the range of the data. |
| ID6 | Draw an inference | `choice` | 120 | Reconcile a table and graph, or two graph series, to distinguish a supported inference from a plausible overclaim. |

## Specific review checks

- Check graph coordinates, labels, scales, and table entries against the source data. Provide a usable text description at phone width.
- Keep inference claims within the measured population, time span, and conditions. If uncertainty is relevant, provide interpretable evidence about it.
- Use wrong answers that switch a series, misread a scale, extrapolate, or infer causation without a design that supports it.

Start with these private sources and check the pretest, full practice test and related lessons for other examples. [Science Practices](../../keep/library/Science%20Questions/Science%20Practices.md) · [Earth and Space Science](../../keep/library/Science%20Questions/Earth%20and%20Space%20Science.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/sci-interpret-data/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/sci-interpret-data/runs/<run-id>/bank"` after replacing `<run-id>`.

Follow the [blind review procedure](../REVIEW.md). Send only learner materials and allowed tools to a fresh reviewer. Record their solution, shortest defensible route and necessary evidence before revealing the brief or key. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, reasoning steps, inputs combined, passage or visual dependence, app or grading check, and repair status. Report structural fidelity separately from first-pass usability. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
