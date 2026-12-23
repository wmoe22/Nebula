# Commission and review GED practice questions

Use small batches to decide whether a question type is ready for routine authoring. A type is a reasoning task, such as comparing two unit rates. Several types can share the same skill family and review rules. Use the [blueprint](BLUEPRINT.md) for coverage and the [authoring guide](README.md) for the bank format.

## Set up a question type

1. Write the reasoning the learner must demonstrate. Include the response format, stimulus, required inputs and tools. Save one strong example and one borderline example with a short verdict. Reuse reviewed drafts or private references where possible.
2. Calibrate the review criteria on examples with known outcomes. Ask a content reviewer to label a small sample independently when setting up a new rubric or resolving disputed judgments. Compare the labels with the AI review. Use disagreements to clarify the rubric before scaling it.
3. Give the author the abstract brief and the [item template](item_template.json). Keep benchmark items, keys, and review labels for the editorial phase after the blind solve. Assign an independent reviewer and record the author model and settings.
4. Reuse the common acceptance rules and add checks for failures specific to the new type. Record the expected outcome and the evidence needed to pass before generating a batch.

## Review each draft

1. Preserve the original submission. Give each draft a stable ID and correct variant family. Save the brief, submission, figures, and reviews in a run-specific directory under `questionbank/ged_original/pilots/`. Run `python3 scripts/ged_bank.py --bank <run-bank-directory>` before editorial review. Check deterministic constraints first, including slot metadata, asset presence, and supported stimulus markup.
2. Give the independent reviewer only the [learner packet](../../agent_prompts/REVIEW.md) and allowed tools. Withhold the commissioning brief, slot order and any difficulty notes. Record the answer and reasoning before showing the key. For short answers, check a canonical answer, a valid equivalent where applicable, and a foreseeable wrong response against the [app’s grading logic](../../mobile/lib/features/ged/catalog/ged_catalog.dart).
3. Reveal the key and slot brief. Mark each applicable rule as pass or fail and record evidence for every failure. Check visual stimuli and descriptions at phone width. If the author substantively changes the prompt, key, choices, or stimulus, have a reviewer who has yet to see the key solve the revision.

| Rule | Pass condition |
| --- | --- |
| Intended skill | The expected reasoning matches the slot. A simpler route still requires the skill being tested. |
| Clarity | The wording identifies the task, constraints and required precision without accidental hints. |
| Correctness | The blind solve supports the key and accepted equivalents under the stated units and precision. |
| Choices | One option is correct. Each of the three wrong options follows a distinct, plausible mistake grounded in the given material. For short answers, check instructions and accepted equivalents. |
| Stimulus and format | The learner has the information and tools needed. Labels, units, and layout are usable at phone width. The visual description supplies the relevant data and leaves the inference for the learner. |
| Explanation | The steps support the key and explain the reasoning a learner needs, including unit order where applicable. |
| Originality | The author records provenance for text, facts, data, and figures. Variant families reflect overlap. Changes to names or numbers alone stay in the same family. |

**Critical failure.** A wrong key, multiple defensible answers beyond declared equivalents, missing information necessary to solve, a different skill being tested, a demonstrated skill bypass, or source material reused as original content.

Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. Track variety through reasoning steps, information combined and dependence on passages or visuals. Report fidelity to the requested structure separately from usability.

For a probability task requiring two events, hide each event in turn and keep the options fixed. Test whether the remaining event alone identifies the key, including by bounding the joint probability. For example, if P(A) is 0.2, only 0.1 survives among 0.1, 0.3, 0.4 and 0.5 for P(A and B). Record a surviving rival for each omission or flag a demonstrated one-event solution as `bypass` even when the key is correct.

**First-pass acceptance.** New production reviews require a PASS under the [40-point editorial standard](../../improve/question-generation/QUALITY_STANDARD.md) alongside all existing checks. Count a slot once when its original submission validates and passes every applicable rule. Typos that leave meaning and scoring intact are minor. Substantive repairs leave the original first-pass verdict intact. Omitted or invalid slots stay in the denominator.

## Decide how much to generate

| Stage | Batch size | Stop or advance when |
| --- | --- | --- |
| **Check a new or repaired type** | Two or three fresh drafts per affected type, including a tricky case | Every targeted check passes, each draft has a verified key and intended skill, and there are zero critical failures. Fix isolated editorial defects and verify the repairs before spending on the next batch. |
| **Commission reviewed practice** | One small batch across the types that cleared the targeted check. Start with 12 slots for unit rates. | Use **at least 10 first-pass acceptances out of 12**, zero critical failures, and zero unresolved recurring failure causes as the initial commissioning rule. Every item admitted to the main bank must pass all applicable checks. Continue commissioning this skill when the review cost fits the team's budget. Reopen the type if a failure recurs or learner evidence changes the verdict. |
| **Run a formal reference benchmark** | Use the [reference benchmark procedure](REFERENCE_BENCHMARK.md) for the stated skill and slot mix | Use this when claiming reference-quality parity or when a model or blueprint decision needs a controlled comparison. For the unit-rates reference claim, each of two fresh 12-item batches needs 12 matched and scored pairs and at least 10 comparable-or-stronger judgments. Apply the internal commissioning rule to each batch as well. Missing anchors leave the reference verdict pending. |

If a check fails, record the cause and retry the affected slots. If the same cause survives two targeted retries, pause generation for that type and diagnose the brief, review rule, or app behavior. Use prior first-pass records to expose regressions. A new batch or model version earns its cost when it answers a specific open question.

## Current Math rollout

The [Math rollout note](MATH_ROLLOUT.md) defines the six-slot percent-change pilot and records the deferred unit-rate benchmark gaps. Use the [v0.4 unit-rate results](pilots/math-unit-rates/runs/v0.4-targeted/RESULTS.md) as review examples. They show how to verify phone-readable data rows, distinguish a required conversion from rate normalization, and check the easiest usable graph interval.

## Record the decision and cost

- Save the blueprint version, slot and scenario IDs, model settings, original verdicts, repair results, reasons for failure, and the next decision. Record any benchmark version, reference gaps, and reviewer disagreements that affect a claim.
- Record authoring and review time, retries, and model cost when available. Report total cost and review minutes per approved distinct scenario. Charge failed attempts to the round. Count each accepted variant or shared-stimulus family once. If nothing qualifies, report zero approved families and the full cost.
- Admit an item after it passes every applicable rule and an independent reviewer records `reviewer` and `independentAnswer`. Use `status: "approved"` at admission. Add only authorized, reviewed items to the main bank and validate it with `python3 scripts/ged_bank.py`. Use separate learner and form checks for pacing, difficulty, readiness, and reserved tests. [Learner validation plan](../../docs/product/GED_PREP_PRODUCT_VALIDATION.md) · [Reserved forms](FORM_PLANNING.md)

## Evaluation methods used

- Start with cases found in real failures. Use deterministic graders for what code can verify and independent rubric review for judgment. Keep known failures as regression checks while trying fresh scenarios. [Anthropic, Demystifying evals for AI agents](https://www.anthropic.com/research/demystifying-evals-for-ai-agents)
- Use narrow questions with evidence and calibrate subjective judgments on examples. Separate the generator from the evaluator. Compare AI reviewer judgments with independent human labels when setting a standard. [Anthropic, Harness design for long-running apps](https://www.anthropic.com/research/harness-design-long-running-apps) · [Anthropic, Building strong safety evaluations](https://www.anthropic.com/research/building-strong-safety-evaluations)
