# Pilot editing and revision in Language Arts

For new Language Arts drafts, commission complete sets under the [Language Arts architecture](../../questionbank/ged_original/LANGUAGE_ARTS_SETS.md). Its passage ranges and set sizes supersede individual pilot slots for production.

Run one isolated practice pilot for subject `languageArts` and skill `editing-and-revision`. Measure improvement in clarity, organization, cohesion, and purpose while retaining the original message.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). For supervised authoring, follow the [author instructions](../AUTHOR.md) and study all eligible examples for each assigned task. Keep keys and comparison reports out of the [supervisor’s](../SUPERVISOR.md) blind solve. Preserve any separate frozen experiment protocol.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. The format mix is 5 choice, 1 dropdown. Use original short drafts with an explicit purpose, audience, or organization goal when needed.

| Slot | Reasoning task | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | ---: | --- |
| ER1 | Improve clarity | `choice` | 60 | Select a concise revision that removes redundancy while keeping the meaning. |
| ER2 | Improve cohesion | `dropdown` | 60 | Choose a transition for one marked position with a clear relationship between sentences. |
| ER3 | Improve clarity | `choice` | 90 | Revise ambiguous wording using the surrounding paragraph to preserve the intended meaning. |
| ER4 | Improve cohesion | `choice` | 90 | Choose where one sentence belongs based on its references and the paragraph's order. |
| ER5 | Revise for purpose | `choice` | 90 | Select a sentence to add, replace, or remove given a specific audience and purpose. |
| ER6 | Revise for purpose | `choice` | 120 | Compare two substantial revisions and identify the one that best meets stated organization and meaning constraints. |

## Specific review checks

- State what the revision should improve. Check that the key retains relevant facts, purpose, tense, and register.
- Use plausible wrong revisions that solve one problem while introducing a specific loss of meaning, repetition, or broken connection.
- Keep an editing item distinct from a grammar-convention item by requiring a decision about meaning, organization, or purpose.

Start with these private sources and check the pretest, full practice test and related lessons for other examples. [05 Connecting Ideas](../../keep/library/Language%20Questions/05%20Connecting%20Ideas.md) · [07 Polishing Your Writing](../../keep/library/Language%20Questions/07%20Polishing%20Your%20Writing.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/lan-editing-and-revision/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/lan-editing-and-revision/runs/<run-id>/bank"` after replacing `<run-id>`.

Follow the [blind review procedure](../REVIEW.md). Send only learner materials and allowed tools to a fresh reviewer. Record their solution, shortest defensible route and necessary evidence before revealing the brief or key. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, reasoning steps, inputs combined, passage or visual dependence, app or grading check, and repair status. Report structural fidelity separately from first-pass usability. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
