# Social Studies · Source analysis · December 12, 2026

Can we get students to weigh the actual records by contrasting different scopes and different kinds of evidence?

**Both targeted first attempts failed.** The new drafts used 753 words across passages, questions and options, compared with 766 in the [original V1 submission](../20261211T083821Z/bank/batches/submission.json). Both masked readers still found a unique answer to SA4 and SA6. The useful change was to put the information that separates plausible alternatives inside the record.

## What we measured

The [brief](brief.md) retained the original grid. The author used new fictional settings and saved [private notes](author.md). The [original](bank/batches/submission.json) was frozen before comparison. The editor [calibrated](review/calibration.md) on two known failures and their repairs, then locked [blind answers](review/blind.md) and [preferences](review/preferences.csv) before seeing the [mapping](review/mapping.json). All reviewers were independent AI agents using gpt-6.2-sol at high reasoning. The author used the same model at medium. Human review, learner timing and cost per scenario remain unmeasured.

- Both versions had the same correct letter in every pair. The initial reviewer noticed the pattern. A fresh reviewer received [mixed questions with shuffled choices](review/independent.json) and [answered all 12 correctly](review/independent.csv). This checks the keys independently. Pair preferences still come from one comparator.
- Two separate reviewers each matched 11 of 12 keys, including guesses. One saw [questions and choices alone](review/masked.csv), the other [also saw attributions](review/labels.csv). Each missed only V2 SA3. The [mask mapping](review/masked-map.json) connects their labels to the blind pairs. Both called Q10 and Q03 decisive without source content. A choice that supplies direct evidence can legitimately answer an easy question. A unique choice that bypasses the comparison fails the target.
- The editor preferred V1 on both targets and two controls. V2 won SA1. The [comparison sheet](../../../../../../improve/question-generation/v2/pairs.csv) counts SA3 as unresolved because audience and stance use different reasoning. The original B preference is preserved.

## Item decisions

See the [editorial record](review/editorial.md), [V1 ratings](review/ratings-v1.csv) and [V2 ratings](review/ratings.csv). Historical score routing labels refer to the assigned AI review here. The V1 rescore is specific to this experiment.

| Slot | Pair | First V2 decision | Reason and action |
| --- | --- | --- | --- |
| SA1 | 4 | Accept | The letter separates the request for lamps from its background. |
| SA2 | 2 | Revise | Only the longest option repeated the attendance and work cues. |
| SA3 | 3 | Accept as easy | The counter identifies the audience. Both masked readers missed this item. |
| SA4 | 5 | Block | The Saturday route and departure interval uniquely identified C without a baseline. The repair requires finding the island whose ferry arrives after closing. |
| SA5 | 6 | Accept as easy | The director’s forecast is clearly marked. Authorship and the alternatives also cue it. Use for introductory practice. |
| SA6 | 1 | Block | Only D included counties and issue dates. Exact lead times also need the hearing date in the other source. The repair separates the first open shift from the first application. |

In the [target retry](repairs/retry-1/bank/batches/submission.json), the [masked reader](repairs/retry-1/review/labels.md) picked B and C. The [full reader](repairs/retry-1/review/blind.md) picked C and D. All four islands gained applications, and the largest gain was on the wrong island. The contemporaneous clerks recorded applications, while later research recovered actual opening dates. Both sources now cover three offices. This changes the original geographic contrast to a difference in what events were recorded. The [review](repairs/retry-1/review/decision.md) supports introductory practice. Neither item demands a numerical comparison across records.

The [SA2 replacement](repairs/sa2/bank/batches/submission.json) gives four real survey findings in parallel. The report identifies who arranged the radio announcement. See the [blind response](repairs/sa2/review/blind.md) and [decision](repairs/sa2/review/decision.md).

## Practice disposition and checks

Three of six first attempts were usable, including two difficulty changes. Only SA1 passed at its intended level. The [six draft candidates](candidates/batches/practice.json) include three replacements and six distinct scenarios. I used easy for all six, taking the lower end of the SA6 estimate and retaining original time allowances pending observation. At 803 words the candidates are longer than the originals. Keep medium and hard coverage open. These drafts are isolated from approved inventory.

From the repository root set `RUN=questionbank/ged_original/pilots/social-source-analysis/runs/v2-source-01` and run

```sh
sha256sum -c "$RUN/verification/original.sha256"
python3 scripts/ged_bank.py --bank "$RUN/candidates"
python3 scripts/ged_quality.py "$RUN/review/ratings.csv"
python3 scripts/ged_quality.py "$RUN/review/ratings-v1.csv"
python3 scripts/ged_benchmark.py
(cd mobile && flutter test --no-pub --dart-define=PILOT_BANK="../$RUN/candidates/batches/practice.json" test/ged_science_pilot_test.dart)
```

The 320 logical pixel widget checks cover the source, choice selection and score for [V1](verification/v1.log), [V2](verification/v2.log) and [candidates](verification/candidates.log). They cannot measure comprehension or completion time.
