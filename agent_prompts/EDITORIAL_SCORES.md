# Editorial scores for supervised GED practice

After locking the solve, verify the applicable subject checks in the [Math](../questionbank/ged_original/MATH_TASKS.md), [Language Arts](../questionbank/ged_original/LANGUAGE_ARTS_SETS.md), [Science](../questionbank/ged_original/SCIENCE_TASKS.md) or [Social Studies](../questionbank/ged_original/SOCIAL_STUDIES_TASKS.md) guide. Record the decisive observation in the existing evidence field. Leave an unverified criterion blank.

Use the [shared 40-point standard](../improve/question-generation/QUALITY_STANDARD.md) and [existing CSV template](../improve/question-generation/review.csv) for every new production revision. Run `python3 scripts/ged_quality.py path/to/review.csv` from the repository root. Preserve historical reports under their original scales.

One independent GPT-6.2 Sol reviewer at high effort completes the scorecard after the [blind solve](REVIEW.md). Keep the [difficulty estimate](DIFFICULTY.md) separate. When a supervised run includes an independent human-style editor, GPT-6.3 Astra at medium effort assesses adult voice, naturalness and clarity from learner materials alone. Keep judgments independent until recorded. The supervisor checks disputed decisions and missing evidence. No additional scorecard is needed.

For every deduction cite the relevant detail and describe the smallest useful correction. Record independent correctness and [originality](ORIGINALITY.md) findings. Complete the [production reference comparison](../questionbank/ged_original/REFERENCE_BENCHMARK.md#routine-production-comparison) on the same sheet. Report unsupported comparisons separately. Leave alignment blank if the skill fit cannot be judged. A pending [visual](VISUALS.md) cannot receive clearance.

| Subject | Evidence to include |
| --- | --- |
| Math | Alternative methods, domain, units, calculator and formula-sheet rules, substitution shortcuts |
| Language Arts | Passage coherence, inference support, sibling independence, competing claims and essay rubric fairness |
| Science | Valid model, controls, confounds, data interpretation and alternative explanations |
| Social Studies | Provenance, historical and geographic context, competing interpretations and source credibility |

Keep the original verdict. Send repair details to the same author. Use a fresh blind solve after edits and recheck affected siblings. Hold unresolved evidence. Editorial PASS alone cannot authorize intake, approval or publication.
