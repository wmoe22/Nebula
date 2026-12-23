# Private GED practice batch 04 · 16 December 2026

The private preview is at `work/ged-editorial-04/index.html`. The same directory contains `final/review.csv`, `final/ledger.json` with the two independent answers, and `final/bank/batches/practice.json` with all drafts including holds. Do not import the whole file. The prior 163 drafts and 23 holds remain separate. No approval or publication occurred.

The 62 tasks each have easy, medium and hard targets. These are author intentions. The 186 drafts include 143 choices, 37 numeric responses and six essays with full models and rubrics. The 67 groups use prose and tables. This batch does not test graph or diagram reading fidelity. No illustration is pending.

## Review history

Three GPT-6.2 Sol medium assignments covered Math, Language Arts and combined Science/Social Studies. A server restart interrupted all three. Replacement sessions at the same settings continued from saved files, including nine Social Studies drafts. GPT-6.2 Sol high handled independent quality and supervision in separate contexts. GPT-6.3 Astra medium saw only learner materials for style. The same reviewers returned for revisions, locking new answers before consulting revised keys. Rechecks are informed by prior exposure.

The first pass covered 186 items and identified 87 candidates under the [private screen](2026-12-15-bank-handoff.md#what-routes-each-question). The next passes covered 55 and 11 items including siblings. That is 252 item assessments per role, saving 306 per role against three full passes. Token and cost telemetry was unavailable. The reviewers found sibling clues, ambiguous instructions, an unsupported essay claim and distinctive scenario overlap missed by simple text matching. Earlier versions and first decisions remain in the private run.

The example history records 62 task selections and 169 uses for 167 items. The catalog grew from three to 63 checked entries. Usage alone does not establish exact support. The supervisor compared the batch with the reference library and all 186 prior questions. The comparison is limited to known material. Scores are provisional editorial judgments and have no learner calibration.

## Final screening

| Subject | Owner review | Reference only | Inspect | Total |
| --- | ---: | ---: | ---: | ---: |
| Math | 37 | 21 | 14 | 72 |
| Language Arts | 33 | 9 | 0 | 42 |
| Science | 18 | 13 | 5 | 36 |
| Social Studies | 22 | 10 | 4 | 36 |
| All | 110 | 53 | 23 | 186 |

All three roles passed the final texts. Both solvers matched all 180 closed keys. Direct support was found for 118, partial for 60 and insufficient for eight. The 23 inspection cases include 15 with reference gaps and eight with direct evidence but below-target wording scores. Optional polish remains on 36M where the guide identifies the check mark but does not specify its position. Prioritize checking matching variants before editing for score alone.

From the run directory, `python3 verify.py r3` checks IDs, prior inventory separation, blind hashes and final learner content against the tested fixture. All 67 linked Flutter groups passed at 320 logical pixels using `bash phone.sh r3`. These are widget checks. The private Chromium check `node test.cjs` verified all 186 entries, filters and narrow layout. Repository checks included 148 tests and brand validation.
