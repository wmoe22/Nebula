# Can readers tell when a historical record changes the answer?

[Experiment and evidence](../../../questionbank/ged_original/pilots/social-source-analysis/runs/v3-hard-01/RESULTS.md) · [Packet builder and checker](sa6.py) · [Tests](../../../scripts/tests/test_ged_source_probe.py)

The previous two SA6 questions drew eight correct picks from eight incomplete views. We tested two new scenarios with independent AI readers. Alongside the incomplete views, we changed one fact in each record separately, keeping the question and choices fixed. Readers had to explain the new answer. We preserved each first response before checking keys.

| Check | Original ranking questions | Final sufficiency questions |
| --- | --- | --- |
| Correct with both records | 4/4 | 4/4 |
| Correct with incomplete evidence | 5/8 | 3/8 |
| Predicted answer after one fact changed | 4/4 | 4/4 |
| Changes with clear justification | 2/4 | 3/4 |
| Confirmed hard | 0/2 | 0/2 |

A reader can identify the only true statement without knowing which record is more useful. Two altered versions of the original questions left that priority unstated. We asked which tables contain enough information to calculate a share instead. The ferry revision also needed explicit evidence that the trips finished. One flood probe still assumes two streets are a subset of the ward.

Keep the ferry at medium and flood at easy for isolated practice. Five submissions yielded two distinct scenarios. Correct partial picks included guesses, and the task changed during revision. These numbers cannot establish a reduction in shortcuts or a match to GED difficulty. Keep the earlier V3 totals separate.

## What to carry forward

[Authoring guidance](../../../agent_prompts/social/source-analysis.md) now calls for a clear comparison criterion and an explicit check that changing either record makes a different answer defensible. Use this test selectively for suspected shortcuts. Preserve disputed probes as unresolved. Stop revising these two cases.

Next, test two fresh RE6 stories against the reasoning operation in the [reference comparison](../reference/v1/RESULTS.md). Change one late event while holding the options fixed. Track original acceptance, revision count and review effort per distinct scenario. A short route using one scene rules out the intended two-scene demand.
