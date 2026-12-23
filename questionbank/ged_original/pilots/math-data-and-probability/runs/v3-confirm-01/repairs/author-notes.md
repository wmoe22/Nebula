# DP6 retry 1 author notes

Both scenarios are original fictional contexts authored in-house for the V3 confirmation run. This retry keeps the art-fair additions and reading-night transfer, the stable item IDs and group identifiers, and the hard choice format with a basic calculator and 120 seconds per item. Each choice gives a group and a gap rounded to the nearest tenth of a percentage point.

## DP6A — Art fair

Pouch A starts with 11 stars out of 28 tiles and ends with 13 out of 31. Pouch B starts with 20 stars out of 48 tiles and ends with 23 out of 59. The shortest solution is to enter `(13/31 − 23/59) × 100` and round once. The exact gap is 5,400/1,829 percentage points, about 2.95243, so the key is **Pouch A by 3.0 percentage points** (second choice).

| Total used for A | Total used for B | Exact A probability | Exact B probability | Winner and exact gap in percentage points | Rounded gap | Choice |
| --- | --- | --- | --- | --- | --- | --- |
| Updated | Updated | 13/31 | 23/59 | A, 5400/1829 | 3.0 | 2 |
| Original | Updated | 13/28 | 23/59 | A, 3075/413 | 7.4 | 4 |
| Updated | Original | 13/31 | 23/48 | B, 2225/372 | 6.0 | 1 |
| Original | Original | 13/28 | 23/48 | B, 125/84 | 1.5 | 3 |

The rows and columns below give the exact probabilities used in each group. Each cell gives the winner and the gap rounded once to the nearest tenth of a percentage point.

| A probability | B updated, 23/59 | B original total, 23/48 | B unchanged, 20/48 | B original star count, 20/59 |
| --- | --- | --- | --- | --- |
| Updated, 13/31 | A 3.0 | B 6.0 | A 0.3 | A 8.0 |
| Original total, 13/28 | A 7.4 | B 1.5 | A 4.8 | A 12.5 |
| Unchanged, 11/28 | A 0.3 | B 8.6 | B 2.4 | A 5.4 |
| Original star count, 11/31 | B 3.5 | B 12.4 | B 6.2 | A 1.6 |

Raw updated star counts favor B (23 to 13), and comparing the number of added stars also favors B (3 to 2). The original probabilities favor B, and the updated probabilities reverse that ranking. Identifying A alone leaves gaps of 3.0 and 7.4. Rounding the individual percentages first gives 41.9% and 39.0%, a gap of 2.9 points. Computing percent increase relative to B gives 7.6% instead of the percentage-point gap. The key's gap lies between the smallest and largest displayed gaps.

## DP6B — Reading night

Box L starts with 14 prize envelopes out of 45 and ends with 16 out of 49. Box R starts with 9 prize envelopes out of 23 and ends with 7 out of 19. The shortest solution is to enter `(7/19 − 16/49) × 100` and round once. The exact gap is 3,900/931 percentage points, about 4.18904, so the key is **Box R by 4.2 percentage points** (fourth choice).

| Total used for L | Total used for R | Exact L probability | Exact R probability | Winner and exact gap in percentage points | Rounded gap | Choice |
| --- | --- | --- | --- | --- | --- | --- |
| Updated | Updated | 16/49 | 7/19 | R, 3900/931 | 4.2 | 4 |
| Original | Updated | 16/45 | 7/19 | R, 220/171 | 1.3 | 1 |
| Updated | Original | 16/49 | 7/23 | L, 2500/1127 | 2.2 | 3 |
| Original | Original | 16/45 | 7/23 | L, 1060/207 | 5.1 | 2 |

| L probability | R updated, 7/19 | R original total, 7/23 | R unchanged, 9/23 | R original prize count, 9/19 |
| --- | --- | --- | --- | --- |
| Updated, 16/49 | R 4.2 | L 2.2 | R 6.5 | R 14.7 |
| Original total, 16/45 | R 1.3 | L 5.1 | R 3.6 | R 11.8 |
| Unchanged, 14/45 | R 5.7 | L 0.7 | R 8.0 | R 16.3 |
| Original prize count, 14/49 | R 8.3 | R 1.9 | R 10.6 | R 18.8 |

Raw updated prize counts favor L (16 to 7). Looking only at which box gained prize envelopes also favors L. Identifying R alone leaves gaps of 1.3 and 4.2. Rounding the individual percentages first gives 36.8% and 32.7%, a gap of 4.1 points. Computing percent increase relative to L gives 12.8% instead of the percentage-point gap. The key's gap lies between the smallest and largest displayed gaps. The transfer changes the totals in opposite directions, so using either old total shifts the comparison toward L. Using both old totals shifts it furthest toward L.
