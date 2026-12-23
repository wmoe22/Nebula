# Nebula GED editorial rubric · 2.3

Question for the editor — can a student reliably practice the intended skill with this item? Rate the original before repairing it. Save revisions as new records. Reviewers must cite the decisive evidence, especially for a low mark. Use [the blind procedure](../../agent_prompts/REVIEW.md) before seeing a key. For the current workflow the user delegated the final editorial decision to an independent AI reviewer. Record AI decisions separately from human sign-off. Historical routing labels “human review” and “human check” indicate the level of editorial attention required.

Give each criterion 0–5 points. Use the same eight criteria across subjects.

| CSV field | What earns full credit |
| --- | --- |
| accuracy | Verify premises, facts, answer, units, rounding and alternative solutions independently. |
| reasoning | The shortest defensible route requires the intended thinking. A direct task can earn 5. |
| alignment | Match GED skill, scope, tools, response format and reference expectations. Cite the closest comparison and any gaps. |
| response | Each distractor reflects a distinct plausible error. For constructed answers test equivalents and wrong responses. For essays verify fair scoring of defensible positions and the model response. |
| clarity | Natural adult language, precise instructions and readable, accessible presentation. |
| dependency | Show which evidence matters by hiding or changing it. Verify actual displays, units, descriptions and sibling clues. For standalone items verify sufficient givens and absence of hints. |
| explanation | Show why the answer follows, address likely errors and teach a reusable principle. |
| originality | Verify authentic scenarios, credible quantities and provenance. Compare wording, solution patterns and evidence order with the bank and sources. |

Use whole marks. **5** means especially strong evidence, such as a worked reverse check. **4** meets the criterion. **3** is usable with a specific limitation. **2** needs a material fix. **1** indicates major failure. **0** means the required feature is absent. Blank means unknown. Do not invent a mark when a check is pending. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. A direct task can earn full credit when it requires the intended skill. Reserve calibration for learner responses, timing and distractor selections.

Add the eight marks for an editorial score out of 40. Apply these rules in order.

| Condition | Decision |
| --- | --- |
| Confirmed critical failure | REJECT this revision regardless of points |
| Unknown mark, missing evidence or incomplete critical screen | HOLD pending evidence |
| 0–29 | REJECT |
| 30–35, any mark below 3 or a recorded first-pass repair | REPAIR |
| Otherwise passing with incomplete comparison evidence | HOLD |
| Otherwise passing with BELOW | REPAIR |
| 36–40 with all checks clear | PASS editorial review |

