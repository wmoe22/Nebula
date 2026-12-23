# Pilot grammar and usage in Language Arts

For new Language Arts drafts, commission complete sets under the [Language Arts architecture](../../questionbank/ged_original/LANGUAGE_ARTS_SETS.md). Its passage ranges and set sizes supersede individual pilot slots for production.

Run one isolated practice pilot for subject `languageArts` and skill `grammar-and-usage`. Measure standard written English conventions in realistic sentences and short passages.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). For supervised authoring, follow the [author instructions](../AUTHOR.md) and study all eligible examples for each assigned task. Keep keys and comparison reports out of the [supervisor’s](../SUPERVISOR.md) blind solve. Preserve any separate frozen experiment protocol.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. The format mix is 4 choice, 2 dropdown. Use original workplace, community, or informational text. Include enough preceding and following context for the target choice.

| Slot | Reasoning task | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | ---: | --- |
| GU1 | Apply a convention | `choice` | 60 | Select the correct subject-verb or pronoun agreement in a clear context. |
| GU2 | Apply a convention | `dropdown` | 60 | Choose one correct punctuation or capitalization form for a single marked place. |
| GU3 | Resolve a context-dependent form | `choice` | 90 | Use the sentence or surrounding text to choose the correct verb tense or pronoun reference. |
| GU4 | Resolve a context-dependent form | `dropdown` | 90 | Choose the word or form that preserves usage and meaning in the supplied context. |
| GU5 | Edit a sentence boundary | `choice` | 90 | Correct a fragment, run-on sentence, or comma splice while preserving the sentence's intended meaning. |
| GU6 | Edit a sentence boundary | `choice` | 120 | Resolve a sentence-boundary or modifier issue for a longer sentence under a clearly stated meaning constraint. |

## Specific review checks

- Test the stated convention in standard written English. Avoid grading legitimate style choices as grammatical errors.
- For a dropdown, show one uniquely marked position and choice text that fits directly into it. Verify the complete sentence after insertion.
- Keep choices comparable in wording and test one primary issue. A wrong choice should instantiate an identifiable error.

Start with these private sources and check the pretest, full practice test and related lessons for other examples. [04 Writing Effective Sentences](../../keep/library/Language%20Questions/04%20Writing%20Effective%20Sentences.md) · [08 Using Grammar Correctly](../../keep/library/Language%20Questions/08%20Using%20Grammar%20Correctly.md) · [09 Using Writing Mechanics](../../keep/library/Language%20Questions/09%20Using%20Writing%20Mechanics.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/lan-grammar-and-usage/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/lan-grammar-and-usage/runs/<run-id>/bank"` after replacing `<run-id>`.

Follow the [blind review procedure](../REVIEW.md). Send only learner materials and allowed tools to a fresh reviewer. Record their solution, shortest defensible route and necessary evidence before revealing the brief or key. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, reasoning steps, inputs combined, passage or visual dependence, app or grading check, and repair status. Report structural fidelity separately from first-pass usability. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
