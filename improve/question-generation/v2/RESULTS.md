# V2 evidence checks · December 12, 2026

**Keep the tests that expose shortcuts. The new instructions alone were unreliable.** Of nine targeted comparisons, two favored V2, two favored V1 and five involved tradeoffs. Most V2 wins came from questions that served as controls. In the next round, try the same tests on unfamiliar material before increasing volume.

| Blind comparison | V2 preferred | V1 preferred | Tie | Tradeoff | Unresolved |
| --- | ---: | ---: | ---: | ---: | ---: |
| Changed tasks | 2 | 2 | 0 | 5 | 0 |
| Controls | 7 | 2 | 2 | 3 | 1 |
| All 24 | 9 | 4 | 2 | 8 | 1 |

Run `python3 scripts/ged_benchmark.py` to check [recorded outcomes](pairs.csv) against the archived version mappings. A preference compares two drafts. Acceptance asks whether a particular draft is usable. Keep both measures separate. Different contexts and historical author settings limit causal interpretation.

## Scientific evidence

**Keep the two-condition model instruction. Do not roll the full prompt out across subjects.** One of six comparisons favored V2, one tied and four involved tradeoffs. All twelve blind answers matched. Four V2 originals passed on the first attempt, and two had targeted repairs. The reviewers accepted the resulting six for practice with SE5 moved to easy. The medium SE5 slot remains unresolved.

[Full run and item decisions](../../../questionbank/ged_original/pilots/sci-scientific-evidence/runs/v2-evidence-01/RESULTS.md) · [Comparison sheet](pairs.csv) · [V1 AI review](../v1/AI_REVIEW.md)

## Did the prompt improve the reasoning?

- **SE4 worked.** A 4°C drop qualifies because the minimum is inclusive. Wind of exactly 5 km/h misses the strict cutoff. Checking just one threshold leaves multiple choices. The task took fewer words than V1 and felt easy. Keep the method without claiming medium difficulty is proven.
- **SE5 fell short.** In the revised seedling study, water and starting height are controlled. Only light differs alongside temperature. A reader can eliminate other options by direct matching. The next medium test should supply two genuine differences, then give evidence that rules one out. Avoid a longer version of the same lookup.
- **SE6 improved evidence use at a cost.** Students must distinguish temperature changes from final readings and decide which test has comparable starts. The solver needed more mental bookkeeping. Try aligned rows before adding prose.
- **Control SE3 regressed.** The first version announced a locked speaker setting. A reader could ignore one test. The repair makes the learner compare speaker output with room readings. Controls should test for lost reasoning even when all the answers are correct.

The six pairs totaled 866 whitespace-separated words in V1 and 752 in V2 across passages, prompts and choices. Shorter text did not guarantee appropriate difficulty. This historical experiment used a single blind comparator. No reference-equivalence or learner-performance claim follows.

### Science decision

Keep the usable questions isolated. For a future medium SE5 confirmation, test two fresh cases against the rule above and preserve the first verdict. The user assigned independent AI reviewers to the editorial step. No human approval is recorded.

## Math · Data and probability

[Full run](../../../questionbank/ged_original/pilots/math-data-and-probability/runs/v2-data-01/RESULTS.md) · [Final drafts](../../../questionbank/ged_original/pilots/math-data-and-probability/runs/v2-data-01/final/batches/practice.json)

The Math experiment asked whether the median and probability questions forced learners to use frequencies and updated totals. The reviewer preferred V2 in three pairs, tied one and identified two tradeoffs. Four of six first attempts cleared review. Two were repaired and accepted in fresh blind solves. A preferred version can still fail the quality gate.

- **Keep** the probability check. Leaving either original denominator in the calculation changes the answer. The item belongs in medium practice. The hard slot is still open.
- **Expand** the median check. The first V2 table prevented a middle-label guess but taking the median of the wrong column still earned credit. The revised distribution separates those methods.
- **Protect the controls.** The chart lookup accidentally rewarded matching the shortest bar to the smallest choice. Use a non-extreme target when rank alone gives away the value.

The [Math prompt](../../../agent_prompts/math/data-and-probability.md) now includes these checks. The shared chart means six questions supply five fresh scenarios. The next experiment applied a similar check by hiding the reading passage.

## Language Arts · Reading evidence

[Full report](../../../questionbank/ged_original/pilots/lan-reading-evidence/runs/v2-reading-01/RESULTS.md) · [Six practice candidates](../../../questionbank/ged_original/pilots/lan-reading-evidence/runs/v2-reading-01/candidates/batches/practice.json)

**Keep the passage-removal test.** With the passages, the reviewer preferred V2 on the four controls. Both target comparisons had tradeoffs. Two separate AI readers without passages each matched all 12 initial keys, including low-confidence guesses. The second reader used shuffled options and the completed submission after the first packet captured an earlier edit. Both identified RE2 and RE5 in each version as answerable directly. RE2 asks for direct evidence. RE5 should require context.

- **RE5** now requires identifying both a first-time borrower and someone who observed the loan procedure. Without context the reviewer picked A. With the passage a fresh reader identified B.
- **RE6** still gave away the answer after one repair. The second retry required independent clues. Opening only left C/D, ending only left A/C, and the full text supported C. Keep it for medium practice. The hard slot remains open.
- **RE3** got an explanation correction. Another Thursday class does not imply the same hour.

The [updated authoring checks](../../../agent_prompts/lan/reading-evidence.md) now cover revision freezing, answer cues, competing summaries and scene-by-scene checks. This led to the source-label test in Social Studies.

## Social Studies · Source analysis

[Full report](../../../questionbank/ged_original/pilots/social-source-analysis/runs/v2-source-01/RESULTS.md) · [Practice candidates](../../../questionbank/ged_original/pilots/social-source-analysis/runs/v2-source-01/candidates/batches/practice.json)

**Both changed tasks favored V1.** Even with all source text hidden, two readers could select the one choice that matched the bus route and schedule or repeated the requested newspaper details. Three original V2 items were usable for practice, two of those after moving them to easy. One control needed stronger distractors. Both targets required new scenarios.

- SA4 now requires identifying which island’s ferry arrived after closing. The biggest increase in applications points to a different island.
- SA6 now requires distinguishing the first evening an office opened from the first time someone applied. Trusting the contemporaneous source simply because it is firsthand gives the wrong answer.
- The reader with only attributions missed both revisions. The full reader solved both. These tasks require source content but remain introductory. Reserve medium and hard slots for fresh items.

The [Social Studies prompt](../../../agent_prompts/social/source-analysis.md) now includes scope and attribution checks. The [benchmark](../BENCHMARK.md) separates the first solve from the paired preference to prevent answer transfer. SA3 compared audience with stance, so its original preference remains in the run and the aggregate treats it as unresolved.

## Next experiment

Across the four experiments, 15 of 24 first attempts were usable for practice under the recorded decisions, including difficulty changes. Science, Math and Reading each contributed four, Social Studies three. These are editorial judgments on small batches. We have no learner success rate.

Start V3 with the [six-case Science confirmation](../../../agent_prompts/PRODUCTION.md). Freeze two new situations for each of SE4, SE5 and SE6. For SE5, include two plausible competing explanations and evidence that eliminates one. For SE6 hide each data set in turn. Count difficulty fit separately from practice usability. If a shortcut persists, retain the failed example and revise only that type.
