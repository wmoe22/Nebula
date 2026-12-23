# Pilot experimental design in Science

Use the [Science architecture](../../questionbank/ged_original/SCIENCE_TASKS.md) for new Science production. Plan the content topic, scientific practice and depth together.

Run one isolated practice pilot for subject `science` and skill `experimental-design`. Test whether learners can identify variables, judge a comparison, and improve a study using the information supplied.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). For supervised authoring, follow the [author instructions](../AUTHOR.md) and study all eligible examples for each assigned task. Keep keys and comparison reports out of the [supervisor’s](../SUPERVISOR.md) blind solve. Preserve any separate frozen experiment protocol.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. The format mix is 6 choice. Use safe everyday or classroom contexts. Supply the scientific background the reasoning requires and identify the outcome measured.

| Slot | Reasoning task | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | ---: | --- |
| ED1 | Identify a design element | `choice` | 60 | Identify the one variable intentionally changed in a short investigation. |
| ED2 | Identify a design element | `choice` | 60 | Identify a measured outcome or comparison condition from the stated method. |
| ED3 | Evaluate a comparison | `choice` | 90 | Select the comparison that tests one variable while holding the relevant conditions constant. |
| ED4 | Evaluate a comparison | `choice` | 90 | Identify a specific confound, sampling limitation, or measurement problem in a supplied method. |
| ED5 | Improve an investigation | `choice` | 90 | Choose a realistic change that addresses a stated weakness while keeping the intended question measurable. |
| ED6 | Improve an investigation | `choice` | 120 | Compare two candidate procedures and select the one that best isolates a defined effect under a practical constraint. |

## Specific review checks

- Name the manipulated, measured, and controlled variables in the review evidence where applicable. Ensure the design supports the inference in the key.
- Trace distractors to an identified method flaw, such as changing two factors or switching the outcome measure. Keep options at comparable detail.
- Use independently authored examples from benign settings. Mark invented measurements as instructional data and avoid implying causal certainty for observational evidence.

Start with these private sources and check the pretest, full practice test and related lessons for other examples. [Science Practices](../../keep/library/Science%20Questions/Science%20Practices.md) · [Pretest](../../keep/library/Science%20Questions/Pretest.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/sci-experimental-design/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/sci-experimental-design/runs/<run-id>/bank"` after replacing `<run-id>`.

Follow the [blind review procedure](../REVIEW.md). Send only learner materials and allowed tools to a fresh reviewer. Record their solution, shortest defensible route and necessary evidence before revealing the brief or key. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, reasoning steps, inputs combined, passage or visual dependence, app or grading check, and repair status. Report structural fidelity separately from first-pass usability. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
