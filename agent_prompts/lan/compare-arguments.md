# Pilot comparing arguments in Language Arts

For new Language Arts drafts, commission complete sets under the [Language Arts architecture](../../questionbank/ged_original/LANGUAGE_ARTS_SETS.md). Its passage ranges and set sizes supersede individual pilot slots for production.

Run one isolated practice pilot for subject `languageArts` and skill `compare-arguments`. Measure comparison of claims, evidence, reasoning, and assumptions across original arguments.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). For supervised authoring, follow the [author instructions](../AUTHOR.md) and study all eligible examples for each assigned task. Keep keys and comparison reports out of the [supervisor’s](../SUPERVISOR.md) blind solve. Preserve any separate frozen experiment protocol.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. The format mix is 6 choice. Use short paired texts on a common issue. Clearly attribute claims and provide the evidence necessary to answer.

| Slot | Reasoning task | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | ---: | --- |
| CA1 | Compare claims | `choice` | 60 | Identify a stated disagreement between two speakers or passages. |
| CA2 | Evaluate support | `choice` | 60 | Choose which supplied detail most directly supports one stated claim. |
| CA3 | Compare claims | `choice` | 90 | Distinguish a shared conclusion from a different rationale or assumption. |
| CA4 | Evaluate support | `choice` | 90 | Compare the relevance or sufficiency of two pieces of evidence for a specific claim. |
| CA5 | Assess reasoning | `choice` | 90 | Identify a specific unsupported step or assumption in an argument. |
| CA6 | Assess reasoning | `choice` | 120 | Use both arguments to decide which response or added evidence would address a stated weakness. |

## Specific review checks

- Give each argument a substantive position and credible reasoning. Tie the key to evidence and a named evaluation criterion.
- Distinguish factual accuracy, relevance, sufficiency, and strength of support. Make the prompt clear about which judgment the learner makes.
- Have the reviewer cite both passages for paired-text keys. Avoid making the key depend on agreement with one viewpoint.

Start with these private sources and check the pretest, full practice test and related lessons for other examples. [02 Analyzing Nonfiction and Informational Text](../../keep/library/Language%20Questions/02%20Analyzing%20Nonfiction%20and%20Informational%20Text.md) · [06 Writing About Text](../../keep/library/Language%20Questions/06%20Writing%20About%20Text.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/lan-compare-arguments/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/lan-compare-arguments/runs/<run-id>/bank"` after replacing `<run-id>`.

Follow the [blind review procedure](../REVIEW.md). Send only learner materials and allowed tools to a fresh reviewer. Record their solution, shortest defensible route and necessary evidence before revealing the brief or key. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, reasoning steps, inputs combined, passage or visual dependence, app or grading check, and repair status. Report structural fidelity separately from first-pass usability. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
