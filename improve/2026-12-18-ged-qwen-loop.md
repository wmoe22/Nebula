# GED question repair pilot

Can repeated checks and targeted revisions improve a small private practice set? The [runner](../scripts/authoring/ged_qwen_loop.py) sent 10 original worked examples for each of 12 tasks, grouped into four subject prompts. These were locally prepared teaching examples. No source books went to Modal.

Qwen4-35B-A3B drafted a passage and three questions per subject. Three fresh calls saw shuffled choices without keys. A fourth checked the key and teaching material. The script checked agreement, uniqueness, structure, passage length, eight-word matches to examples and scores. Logic needed 95 and each other dimension needed 90. A failed item triggered up to three revisions with fresh checks for all passage siblings. Agreement within one model can miss shared mistakes.

The local evidence lives under `work/ged-qwen4-12/ten/`. The frozen `runner.py` and `run01/` preserve the live experiment. The maintained runner now treats a truncated solve or critique as a failed check eligible for repair. Simulations verified this change. The original math group stopped when the solver exhausted 850 tokens. Its second question had no correct choice. The cutting rates were 7 and 7.5 feet per minute and every option claimed a difference of 1 or 2.

## Results

| Subject | First pass | After 3 repairs |
| --- | --- | --- |
| Math | Review incomplete | No repairs |
| Language arts | 0/3 | 0/3 |
| Science | 0/3 | 3/3 |
| Social studies | 0/3 | 0/3 |

The Modal function completed in 626 seconds including model startup. The three repaired subjects produced 36 item versions. The remaining three math drafts have no completed model review. The comparison has no control group and no learner data.

Independent GPT-6.2 Sol reviewers at high effort solved blind before checking quality and reference fit separately. GPT-6.3 Astra at medium effort checked learner-facing prose. The provisional pilot used the same score floors for independent review, including 90 for fit. Any incomplete check, unresolved correctness or originality, or material defect held the item. The overlap scan found one internal match between the language arts passage and its own explanation. String checks cover only the indexed text.

Both blind reviewers selected the keyed choice on 11 of 12 drafts. The quality reviewer flagged six items for correction, including five with a defensible key. For example, one explanation incorrectly treated universal turnout as a requirement for direct democracy.

The final science items all fell below the independent language thresholds. For instance, the passage said pots were weighed “again” without specifying a baseline measurement after watering. No item advanced to the question bank. A useful next experiment would validate numerical choices before the blind solves and ask an editor to address specific remaining wording problems.

## Reproduction

The runner accepts a JSON array of four groups. Each supplies subject, brief, low and high passage word limits, and three tasks with id, label and ten examples. Use only materials cleared for transfer to Modal. Running the command starts a paid GPU job. Choose a fresh private directory for output.

```sh
PYTHONPATH=. uv run --no-project --with modal==1.7.0 python scripts/authoring/ged_qwen_loop.py work/ged-qwen4-12/ten/jobs.json work/ged-qwen4-12/ten/NEW-RUN
```

The local pilot files include the blind packets, per-round history.csv, review.csv and index.html. Verification included simulated passes, exhausted retries, shuffled keys, truncated responses, repository checks and the private preview at 320, 390 and 1100 pixels.

## Revised runner after the pilot

The next run records a separate pattern analysis covering the required operation, evidence, common mistakes and shortcuts for each set of ten examples. It reuses that analysis during repairs. Blind solves can return NONE or MULTIPLE. Alongside the scoring pass, a fresh learner pass sees only student material and looks for giveaways and wording problems. A teaching pass checks each choice’s explanation, method and tip. A reported defect blocks the item even with perfect scores. These are separate calls to the same model and may share blind spots.

A failed group gets up to three repairs. All siblings are checked again. Only passing items from the final completed round enter the private queue. Give the final reviewer only the files under `blind/` until answers are locked. The matching `review/batches/` files contain private bank-format drafts. Follow the [bank review procedure](../questionbank/ged_original/README.md#submit-a-batch) before intake. A run never imports or publishes items automatically.

The revised flow passed simulated checks and the bank reader parsed 12 temporary format fixtures. The second experiment below used the revised instructions.

## Second private experiment

The first launch stopped before inference because Modal tried to import the script by its basename. The CLI now calls the packaged entry point. The replacement function completed in 516 seconds. Evidence lives under `work/ged-qwen4-12/revised/run03/`. Both attempts and the first pilot remain separate.

The same 120 examples and assignments produced 12 new drafts. All four subjects completed the initial round and three revisions, for 48 item versions. Zero passed on the first or final round. All three blind Qwen calls agreed with the last key on ten items. Two math items lacked an exact option. The municipal passage also let an ineligible proposal through to a hearing. The earlier three passes used fewer checks, so these counts alone cannot measure the effect on quality.

The raw preview and comparison.csv retain the model decisions. The separate `edited/` directory contains twelve Codex-edited adaptations with revised prompts, evidence and teaching feedback. These were not rerun through Qwen or independently approved. Both previews passed interaction checks at 320, 390 and 1100 pixels. The edited batch passed the local bank reader and the overlap scan returned no leads in the indexed material. Neither set entered the live bank.
