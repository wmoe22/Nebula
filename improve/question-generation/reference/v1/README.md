# GED reference calibration · 01

Start with the [results](RESULTS.md), [frozen protocol](PROTOCOL.md) and [follow-up design](REPLICATION.md). The [source index](freeze.json) identifies every publisher item by local PDF filename, viewer pages, question number and key pages in GED Answer Explanations.pdf. Read the originals in the private local workspace only. Preserve the ignored private folder for a full replay. Git alone does not contain the source packets or PDFs.

## Audit trail

| Evidence | How to read it |
| --- | --- |
| [Scores](scores.csv) | Connect each source and draft to its randomized full label, second opinion, and two separately shuffled incomplete views. Numeric unknowns stay out of choice denominators. |
| [Outcomes](outcomes.csv) | The first panel sees left then right. The second sees the reverse. Each row decodes the draft side before applying the comparison rule. |
| [X](X.csv) and [Y](Y.csv) | First panel solves for Math/Science and Social Studies/Reading respectively. [Second](second.csv) covers both packets independently. |
| [M](M.csv) and [N](N.csv) | Separate masked reviewers. Letters refer to their own shuffled choices. Never compare letters between packets. |
| [X matches](X-match.csv), [Y matches](Y-match.csv), [second matches](second-match.csv) | Locked before key reveal. A no excludes the pair from directional claims by that reviewer. |
| [X ratings](X-review.csv), [Y ratings](Y-review.csv), [second ratings](second-review.csv) | L or R for a meaningful advantage and = for comparable. Four ratings per pair including diagnostic cases. A single deficit makes the draft weaker even with another advantage. |
| [Supplement](followup.csv) | Four separate new tasks. See [full solve](P.csv), [matches](P-match.csv), [ratings](P-review.csv), [mask T](T.csv), [mask U](U.csv) and [original drafts](../../../../questionbank/ged_original/pilots/verification/reference-calibration-01/bank/batches/submission.json). |

## Verify from the repository root

```sh
sha256sum -c improve/question-generation/reference/v1/reviews.sha256
python3 scripts/ged_reference_trial.py verify
python3 scripts/ged_reference_trial.py check
PYTHONPATH=scripts python3 -m unittest discover -s scripts/tests
```

The checksum command checks recorded reviews and summaries without the private source folder. The Python checks require the original local files. They verify the frozen source and draft hashes, recompute answers against the actual choice order, check paired identities and review completeness, decode both panels and compare the recomputed summaries with the recorded CSVs. They cannot establish the editorial merits of a judgment.

For another calibration, create a separate version. Keep the old one intact. Before solving, document the question and selection rules, independently verify each publisher key and stimulus, then freeze the exact packets. Check for option references or ordering constraints before shuffling. Check the masked packet manually for inline details. The script's freeze and record actions are one-time operations specific to this design. Only supply the appropriate learner JSON and neutral figures to each solver, then the pairs after the solve, then the keys after matching. Keep private inputs out of the app.
