# Targeted GED crop trial

The [40-page trial](RESULTS.md) found missing numbers, missing fields and disagreement about graphics. This follow-up asks whether two constrained readings of each uncertain region can recover a tentative transcription with supporting evidence. It reuses known failures, so the results only describe this sample.

## Operating the launcher

From the repository root, use the [launcher](../../scripts/improve_ged.sh) with the frozen trial and private Git snapshot in place.

```sh
./scripts/improve_ged.sh plan
./scripts/improve_ged.sh start
./scripts/improve_ged.sh status
./scripts/improve_ged.sh report
```

- `plan` builds or checks the fixed crop list locally. It uses Poppler and Python, checks the source PDF and Markdown hashes and binds the jobs to the previous comparison.
- `start` launches a background run with its own private log. Use `run` for the foreground equivalent. The launcher requires uv, Modal credentials and ImageMagick. Keep the local machine connected and awake for streaming checkpoints. Closing a terminal after starting with nohup is fine.
- `status` reads local checkpoints. Matched means two Qwen readings agreed. Unresolved includes disagreement and unreadable regions. Check the log for worker errors if the counts stop changing.
- `report` rebuilds the local comparison and candidate list without a GPU. Running it partway through includes unread entries. The launcher also runs it on normal completion.
- After interruption, `start` resumes from saved attempts if a reservation remains. A completed run or a plateau uses no more GPU on restart. No automatic paid relaunch occurs. The launcher lock prevents two local workers running together.

## Sample and safeguards

The [planner](../../scripts/ged_pdf_trial/loop.py) takes the 16 numbered expressions on Math 87, 14 on Math 94, ten restarted rows on Math 424 and six numbered rows on Language 94. The last page repeats numbers. It also selects the embedded image regions taller than 90 PDF points on flagged pages. Twelve regions met that rule. Some contain tables or other material. The original region coordinates and the full pages stay available. There is no automatic association of graphics with questions.

The [worker](../../scripts/ged_pdf_trial/vision.py) receives cropped JPEGs, job identifiers, expected numbers for programmatic checks and a random visual test. The model sees images and prompts only. The full PDFs, Markdown, prior output and earlier reviewer files are excluded. After the visual test, two fresh conversations read each crop under a JSON schema. A retry changes the reading instruction. Unmatched crops can receive three retries. The worker stops when a retry round gains no matches, when there is nothing left, or at the time limit.

One A100 80 GB container at a time, 30 minutes per invocation, up to two launch reservations in this checkout. This limits requested GPU time to one hour across those reservations. It does not enforce an account dollar cap. Interrupted launches consume a reservation. Keep the reservation files in place.

The [local report](../../scripts/ged_pdf_trial/report.py) keeps punctuation, operators and spaces between numbers. It compares both readings against the printed number, the native PDF words inside the crop, the previous question stem and the page-scoped Markdown. A native conflict blocks candidacy. An image-only row needs a matching Markdown substring for candidacy. Such a match may refer to another item in the citation range. Graphics and Language 94 always require review. No result changes the source, app, published bank or earlier trial.

Private evidence lives under `work/ged-pdf-40/followup/`. Each attempt has a JSON checkpoint and references the crop digest. Use `review.json` for the complete comparison and `candidates.json` for tentative rows only. Each is a row-level record. It does not certify a complete question, its answer or its difficulty.

## December 12 results

The [Modal invocation](https://modal.com/apps/wmoe22/main/ap-pRimVspf0EaIvvlBOFx9w8) stopped after about 613 worker seconds through the last checkpoint, including startup. The 136 pairs used 272 crop readings plus a random visual test.

| Round | Crops attempted | New matching pairs | New supported candidates |
| --- | ---: | ---: | ---: |
| Initial | 58 | 24 | 7 |
| Retry 1 | 34 | 11 | 3 |
| Retry 2 | 23 | 2 | 0 |
| Retry 3 | 21 | 2 | 0 |

All ten supported rows came from Math 424. The prior whole-page response omitted their numbers. Each agreed with native text and appeared in the Markdown range. The crop method recovered content already in Markdown, so these are not ten new items for the bank.

Of 30 fraction crops, 26 had matching readings and 14 of those matched the previous full-page stem exactly. None had independent text support. Only one of twelve graphic regions yielded the same label transcription twice. Two of six Language 94 regions matched twice, with ambiguous numbering or incomplete boundaries. All 48 of these regions remain held. Agreement across attempts does not establish correctness.

A repeat of the completed launcher produced identical report hashes with one reservation still used. The main limitation is that retries optimize for agreement between readings. The last two rounds produced no extra supported candidates. For the next experiment, preserve image-only expressions as source crops and assess individual diagram labels against independent evidence before spending on more retries.

## Owner review

The [checklist generator](../../scripts/ged_pdf_trial/flags.py) flagged all 58 regions in `work/ged-pdf-40/followup/CHECKLIST.md`. The 48 holds come first, followed by ten supported rows for confirmation. Each entry contains the crop, both final readings, links to the full page and PDF, and a place to record the decision. Repeating the launcher preserves the existing checklist. The checklist is private and decisions remain manual.
