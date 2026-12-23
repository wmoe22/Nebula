# Pilot evaluating scientific evidence in Science

Use the [Science architecture](../../questionbank/ged_original/SCIENCE_TASKS.md) for new Science production. Plan the content topic, scientific practice and depth together.

Run one isolated practice pilot for subject `science` and skill `scientific-evidence`. Measure whether learners can connect a claim or prediction to evidence and identify the limits of a conclusion.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). For supervised authoring, follow the [author instructions](../AUTHOR.md) and study all eligible examples for each assigned task. Keep keys and comparison reports out of the [supervisor’s](../SUPERVISOR.md) blind solve. Preserve any separate frozen experiment protocol.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. The format mix is 6 choice. Use short original passages, described models, or compact evidence summaries. Track life, physical, and Earth and space science contexts separately from skill.

| Slot | Reasoning task | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | ---: | --- |
| SE1 | Connect evidence to a claim | `choice` | 60 | Select the observation directly relevant to a stated claim. |
| SE2 | Evaluate a conclusion or prediction | `choice` | 60 | Choose a conclusion that follows from a short observation set. |
| SE3 | Connect evidence to a claim | `choice` | 90 | Compare two pieces of evidence and choose which better addresses a specific competing claim. |
| SE4 | Evaluate a conclusion or prediction | `choice` | 90 | Use a supplied model or relationship to identify a prediction within its stated conditions. |
| SE5 | Identify a limitation | `choice` | 90 | Explain why a design or observation leaves one plausible alternative explanation open. |
| SE6 | Identify a limitation | `choice` | 120 | Compare multiple observations, including conflicting evidence, and select the most defensible qualified conclusion. |

## Specific review checks

- For SE4, test each model restriction separately. For SE5, compare alternative explanations for the specific claim. For SE6, make the learner reconcile conflicting observations and justify the causal limit. Check whether generic cautious wording gives away the key.
- In SE5, distinguish net differences from claims about individual outcomes. Make the proposed mechanism matter to the answer. For SE6, hide the design description separately from the numerical data. If one causal statement is always true or repeated in every option, the reader can skip the design. Use plausible competing factors and test whether swapping the controlled factor changes the key. Avoid supplying the direction if the learner must infer it.
- Distinguish observations, explanations, and predictions. Cite the specific evidence supporting each key in the reviewer notes.
- Supply the science facts needed for the reasoning, and record provenance for externally grounded factual claims. Label fictional instructional studies clearly.
- Use plausible alternatives that overgeneralize, confuse correlation with cause, or rely on an unstated premise.

Start with these private sources and check the pretest, full practice test and related lessons for other examples. [Science Practices](../../keep/library/Science%20Questions/Science%20Practices.md) · [Life Science](../../keep/library/Science%20Questions/Life%20Science.md) · [Physical Science](../../keep/library/Science%20Questions/Physical%20Science.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/sci-scientific-evidence/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/sci-scientific-evidence/runs/<run-id>/bank"` after replacing `<run-id>`.

Follow the [blind review procedure](../REVIEW.md). Send only learner materials and allowed tools to a fresh reviewer. Record their solution, shortest defensible route and necessary evidence before revealing the brief or key. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, reasoning steps, inputs combined, passage or visual dependence, app or grading check, and repair status. Report structural fidelity separately from first-pass usability. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
