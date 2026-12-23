# GED question bank handoff · 15 December 2026

## Start here

**Bank admission** means converting a qualifying question into a permanent, uniquely identified practice record with its solution and provenance. Import it as a private draft. Reconcile duplicates and preserve shared passages. Approval and learner publication are later, separate decisions. Start from the local workspace guide at `work/README.md`.

The owner wants reliable original GED practice at a sustainable cost. Keep good questions, address specific gaps and grow the usable inventory. The [186-draft run](2026-12-14-ged-186.md) is complete. The owner asked for a handoff to a separate session. This handoff prepared a queue manifest only. No items were imported, approved, published or regenerated. Artwork is deferred. The earlier reviewer-consistency assignment in HANDOFF.md is historical. Keep Impact 06, the 500-item pilot, old benchmark exclusions and existing holds unchanged.

**Recommended first task when the owner says to continue:** build and verify an idempotent conversion of the eligible subset into private practice drafts. Demonstrate one complete learner experience in each subject before committing to hundreds more items. Do not rerun the 186. Do not treat this note as release authorization.

Read [AGENTS.md](../AGENTS.md), the [data workflow](../docs/development/DATA_PIPELINE.md), [bank contract](../questionbank/ged_original/README.md), [item template](../questionbank/ged_original/item_template.json) and [skill map](../questionbank/ged_original/skills.json). Respect current workspace edits. The private run and library are local, outside a normal clone. Check that they exist before working. Keep `keep/` and `saved/` read-only. Never copy book material, reviewer notes or the private preview into learner assets.

## What is actually ready

The [original bank](../questionbank/ged_original/batches/) has zero JSON batches at handoff. Flutter has an existing preview catalog. The new questions are only in `work/ged-editorial-03/`. The browser preview's 171 direct and 15 partial labels describe reference support. They do not grant bank approval. The new split applies a stricter **proposed** policy after the completed editorial rechecks.

| Subject | Candidate | Repair | Reference check | Deferred artwork | All |
| --- | ---: | ---: | ---: | ---: | ---: |
| Math | 43 | 9 | 2 | 18 | 72 |
| Language Arts | 37 | 2 | 3 | 0 | 42 |
| Science | 25 | 2 | 0 | 9 | 36 |
| Social Studies | 19 | 4 | 4 | 9 | 36 |
| Total | 124 | 17 | 9 | 36 | 186 |

The candidates include 109 choices, 12 short responses and three essays. Targets are 43 easy, 39 medium and 42 hard. They span 51 shared groups and 49 of 62 internal tasks. No candidate yet for 03, 16–21, 38, 42–44, 54 or 55. The labels are author intentions. Learner difficulty is unmeasured. An owner-approved release inventory has yet to be established.

### Reproduce the snapshot

From the project root, inspect `work/ged-editorial-03/index.html` and run the read-only checks below. The manifest records all IDs, six scores, reference coverage, visual method, shared group, below-target fields and a SHA-256 digest of each final record. IDs such as 03H are run-local. Never use them alone as permanent IDs.

```sh
python3 scripts/ged_bank.py
(
  cd work/ged-editorial-03
  sha256sum -c review/frozen.sha256
  python3 -B verify.py
  node filter-check.cjs
  python3 -B handoff_queues.py | diff -u handoff-queues.csv -
)
```

Use `final/*.json` as the content source. Preserve `first/`, `review/*tsv`, `review/changes.json` and `review/overlap.md`. The helper `scores.py` applies rechecks over first judgments. The queue script is a snapshot with fixed inventory assertions. Build future intake as separate maintained tooling. Reconcile any changed inputs before importing.

### What routes each question

Require all three reviewer decisions to pass and both correctness and originality to be yes. Hold unresolved evidence. Proposed minima out of 100 are reference fit 85, naturalness 85, logic 90, reasoning 85, applicable distractors 80 and clarity 85. Scores are provisional AI judgments. No overall average, difficulty gate or automatic approval. A below-target mark prompts inspection even if a reviewer recommended only polish.

1. **Artwork first.** Hold all 36 members of the 12 planned SVG groups until the owner requests illustration. 18H also needs a fit check and 42M a clarity check. Keep all secondary flags. Current table and text reviews cannot certify a future drawing.
2. **Repair next.** 03H, 06H, 09M, 11E, 12M, 10H, 15M, 22M, 22H, 25M, 28E, 40H, 46M, 51M, 52H, 57H and 59H. 03H and 06H also have partial evidence. Read the actual deductions before rewriting. Fix the cause, not a numerical score.
3. **Reference check.** 03E, 03M, 38E, 38M, 38H, 54M, 54H, 55M and 55H already meet the score minima. Look for a suitable example or document the limitation. Changing the wording cannot create missing evidence.
4. **Candidate.** The remaining 124 pass this screen. Validate the bank format, independent answers and learner display before any promotion. These are eligible for draft intake.

## First implementation and acceptance checks

