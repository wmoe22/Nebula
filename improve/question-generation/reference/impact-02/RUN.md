# Impact 02 execution record

The [protocol](PROTOCOL.md), [builder](prepare.py) and eight exact briefs were [hashed](freeze.sha256) at 05:09:12 UTC, before dispatch. Eight isolated GPT-6.2 Sol medium author contexts each received only a file pointer, the same one-write instruction and their assigned brief. Dispatch order B0, T1, C0, R1, B1, R0, T0, C1. The prior pilot used a different reference family for each operation. The new sources supplied abstract features only. Page 218 Q7 itself has a one-event elimination route. No author saw that example, any choices or published language.

The last submission was written at 05:11:46 UTC. Elapsed from freeze was 153.7 seconds including dispatch and queuing, with at most three concurrent contexts. Eight calls, zero retries, 48 submissions. The service did not expose per-call billed tokens, currency charges or active generation time. Byte counts cover the saved brief and submitted JSON including whitespace, excluding context, tools and reasoning. They describe payload size, not a bill.

| Condition | Calls | Brief bytes | Response bytes |
| --- | ---: | ---: | ---: |
| Basic | 2 | 2,471 | 5,643 |
| Cues | 2 | 3,405 | 5,912 |
| Reasoning | 2 | 3,569 | 6,515 |
| Both | 2 | 4,503 | 6,225 |

## Blind controls

[Packet code](packet.py) and [solve](solve.txt) and [judgment](judge.txt) instructions were [hashed](review.sha256) before review. The coordinator retained the mapping. Seed 261213 balanced each panel with one item from each of the twelve slots and one of each operation per arm. Every item has a neutral ID. Choices are shuffled once. The second reader receives the same options in reverse question order. The two readers of a panel see no other panels. No reader gets a reference cue, hypothesis, other votes or automatic findings.

## Independent checks

[Arithmetic](audit.py) uses coordinator-transcribed stem inputs with the shuffled options. C stores supply and per-output use in common units, then the stated unit count or zero if absent. Combined quantities are calculated before division. For bottle problems fractional liters stay in liters. P stores favorable and total counts for each event. Q stores coefficients after moving terms left and an indicator that a nonzero constant stood alone on the right. Check both root sum and product. Normalize signs and unordered pairs. Each cue is assessed independently. Structural features never enter the numeric rating.

The original bank and pilot batch files contributed 334 prompts and Impact 01 added 18 stems. The 352 records contain 278 unique normalized stems. No exact repeats against those stems or within the run. This screen cannot rule out mathematical or narrative near-duplicates. Shared tasks and variables were specified by design. No passages or visuals were required or used. All results are editorial, before phone or learner checks.

## Analysis safeguards

Both blind solves were locked before each panel's anonymous reveal. Eight fresh GPT-6.2 Sol high contexts completed 96 solves. Each received its own second turn for ratings. All answers matched. The solve and judgment records remain separate. A reader pass combines the explicit usable verdict, key agreement and rubric thresholds. A critical flag from either reader blocks under the conservative two-reader rule. Reviewers may differ about whether an alternate method legitimately uses the skill. Retain their disagreements.

[Additional checks](sensitivity.py) were defined after seeing the submissions. They are outside the primary comparison. First, compare coefficients with the development equation after moving all terms left, including the sign-reflected version. Second, hide one favorable count in a probability problem while retaining both list sizes. Enumerate each possible nontrivial integer value of that count, keeping the other favorable count fixed. Count exact answer options consistent with those products. A singleton indicates an elimination route using the sample-space structure. It may require real joint-probability reasoning. The automatic primary gate uses the simpler marginal bound. Reviewers can independently identify other demonstrated bypasses. Neither diagnostic changes saved ratings.

## Reproduction

Run from the root in the original private workspace. The frozen builder writes once. Do not regenerate author submissions. [Packet replay](packet.py), [audit](audit.py), [scoring](results.py) and [report](report.py) compare saved artifacts on rerun. The locks identify the original files, solves and judgments. The repository contains only the aggregate and coded results. Private text, keys, explanations and full review evidence stay in ignored work/ged-reference-impact-02/.

```sh
D=improve/question-generation/reference/impact-02
sha256sum -c "$D/freeze.sha256"
sha256sum -c "$D/review.sha256"
sha256sum -c "$D/evidence.sha256"
python3 -B "$D/test_impact.py"
python3 -B "$D/report.py"
python3 -B "$D/roots.py"
python3 -B improve/question-generation/reference/impact-01/verify.py
make check
```

The archived packet script retains one unused import to keep its pre-review hash unchanged. It has no effect on the experiment.

## Verified checkpoint

All three checksum manifests passed. The evidence manifest covers 62 private files and seven analysis files including the coded decisions. The prior normalized stem hashes are pinned for repeatability. Replaying the report produced byte-identical output. Five synthetic controls passed, covering one-event bounds in either direction, structural independence, reversed duplicate pairs, label invariance and paired comparisons. The original Impact 01 protocol and 15 private artifacts verified. Repository layout, brand and all 125 Python tests passed. Ruff passed on the new files excluding the pinned packet script described above. [Results and limitations](RESULTS.md)
