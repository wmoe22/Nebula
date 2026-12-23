# GED practice benchmark · 1.1

**Decision to make:** does the changed instruction prevent a documented failure while keeping other items usable? Run the inexpensive internal comparison first. Formal source comparison and learner calibration answer separate questions.

## Reference calibration

The [first cross-subject comparison](reference/v1/README.md) is separate from the formal unit-rate gate. Freeze the exact reasoning operation before assigning a draft. A shared topic and response format can hide different tasks. Record both the required output and how the solver obtains it. Keep unmatched pairs in the denominator.

For new panels, assign both presentation orders across independent reviewers and lock match decisions before revealing keys. Report each dimension and any disputed judgments. A stronger explanation cannot cancel a faulty key. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. Report structural fidelity separately from usability.

## 1. Match the reasoning

Freeze a slot before authoring. Record the target, required evidence, format, tools, reading load, inputs to combine, stimulus and a tempting wrong route. The [GED Testing Service educator guide](https://www.ged.com/content/dam/websites/ged/resources/assessment-guide-for-educators-all-subjects.pdf) provides content targets. These four examples map individual tasks, not whole families.

| Example | Target to check | Necessary evidence | Fast test for an unintended shortcut |
| --- | --- | --- | --- |
| Math DP4 | [Q.7.a](https://www.ged.com/content/dam/websites/ged/resources/assessment-guide-for-educators-all-subjects.pdf#page=24) | Find the central observation using frequencies | Ignore counts. Does the middle row still score? |
| Reading RE5 | [R.2.5](https://www.ged.com/content/dam/websites/ged/resources/assessment-guide-for-educators-all-subjects.pdf#page=121) | Pick a detail that supports the stated idea | Hide the passage. Do repeated words alone identify the key? |
| Science SE6 | [SP.4.a](https://www.ged.com/content/dam/websites/ged/resources/assessment-guide-for-educators-all-subjects.pdf#page=141) | Evaluate a conclusion against conflicting observations | Hide the data. Is only one option appropriately cautious? |
| Social Studies SA3 | [SSP.2.a](https://www.ged.com/content/dam/websites/ged/resources/assessment-guide-for-educators-all-subjects.pdf#page=213) | Determine the central position in a source | Remove the decisive contrast. Can the title or source label still answer it? |

For a new task verify the exact target before making an alignment claim. A publisher example can illustrate a task without establishing official equivalence. Keep private references out of author packets and public output.

## 2. Calibrate quickly

Before rating a batch, have the reviewers independently solve the original and repaired DP4 and Social Studies ID3 in shuffled order. Hide IDs, labels, keys and all below-the-line discussion. The coordinator uses the [answer notes](DEFECT_REGISTER.md) after responses are locked. Check for agreement on the shortcut and how its repair changes the evidence needed. If they disagree about a blocker, resolve that rule with the human editor. Do not spend time reconciling harmless one-point differences. Retire recognizable examples from blind comparisons.

## 3. Compare versions

Use [the 24 planned pairs](v2/pairs.csv). Run one six-slot family at a time. Keep controls and changed tasks separate. Give the author only abstract specifications. Keep the model, tools, time budget and settings stable where possible. Record changes and unknowns. Compare the original V1 submission with a fresh V2 first attempt. This is a historical comparison. For a disputed result rerun both prompts on the same fresh abstract briefs under matched settings.

1. A coordinator assigns neutral A and B labels for each pair, alternating which version is first with a random starting side. Keep the mapping private. Provide equivalent layouts and [blind packets](../../agent_prompts/REVIEW.md). Re-label images consistently. Keep authors separate from reviewers. Record AI reviewer identities where the user delegates the editorial decision.
2. Solve each independently. Present an unpaired, mixed set for the first solve. Shuffle choices independently when their order has no meaning and match answers by text. Keep the exact packet and private mapping. Only then reveal which questions form each neutral A/B pair. In Social Studies all six original pairs shared the correct answer position. A separate shuffled solve checked that risk. If a slot allows either stance or audience, freeze the same subskill on both sides or mark the comparison unresolved. Lock answers, shortest routes and dependence on passages or visuals before revealing keys. Score both with [one rubric](QUALITY_STANDARD.md). Record any recognition or mismatch. A missing draft, unmatched task or compromised blind stays in the denominator as unresolved.
3. Before revealing version labels, record A, B or tie and a reason. Prefer a correct item over a blocked one. Otherwise prefer the item that removes the specified shortcut while preserving clarity, alignment and response quality. Mark a tradeoff for human judgment. A small total-score difference alone is a tie.
4. Unmask and report wins, ties, losses, unresolved slots, recurring defects, critical failures and minutes per usable distinct scenario. Report originals and repairs separately. No cherry-picking. A six-slot result is directional evidence.
5. Keep the change locally if the targeted failures disappear, the controls remain usable and no new critical failure appears. If a defect remains, retry only the affected reasoning type with two or three fresh cases. If the same cause survives two retries, pause that type. Move on from cosmetic ties.

For exact joint-probability choices, run `joint_probability_probe(choices, key, marginal)` from [ged_benchmark.py](../../scripts/benchmarking/ged_benchmark.py) once per event after the blind solve. Supply fractions as strings and use the unconditional probability of each event. Use `strict=True` only when the scenario establishes that the event can occur without the other. Record either positive finding as `critical=bypass` with the elimination route. A negative result leaves other shortcuts to check. Assess rounded answers separately.

## 4. Limit the claim

- **Practice reliability** uses the assigned reviewer’s decision on the exact revision, explicitly identifying AI and human decisions. The [existing commissioning rule](../../questionbank/ged_original/GENERATION_PILOT.md) covers the later 12-slot decision. Do not apply it to six-item experiments.
- **Reference comparability** requires independently verified matched anchors. Follow the [formal protocol](../../questionbank/ged_original/REFERENCE_BENCHMARK.md), including its two complete rounds and unmatched rules. The existing unit-rate comparison has five verified matches and seven gaps. Keep its hold. This does not delay unrelated practice work.
- **Learning transfer** requires [learner observation](../../docs/product/GED_PREP_PRODUCT_VALIDATION.md). Track first attempts on unfamiliar problems before and after feedback, later retention, time and sample size. Never convert editorial ratings into predicted learner scores.
