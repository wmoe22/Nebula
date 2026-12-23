# GED Prep Math unit-rates pilot

The four runs each contain an isolated draft bank. Start with the [pilot report](RESULTS.md) for the batch counts and gate decision, or open the [review method](review-method.md) and [execution log](execution-log.md) for the comparison conditions.

## Briefs

- [v0.1 baseline](briefs/v0.1.md)
- [v0.2 development](briefs/v0.2.md)
- [v0.3 validation](briefs/v0.3.md)
- [Run scenario assignments](briefs/author-dispatch.md)

## Run files

For each run, `bank/batches/submission.json` is the original 12-item draft. `bank/media/` holds its PNGs. `author-notes.json` maps slots to IDs and records provenance and distractor reasoning. Each `review/` directory contains the bank validator log, original hashes, key-free packet and solves, phone-width previews, Dart grading probes, first-pass judgments, and reference comparisons. Any item repairs have their own bank under the run.

- [v0.1 baseline](runs/v0.1-baseline/review/summary.json)
- [v0.2 development](runs/v0.2-development/review/summary.json)
- [v0.3 batch A](runs/v0.3-a/review/summary.json)
- [v0.3 batch B](runs/v0.3-b/review/summary.json)

## Private reference benchmark

[Anchor manifest](benchmark-private/anchors.json) records the five verified anchors and the seven coverage gaps. Figures in that directory and figure copies in blind packets are private reviewer material. The original-bank media directories contain only new instructional figures.

To verify the anchor set, run `sha256sum -c benchmark-private/frozen.sha256` from this directory. Original-bank checksums can be verified from each run with `sha256sum -c review/original.sha256`. Run the bank validator from the repository root with `python3 scripts/ged_bank.py --bank <run-directory>/bank`.
