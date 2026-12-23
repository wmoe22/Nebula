# Math question type rollout

Use the [Math task architecture](MATH_TASKS.md) for new Math production. Preserve the separate unit-rate benchmark hold.

**Current focus.** Prepare the percent-change pilot. The six v0.4 unit-rate drafts passed editorial and headless app checks after the figure-description fix. Reuse the briefs, drafts, and reviews as examples for later authoring. The 12-item unit-rates batch remains on hold. [Three-version pilot](pilots/math-unit-rates/RESULTS.md) · [v0.4 results](pilots/math-unit-rates/runs/v0.4-targeted/RESULTS.md)

## Deferred unit-rate reference work

The frozen benchmark has five verified anchors, covering C1, C2, C3, I2, and I4. The seven gaps below leave the reference-quality verdict pending. Resume this work when we want a full comparison with reference quality. [Frozen anchor inventory](pilots/math-unit-rates/benchmark-private/anchors.json)

| Slot | Reference still needed |
| --- | --- |
| C4 | Short answer. Identify the relevant quantities from a short scenario and calculate a unit rate. |
| P1 | Choice. Normalize two quantity pairs with the same units and compare the rates. |
| P2 | Choice. Convert units, then compare two rates. |
| P3 | Choice. Find a second, distinct problem that requires a conversion before comparing rates. |
| P4 | Short answer. Compare rates under a real constraint, such as buying whole packages, and report a numeric result. |
| I1 | Choice. Interpret what a stated rate means in its scenario. |
| I3 | Short answer. Use two observations in a labeled table to find a constant change per unit. |

When a candidate is available, save its source, PDF viewer page, question number, key, and any required figure or table. Have a reviewer solve it and confirm the match before adding it to a new benchmark version. [Reference benchmark procedure](REFERENCE_BENCHMARK.md)

## Next pilot · Percent change

Use `math` and `percent-change`. Plan one batch of **six original practice drafts**, with two per reasoning type. Use four choice items and two short answers. Use a basic calculator for all six slots and start with the time estimates below. [Generation and review plan](GENERATION_PILOT.md)

| Slot | Type | Format | Seconds | Required reasoning |
| --- | --- | --- | ---: | --- |
| PC1 | Calculate a percent change | Short | 60 | Find the change from an explicitly stated starting value and calculate its percentage of that starting value. |
| PC2 | Calculate a percent change | Choice | 90 | Select the correct starting and ending values in a compact set of labeled rows, then calculate the percent increase or decrease. |
| PC3 | Find the original amount | Choice | 90 | Recover the starting amount from the final amount and one stated percentage increase or decrease. |
| PC4 | Find the original amount | Short | 120 | Recover the starting amount after two successive percent changes. State that the second change applies to the updated amount. Use clean numbers and state the requested precision. |
| PC5 | Interpret a change in a percentage | Choice | 60 | Find the change in percentage points from two given percentages. Use matching units and a clear time order. |
| PC6 | Interpret a change in a percentage | Choice | 90 | Compare the percentage-point change and the percent change relative to the starting percentage. Make the requested measure explicit. |

### Checks to carry forward

- **Base and direction.** Use positive starting values for relative percent changes. The blind reviewer identifies the starting value, the direction, and the requested measure. In a decrease item, specify whether the response is the positive amount of the decrease or the signed change.
- **Reverse the change.** Verify the recovered amount by applying the stated change again and obtaining the given final amount. In PC4, check that adding the two percentages would produce a different answer. The harder slot requires reversing two changes with clean arithmetic.
- **Distinct distractors.** Trace each wrong choice to the given values. Use a plausible error such as dividing by the ending value, reversing the direction, subtracting the percent directly from the final amount, or confusing percentage points with percent change. Verify that the wrong choices are distinct after rounding.
- **App presentation and grading.** Use compact, self-labeled text rows for PC2. Check readability on the practice screen at phone width. Verify the short-answer key, a valid equivalent where applicable, and a foreseeable wrong response in the app’s scorer. Record the expected unit and precision.
- **Variety.** Record steps, combined inputs and dependence on passages or visuals. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress.

Save the six drafts and first-pass reviews in their own pilot run. Stop after the targeted check and any slot-level retries. Recommend a larger commissioning batch only after the six items pass the targeted checks and any repairs receive independent review.
