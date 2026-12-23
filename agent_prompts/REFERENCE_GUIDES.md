# Using the GED reference guides

The local entry point is `work/ged-guides/README.md`. It links to 62 short, task-specific guides. Open the assigned guide before reading the examples. The guides summarize the private preparation book. They preserve source pointers and teaching suggestions separately. They do not establish official GED formats, difficulty or learner performance.

## For an author

1. Identify the operation in [tasks.txt](tasks.txt). Give the batch a stable name. Run the command below from the repository root. Use `--preview` for exploration. Omit that flag to reserve a selection for the batch. Both modes include the [question design instructions](QUESTION_DESIGN.md) with the guide. When using a saved guide directly, include those instructions separately.

   ```sh
   python3 scripts/authoring/ged_guides.py pick 04 practice-001 --preview
   ```

2. Add `--extract` to the pick command to read the shortlisted extractions with their indexed siblings in one pass. Each shared group prints once. Groups larger than eight indexed parts can span an entire exercise section. The compact output flags these and shows only selected parts. Run `inspect` to check the entire group before use. For a single example use `inspect`. Quote the entire file, line and part ID. The returned text is an extraction and may include markup. The example below shows how to inspect an indexed question.

   ```sh
   python3 scripts/authoring/ged_guides.py inspect 04 'Math Questions/Pretest.md|166|1'
   ```

3. Check the question boundaries, key if supplied, answer choices and shared evidence against the book. Follow [visual checks](VISUALS.md). A page pointer can be off, a shared passage may start earlier and unrelated questions may share an extracted block. Inspect adjacent pages and original figures, including picture choices. Only use eligible verified groups as direct examples. Exclude held-out material, duplicates, uncertain transcriptions and generated drafts. Add newly checked source ranges to the [private catalog](AUTHOR.md#private-catalog-and-packets).
4. Consult the complete verified packet with `python3 scripts/authoring/ged_examples.py 04`. The rotated shortlist is a discovery aid. All verified examples stay available. For an empty catalog, verify candidates first. With no direct match, consult related evidence, flag partial support and leave exact fidelity unresolved. Never change a label to fill a gap.
5. Close the examples before writing. Keep the [originality policy](ORIGINALITY.md) in effect. Log only references that actually informed the item. Substitute a real batch, item and pattern in this example.

   ```sh
   python3 scripts/authoring/ged_guides.py use 04 practice-001 'Math Questions/Pretest.md|166|1' item-04a 'Part I Q11' 'Relative change from a clearly identified base'
   python3 scripts/authoring/ged_guides.py report
   ```

The use command validates the catalog question name, source range, task and excerpt hash. Match the precise printed question yourself on fused lines. For a group with several questions, log the ones actually used. A verified example may be logged even if discovered outside the shortlist. Repeating the same log is safe. Conflicting records require reconciliation. The report identifies the batch and item so later analysis can join review outcomes by ID. Selection alone never counts as use.

## For the independent supervisor

Lock the blind solve before seeing task labels, guides, examples, keys or usage history. Then inspect the closest groups independently. Use the full candidate and visual links at the bottom of each guide. Do not restrict the comparison to the author's selection. Run the existing [originality screen](ORIGINALITY.md) against the entire library and relevant original inventories, including accepted private items missing from the approved bank. A match to a known pattern can support a skill claim. It cannot establish that the wording and scenario are independent.

## How rotation works

The default cap is 20 pointers per task. Change it with `--limit` on a new batch. Within a least-selected group of candidates the selector aims for four full practice test questions, four pretest questions, six exercises, three worked or unusual response formats and three visual leads. Categories overlap. It spreads picks across source groups, pages and chapters where possible, then fills shortages from other candidates for the same task. Small pools return every candidate. A reopened batch preserves IDs and limit. Separate tasks keep their own histories.

## Maintenance

The SQLite file `work/ged-guides/references.sqlite3` stores the local index, selections and use records. Retain it with `work/ged-guides/notes/`, the coverage files, the verified catalog and the private library. A fresh clone alone cannot reconstruct the private notes or history. Rebuild derived guides and refresh the index without clearing history with this command.

```sh
python3 scripts/authoring/ged_guides.py build
```

The build checks source hashes and uses the existing visual index. For a new book edition or reclassification, reconcile source IDs, update coverage, visual metadata, full packets and affected guide notes first. The 2,306-record inventory check guards this edition. Use GPT-6.2 Sol High for guide review and GPT-6.2 Sol Medium for routine authoring. No paid processing is required to retrieve local examples.
