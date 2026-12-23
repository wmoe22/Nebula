# Repair execution · 13 December 2026

[Protocol](PROTOCOL.md) · [Repair prompts](prepare.py) · [Blinding](packet.py) · [Reader instructions](solve.txt) · [Ratings](judge.txt) · [Scoring](analyze.py) · [Effort](economics.py)

The Impact 03 evidence lock preceded this study. The repair protocol, parent map, four packets and reviewer instructions were frozen at 05:41:26 UTC. Each of four fresh GPT-6.2 Sol medium authors received only their own packet. The four original mixed panels supplied 8, 8, 6 and 8 rejected drafts respectively. All received exactly one repair. None was missing or replaced. The original arm, severity and key relationships were preserved separately from the new learner packets. Key positions could change. No accepted item entered the author files.

The four author calls took 152.8 elapsed seconds from freeze to last submission including scheduling. The saved prompts with parent text and feedback totalled 32,661 bytes and the new submissions including change notes totalled 20,651 bytes. Eight fresh GPT-6.2 Sol high contexts completed the blind solves. The four readers on panels 0 and 1 also rated their own packets. Readers saw neutral IDs and shuffled choices, never parent keys, feedback or change notes. Each panel had one version at most of any slot. Pairs saw opposite orders and both solves were locked before key access.

## Resumed review

After the [checkpoint](CHECKPOINT.md), the original contexts were unavailable. The 49 checkpoint entries, nine freeze entries and both prior evidence manifests verified before review resumed. Four separate GPT-6.2 Sol high reviewers with no inherited conversation each received only the rating instructions, one learner packet (2a, 2b, 3a or 3b), its corresponding locked solve and its anonymous panel key. Each completed one editorial turn. This changes reviewer continuity for 30 of 60 ratings. The total remains eight solve turns and eight rating turns across twelve review contexts. No author or solver ran again.

## Outcome definitions

Score with the original Impact 02 criteria. A new critical type means a primary critical code absent from the original union. A new weak-choice observation means a reader explicitly marked weak where the original evidence did not mention a distinctness or plausibility problem. All thirteen original noncritical rejections cited weak options. Among the original critical cases, N01 repeated a product-only route, N21 had a weak link to the proposed mistake and N34 lacked a plausible route. Because old judgments were free text, treat newly observed defects as signals. They could be introduced by the repair or detected only on rereading. Preserve disagreements. Never replace an archived verdict with a new one.

Exact stem comparison includes 374 prior normalized stems, exempting a revision's own parent. The comparable automatic bypass test uses each marginal separately. [Independent arithmetic](../impact-03/checks.py) also enumerates feasible counts and checks both root relations separately. Keep these additional indicators outside the primary outcome. The decisions CSV uses original arm and slot, new reviewer label, old parent label, both rubric vectors in rubric order and separate automatic and reader codes. All learner text and full justifications remain in ignored work/ged-reference-repair-02/.

## Economic accounting

Each initial arm used two author calls plus four equivalent review turns (three of twelve items in each of four panels, two readers, two stages). Each attempted repair receives 1 divided by its author batch size and 4 divided by its blind panel size in allocated context turns. Across all arms the totals are 24 initial turns and 20 additional turns. A second measure counts each item separately with one author task, two solves and two judgments on each attempt. Divide by final screened passes. These measures give different weights to batch sizes. Neither measures actual labor, billed tokens or currency. Retain held results in the comparison but identify them separately.

| Stage | Author window | Review window | Author brief / submission bytes | Learner packets / solves / keys / ratings in bytes |
| --- | ---: | ---: | ---: | ---: |
| [Original](../impact-02/RUN.md) | 153.7 s | 474.6 s | 13,948 / 24,295 | 30,308 / 27,755 / 12,753 / 40,789 |
| Repair | 152.8 s | 414.1 s | 32,661 / 20,651 | 18,900 / 13,648 / 7,709 / 20,816 |

Review spans packet lock to last judgment, including scheduling and the session transfer. Bytes count saved files once each, including both packet orders and one key per panel. Repeated reads, instructions outside those files and hidden context costs are excluded.

## Replay

Run from the repository root with the original private directories.

```sh
R=improve/question-generation/reference/repair-02
for d in impact-02 impact-03 repair-02; do
  sha256sum --quiet -c "improve/question-generation/reference/$d/evidence.sha256"
done
sha256sum --quiet -c "$R/checkpoint.sha256"
sha256sum --quiet -c "$R/freeze.sha256"
python3 -B "$R/test_repair.py"
python3 -B "$R/analyze.py"
python3 -B "$R/economics.py"
python3 -B "$R/root_audit.py"
sha256sum --quiet -c "$R/evidence.sha256"
make check
```

## Verification record

All 30 parent IDs, arms and slots matched the original rejected set. Checked the eight splits and four newly reported weak choices against the saved reasons. The [single-root audit](root_audit.py) was added after review and has no effect on scoring. The [final manifest](evidence.sha256) covers 52 private files, the study documents, manifests, coded decisions, local scripts and shared arithmetic and scoring modules. Replay preserved the hashes. The assignment test, prior manifests, repository navigation, brand checks and 125 Python tests passed. See [results](RESULTS.md).
