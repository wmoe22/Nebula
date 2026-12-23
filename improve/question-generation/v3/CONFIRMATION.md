# V3 · Math, Reading and Social Studies · December 12, 2026

**Complete.** Four of 12 originals passed independent AI review. After 11 revised submissions across the same scenarios, all 12 are isolated practice candidates. Two are easy and ten medium, including three at the lower end of medium. None of the six hard targets was confirmed.

## Question and design

Do the [V2 changes](../v2/RESULTS.md) keep a shortcut from earning credit on unfamiliar material? Each family receives two new scenarios per affected task, including a tricky case. Retain the six original task specifications, tools, response formats, difficulty targets and timings. These are confirmation cases, without historical preference pairs. All 12 first attempts stay in the denominator.

| Family | Medium test | Hard test |
| --- | --- | --- |
| [Math](../../../questionbank/ged_original/pilots/math-data-and-probability/runs/v3-confirm-01/RESULTS.md) | DP4 uses both odd and even frequency totals. Test the wrong column, middle row and unweighted summaries. | DP6 keeps the original denominator for either group and then both. All three errors must miss. |
| [Reading](../../../questionbank/ged_original/pilots/lan-reading-evidence/runs/v3-confirm-01/RESULTS.md) | RE5 asks which true quotation supports an inference. Hide the passage. | RE6 requires both scenes. Show each separately and require a plausible rival. |
| [Social Studies](../../../questionbank/ged_original/pilots/social-source-analysis/runs/v3-confirm-01/RESULTS.md) | SA4 hides the group or period link inside the record. Check the stem alone and attribution alone. | SA6 compares what the records establish. Hide both bodies and each source in turn. |

## Decision rule

Use the [rubric](../QUALITY_STANDARD.md) and [independent review procedure](../../../agent_prompts/REVIEW.md). Solve independently before seeing keys, verify the two historical controls before rating and compare shuffled answers by text. Use fresh contexts for each mask. A weak guess with a credible rival warrants investigation. A unique solution without the intended evidence requires repair. Require both first attempts to verify keys and skills, pass targeted tests and have zero critical failures before recommending expansion. Preserve lighter practice separately. Pause recurring failures after two targeted retries. No 12-slot commissioning or admission decision is implied.

## Results

| Task | First pass | Retained source and editorial level | Decision |
| --- | --- | --- | --- |
| DP4 | 2/2 | Original A easy, B low medium | Both frequency checks passed. Keep for mixed practice. |
| DP6 | 0/2 | Second retries both medium | Original bypasses closed. First retries still admitted reconstructing missing counts. |
| RE5 | 2/2 | Originals both low medium | Both quotation tasks required context. Keep the approach. |
| RE6 | 0/2 | A second retry, B first retry, both medium | The last revision removed a misleading cue about who noticed the fault first. |
| SA4 | 0/2 | First retries both medium | Matching pre-change trends made the choice of comparison matter. |
| SA6 | 0/2 | First retries A easy, B medium | All eight masked guesses matched, with live rivals. Investigate before expansion. |

All 12 first answers matched their keys. Six originals had critical bypasses and two needed substantive revision without an override. Of eight first retries, five passed and three required a second retry. All three final retries passed. Each scenario counts once. Five of the six medium slots retained medium demand. DP4A fell to easy. Only DP4 and RE5 met the two-original skill rule. Keep the other four types out of expansion. No further retries on these scenarios.

## What to test next

The strongest remaining warning is SA6. Each masked reader could name a rival, yet both keys attracted every forced guess. Before scaling, commission two unfamiliar cases with equally specific reasons, alternating which source is stronger. Compare independently justified conclusions with forced guesses under all four masks. A unique supported answer from a partial view blocks the item. Repeated guesses warrant a cue review. Do not infer learner difficulty from these reads.

## Verification and limits

GPT-6.2 Sol authors used medium reasoning and independent reviewers used high reasoning in fresh contexts. Separate readers saw each incomplete view. Social Studies originals used a replacement editor after the original solve and calibration were locked. The rubric script retains historical human routing labels. No human sign-off, learner evidence, official comparison or admission occurred. Cumulative review time and cost per usable scenario are unknown. Original estimates of 90 and 120 seconds remain uncalibrated.

Recheck with [confirm.py](confirm.py) and [math_routes.py](math_routes.py) using Python 3 from the repository root. Each run report links frozen evidence, quality scores, isolated drafts and Flutter practice logs. The checks cover shuffled text, submitted answers, masked guesses, dispositions and candidate metadata. Physical devices and learner performance remain untested.