Use the [production comparison fields](../../questionbank/ged_original/REFERENCE_BENCHMARK.md#routine-production-comparison) on every new sheet. ABOVE and COMPARABLE clear the comparison. UNMATCHED requires a documented gap and architecture justification for editorial acceptance and never counts as reference parity. No extra points are awarded. Historical 2.0 sheets without comparison columns retain their original scoring.

Record the primary critical code and describe any others in evidence. Use `none` only after screening. Use `wrong-key`, `ambiguous`, `missing-data`, `false-claim`, `copy`, `duplicate` (including confirmed near-duplicates), `misleading-visual`, `invalid-scoring`, `wrong-skill`, `unanswerable`, `leakage` or `bypass`. Distinguish missing reviewer access (HOLD) from missing essential learner information (REJECT). A repairable material defect must score at most 2 in the affected criterion. Preserve rejected versions for diagnosis.

For a probability task requiring two events, hide each event in turn and keep the options fixed. Test whether the remaining event alone identifies the key, including by bounding the joint probability. For example, if P(A) is 0.2, only 0.1 survives among 0.1, 0.3, 0.4 and 0.5 for P(A and B). Record a surviving rival for each omission or flag a demonstrated one-event solution as `bypass` even when the key is correct.

## Evidence and reasoning review

After locking the blind solve, record the shortest defensible route in `reasoning_steps` and specific givens or knowledge in `required_inputs`. In `stimulus_dependency` describe what you hid or changed and which answer, rival or scoring requirement changed. Test each claimed essential input separately with the actual choices. Check accessible equivalents and sibling questions for leakage. For essays identify what claim loses support. Use these `dependency_result` values.

| Result | Required finding |
| --- | --- |
| essential | Removing the claimed evidence leaves a plausible rival or prevents the required response. Record the rival or missing step. |
| standalone | The intended skill needs no external stimulus. Explain why the stem supplies enough information and how you checked for shortcuts. |
| bypass | Demonstrate a reliable route that avoids the intended skill. Record the critical code bypass and reject the revision. |
| unresolved | Evidence is unavailable or the shortcut test is inconclusive. Hold an otherwise passing item. |

A correct guess alone proves nothing. An alternative solution that still exercises the skill is valid. Do not relabel an intended graph task as standalone to clear a failed removal test. Missing information in the learner version remains a critical failure.

Use a short reusable verb phrase for `reasoning_pattern`, such as “reverse a percent change”. Give equivalent routes the same phrase regardless of names, numbers, format or scenario. Review a complete batch together. Compare siblings and prior bank families manually, including differently worded routes.

The scorer groups both canonical operation IDs and exact patterns within subject after normalizing case and spaces. For each repeated item, use `repeat_reason` to explain its distinct decision or deliberate practice purpose. If the repetition is accidental, request revision. Mark confirmed near-duplicates critical. An unexplained repeat holds an otherwise passing item. This check adds no points or diversity quota. The reviewer verifies the substance of the notes. Sheets predating 2.2 retain their historical behavior.

## Run a review

Copy [review.csv](review.csv) into the run folder. Use a unique item ID per row and `new` for a fresh screen, or `pass` or `repair` for an archived decision. Fill in all eight dimensions and the evidence. Describe the shortest route in `reasoning_steps`, list the facts combined in `required_inputs` and record what depends on a passage or visual in `stimulus_dependency` (explain sufficient givens and shortcut checks for standalone tasks). Summarize these for variety. Record `structural_fidelity` separately as matched, missed or unresolved with the reason. These fields add no points. Evidence and reasoning notes are required under the checks above. Difficulty remains optional. Preserve the [first-pass rules](../../questionbank/ged_original/GENERATION_PILOT.md) independently of the numeric review route. Run `python3 scripts/ged_quality.py path/to/review.csv` from the repository root. Keep private notes out of the learner packet.

If a human review is conducted, the reviewer records name, date, exact revision, independent response, defect if any, and **accept**, **repair** or **reject** in [human-review.csv](human-review.csv). Show the learner question before the AI key and rationale. Check the actual image, accepted equivalents, explanation and closest family. Keep human decisions separate from the calculated verdict. Resolve blockers before approval. Preserve the [existing bank controls](../../questionbank/ged_original/README.md). The script cannot publish.

Use a new run folder for each revision. The default scorer requires the complete current template with unique columns and full-width rows. Use --historical only for archived sheets. Historical results cannot qualify a new submission. Only the original V1 inventory replays the frozen V1 weights. Never convert old totals into current decisions.

## One record per item revision

Use the current [review sheet](review.csv) as the coordinator's index. Record subject, skill, slot, positive revision, brief_ref and blind_ref. Use a repair_note linking the prior revision and correction after revision 1. Keep original locked reports separate until judgments are final. Link those reports instead of copying narratives.

Freeze one operation_id per underlying decision in the private plan. Use the same ID for synonymous descriptions across runs. Record the closest prior family and meaningful distinction in family_check. Compare earlier runs manually. The scorer flags repeated IDs or normalized phrasing within the sheet. For essential evidence name the surviving_rival or the missing response step for open answers. Record what changed in stimulus_dependency. For Language Arts use the [map review procedure](../../questionbank/ged_original/LANGUAGE_ARTS_SETS.md#check-a-production-set).

The extra independent review and audit fields support the [24-slot diagnostic](DIAGNOSTIC_24.md). Keep their columns on every sheet and leave inapplicable fields blank. An editorial PASS alone does not constitute diagnostic acceptance.
