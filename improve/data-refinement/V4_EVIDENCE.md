# V4 evidence review · December 13, 2026

[Plan](README.md) · [Previous retry](V3_RETRY.md) · [Inventory builder](../../scripts/ged_refinement/evidence.py) · [Reviewed regions](../../scripts/ged_refinement/held_scope.tsv) · [Offline follow-up](../../scripts/ged_refinement/followup.py)

## Can separate views recover missing evidence?

Reviewed all 57 held starts locally against the saved crops and PDF layouts. The 43 prior candidates remain frozen. All 57 stay held, including 15 with no V3 issue flags. Zero approvals. This exploratory review used known cases and prior readings. It cannot establish independent transcription accuracy.

The inventory joins the V4 dispositions to V3 by unique ID, checks source ranges, groups and parent hashes, and records the original risks, overlapping issues, required evidence and PDF regions. Counts include 17 number mismatches, 16 incomplete readings, seven primary visual flags and four lost option sets. The four earlier continuation cases retain a separate check. The extra division exercise stays outside the denominator.

### Number evidence

| Scope | Exact | Terminal dot verified in both texts | Unresolved mismatch |
| --- | ---: | ---: | ---: |
| 71 primary retries | 46 | 8 | 17 |
| 57 still held | 34 | 6 | 17 |

At 432 dpi, seven isolated markers looked clear. Ten showed a partial leading digit. Keep those ten for comparison with another page source. Never fill in a digit from sequence alone.

To measure the effect of the marker field, the local probe substituted the expected number in memory and reran the original comparison with other flags intact. Only three of the seven clear cases then matched both texts, Language 1870, Science 218 and tests 184. Two disagreed and two retained flags. Even among the ten damaged markers, two full matches and one prefix match would have been possible. This is why the probe cannot promote records or overwrite readings.

### Choices and shared material

All four missing sets are visible in the V3 images. Dedicated option crops preserve 15 entries. Comparing V2 choices individually with PDF tokens confirmed order and text for Social 1024, Social 3797 and tests 2712. Social 3797 has three unlabeled dropdown entries. Science 809 has an image-only fraction in A. Keep the original option image and verify it visually. No V2 choices were spliced into V3.

The 57 formats comprise 27 ordinary A–D, six labeled dropdowns, four unlabeled dropdowns and 20 other tasks. The 49 context views include directions, passages, diagrams and response areas. Science 877 needs the matching table on PDF page 39. Social 3704 needs both the chart on 154 and ranking grid on 155. Six records still require printed page references to be resolved. Contact-sheet inspection caught part of the next exercise in Math 2384's directions. The final view stops before that exercise.

The provisional groups cover 27 apparent printed ranges, nine starts outside their linked range and four links to general directions. Of 17 ungrouped starts, three need shared material. Language 4775 and 4809 share a writing prompt and Language 6768 belongs with the surrounding passage. Keep all source IDs. Treat shared material as a split constraint even before deduplication.

### Regression checks

All three tighter crops match their saved hashes and start with the expected native token. Math 7939 removes the previous expression. Math 6461 still includes the next directions. Math 12167 retains the grid but clips the first digit. A native token alone cannot verify pixels. The numeric checks retain the reversed operands in Math 1924, the extra exercise's disputed leading digit and the 3/5 missing from both texts in pretest 557.

## Private checkpoint and verification

Run locally from the root with the pinned evidence, Poppler and Pillow.

```bash
python3 -m scripts.ged_refinement.status --retry
python3 -m scripts.ged_refinement.evidence
python3 -m scripts.ged_refinement.followup
make check
```

Both builders reproduced identical edition IDs. Under ignored `work/ged-refinement/`, use `v4-evidence/aca7db70218d461a/inventory.jsonl` and `v4-followup/79f054ca00cde342/{plan.json,options.jsonl}`. View paths are relative to `v4-evidence/`. Preserve the preliminary `2390b5fac1a0ea1c` edition and local inspection sheets in `v4-inspection/`. The final edition supersedes the preliminary framing and adds marker probes and page checks. All 95 V3 responses were present. Layout, brand, 110 tests and Ruff checks on the new Python files passed.

## Proposed follow-up

The offline plan contains 17 distinct views across 12 cases, totaling 2,166,082 bytes. Test seven clear markers, four option sets and six contexts (the four option cases plus two missing response areas). The proposed ceiling is one A100 80 GB function for 900 seconds including startup, one image control, at most 4 MB of task images and no automatic retries. Prior startup alone took up to 579.2 seconds. This time limit does not establish cost. No reservation or paid run was made. Remaining credit and actual past charges are unknown.

Before launching, establish the available spend and implement a separate worker with role-specific schemas. Give it only the images and instructions. Keep expected digits, counts, source text, IDs and keys out of prompts. Lock raw responses first. Require exact visible digits, ordered labels and text including fractions, and complete stimulus and response regions linked to the printed scope. Compare each role separately. Reject lost entries, stop on a failed control, unchanged evidence, plateau or budget limit, and count prior attempts toward the three-repair limit. Preserve every hold until the full record passes. Independent audit, deduplication, blind solves and answer checks remain pending.