1. Use the existing [bank validator](../scripts/bank/ged_bank.py). Prototype in a fresh private scratch bank under `work/` with the bank's skills and batches layout. Retain the original validator and existing commands. Report exact candidate IDs, rejected records with reasons and counts before writing a live batch. Never silently omit awkward items.
2. Map task prefixes through [tasks.txt](../agent_prompts/tasks.txt) and skills.json. Give each item a stable, namespaced ID, e.g. `ged.math.editorial03-01e`. Map author, subject, skill, estimated time, format, original provenance, practice placement, optional difficulty and stable scenario groups. Track ID mapping, source digest, reviewer identities, original scores and repair history privately. New replacements get new IDs. Rerunning identical input must create zero duplicates. A changed digest on an existing ID requires explicit reconciliation.
3. Preserve exact shared passages and group identifiers across siblings and future batches. **23 groups mix eligible and held items.** Include the original stimulus once per linked record as required by the bank. Leave held siblings out. Freeze the shared source for eligible siblings. If a repair needs different evidence, isolate a new version and recheck the whole affected group. Prevent leakage across practice, diagnostic and reserved forms.
4. Convert letter keys to exact choice text. Verify numerical equivalents and units for short responses. The essay placeholder “Extended response” cannot serve as a model answer. Supply and independently review exemplar responses and rubrics before those three are ready. If any records lack a bank requirement, keep a separate reason and import only complete drafts. Never invent independent answers, timing evidence or reviewer sign-off.
5. Use `status: "draft"`. The validator recognizes only draft and approved. Keep editorial eligibility in the sidecar manifest. Check reviewer evidence against the final revision, including the corrected 24H denominator. Recheck appearance at phone width. Approval and publication are separate decisions for the owner. Never use the release exporter to bypass missing approval.
6. Test duplicate IDs, mismatched groups, edited source hashes, missing short equivalents, essay placeholders, exclusion of drafts from public output and repeat imports. Run `make check`, `python3 scripts/ged_bank.py --bank <scratch-bank>` and affected component checks in the [command guide](../docs/development/COMMANDS.md). Record the actual result and blockers in improve/ and update its index.

## Reference workflow for later authoring and repairs

The [62 guides](2026-12-15-reference-guides.md) are ready in `work/ged-guides/README.md`. Start with the assigned task. Keep the 124-candidate intake dry run first. The guide build did not change the 186 drafts or the queues.

- GPT-6.2 Sol High reviewers analyzed 2,306 records programmatically and reported 98 representative page inspections. At build time only three questions were in the separate verified catalog. The four tasks without direct local examples are 03, 18, 38 and 54. Keep their partial-support flags. Tasks 06, 41 and 55 have only one or two candidates.
- Follow the [selection and logging commands](../agent_prompts/REFERENCE_GUIDES.md). For example, run `python3 scripts/authoring/ged_guides.py pick 04 practice-001 --preview` from the root. Omit `--preview` to reserve up to 20 pointers. Reuse the batch name to reproduce that selection. Use a new name for the next batch to rotate examples.
- Use `inspect` to check linked groups and original scans. Check all eligible verified examples separately. Log only verified examples that actually informed a draft with `use`, then audit usage with `report`. Preserve `work/ged-guides/references.sqlite3`, the notes and private catalog. Never count selection as actual use.
- Keep the blind solve independent. After locking the answer, the supervisor can inspect the full collection and check originality against the library and existing private inventory. The 142 passing tests cover tooling. Whether the guides improve question quality remains untested.

## Efficient next batches

- Reuse the catalog and task packets. The 2,018 initial classifications plus 288 reassessments are discovery leads. Recheck the closest original pages, especially 03, 18, 38 and 54, which have no direct local match. See `coverage.csv`, `*-coverage.md`, `SUPPLEMENTS.md` and `*-visuals.json` in the run. The [visual index](../agent_prompts/VISUALS.md) supplies scan pointers. A missing OCR marker does not rule out artwork.
- Keep the [author](../agent_prompts/AUTHOR.md) on GPT-6.2 Sol Medium, [supervisor](../agent_prompts/SUPERVISOR.md) and independent quality reviewer on GPT-6.2 Sol High, and style editor on GPT-6.3 Astra Medium. Use fresh contexts, lock blind answers before revealing keys, keep reviewers independent, log model and effort. Follow the [scorecard](../agent_prompts/EDITORIAL_SCORES.md) and [originality policy](../agent_prompts/ORIGINALITY.md). Compare future drafts against the accepted private inventory as well as the book, including material not yet in approved batches.
- For this proposed queue, cap targeted repairs at two attempts, then shelve or replace. Count prior material changes in the history. Preserve approved items. Recheck affected criteria and all affected siblings. Repeat correctness and originality checks after substantive edits. Avoid retries for mere preference.
- When the owner requests artwork, a separate creator follows the author's spec. Convert approved graphics to the bank's PNG format with equivalent descriptions. Remove redundant data, verify scales, dimensions and labels, then solve each linked group from the final display.
- Once intake works, use a small fresh batch alongside repairs. Prioritize uncovered skills with adequate evidence and avoid repeating scenarios. Track accepted items and independent scenarios per batch, repair cost, review disagreements and remaining gaps. Five per task and target would be 930. This is a planning suggestion, not a release requirement or a commissioned generation count. No new reviewer experiment is required to start private intake.

## What remains for the app

Flutter already loads [practice_sets.json](../mobile/lib/features/ged/catalog/ged_catalog.dart#L187) and [selects linked groups](../mobile/lib/features/ged/practice/ged_set_selection.dart). Verify the new bank through a private test fixture on a small phone. Check passage navigation, Markdown tables, equations, numeric grading, essay self-review, feedback, progress persistence and resume. Verify the admin review path against the same stable IDs. Check for prototype content or private source leaks in staged assets.

The current public exporter requires approved practice **and** a scored choice diagnostic in every subject. Plan distinct diagnostic groups before release. A full-length mock needs separate timing, coverage and [form validation](../questionbank/ged_original/FORM_PLANNING.md). Run a small learner trial for ambiguous items, distractor behavior, timing and actual difficulty. Owner feedback helps editorial judgment. It cannot establish population difficulty. Keep the eight excluded historical Social Studies responses out of calibration.

**First report back:** state how many of the 124 converted cleanly, list every outstanding schema or evidence issue, prove a repeat run leaves IDs and counts unchanged, and show the remaining gaps by subject. Do not describe the bank as live based on the preview.
