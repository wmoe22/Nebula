# Private author notes

The six draft items use original scenarios and data. Allow a basic calculator throughout. The items use subtraction, counting, and familiar fraction operations, with no additional formulas required.

| Slot | Shortest route | Tempting error and why it fails |
| --- | --- | --- |
| DP1 | Read the Saturday bar for Birch against the seed-packet axis. It ends at 8. | The 32-packet bar is Birch on Sunday. The 28- and 16-packet bars are for Alder. |
| DP2 | Subtract the minimum, 18, from the maximum, 31, to get 13. | The middle count after sorting is 26, which gives the median instead of the range. |
| DP3 | Read Maple's 20 and 28 and Cedar's 24 and 28. The increases are 8 and 4, so Maple's is larger by 4. | Both end at 28, but Cedar started 4 packets ahead of Maple. Alder's change has magnitude 12 but goes down. Birch's 32 is a Sunday count, and its increase is 24. |
| DP4 | Sum the frequencies to get 18 visitors. The 4-item row covers positions 8–12, including the two middle positions, so the median is 4. | Ignoring frequency gives the middle category, 3. Picking the category with the largest frequency gives the mode, 5. |
| DP5 | List 3, 4, 6, 8, 9, and 12 out of the 12 equally likely tokens. | Counting only multiples of 3 gives 4/12. Counting only the shared multiple gives 1/12. Summing both lists without accounting for the shared token gives 7/12. |
| DP6 | Update both counts in each box. Box A has 6 striped tiles out of 15, and Box B has 8 out of 20. Both are 40%. | Comparing 6 and 8 alone favors Box B. The plain-tile proportion is 60% in each box. |

The 32-packet chart scale starts at zero and marks every 4 packets. Saturday totals 80 packets, and Sunday totals 104. The figure description gives the same station counts and units as the chart. The table has 18 visitors and represents 67 items. Its description lists both column meanings and every row.

For DP6, keeping both original denominators after removing striped tiles gives 6/18 > 8/27. Keeping only Box A's original denominator gives 6/18 < 8/20, and keeping only Box B's gives 6/15 > 8/27. Using both original numerators and denominators also favors Box A, since 8/18 > 11/27. Either stale denominator changes the conclusion.

Regenerate both PNGs with `python3 figure-sources/render_figures.py` from the run directory. The source requires Pillow and DejaVu Sans regular and bold fonts. The compact frequency table is rendered as a PNG to keep its columns aligned, with all values also available in the figure description.
