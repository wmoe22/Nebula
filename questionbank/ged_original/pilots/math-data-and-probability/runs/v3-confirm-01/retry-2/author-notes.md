# DP6 author notes

Both in-house scenarios and bank settings carry over from retry 1. The count sets came from the coordinator’s search and were independently verified with exact rational arithmetic. For either item, update the favorable counts and totals, subtract the two probabilities, multiply by 100 and round once.

| Item | Route | Exact probabilities in passage order | Exact signed percentage-point gap | Rounded result |
| --- | --- | --- | --- | --- |
| DP6A | Both totals updated | 18/35, 29/59 | 940/413 | A by 2.3 |
| DP6A | A total stale | 18/30, 29/59 | 640/59 | A by 10.8 |
| DP6A | B total stale | 18/35, 29/47 | −3380/329 | B by 10.3 |
| DP6A | Both totals stale | 18/30, 29/47 | −80/47 | B by 1.7 |
| DP6B | Both totals updated | 25/62, 16/31 | −350/31 | R by 11.3 |
| DP6B | L total stale | 25/50, 16/31 | −50/31 | R by 1.6 |
| DP6B | R total stale | 25/62, 16/43 | 4150/1333 | L by 3.1 |
| DP6B | Both totals stale | 25/50, 16/43 | 550/43 | L by 12.8 |

With both updated totals and just one updated favorable count, exact enumeration of integer counts finds both the key and another option in either direction of inference. Each pair below lists the alternative favorable counts in passage order.

| Item | First updated count known | Second updated count known | Original counts and totals known, composition withheld |
| --- | --- | --- | --- |
| DP6A | (18, 24) gives A by 10.8 | (21, 29) gives A by 10.8 | Adding (2, 2) or (5, 7) star tiles gives A by 10.8. Adding (0, 6) gives B by 1.7. |
| DP6B | (25, 13) gives R by 1.6 | (31, 16) gives R by 1.6 | Transferring 4 prize envelopes gives (27, 14) and R by 1.6. |

The following table checks the original ratios for either or both groups and the original favorable counts with updated totals. All entries are rounded percentage-point results.

| Item | First group entirely stale | Second group entirely stale | Both groups entirely stale | First favorable count stale | Second favorable count stale | Both favorable counts stale |
| --- | --- | --- | --- | --- | --- | --- |
| DP6A | A by 4.2 | A by 4.6 | A by 6.5 | B by 3.4 | A by 14.1 | A by 8.4 |
| DP6B | R by 5.6 | R by 1.5 | L by 4.1 | R by 14.5 | R by 17.7 | R by 21.0 |

All 12 combinations per item that use any stale favorable count miss all four options. Raw updated favorable counts point to B and L respectively, the larger updated totals point to B and L, and both starting probabilities favor the first group. The transfer reverses that starting winner in DP6B. Each winner has two choices. The key is the second-smallest displayed gap in DP6A and the second-largest in DP6B.
