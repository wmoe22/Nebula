# Pilot extended response in Language Arts

For new Language Arts drafts, commission complete sets under the [Language Arts architecture](../../questionbank/ged_original/LANGUAGE_ARTS_SETS.md). Its passage ranges and set sizes supersede individual pilot slots for production.

Run one isolated practice pilot for subject `languageArts` and skill `extended-response`. Measure how a learner evaluates competing arguments and uses evidence in a coherent written response.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). For supervised authoring, follow the [author instructions](../AUTHOR.md) and study all eligible examples for each assigned task. Keep keys and comparison reports out of the [supervisor’s](../SUPERVISOR.md) blind solve. Preserve any separate frozen experiment protocol.

## Batch and slots

Submit 2 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. The format mix is 2 essay. Use two independently authored paired-text tasks. Use 2,700 seconds as the practice planning estimate for each essay. The response uses rubric-guided self-review.

| Slot | Reasoning task | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | ---: | --- |
| XR1 | Evaluate competing evidence | `essay` | 2700 | Use two short texts on the same issue. Ask the learner to evaluate the arguments and defend a conclusion with specific evidence from both. |
| XR2 | Address a competing interpretation | `essay` | 2700 | Use a different original text pair with a meaningful tradeoff in evidence. Ask the learner to address a counterargument while developing a source-supported position. |

## Specific review checks

- Give both positions enough substance for different defensible responses. Identify the exact task and expected use of evidence without prescribing a thesis.
- Record a model response in solution.answer and transparent rubric guidance in solution.explanation. Leave solution.accepted unset. Assess reasoning and evidence, development and organization, and clarity of language.
- Have the independent reviewer plan or write their own response and show how another defensible position could meet the rubric. Review rubric application before reading the model response.
- Verify both passages and the response editor at phone width. Check that the application presents rubric self-review. Numeric key scoring applies to other formats.

Start with these private sources and check the pretest, full practice test and related lessons for other examples. [06 Writing About Text](../../keep/library/Language%20Questions/06%20Writing%20About%20Text.md) · [Pretest](../../keep/library/Language%20Questions/Pretest.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/lan-extended-response/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/lan-extended-response/runs/<run-id>/bank"` after replacing `<run-id>`.

Follow the [blind review procedure](../REVIEW.md). Send only learner materials and allowed tools to a fresh reviewer. Record their solution, shortest defensible route and necessary evidence before revealing the brief or key. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, reasoning steps, inputs combined, passage or visual dependence, app or grading check, and repair status. Report structural fidelity separately from first-pass usability. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
