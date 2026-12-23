# GED repair and private review · 16 December 2026

All 65 [intake holds](2026-12-15-private-intake.md) received a fresh review. All three roles passed each final question. The reviewers marked correctness and originality yes on all 65. These are provisional AI judgments. The [intake screen](2026-12-15-bank-handoff.md#what-routes-each-question) also asks for direct reference evidence and score minima. The original bank held 121 drafts at review time.

**Owner-authorized intake.** Added the 42 candidates and their 12 PNG figures to the original bank as private drafts. The validator confirmed 163 distinct questions across 63 passage groups, zero approvals and all 23 remaining holds excluded. The initial 121 stayed byte-identical. The new `batches/editorial03-recovery.json` matches the candidate file byte for byte with SHA-256 `051f3b28fd36dc532ce688467dca251004568c7f6028ef8cd97c0f6256522a51`. The private replay now checks the original batch separately so later additions do not invalidate it.

| Private queue | Count | Decision |
| --- | ---: | --- |
| Candidate | 42 | Direct examples and all targets met. Includes 19 Math, 5 Language Arts, 9 Science and 9 Social Studies. Added to the bank as drafts. |
| Reference | 18 | All score targets met. Related examples support the skill, with gaps in the exact question format or reasoning variant. |
| Inspect | 5 | Partial evidence and one score under target per item. |

03E, 03H, 03M and 18H scored 84, 82, 83 and 84 on reference fit. The closest examples differ in how they ask for rates or the meaning of a shifted reference time. 55M scored 84 on naturalness because four parallel choices repeat the interview setup. If revisited, move the shared words into the question and name the destination explicitly in the explanation. Stop after these three passes and retain the judgments. Eight earlier direct labels became partial after comparison of the actual variants (15M, 16H, 20M, 43M, 44H, 55E, 57H and 57M). Prioritize matching examples before commissioning further edits. Keep the distinction between support for instructional practice and evidence of test fidelity.

## Local review

Open `work/ged-recovery-65/index.html` locally. It filters by decision, ID and subject, with original drafts, learner view, worked solutions and three reviews. Under the same directory, `final/review.csv` lists all scores and `final/ledger.json` includes independent answers. The private bank under `final/bank` contains all 65. The disjoint subsets under `final/candidate`, `final/reference` and `final/inspect` include their required PNGs. Use only one representation of a given ID. The combined test fixture contains copies of the original 121. Do not import it. All items remain draft with reviewer unset. No owner approval, export or publication occurred.

The repair covered 57 choices, two numeric responses and six essays. Twelve original diagrams now serve 36 questions. Signal R distinguishes a signal label from a P wave. The locker sketches show components from different models. Essay keys contain full models and rubrics. Revisions removed option cues, clarified a two-answer history question and required actual reading of graph values. The 20 groups shared with existing drafts retained their original passages. The overlap checks included the existing drafts, private references and an extra screen of essay responses. Shared sources, repeated instructions, measurement notation and restatements of evidence account for the reported leads.

## Review and efficiency

GPT-6.2 Sol medium handled authoring and visual creation. Initial assignments art, essays and repair were interrupted. Graphics, models and edits completed the work. Separate GPT-6.2 Sol high reviewers handled quality and reference fit, each locking an independent solve before keys. GPT-6.3 Astra medium handled the learner-only style review. Original files, review locks, each revision and per-role notes remain private in the workspace.

Freeze one learner packet per group and compare both the packet and key against the preceding pass. Recheck every sibling when either changes. The first review covered 65 questions, then 28 in 14 groups and six in three groups. That saved 96 item reviews per role compared with three full passes. This measures workload only. Reference matching remains the main constraint. No learner difficulty data was collected.

From the private directory, `python3 finish.py r3`, `python3 preview.py` and `node test.cjs` verify the assembled review and offline filters against local inputs. The bank validator checked the subsets and all 186 together. The canonical batch SHA-256 still matches the intake record. The 320-pixel Flutter pilot passed all 63 linked groups in 35 seconds, including restart, feedback, figure enlargement and essay self-review. The [pilot](../mobile/test/ged_science_pilot_test.dart) uses PILOT_LINKED=true and PILOT_BANK=../work/ged-recovery-65/r3/combined/batches/recovery.json from mobile. The test fixture predates attachment of private independent answers. Learner fields match the final bank.

Mobile now renders leading passage labels and allows full-screen figure zoom. Ten targeted widget tests, targeted Dart analysis, brand checks and make check (148 tests) passed. The private browser check verified all 65 entries, 36 image displays, filters and narrow layout.
