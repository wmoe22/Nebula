# Pilot reading evidence in Language Arts

For new Language Arts drafts, commission complete sets under the [Language Arts architecture](../../questionbank/ged_original/LANGUAGE_ARTS_SETS.md). Its passage ranges and set sizes supersede individual pilot slots for production.

Run one isolated practice pilot for subject `languageArts` and skill `reading-evidence`. Measure reading comprehension through evidence from original informational and literary passages.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). For supervised authoring, follow the [author instructions](../AUTHOR.md) and study all eligible examples for each assigned task. Keep keys and comparison reports out of the [supervisor’s](../SUPERVISOR.md) blind solve. Preserve any separate frozen experiment protocol.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. The format mix is 6 choice. Use original passages with accessible English and preserve meaningful reading demand. Use fresh scenarios and keep any deliberately shared passage identical across linked items.

| Slot | Reasoning task | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | ---: | --- |
| RE1 | Identify the central idea | `choice` | 60 | Choose the main point of a short informational text from the entire passage. |
| RE2 | Find supporting evidence | `choice` | 60 | Select the detail that directly supports a stated claim. |
| RE3 | Identify the central idea | `choice` | 90 | Distinguish a central idea from a true but narrower detail in a multi-paragraph text. |
| RE4 | Infer from evidence | `choice` | 90 | Infer a character motive, situation, or relationship from details in an original literary passage. |
| RE5 | Find supporting evidence | `choice` | 90 | Choose the strongest evidence for an inference where several options quote true details. |
| RE6 | Infer from evidence | `choice` | 120 | Integrate evidence from two parts of a text to choose an inference about implication, purpose, or character development. |

## Specific review checks

- Wait for the author to finish. Freeze the submission and check learner fields against that exact revision before sending packets. Record any later edit separately.
- Give a fresh reviewer just the stems and options in randomized order. Ask for a forced choice, the cue, and a plausible rival. Separate a justified answer from a guess. For RE2 the options themselves can legitimately supply direct evidence.
- For RE1 and RE3 include competing summaries of comparable breadth. Avoid making the key the only choice that connects a problem to an outcome.
- For RE5, use several accurate, similar-length quotations. Require context to connect one quotation to the relevant actor, event or condition. If the stem and a single quote settle it, revise.
- For RE6, hide each scene in turn. For each half alone identify an alternative that remains plausible. Both scenes together must rule those rivals out. A key that merely mentions both events is insufficient.
- Check whether a scene on its own strongly contradicts the joint interpretation. Record which clue resolves each distinction. A high-confidence wrong answer from a single scene may expose conflicting evidence.

- In two-scene questions test the broadest option first. If it explains either scene on its own while the alternatives are narrow descriptions, give competing interpretations comparable breadth. Record exactly which rival survives each scene and why the other scene rules it out.
- Record the exact passage lines or paragraph numbers supporting each key. The blind reviewer must be able to locate them.
- Build wrong choices from overbroad inferences, secondary details, and plausible readings the text contradicts or fails to support.
- Identify which details must be combined. Check that outside knowledge or a repeated phrase does not decide a reading item.

Start with these private sources and check the pretest, full practice test and related lessons for other examples. [02 Analyzing Nonfiction and Informational Text](../../keep/library/Language%20Questions/02%20Analyzing%20Nonfiction%20and%20Informational%20Text.md) · [03 Interpreting Fiction](../../keep/library/Language%20Questions/03%20Interpreting%20Fiction.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/lan-reading-evidence/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/lan-reading-evidence/runs/<run-id>/bank"` after replacing `<run-id>`.

Follow the [blind review procedure](../REVIEW.md). Send only learner materials and allowed tools to a fresh reviewer. Record their solution, shortest defensible route and necessary evidence before revealing the brief or key. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, reasoning steps, inputs combined, passage or visual dependence, app or grading check, and repair status. Report structural fidelity separately from first-pass usability. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
