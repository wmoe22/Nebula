# Pilot civic evidence in Social Studies

Use the [Social Studies architecture](../../questionbank/ged_original/SOCIAL_STUDIES_TASKS.md) for new production. Verify provenance and source-dependent reasoning.

Run one isolated practice pilot for subject `socialStudies` and skill `civic-evidence`. Test applying a civic principle and interpreting evidence about an institution, policy, or public argument.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). For supervised authoring, follow the [author instructions](../AUTHOR.md) and study all eligible examples for each assigned task. Keep keys and comparison reports out of the [supervisor’s](../SUPERVISOR.md) blind solve. Preserve any separate frozen experiment protocol.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. The format mix is 6 choice. Use verified, stable civic facts and clearly stated scenarios. Supply the principle or excerpt when the task is application or interpretation.

| Slot | Reasoning task | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | ---: | --- |
| CE1 | Apply a civic concept | `choice` | 60 | Match a described action to a civic institution or principle defined by the stimulus. |
| CE2 | Interpret a policy or institution | `choice` | 60 | Read a short civic text and identify which responsibility or action it assigns. |
| CE3 | Apply a civic concept | `choice` | 90 | Identify which action illustrates a stated limit, responsibility, or check within a scenario. |
| CE4 | Interpret a policy or institution | `choice` | 90 | Compare two described roles and determine which one has the stated authority in the given context. |
| CE5 | Evaluate a civic claim | `choice` | 90 | Select the supplied evidence that directly supports or challenges a specific policy claim. |
| CE6 | Evaluate a civic claim | `choice` | 120 | Compare two policy arguments and select the conclusion supported by their evidence and stated decision criterion. |

## Specific review checks

- Specify the relevant institution, level of government, or jurisdiction. Check factual claims and record their provenance.
- Make the evidence criterion explicit. Judge whether evidence supports the claim without requiring the learner to agree with a policy preference.
- Use alternatives that confuse roles, jurisdictions, or evidence. Avoid making general political familiarity a hidden requirement.

Start with these private sources and check the pretest, full practice test and related lessons for other examples. [Civics and Government](../../keep/library/Social%20Studies%20Questions/Civics%20and%20Government.md) · [Social Studies Practices](../../keep/library/Social%20Studies%20Questions/Social%20Studies%20Practices.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/social-civic-evidence/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/social-civic-evidence/runs/<run-id>/bank"` after replacing `<run-id>`.

Follow the [blind review procedure](../REVIEW.md). Send only learner materials and allowed tools to a fresh reviewer. Record their solution, shortest defensible route and necessary evidence before revealing the brief or key. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, reasoning steps, inputs combined, passage or visual dependence, app or grading check, and repair status. Report structural fidelity separately from first-pass usability. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
