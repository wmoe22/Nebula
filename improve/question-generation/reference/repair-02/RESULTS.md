# Impact 02 · one repair recovered 19 of 30 rejections

**Keep reasoning alone as the working baseline.** Adding PDF cues narrowed the gap from three passes to one after repair. Combined guidance still took more work per screened pass on both measures. This small study measures editorial outcomes for text-only GED Math. No item was approved for use.

[Original results](../impact-02/RESULTS.md) · [Repair protocol](PROTOCOL.md) · [Execution and replay](RUN.md) · [Coded decisions](decisions.csv)

## Recovery

Every rejected draft received one attempt. Severity uses the original union of critical flags. Each row retains the same twelve slots. A final pass is an original pass or a successful repair.

| Original guidance | First passes | Recovered critical | Recovered other | All recovered | Final passes | Final passes outside prior holds |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| B · basic | 2 | 4/7 | 3/3 | 7/10 | 9/12 | 7 |
| C · PDF cues | 3 | 3/6 | 3/3 | 6/9 | 9/12 | 7 |
| R · reasoning | 8 | 1/3 | 1/1 | 2/4 | 10/12 | 9 |
| T · both | 5 | 0/1 | 4/6 | 4/7 | 9/12 | 9 |
| Total | 18 | 8/17 | 11/13 | 19/30 | 37/48 | 32 |

Keep all six prior holds. Equation relatives N11 (B) and N01 (C) passed repair, while N25 (C) failed. Original passes N10 (B), N44 (C) and N28 (R) remain withheld for single-relation shortcuts. The last column removes only the five passing holds. It confers no clearance.

## What still failed

All 60 locked solves matched. Exact arithmetic confirmed the keys under the intended readings. No primary automatic check flagged a duplicate, invalid option set, key error or single-event marginal bound. The readers split on eight decisions and both rejected three. All eleven failures count. Recovery was 10/10 for capacity, 5/9 for probability and 4/11 for quadratics.

- **Nine items flagged for bypass.** Seven repeated an original bypass code. Two newly flagged cases were formerly rejected for weak choices. Both readers flagged each. In N24 the sum alone identified the pair, with two options matching the product. In N46 fixing the blue count left only one feasible answer on the outcome grid. These were also the only two extra diagnostic hits. Neither diagnostic entered primary scoring.
- **Seven disputed bypasses.** One reader on N22 used the common denominator and afternoon count, while the other accepted the joint calculation. On N02, N21, N25, N30, N31 and N34 one reader found that substituting a single root selected the pair. The other accepted each explanation. These routes can use genuine algebra while leaving the second root unchecked.
- **Four newly reported weak choices.** N30 and N31 also had bypass flags. Readers disagreed on whether matching only the sum explained a wrong pair. On N36 one reader questioned the numerator while the other identified the later-time complement, which gives 2 × 5 out of 72. Both rejected N38 because they found no clear route to 1/35. N36 and N38 failed solely on choices. No prior weak-choice flag recurred under the [recorded coding rule](RUN.md#outcome-definitions). A newly observed problem may have been missed earlier.

**Reviewer sensitivity.** Half the ratings used replacement reviewers after the transfer. Seven of eight splits came from these panels, all in the same direction. All six disputed single-root rejections came from those panels. A [post hoc check](root_audit.py) found that one correct root appeared in only one option on 10 of 11 repaired quadratics, including all four passes (N01, N11, N16, N42) on the original panels. Treat these passes cautiously. Panel composition and reviewer continuity changed together. Specify whether checking one root suffices before another study. No verdict or hold changed.

## Effort per screened pass

Each arm started with 60 item tasks and six allocated context turns. Each attempt adds one author task, two solves and two ratings. Turns divide each batch among its items. Both measures include failed work and use the raw final passes above.

| Arm | Attempts including originals | Added tasks | Added turns | Tasks/pass, first → final | Turns/pass, first → final |
| --- | ---: | ---: | ---: | ---: | ---: |
| B | 22 | 50 | 6.7202 | 30 → 12.22 | 3.00 → 1.4134 |
| C | 21 | 45 | 5.9940 | 20 → 11.67 | 2.00 → 1.3327 |
| R | 16 | 20 | 2.5714 | 7.5 → 8.00 | 0.75 → 0.8571 |
| T | 19 | 35 | 4.7143 | 12 → 10.56 | 1.20 → 1.1905 |

Combined guidance needed seven revisions against four for reasoning alone. Even excluding prior holds, each would have nine passes with 95 versus 80 tasks. Across all arms the study used 240 initial and 150 additional tasks, or 24 initial and 20 additional turns. Batch sizes, different starting failure mixes and subjective judgments limit comparisons. [Elapsed windows and saved payloads](RUN.md#economic-accounting) do not establish active labor, tokens or monetary cost. Impact 03 remains separate.
