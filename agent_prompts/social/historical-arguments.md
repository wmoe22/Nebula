# Pilot historical arguments in Social Studies

Use the [Social Studies architecture](../../questionbank/ged_original/SOCIAL_STUDIES_TASKS.md) for new production. Verify provenance and source-dependent reasoning.

Run one isolated practice pilot for subject `socialStudies` and skill `historical-arguments`. Measure comparison of accounts, assessment of historical evidence, and reasoning about events.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). For supervised authoring, follow the [author instructions](../AUTHOR.md) and study all eligible examples for each assigned task. Keep keys and comparison reports out of the [supervisor’s](../SUPERVISOR.md) blind solve. Preserve any separate frozen experiment protocol.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. The format mix is 6 choice. Use accurate historical context or clearly identified instructional scenarios. Supply source dates and enough evidence for the requested reasoning.

| Slot | Reasoning task | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | ---: | --- |
| HA1 | Compare accounts | `choice` | 60 | Identify a stated agreement or disagreement between two accounts. |
| HA2 | Evaluate evidence | `choice` | 60 | Choose the supplied detail that directly supports a claim about an event. |
| HA3 | Compare accounts | `choice` | 90 | Distinguish a difference in interpretation from a difference in the facts each account describes. |
| HA4 | Evaluate evidence | `choice` | 90 | Choose which additional source would best test a specific historical claim. |
| HA5 | Reason about related events | `choice` | 90 | Use a timeline and a stated explanation to distinguish sequence from a supported causal claim. |
| HA6 | Reason about related events | `choice` | 120 | Assess a claim across two sources and choose the conclusion that fits both the corroboration and limitations. |

## Specific review checks

- Check dates, chronology, attributed claims, and any causal language against the material provided. Make relevant historical context available within the item.
- Cite the source details behind the key. Distinguish source availability, source reliability for a particular claim, and conclusiveness of the evidence.
- Construct wrong choices from chronological reversal, unsupported causal inference, or evidence that addresses a different claim.

Start with these private sources and check the pretest, full practice test and related lessons for other examples. [U.S. History](../../keep/library/Social%20Studies%20Questions/U.S.%20History.md) · [Social Studies Practices](../../keep/library/Social%20Studies%20Questions/Social%20Studies%20Practices.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/social-historical-arguments/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/social-historical-arguments/runs/<run-id>/bank"` after replacing `<run-id>`.

Follow the [blind review procedure](../REVIEW.md). Send only learner materials and allowed tools to a fresh reviewer. Record their solution, shortest defensible route and necessary evidence before revealing the brief or key. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, reasoning steps, inputs combined, passage or visual dependence, app or grading check, and repair status. Report structural fidelity separately from first-pass usability. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
