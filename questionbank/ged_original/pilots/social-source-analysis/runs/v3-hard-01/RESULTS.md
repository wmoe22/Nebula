# SA6 · Evidence in two historical records

[Author brief](brief.md) · [Review plan](protocol.md) · [Original drafts](bank/batches/submission.json) · [Frozen inputs](verification/inputs.sha256) · [All initial responses](verification/checks.csv)

## Original experiment

The earlier two SA6 revisions attracted eight correct forced guesses from eight partial views. These new scenarios test a stronger condition. When only one fact changes, does the best answer change for a defensible reason? A solver saw only one version of each scenario. The four answer texts stayed fixed. Each change used the original full choice order. Labels and choices in other packets were shuffled independently, so compare by text.

| Evidence | Larkport ferry | Briarton flood |
| --- | --- | --- |
| [First full solve](review/full.csv) and [second](review/repeat.csv) | Both correct, easy and medium | Both correct, easy twice |
| [No records](review/none.csv) and [headings only](review/labels.csv) | Both missed | Both leaned toward the key |
| [First](review/first.csv) and [second](review/second.csv) body separately | First missed, second leaned toward key | Both leaned toward key |
| [Change to record 1](review/change1.csv) | Earlier log leaves no direct observation in the target week. Unresolved ranking. | Ward breakdown makes the census directly usable. Clear change. |
| [Change to record 2](review/change2.csv) | Logged actual times at both terminals make the report directly usable. Clear change. | Post-flood sample leaves a choice between wrong dates and wrong population. Unresolved ranking. |

The full readers gave four correct responses out of four. The partial readers matched five of eight keys and all named rivals. The altered cases produced four predicted picks, but only two demonstrated a justified change in the preferred evidence. The other two readers explicitly identified the sole true comparison and explained why it did not establish which record was more useful. They rated those cases hard. Ambiguity is a poor basis for a difficulty label.

The [ferry explanation](author.md) prioritizes measuring actual departures at one terminal over recording requested times at both. The question supplies no rule for how to trade coverage against measurement. In the flood item the random sample measures the correct population and dates, while the census pools all wards. That distinction supports introductory practice, even though repeated mentions of the target population suggest the key. See the [editorial decision](review/editorial.md) and [ratings](review/ratings.csv).

During [calibration](review/calibration.md) a reviewer initially said the final month settled the repaired comparison. [Checking the alternatives](verification/calibration-check.py) left B and D. The recorded correction and [independent check](review/calibration2.md) preserve the distinction between guessing the most common components and demonstrating a uniquely supported answer.

## Targeted revision

A single retry tested whether an explicit standard for what the records can establish could settle the weak comparisons. It also tested the flood question’s persistent answer cue. The two revised scenarios reuse the original settings. Count them once each. Neither altered case nor any retry adds new inventory.

[First revision](repairs/retry-1/bank/batches/submission.json) · [Answers and probes](verification/retry-checks.csv) · [Review](repairs/retry-1/review/editorial.md)

The revised prompts ask which tables supply the counts to calculate a precisely defined share. Each question permits either source, both or neither. This changes the reasoning from ranking incomplete sources to testing sufficiency for one common question. No numerical calculation is required. The reader can use subtraction to recover the missing count.

All four full answers matched. Three of eight partial picks matched, with no decisive partial judgment. All four altered picks matched too. A full reader and a probe reader independently noted that the ferry log counted trips at departure without establishing that they finished. That caveat affects the question about completed trips.

[Second ferry revision](repairs/retry-2/bank/batches/submission.json) adds one sentence confirming completion. Its original prompt and all choices are unchanged. We reused the no-body, heading-only and second-body results after checking identical learner content, remapping the earlier Q2, Q1 and Q1 respectively to Q1. These are the same judgments. New readers saw the five affected views. Keep the [full decision](repairs/retry-2/review/decision.md) and [results](verification/ferry-checks.csv) separate from the first retry.

## Final decision

Both fresh ferry readers derived the share and rated the question medium. Changing the log dates made neither record sufficient. Switching the report to actual times made both sufficient. The two correct partial answers were a lean and a guess. The flood readers split easy and medium. Use easy because checking unit and coverage eliminates the other choices without deriving the numerator.

Across the final versions, full readers matched 4/4 keys. Partial readers matched 3/8, with no decisive route. All four changed answers matched predictions. Treat three as clear. The [flood coverage probe](repairs/retry-1/review/change2.csv) assumes two riverside streets cover only part of the ward. That detail appears only in the probe. No additional trials or independent readers are implied by reusing unchanged views.

Keep [two isolated practice drafts](candidates/batches/practice.json). Each explanation now finishes the division. [Candidate review](candidates/decision.md) · [Bank validation](verification/candidates.txt) · [Phone test](verification/candidate-flutter.log). Stop here after five submissions across two scenarios. Zero of two met the hard target, initially or after revision. The sufficiency questions cannot establish improvement at ranking sources. These are AI judgments without learner or timing data.

## Reproduce from the repository root

Run the following in Bash. The CSV checks compare selections with mapped keys. Read the reasons separately to assess whether the change was justified.

```bash
r=questionbank/ged_original/pilots/social-source-analysis/runs/v3-hard-01
p=improve/question-generation/v3/sa6.py
sha256sum --quiet -c "$r/verification/inputs.sha256"
python3 "$p" | diff - "$r/verification/checks.csv"
python3 "$p" --retry 1 | diff - "$r/verification/retry-checks.csv"
python3 "$p" --retry 2 | diff - "$r/verification/ferry-checks.csv"
python3 scripts/ged_bank.py --bank "$r/candidates"
```
