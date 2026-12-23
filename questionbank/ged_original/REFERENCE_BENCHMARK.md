# Compare generated questions with reference quality

## Routine production comparison

For all four subjects use the [current review sheet](../../improve/question-generation/review.csv). The coordinator selects the closest private book item before seeing ratings. Match the skill, necessary reasoning, response action, stimulus and permitted tools. Record the edition, subject, page and question in `reference_id`. Keep book material private. If the only match shares a topic or needs an unavailable figure, use UNMATCHED.

After the [blind solve](../../agent_prompts/REVIEW.md) is locked, the same reviewer solves the matched reference with its actual displays before seeing keys. Compare both solutions and explanations after reveal. In `reference_evidence` record the decisive difference or shared feature across these checks. Explain each material weakness.

| Check | What to compare |
| --- | --- |
| Reasoning | Shortest valid route, decisions, clues and bypasses |
| Stimulus | Sufficiency, reading load, shared evidence and dependencies |
| Response | What the learner must produce, tools and accepted equivalents |
| Distractors | Plausible errors and competing answers, or scoring fairness for open responses |
| Presentation | Clarity, legibility, units and accessibility |
| Authenticity | GED scope, credible context, adult voice and source integrity |

Use one `reference_verdict` for quality. Record relative difficulty separately under the [difficulty guide](../../agent_prompts/DIFFICULTY.md). A harder problem can be comparable. Extra steps alone never earn ABOVE.

| Verdict | Rule | Editorial consequence |
| --- | --- | --- |
| BELOW | Any material weakness relative to a suitable reference | Repair and independently retest the revision against the same reference |
| COMPARABLE | No meaningful differences in quality | Apply the ordinary rubric |
| ABOVE | A concrete improvement with no weaker dimension | Apply the ordinary rubric |
| UNMATCHED | No suitable comparison | Explain the gap in reference_evidence. In architecture_evidence cite the applicable subject rule and show how the item meets it. |

Use [Math](MATH_TASKS.md), [Language Arts](LANGUAGE_ARTS_SETS.md), [Science](SCIENCE_TASKS.md) or [Social Studies](SOCIAL_STUDIES_TASKS.md) for the fallback. If alignment cannot be verified leave the mark blank. Record actual defects under the rubric. Missing comparison evidence holds an otherwise passing item. Report unmatched items separately even when editorially accepted. The scorer checks field presence and routing. The reviewer verifies the substance.

## Formal benchmark

Use the benchmark when claiming comparable editorial quality to reviewed reference items. Begin with the 12 Math unit-rate slots. Preserve first-pass outcomes. Use the [generation plan](GENERATION_PILOT.md) for small reviewed practice batches while reference coverage is incomplete.

To compare blueprint versions, freeze fresh authoring briefs and give the same briefs to both versions. Hold the author model, settings, and review rules fixed. Ask the reviewer to compare the two sets of drafts under neutral labels without knowing their version. Record a win, tie, or loss by slot with the reason. This measures the effect of a blueprint change on the sampled tasks. Apply the reference-anchor procedure below for a claim about parity with source material.

## Select and freeze the references

Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. Report structural fidelity separately from usability.

1. Give each [pilot slot](BLUEPRINT.md#first-pilot--math-unit-rates) a reviewed reference anchor. Match the primary skill, required reasoning steps, combined inputs, response format, and essential stimulus or tool. Use a distinct reference item for each slot. A graph interpretation item needs an anchor with comparable graph reasoning.
2. Have a reviewer solve each reference anchor and check its key, explanation, answer choices, and stimulus against the PDF. Choose anchors with complete, readable material. Check raster equations and images in the PDF when the extraction contains a placeholder. Replace anchors with source errors or missing evidence before freezing the benchmark.
3. Record a benchmark version and, for each slot, the reference ID, PDF filename, viewer page, question number, matched features, and anchor review result. Record any unmatched slot as a coverage gap. The current blueprint proposes comparing two rates as a coverage choice, so verify that the references contain suitable anchors for those slots. [Reference inventory](../../docs/product/GED_REFERENCE_EXTRACTION_PLAN.md) · [Visual checklist](../Missing%20GED%20Visuals.md)
4. Freeze the anchors before reviewing generated submissions. Use the same anchors and scoring rules for both batches and across blueprint versions. If an anchor changes, version the benchmark and rerun comparisons needed to make a claim across versions. Give authors the abstract slot brief. Keep anchor text, images, and keys in the private review material.

## Review matched pairs

Present the generated draft and its anchor in a comparable layout with neutral labels. Alternate or shuffle which appears first. Hide the source and blueprint version where possible and record any recognizable item or presentation difference. Have the reviewer solve both items before revealing the keys and explanations. Use the original generated draft, including any defect in the first submission.

| Dimension | What the reviewer compares |
| --- | --- |
| Skill and demand | Whether each item requires the intended reasoning at a comparable level of challenge |
| Clarity and stimulus | Whether the wording, tables, figures, and response instructions communicate the necessary information |
| Answer design | Whether the key is correct and unambiguous, whether distractors reflect plausible errors, and whether short answers handle valid equivalents |
| Explanation | Whether the explanation shows the path to the key with enough detail to learn from it |

For each dimension, mark the generated item **weaker**, **comparable**, or **stronger** and record the evidence for a meaningful difference. Minor stylistic preferences can receive **comparable**. Record a pair as weaker if any dimension is meaningfully weaker. Record it as stronger if at least one dimension is stronger and all others are comparable or stronger. Record all-comparable pairs as comparable. Mark an unsuitable or absent anchor as **unmatched**. Mark an absent submission as **missing draft**. Neither status earns a benchmark pass.

## Report the result

- Record the benchmark version, blueprint version, batch ID, slot ID, anchor ID, generated item ID, dimension judgments, and reason for each weaker judgment. For each batch, report raw counts for comparable, stronger, weaker, unmatched, and missing draft slots. Keep the first-pass acceptance and critical failure counts from the pilot.
- Use **10 of 12 comparable-or-stronger pairs in each of two fresh batches**, with **all 12 slots matched and scored in each batch**, as the proposed reference-quality gate. For example, 10 comparable pairs and two unmatched slots leave the benchmark incomplete. Two weaker pairs with the same cause trigger the pilot’s recurring-failure rule.
- Use paired findings to revise the blueprint. An unclear graph scale across several drafts calls for a stronger stimulus instruction. Reuse the frozen benchmark with new drafts after that change. Only make a reference-quality claim for the skill and slot mix covered by the benchmark. Learner data is needed to validate difficulty estimates, pacing, distractor performance, and readiness.
