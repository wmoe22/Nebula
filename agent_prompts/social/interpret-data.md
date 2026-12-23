# Pilot interpreting social studies data in Social Studies

Use the [Social Studies architecture](../../questionbank/ged_original/SOCIAL_STUDIES_TASKS.md) for new production. Verify provenance and source-dependent reasoning.

Run one isolated practice pilot for subject `socialStudies` and skill `interpret-data`. Measure interpretation of rates, trends, comparisons, maps, and other evidence in social studies contexts.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). For supervised authoring, follow the [author instructions](../AUTHOR.md) and study all eligible examples for each assigned task. Keep keys and comparison reports out of the [supervisor’s](../SUPERVISOR.md) blind solve. Preserve any separate frozen experiment protocol.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. The format mix is 4 choice, 2 short. Allow a basic calculator for numeric items. Include an original chart or map and a compact labeled table. Track the context, such as history, civics, economics, or geography.

| Slot | Reasoning task | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | ---: | --- |
| ID1 | Read data | `choice` | 60 | Identify the value, group, or location shown on a clearly labeled display. |
| ID2 | Read data | `short` | 60 | Read one numeric value or difference from a labeled table and state the unit. |
| ID3 | Compare groups or trends | `choice` | 90 | Use more than one observation to compare a trend or a change between groups. |
| ID4 | Compare groups or trends | `short` | 90 | Calculate a numeric difference or rate using the correct baseline or population. |
| ID5 | Assess a claim against data | `choice` | 90 | Select the statement supported by the display for the stated period or geography. |
| ID6 | Assess a claim against data | `choice` | 120 | Compare absolute values and rates across groups with different totals, then evaluate a conclusion. |

## Specific review checks

- For a comparison across time, hide each required time point in turn. If the remaining information still singles out the key, revise the choices. Include plausible alternatives with the same final leader and different starting gaps.
- Label dates, units, population, geographic boundaries, and the baseline where relevant. Verify the display and text description against the underlying data.
- Distinguish totals, proportions, and percentage-point changes. Check the denominator and the rounding before accepting the key.
- Record the source for historical or civic data. Label invented examples as instructional data. Keep inferences within the periods and groups shown.

Start with these private sources and check the pretest, full practice test and related lessons for other examples. [Economics](../../keep/library/Social%20Studies%20Questions/Economics.md) · [Geography and the World](../../keep/library/Social%20Studies%20Questions/Geography%20and%20the%20World.md) · [Social Studies Practices](../../keep/library/Social%20Studies%20Questions/Social%20Studies%20Practices.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/social-interpret-data/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/social-interpret-data/runs/<run-id>/bank"` after replacing `<run-id>`.

Follow the [blind review procedure](../REVIEW.md). Send only learner materials and allowed tools to a fresh reviewer. Record their solution, shortest defensible route and necessary evidence before revealing the brief or key. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, reasoning steps, inputs combined, passage or visual dependence, app or grading check, and repair status. Report structural fidelity separately from first-pass usability. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
