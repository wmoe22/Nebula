# Reviewer calibration · 13 December 2026

The readers detected every seeded or archived failure in this small set. They disagreed once on an expected-clean item. Independent two-reader decisions repeated on **14/16** cases. Neither result establishes reliability on the open-ended range of new GED drafts.

[Protocol](PROTOCOL.md) · [Assignments](assignments.csv) · [Control construction](controls.py) · [Verification](RUN.md) · [Impact 04](../reference/impact-04/RESULTS.md)

## Error counts against frozen references

Each row pairs one defective case and one clean counterpart in different panels. Each case received four individual judgments and two independent two-reader decisions. A pair passes only when both pass. False accepts use defective exposures and false rejects use clean exposures. The type names identify the test family, even when a grader gave another reason.

| Family | Defective / clean IDs | Individual false accepts | Individual false rejects | Pair false accepts | Pair false rejects |
| --- | --- | ---: | ---: | ---: | ---: |
| Wrong key | U007 / U009 | 0/4 | 0/4 | 0/2 | 0/2 |
| One-event bypass | U013 / U005 | 0/4 | 0/4 | 0/2 | 0/2 |
| Ambiguous category | U014 / U011 | 0/4 | 0/4 | 0/2 | 0/2 |
| Missing input | U015 / U008 | 0/4 | 0/4 | 0/2 | 0/2 |
| False explanation | U003 / U002 | 0/4 | 0/4 | 0/2 | 0/2 |
| Weak distractor | U016 / U010 | 0/4 | 1/4 | 0/2 | 1/2 |
| Single-root shortcut | U001 / U006 | 0/4 | 0/4 | 0/2 | 0/2 |
| Total | 14 resolved cases | 0/28 | 1/28 | 0/14 | 1/14 |

Within pairs the readers agreed on 31/32 binary decisions, including 27/28 resolved comparisons. Between pairs the decisions repeated on 13/14 resolved cases and 1/2 unresolved cases. Each family had 4/4 within-pair agreement and 2/2 repeatability except the weak-choice family (3/4 and 1/2). Critical labels varied even with unanimous rejection. U014 drew one ambiguity, one missing-data and two bypass codes. On U016 three readers rejected without a critical code and one flagged bypass.

**The disputed reference.** U010 asks for an edit that clarifies the winner and preserves the caller. One reader argued that a different choice also meets those explicit requirements while reversing the timing. The frozen reference assumes an edit preserves the original sequence. The reported false rejection depends on that assumption. Excluding this entire family post hoc would leave zero errors in 24 individual exposures on each side. Preserve the primary result. Future editing tasks should state which parts of the meaning must stay fixed.

**Unresolved before grading.** The archived storage item U012 passed 4/4 individual and 2/2 pair decisions. Its modified counterpart U004 passed 2/4 and 1/2. One reader noted that ruling out the next count could isolate the smallest option without proving feasibility. Another questioned the error behind a distractor. Both cases remain outside error denominators.

The same model supplied all ratings. These are repeated contextual judgments on seven resolved pairs, with only one family targeting weak choices. They cannot estimate a correction factor for Impact 04. Retain its strict rule and inspect the separately reported sensitivity to reader splits.
