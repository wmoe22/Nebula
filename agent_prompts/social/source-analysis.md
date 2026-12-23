# Pilot source analysis in Social Studies

Use the [Social Studies architecture](../../questionbank/ged_original/SOCIAL_STUDIES_TASKS.md) for new production. Verify provenance and source-dependent reasoning.

Run one isolated practice pilot for subject `socialStudies` and skill `source-analysis`. Measure interpretation of purpose, point of view, context, and source-based inference.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). For supervised authoring, follow the [author instructions](../AUTHOR.md) and study all eligible examples for each assigned task. Keep keys and comparison reports out of the [supervisor’s](../SUPERVISOR.md) blind solve. Preserve any separate frozen experiment protocol.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. The format mix is 6 choice. Use short, attributed sources or explicitly fictional instructional documents. Supply the date, setting, and audience where they matter.

| Slot | Reasoning task | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | ---: | --- |
| SA1 | Identify purpose or point of view | `choice` | 60 | Identify the stated purpose or stance of a brief source. |
| SA2 | Identify supporting evidence | `choice` | 60 | Select the detail that supports a direct inference from one source. |
| SA3 | Identify purpose or point of view | `choice` | 90 | Infer the intended audience or point of view from the language and context. |
| SA4 | Identify supporting evidence | `choice` | 90 | Choose the evidence that best supports an inference when several choices state true details. |
| SA5 | Use sourcing information | `choice` | 90 | Use the date, role, or setting to interpret what a source can show. |
| SA6 | Use sourcing information | `choice` | 120 | Compare source context and content to decide which source is more useful for a specific historical question. |

## Specific review checks

- Record the excerpt or evidence location for each key. Give the reader enough information to distinguish purpose, bias, and audience.
- Verify attribution and dates. Identify fictional instructional writing as fictional. Historical quotations need verified provenance.
- Use alternatives grounded in the source, such as an unrelated true detail, an unsupported motive, or an incorrect audience inference.

## Check the evidence before submission

- For a writer’s position, include distractors reflecting what different people actually favor or what a proposal is supposed to accomplish. Merely changing times or numbers can turn a stance question into a detail check.
- For SA4, put the fact identifying the relevant group or period in the record. Give several true results for different groups in the same terms. Hide the record. If the question names the group and only one option mentions it, rewrite the choices.
- For SA6, compare what the records actually measure. Distinguish an event from a later sign of it, such as opening a service and recording its first user. Check whether each date or baseline needed is available. Make both sources plausible from their labels.
- If both records have limitations, specify which evidence the historian needs most. For a sufficiency question, allow either, both or neither to qualify. Check population, units and dates. A record of departures alone cannot establish completed trips.
- When testing SA6 for answer cues, change one fact in each record separately while keeping choices fixed. Verify why the new answer follows. Flag any unstated assumption, even when the reader picks the expected answer. Score a sufficiency revision separately from the original ranking task.
- Ask one question both records could answer. A correct choice should explain why one record is more useful and what limits the other. If every incomplete view attracts the key, review wording cues even when each reader names a rival.
- Have a fresh reader try the stem and options, then test with attribution alone and the document bodies hidden. Record plausible alternatives and confidence. A guess that happens to match the key is weak evidence. If only one option fits without the records, repair the target. For direct evidence questions, selecting a relevant detail from the options can be the intended task.
- A date or group match can show relevance while offering weak support for a causal inference. Check changes before the event and in unaffected groups. Match the strength of the claim to those comparisons. For source usefulness, ask what each record can establish about the same historical question and why its counting rule or coverage matters.
- For paired comparisons keep the subskill fixed within SA3. Inferring the audience and inferring the writer’s position require different evidence.

Start with these private sources and check the pretest, full practice test and related lessons for other examples. [Social Studies Practices](../../keep/library/Social%20Studies%20Questions/Social%20Studies%20Practices.md) · [U.S. History](../../keep/library/Social%20Studies%20Questions/U.S.%20History.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/social-source-analysis/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/social-source-analysis/runs/<run-id>/bank"` after replacing `<run-id>`.

Follow the [blind review procedure](../REVIEW.md). Send only learner materials and allowed tools to a fresh reviewer. Record their solution, shortest defensible route and necessary evidence before revealing the brief or key. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, reasoning steps, inputs combined, passage or visual dependence, app or grading check, and repair status. Report structural fidelity separately from first-pass usability. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
