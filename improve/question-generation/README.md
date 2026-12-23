# GED question generation

**Next private trial.** Follow `work/ged-generation-handoff/HANDOFF.md` when the owner requests generation. The proposed 90% reference benchmark applies to the learner task and scoring. That check cleared 77/80. Report source accuracy and explanations separately. Every fully accepted new item must clear all three checks. Keep production and scale-up on hold.

The [24-slot diagnostic protocol](DIAGNOSTIC_24.md) describes the earlier pilot. The private calibration in `work/ged-reference-90/v3/` cleared 62/80 complete items. Its frozen verifier preserves the earlier combined HOLD result for historical comparison. Keep that evidence intact.

[Impact 05](reference/impact-05/RESULTS.md) is complete. Hold the 500-question pilot. Formatting and historical recovery passed their targets. Fresh acceptance, agreement and independent audit fell short.

[Impact 04](reference/impact-04/RESULTS.md) supports retaining medium for routine submissions. Formatting affected the ranking. See [reviewer calibration](reviewer-calibration/RESULTS.md) for reliability limits.

[Impact 03 results](reference/impact-03/RESULTS.md) are frozen. The separate [Impact 02 repair study](reference/repair-02/RESULTS.md) recovered 19/30 rejections. Reasoning alone finished at 10/12 with less effort per pass than combined guidance at 9/12. Preserve all holds.

[Impact 02](reference/impact-02/RESULTS.md) completed the four-condition comparison. Reasoning alone led first-pass acceptance. The combined prompt had fewer critical flags and full structural fidelity. Keep the 48 first attempts isolated.

**Current decision** — Follow [rubric 2.3](QUALITY_STANDARD.md) ([change record](../2026-12-13-optional-difficulty.md)) and the [owner direction](../HANDOFF.md). Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. Keep [Impact 01](reference/impact-01/RESULTS.md) frozen and all holds intact.

**Earlier trials** — [Science confirmation 01](v3/RESULTS.md) retained five candidates. The [SE6 follow-up](v3/SE6.md) retained two more after revision. All seven remain isolated. SE6 coverage was incomplete. The [three further confirmations](v3/CONFIRMATION.md) and [reference calibration](reference/v1/RESULTS.md) are complete. The [SA6 follow-up](v3/SA6.md) retained one medium and one easy draft. Unmatched tasks remain open. See [handoff](../HANDOFF.md). The user delegated final editorial review to independent AI reviewers.

| Start here | What it gives you |
| --- | --- |
| [Original review and roadmap](ROADMAP.md) | Why V1 exists, the question for each version and when to move on |
| [V1 findings](v1/SUMMARY.md) | 116 first submissions, per-item evidence and scope limits |
| [Quality standard](QUALITY_STANDARD.md) | Eight equal criteria, automatic blockers and human handoff |
| [Benchmark](BENCHMARK.md) | GED target mapping, blind comparison and decision rules |
| [Defect register](DEFECT_REGISTER.md) | Known failures and regression examples |
| [V2 experiment](v2/HYPOTHESES.md) | Four prompt changes and 24 paired slots, starting with six in Science |
| [Iteration record](experiments/TEMPLATE.md) | A reusable record for the next decision |

## Reproduce from the repository root

The default quality command replays V1 with the original weights. For new reviews pass a copy of [review.csv](review.csv) filled out under rubric 2.3.

```sh
python3 scripts/ged_pilot_audit.py
python3 scripts/ged_quality.py
python3 -B improve/question-generation/v3/check.py
python3 -B improve/question-generation/v3/check_se6.py
python3 scripts/ged_benchmark.py
# Requires local reference PDFs and private packets
python3 scripts/ged_reference_trial.py check
PYTHONPATH=scripts python3 -m unittest discover -s scripts/tests
python3 -m unittest discover -s scripts -p test_ged_bank.py
```

The first check reconciles logged verdicts. The second checks original file hashes and scores the recorded judgments. The V3 checks verify the archived Science evidence. The benchmark exercises two shortcut examples and checks the 24 historical comparisons against their blind mappings and counts target and control outcomes separately. None creates, approves or publishes questions.

## Human review handoff

The [prepared handoff](v1/handoff/) is available now. To regenerate it, run `python3 scripts/ged_human_review.py /tmp/nebula-review-01` from the repository root with a new destination. The tool assembles 20 candidate packets from 98 editorial passes and 18 repaired submissions. It validates each assembled bank and creates a private response sheet with revision hashes. The NO5 repair replaced the bike scenario with a signed-score problem and changed the item ID. The sheet preserves both IDs.

Share only the contents of each family’s **learner/** directory plus permitted tools from the frozen brief and any learner-facing rubric. Check image and text cues first. Keep the mapping and private sheet away from the initial solver. Record the human decision after the independent response is locked. [Procedure](../../agent_prompts/REVIEW.md)

The human packets use the latest candidate revisions. The version experiment always uses the original attempts. Never substitute these repaired items into the historical baseline.
