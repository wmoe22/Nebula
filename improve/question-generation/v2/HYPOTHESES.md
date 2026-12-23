# V2 · Can the question require the intended evidence without adding reading burden?

**Status:** [Science pilot complete](RESULTS.md). [Math complete](RESULTS.md#math--data-and-probability). [Reading evidence complete](RESULTS.md#language-arts--reading-evidence). [Source analysis complete](RESULTS.md#social-studies--source-analysis). The [comparison sheet](pairs.csv) freezes 24 baseline IDs, 9 affected tasks and 15 controls. Keep the sheet private. The sheet records the first attempts. Keep later confirmations in separate runs.

## Instructions shared by all four author briefs

Take the original six-slot task grid, timing, calculator allowance and format from the linked subject prompt. Copy only the abstract author instructions into a new frozen brief. Use new contexts and data. Keep the same demands on controls. Apply only the relevant change below to target slots. Do not give the author old items, keys, calibration examples or reference passages.

For each target write a private author note with the evidence required, the shortest valid route, one tempting error and why it fails. Avoid unnecessary calculations and additional prose. The learner-facing explanation should show the decisive step and how to reuse it. Keep notes outside the bank. Save original drafts and all repairs separately. Use the [review protocol](../../../agent_prompts/REVIEW.md).

| Order and brief | Change to test | What would count against it |
| --- | --- | --- |
| 1. [Scientific evidence](../../../agent_prompts/sci/scientific-evidence.md) | SE4 requires checking each model condition. SE5 distinguishes a competing explanation about this claim from a generic limitation. SE6 balances cautious language and requires both data sets. | A solver can choose the only cautious statement without the data, or readability falls. |
| 2. [Data and probability](../../../agent_prompts/math/data-and-probability.md) | DP4 separates the middle category from the median. DP6 requires updating relevant totals before comparing probabilities. | The ignoring-counts or unchanged-denominator shortcut still earns credit. |
| 3. [Reading evidence](../../../agent_prompts/lan/reading-evidence.md) | RE5 uses plausible details about the same topic. RE6 requires explaining how a later action changes interpretation of an earlier action. | Word overlap or the final sentence suffices. |
| 4. [Source analysis](../../../agent_prompts/social/source-analysis.md) | SA4 contrasts relevant evidence with the wrong scope. SA6 compares a narrow firsthand record with a broader indirect one. | Source label alone wins, or outside historical knowledge is needed. |

For this comparative experiment use one new item per slot. The separate [confirmation plan](../../../agent_prompts/PRODUCTION.md) uses two or three fresh cases per affected type if repeatability remains in doubt. Do not conflate the two exercises.

## Close the loop

Use the [benchmark](../BENCHMARK.md) before revealing labels. Keep a copy of the blind decision. Record version IDs, unresolved comparisons, outcomes for target and control slots separately, time, costs if known and the assigned reviewer’s decision. Use the [iteration record](../experiments/TEMPLATE.md) before another run. Keep the smallest demonstrated improvement and stop revising cosmetic ties.
