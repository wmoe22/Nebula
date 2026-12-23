# Historical recovery · Impact 05

[Protocol](REPAIR.md) · [Round one](r.csv) · [Round two](s.csv) · [Audit and decision](RESULTS.md)

All 28 Impact 04 rejections are accounted for. The six format-only cases passed both original readers and matched the archived content exactly. The other 22 include three with both encoding and editorial defects. All were recoverable as inputs. Both branches started from 68 original passes plus six mechanical recoveries. All figures below precede independent audit.

| Repair effort | First round | Second round gain | Cumulative recovery | Yield after one | Yield after two |
| --- | ---: | ---: | ---: | ---: | ---: |
| Medium | 16/22 | 4/6 | 20/22 | 90/96 | 94/96 |
| Extra high | 20/22 | 2/2 | 22/22 | 94/96 | 96/96 |

Extra high won six, lost two and tied 14 matched comparisons after one round. After two it won two, lost none and tied 20. Descriptive 95% Wilson intervals for cumulative recovery are 72.2–97.5% and 85.1–100%. For total yield they are 92.7–99.4% and 96.2–100%. The branches share parents and 74 carried passes. These intervals ignore clustering and selection. Neither is a forecast for a new cohort.

## Effort and reviewer behavior

| Branch | Attempts | Author contexts | Blind solves | Ratings | Split decisions | Attempts per recovery |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Medium | 28 | 6 | 56 | 56 | 5 | 1.40 |
| Extra high | 24 | 5 | 48 | 48 | 2 | 1.09 |

All 52 submissions were valid on arrival. All 104 solves matched. Both rounds used two mixed panels each with two independent readers and two turns per reader. Agreement was 38/44 and 7/8. The first-round author window from the shared freeze was 201.7 seconds and the review window from packet lock was 342.7 seconds. The second round used 74.1 and 112.8 seconds respectively from the [retry freeze](retry.sha256) and packet lock. These include scheduling. Extra high used four fewer attempts but its compute and price per call are unknown.

## New and persistent concerns

Compared with their immediate parents, first-round medium repairs drew new weak-choice flags on U002 and U066 and a new bypass flag on U008. In round two the U066 bypass reappeared after a first-round weak-choice failure. No new flags of those kinds appeared in the extra-high branch. Differences in reader detection can produce new flags without a newly introduced defect.

Quarantine medium U002 and U066. Both readers found that the proposed error behind a pair of filter percentages reproduced only one number on U002. On U066 one reader found that calculating the threshold alone disclosed the outcome without checking the vote. The other accepted it. No further attempts. Extra high had no residual failures under the two-reader rule. Keep the separate audit findings attached to each branch. Never substitute another branch's version.
