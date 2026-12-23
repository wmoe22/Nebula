# First round of GED practice pilots

December 12, 2026. This audit compares the original slot verdicts in all 20 [logged reports](finish/finish.md) with their completion counts. It excludes the earlier unit-rate experiments. Run `python3 scripts/ged_pilot_audit.py` from the repository root to check those figures against the log.

| Subject | Runs | Slots | Editorial passes before repair | Editorial repairs | Repairs rated easier than planned |
| --- | ---: | ---: | ---: | ---: | ---: |
| Mathematics | 7 | 42 | 38 | 4 | 3 |
| Language Arts | 5 | 26 | 22 | 4 | 4 |
| Science | 4 | 24 | 19 | 5 | 5 |
| Social Studies | 4 | 24 | 19 | 5 | 4 |
| Total | 20 | 116 | 98 | 18 | 16 |

The first-pass editorial rate was 98/116 (84.5%). The two essay passes include a shared [app issue](../questionbank/ged_original/pilots/lan-extended-response/runs/20261211t085600z-extended-response/RESULTS.md) repaired separately. Counting the fix twice as an editorial defect would misrepresent what happened.

## What to check next

| Evidence | Change to future review |
| --- | --- |
| Reviewers rated 16 of 18 repaired items easier than planned. This is an association. Individual repairs may address multiple causes. | Have the solver record the easiest valid route. After reveal, compare the evidence it actually uses with each required step. |
| [Math DP4](../questionbank/ged_original/pilots/math-data-and-probability/runs/20261211T084748Z/review/first-pass/editorial.md) had matching difficulty labels. Ignoring the frequencies gave the correct median. | Calculate the result of the likely wrong method and change the data if it earns credit. |
| [Social Studies ID3](../questionbank/ged_original/pilots/social-interpret-data/runs/20261211T085322Z/review/first-pass/editorial.md) also matched its intended difficulty. The July leader alone identified the answer. | Hide each required observation in turn. Check whether more than one choice remains plausible. |
| [Science SE4–SE6](../questionbank/ged_original/pilots/sci-scientific-evidence/runs/20261211t085205z-scientific-evidence/repairs/README.md) needed stronger restrictions, more specific alternatives and comparison of conflicting observations. | Confirm these checks on unfamiliar scenarios before a larger batch. |

This is a review of recorded decisions, not a second independent solve. The samples are too small to rank subjects. The counts do not measure learner difficulty, transfer, formal benchmark quality or approval for public use.
