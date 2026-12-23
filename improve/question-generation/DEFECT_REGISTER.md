# Defect register and calibration answers

Keep this page away from blind solvers until answers are locked. Evidence comes from the [original pilot log](../../agent_prompts/finish/finish.md) and the [V1 tables](v1/SUMMARY.md). Revisions remain isolated.

| Pattern | Cases | Next test and owner |
| --- | --- | --- |
| Selecting the middle label bypasses frequency counting | Math DP4 | Author computes both routes. The editor verifies the shortcut fails. |
| Final leader gives away a comparison across dates | Social ID3 | Author balances final leaders. Editor hides each date in turn. |
| A direct cue lowers intended demand | NO5, GF5, ED5, RE5, SA4, CA4, HA5, SE4, SE5, CE4 | Check the easiest route before adding detail. Test whether distractors force the relevant distinction. This is a hypothesis across cases. |
| One comparison or a cautious phrase may substitute for synthesis | RE6, SA6, DP6, ER6, Science ID6, SE6 | Editor asks what data can be ignored. Require an explanation tied to the actual evidence. |
| Shared self-review navigation defect | XR1, XR2 | The app repair was verified in the archived run. Keep both response paths in regression coverage. No rewrite of the essays required. |

## Two reproducible controls

- [Math DP4](../../questionbank/ged_original/pilots/math-data-and-probability/runs/20261211T084748Z/repairs/README.md). The original fifth observation and middle row both give 3. In the repair the fifth observation is 2 and the middle label remains 3. A valid answer alone could not reveal the flaw.
- [Social Studies ID3](../../questionbank/ged_original/pilots/social-interpret-data/runs/20261211T085322Z/repairs/README.md). The May gap was 16 stalls and the July gap was 1 with Cedar ahead. Selecting Cedar as the final leader leaves one original choice and three repaired choices. A complete comparison is now needed to distinguish them.

Run `python3 scripts/ged_benchmark.py`. These checks establish the behavior of the two specific shortcuts. They cannot establish that no other shortcut exists.
