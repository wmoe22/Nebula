# Private author notes

Codex authored all four scenarios, datasets, prompts, choices, and explanations for this run. The scenarios and data are fictional. The run brief and bank item template supplied the task and schema. All four items allow a basic calculator.

## DP4A · Garden club seedlings

The shortest method is to total the five frequencies to 25, find position 13, and stop at the second cumulative count, 14. The answer is `7`.

| Expanded ranks | Seedlings |
| --- | ---: |
| 1–8 | 3 |
| 9–14 | 7 |
| 15–16 | 11 |
| 17–20 | 18 |
| 21–25 | 26 |

| Wrong route | Result |
| --- | ---: |
| Read the middle row's data label | 11 |
| Read the middle row's frequency | 2 |
| Take the median of the sorted frequencies 2, 4, 5, 6, 8 | 5 |
| Pick the modal number of seedlings | 3 |
| Give each displayed seedling count equal weight and find its median | 11 |
| Calculate the frequency-weighted mean | 290/25 = 11.6 |
| Calculate the mean of the five distinct labels | 65/5 = 13 |
| Average the minimum and maximum | (3 + 26)/2 = 14.5 |
| Return the middle position itself | 13 |

The tested skill is locating an odd median in the full set of observations using the frequency column. Medium difficulty is the author estimate for a compact table with an odd total.

## DP4B · Bike repair times

The shortest method is to total the five frequencies to 24, locate positions 12 and 13 using the cumulative counts, and average 13 and 18. The answer is `15.5`, also accepted as `31/2`.

| Expanded ranks | Minutes |
| --- | ---: |
| 1–4 | 2 |
| 5–6 | 8 |
| 7–12 | 13 |
| 13–20 | 18 |
| 21–24 | 28 |

| Wrong route | Result |
| --- | ---: |
| Read the middle row's data label | 13 |
| Read the middle row's frequency | 6 |
| Take the median of the sorted frequencies 2, 4, 4, 6, 8 | 4 |
| Pick the modal repair time | 18 |
| Give each displayed repair time equal weight and find its median | 13 |
| Calculate the frequency-weighted mean | 358/24 = 179/12 |
| Calculate the mean of the five distinct labels | 69/5 = 13.8 |
| Average the minimum and maximum | (2 + 28)/2 = 15 |
| Use only the lower or upper middle observation | 13 or 18 |
| Average the two middle positions themselves | 12.5 |

The tested skill is locating and averaging the two middle observations from frequencies. Medium difficulty is the author estimate. The 12th observation ends one frequency row and the 13th starts the next.

## DP6A · Art fair tile pouches

After the additions, A has 12 star tiles and its total changes from 20 to 30. B has 9 star tiles and its total changes from 15 to 18. The shortest method is to simplify the two updated fractions and compare 4/10 with 5/10.

| Totals used for A and B | A probability | B probability | Comparison | Choice position |
| --- | ---: | ---: | --- | ---: |
| Updated and updated | 12/30 = 2/5 | 9/18 = 1/2 | B higher | 3 |
| Old and updated | 12/20 = 3/5 | 9/18 = 1/2 | A higher | 1 |
| Updated and old | 12/30 = 2/5 | 9/15 = 3/5 | B higher | 2 |
| Old and old | 12/20 = 3/5 | 9/15 = 3/5 | Equal | 4 |

All three distractors use the updated event counts. Each keeps a different combination of old totals. Comparing only the favorable counts would pick A. Knowing B is higher leaves positions 2 and 3. Both fractions are needed to identify the complete answer. Hard difficulty is the author estimate for updating and comparing two sample spaces.

## DP6B · Reading night envelope boxes

After the transfer, L has 19 prize envelopes and its total changes from 36 to 39. R has 7 prize envelopes and its total changes from 16 to 13. The shortest method is to express 7/13 as 21/39 and compare it with 19/39.

| Totals used for L and R | L probability | R probability | Comparison | Choice position |
| --- | ---: | ---: | --- | ---: |
| Updated and updated | 19/39 | 7/13 | R higher (19/39 < 21/39) | 2 |
| Old and updated | 19/36 | 7/13 | R higher (247 < 252 by cross multiplication) | 3 |
| Updated and old | 19/39 | 7/16 | L higher (304 > 273 by cross multiplication) | 4 |
| Old and old | 19/36 | 7/16 | L higher (304 > 252 by cross multiplication) | 1 |

All three distractors use the updated event counts. Each keeps a different combination of old totals. Comparing favorable counts would pick L. Knowing R is higher leaves positions 2 and 3. Both fractions are needed to identify the complete answer. Hard difficulty is the author estimate for updating two groups in opposite directions and comparing nearby probabilities. One old total preserves the winner while changing the probability.

## Check and expansion criteria

This is the initial submission. Each task has two fresh items. Expansion requires fresh key confirmation, evidence of the targeted skill on both items, and zero critical failures for that task. Difficulty should be recorded separately. Preserve this submission and all retries. Stop a task after two failed targeted retries. No intake is part of this run.
