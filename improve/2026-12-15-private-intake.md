# Private GED intake and phone checks · 15 December 2026

**Bank update following owner authorization.** Copied the verified batch into `questionbank/ged_original/batches/editorial03.json`. The bank validator confirmed 121 distinct IDs in 48 passage groups and zero approvals. The file matched the private batch byte for byte. No ledger, holds or reviewer notes were copied. No publication occurred.

**Initial private intake.** 121 of 124 candidates converted to private practice drafts. The [bank handoff](2026-12-15-bank-handoff.md) used a proposed editorial screen. No sign-off, new authoring, repairs, artwork, diagnostic allocation, release export or canonical bank writes occurred. The canonical batch directory was empty at that checkpoint. The private batch contains 109 choices and 12 numeric responses across 48 passage groups and 48 of 62 task codes. Count codes because 22 and 60 have the same task name. The 42 easy, 38 medium and 41 hard labels are targets.

| Subject | Drafts | Repair inspection | Reference | Artwork | Exemplar | Tasks without a draft |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| Math | 43 | 9 | 2 | 18 | 0 | 03, 16–21 |
| Language Arts | 34 | 2 | 3 | 0 | 3 | 37–38 |
| Science | 25 | 2 | 0 | 9 | 0 | 42–44 |
| Social Studies | 19 | 4 | 4 | 9 | 0 | 54–55 |
| Total | 121 | 17 | 9 | 36 | 3 | 14 |

The [converter](../scripts/bank/ged_intake.py) prints every ID by outcome. Private files live in `work/ged-intake-03/`. Open `batches/editorial03.json` for the bank, `intake.json` for all 186 source hashes, IDs, queue data, original judgments, role assignments, revisions and timing sources, and `holds.csv` for the 35 affected groups. Keep the ledger out of blind packets and learner assets.

## What still needs attention

- 37E, 37M and 37H lack model responses and independently reviewed rubric guidance. The generic key and a blind note allowing either position cannot substitute for those. The same requirement applies to reference holds 38E, 38M and 38H. Essay self-review remains untested on this batch.
- The nine reference holds cover four tasks. Check 03E/M, 38E/M/H, 54M/H and 55M/H by task using the [guide workflow](../agent_prompts/REFERENCE_GUIDES.md). Track the evidence for each question. Existing partial support also affects 03H, 06H, 18E/M/H and 54E.
- Keep 36 questions in 12 artwork groups deferred. Retain the additional fit flag on 18H and clarity flag on 42M. Each drawing needs a fresh solve and display check with its siblings.
- **Inspect the 17 repair flags before assigning rewrites.** All share evidence with a converted draft. Check 15M for a letter resembling a digit and 52H for competing interpretations first. Check reference fit on 03H and 06H, which also has a naturalness flag. Only naturalness fell below target on 09M, 10H, 11E, 12M, 22H, 22M, 25M, 28E, 40H, 46M, 51M, 57H and 59H. The editor marked them PASS. Inspect the actual deductions and distinguish optional polish from a defect before spending another author call. No flag was waived.
- Freeze the source in the 20 groups with both converted and held records. Three additional mixed groups from the original screen now contain only held essays. For a necessary stimulus change, version the whole group and recheck all siblings. Count previous material revisions toward the two-attempt cap. Keep the original batch immutable.

## Verification and efficiency

The original frozen hashes, preview verification, filter check and queue replay passed. The auxiliary `review/current.sha256` differs from eight first files. It is outside the handoff verification procedure. We preserved it and used `review/frozen.sha256` for the originals and the pinned queue digests for the finals. Reconciled the 20 recheck records against the actual learner and solution packets, including the 11 converted siblings or revisions. For 24H the final high-priority counts sum to 44, with 24 qualifying. With replacement the probability is (24/44)² = 36/121. The independent recheck selected D. The 46-denominator first attempt remains in the ledger.

Every converted answer matched the applicable saved quality solve. The reviewer field stays empty pending approval. The original run identifies reviewers by role, model and effort. Estimated seconds use the task brief's low, midpoint or high value by author target, with the blueprint's 60–120 range for unit rates. These are planning estimates. The numeric list covers 66 explicit strings including canonical values, reduced fractions and selected unit spellings. It does not implement arbitrary unit conversion.

A dry run validated the bank before writing. The first write created 121 drafts. Replaying checked all file bytes and created zero, including ten consecutive local replays with median 43 ms in one Python process. Batch SHA-256 is `5a2a2857fee4de4375caae81c597b1986485ed1d06051da501791bfb2da2a6cd`. The script stops on drift. Reconcile changes outside this snapshot. The web admin's local parseDraftBatch and editorItemDetails preserved all 121 IDs with zero validation issues. The admin parser assigns the importing actor and clears review fields, so preserve the private provenance ledger. No live database import was tested.

The phone check exposed raw Markdown on 60 drafts. [GedPassage](../mobile/lib/features/ged/presentation/ged_passage.dart) now renders rectangular pipe tables in practice and answer review with horizontal scrolling. Ordinary prose and malformed blocks remain text. Tested light and dark themes at double text scale. The private [pilot fixture](../mobile/test/ged_science_pilot_test.dart) checks table cells in order, prompts, options, grading and results at 320 × 720. Individual tests passed 121/121 in 65 seconds. Grouped tests passed 48/48 in 35 seconds with all correct answers and 38 seconds with deliberate mistakes, worked feedback and restart checks across all four subjects. Both grouped runs checked saved progress. Use linked mode first, then isolate a failing question. This saves 73 test setups. These are single local timings from Flutter's test runner, with differing loads and cache states. No measured authoring cost savings or learner results.

One existing progress test failed in the initial combined run and passed on the focused rerun and full suite. Full Flutter passed 83 with the optional pilot skipped, then the private fixture was checked separately. Dart analysis, brand, admin metadata and make check passed, including 148 Python tests. Widget tests cannot establish physical-device readability or real learner timing.

## Replay from the repository root

Follow the [snapshot checks](2026-12-15-bank-handoff.md#reproduce-the-snapshot) first. The local source run is required.

```sh
python3 -m scripts.bank.ged_intake
python3 -m scripts.bank.ged_intake --write
python3 -m scripts.bank.ged_intake --worklist
python3 scripts/ged_bank.py --bank work/ged-intake-03
make check
(cd mobile && flutter test --no-pub -r expanded --dart-define=PILOT_LINKED=true --dart-define=PILOT_BANK=../work/ged-intake-03/batches/editorial03.json test/ged_science_pilot_test.dart)
```

Omit PILOT_LINKED to run individual questions. For a later batch, collect the timing source, numeric equivalents and units, shared group, and any exemplar and rubric at submission. Reject incomplete fields before editorial dispatch. Reuse unchanged evidence by digest and reserve fresh blind work for new or changed material and affected siblings. Keep owner approval and separate scored diagnostics in every subject as release prerequisites.
