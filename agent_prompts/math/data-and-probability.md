# Pilot data and probability in Math

Use the [Math task architecture](../../questionbank/ged_original/MATH_TASKS.md) for new Math production. Preserve the separate unit-rate benchmark hold.

Run one isolated practice pilot for subject `math` and skill `data-and-probability`. Measure interpretation of displays, use of summary statistics, and probability reasoning with explicitly defined data.

Read the [workspace handoff](../README.md), [GED blueprint](../../questionbank/ged_original/BLUEPRINT.md), [generation plan](../../questionbank/ged_original/GENERATION_PILOT.md), and [item template](../../questionbank/ged_original/item_template.json). For supervised authoring, follow the [author instructions](../AUTHOR.md) and study all eligible examples for each assigned task. Keep keys and comparison reports out of the [supervisor’s](../SUPERVISOR.md) blind solve. Preserve any separate frozen experiment protocol.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. The format mix is 4 choice, 2 short. Allow a basic calculator. Include one original chart and one compact labeled table. Use a supplied formula if a calculation requires one outside the brief.

| Slot | Reasoning task | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | ---: | --- |
| DP1 | Read data | `choice` | 60 | Read one value from a labeled chart and match the value to the correct category and unit. |
| DP2 | Summarize data | `short` | 60 | Calculate a stated summary such as a mean or range for a small set. |
| DP3 | Read data | `choice` | 90 | Make a supported comparison after reading multiple groups or observations from one display. |
| DP4 | Summarize data | `short` | 90 | Find a numerical mean, median, or range from a compact table and use the correct observations. |
| DP5 | Reason about probability | `choice` | 90 | Identify the probability of an event from an explicitly defined finite set of equally likely outcomes. |
| DP6 | Reason about probability | `choice` | 120 | Compare event probabilities across groups with different totals and choose the supported conclusion. |

## Specific review checks

- For a probability task requiring two events, hide each event in turn and keep the options fixed. Test whether the remaining event alone identifies the key, including by bounding the joint probability. For example, if P(A) is 0.2, only 0.1 survives among 0.1, 0.3, 0.4 and 0.5 for P(A and B). Record a surviving rival for each omission or flag a demonstrated one-event solution as `bypass` even when the key is correct.

- For multiple-choice medians, hide the data and inspect the options. A lone decimal or an answer bracketed by two obvious middle values can signal the intended operation. Check whether an alternative result from a realistic wrong method can share that format. Keep all wrong answers plausible.
- For frequency-table medians, compare the correct value with the middle category, the count in the middle row, the median of the count column and the mode. Avoid coincidences that reward using the wrong column. For changing sample spaces, try retaining each original denominator separately and both together. Each shortcut should miss the key.
- For DP6 also leave each entire group unchanged, then each favorable count unchanged. Hide the favorable counts and try selecting by displayed denominators, including divisibility after simplification. Reject a unique key from totals alone. Check whether comparing only the winners saves the reader from updating both groups.
- For percentage-point choices, hide each updated favorable count separately. Enumerate feasible integer counts and round the gap once. Also hide the composition of the additions or transfer, conserving the total number of prizes for a transfer. Require a live rival in each test.
- Check chart scales, categories, units, data totals, and the text alternative against the source numbers.
- For chart lookup, check whether the shortest or tallest bar and the smallest or largest option reveal the answer without reading the scale. Choose a non-extreme target when rank alone would work.
- State the sample space and any equal-likelihood assumptions. Verify the denominator after restricting to a group.
- Trace wrong choices to choosing the wrong category, using a total in place of a proportion, or confusing the specified statistic with another measure.

Start with these private sources and check the pretest, full practice test and related lessons for other examples. [04 Data, Statistics, and Probability](../../keep/library/Math%20Questions/04%20Data%2C%20Statistics%2C%20and%20Probability.md)

## Save, verify, and report

Choose a unique run ID and save the brief, original draft bank, media, and review under `questionbank/ged_original/pilots/math-data-and-probability/runs/<run-id>/`. Put the JSON array in `bank/batches/submission.json`. Store any original PNGs in `bank/media/`. Validate from the repository root with `python3 scripts/ged_bank.py --bank "questionbank/ged_original/pilots/math-data-and-probability/runs/<run-id>/bank"` after replacing `<run-id>`.

Follow the [blind review procedure](../REVIEW.md). Send only learner materials and allowed tools to a fresh reviewer. Record their solution, shortest defensible route and necessary evidence before revealing the brief or key. Preserve the first-pass verdicts and verify the stimulus and response path at phone width. Report missing app checks as pending. Repair affected slots and verify the changes. Pause the type if the same cause survives two targeted retries.

Return one row per slot with the first-pass result, blind answer, reasoning steps, inputs combined, passage or visual dependence, app or grading check, and repair status. Report structural fidelity separately from first-pass usability. Record the author and reviewer settings, time, retries, and cost if available. Link the original submission, validator output, review, and repairs. Stop after this pilot and recommend whether the next batch is ready for approval.
