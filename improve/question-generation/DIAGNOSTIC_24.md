# Private 24-slot diagnostic protocol

**Planning only. Await owner authorization before commissioning or running the diagnostic.** Keep the 500-question hold, Math unit-rate hold, 56-easy exclusion and frozen results intact. No app changes, live writes, approvals or publication. This is a diagnostic sample of selected operations. It cannot establish full-form parity, real learner difficulty or general reviewer reliability.

## Freeze before generation

1. Select disjoint historical calibration cases with adjudicated rationales, including genuine alternate routes, a correct key reached through invalid reasoning, a bypass, an unsupported inference and a clean pass. Include all four subjects. Keep them separate from pilot tasks and held-out benchmark assets. Freeze identities, expected decisions and reasons privately. Two fresh reviewers independently solve before seeing keys, then classify and explain. Compare with adjudication and each other. Resolve every critical miss, clarify disputed rules and repeat on unseen cases before commissioning. Record counts and disagreements. The pilot agreement target below is separate.
2. Freeze the slot plan, intended sequence, private evidence maps, matched references and operation IDs before authoring. Record reviewer assignments, models and efforts once in the run manifest. Keep independent roles in fresh contexts. Authors work at medium effort. Use GPT-6.2 Sol high for both independent reviewers, calibration, supervision and separate audit. Use GPT-6.3 Astra medium for the human-style editor. Flag unavailable settings. No author reviews their own work.
3. Keep author, reviewer and audit materials isolated. No reviewer sees another decision before locking their own. The coordinator maintains one [review sheet](review.csv) per revision with links to the independent evidence. Never expose that sheet to blind solvers.

## Fixed slots

Use one-based operation rows in the subject plans. These are local diagnostic choices. Preserve complete shared groups. The first submitted version of every slot is revision 1.

| Subject | Slot IDs in intended order | Required evidence |
|---|---|---|
| Language Arts | R2-1 through R2-6 | One complete fiction set under the production profile. Verify the evidence map, read each scene alone, change the decisive late event with options fixed, test sibling leakage and record the interpretation that survives. |
| Math | M03, M12, M17, M25, M33, M38 | Distribution, symbolic entry, mixed representations, interval endpoints, inverse modeling and coordinate slope. M03 calculator-free. Permit calculator on the other selected slots. Test valid equivalent entries, units, substitution and a plausible invalid response. |
| Science | S01-1 through S01-3, S08, S14, S15 | Complete process group, model transfer, controls across studies and concentration. Change one condition in group 14 and identify the inference lost. |
| Social Studies | SS08, SS10-1, SS10-2, SS13-1, SS13-2, SS16 | Testimony, migration map pair, legislation pair and contrasting accounts. Verify dates, original source, attribution, adaptations and limits of causal claims. Hide map and accessible equivalent together. |

Use supported choice and short formats. Exclude plotting, assembly, matching, category sorting, inline insertion and highlighting. Do not substitute a different action for an unavailable one. Hold unverified artwork or sources. Use the existing visual workflow only when authorized.

## Run sequence after authorization

- Preserve the first submission even on validation failure. Run the [production screens](../../agent_prompts/PRODUCTION.md) and review the intended form's answer positions before packet creation. Check feedback and keys after any approved reorder. Mark unobserved runtime evidence pending. Do not silently alter a submission.
- Build a distinct [blind packet](../../agent_prompts/REVIEW.md) for each reviewer. Check group membership, sequence and permitted tools against the private brief. Lock each answer, shortest route and observed evidence before exposing reference comparisons, then reveal keys. Both reviewers independently assign PASS, REPAIR, REJECT or HOLD using the same standard. Keep the editor blind to solutions and verdicts. Record the editor's specific naturalness and clarity findings.
- After locks, consolidate one adjudicated rubric per slot. Preserve each original judgment. A disagreement does not earn a first-pass acceptance. Resolve it before any later use. Send exceptional unresolved decisions to the owner. Check family overlap manually across runs, including synonymous operation names.
- An independent auditor re-solves every proposed acceptance, including repairs, before seeing the key and locked reasoning. Then inspect every inferential step, surviving rivals, explanations, accepted equivalents and source evidence. A correct final answer cannot excuse invalid reasoning. Record PASS, REPAIR, HOLD or CRITICAL. Any confirmed critical audit finding pauses continuation.
- Record the group verdict after all item checks. Require every member to pass and verify independence with siblings hidden and together. Recheck the entire affected set after shared edits. Keep first-pass decisions immutable. For revisions use a new folder, same slot, incremented revision, repair note linking the parent and fresh independent reviews. Pause an affected type after two unsuccessful targeted repairs.

## Report

Run from the repository root on private run files. Use the complete initial sheet for the diagnostic summary. Score subsequent revisions separately.

```sh
python3 scripts/ged_quality.py "$RUN/v1/review.csv"
python3 work/ged-gap-analysis/language-architecture/evidence.py "$RUN/v1/R2.csv" --review "$RUN/v1/review.csv"
python3 scripts/benchmarking/ged_diagnostic.py "$RUN/v1/review.csv"
```

Use relative file paths from the sheet for brief_ref, blind_ref, second_ref, editor_ref and audit_ref. A locked report may cover a batch if it identifies the exact revision and slots. Record review_a and review_b independently. Use set_result PASS only for cleared shared groups. Omitted or invalid submissions stay in the denominator. Preserve their causes in the run log. Count exact agreements on substantive first-pass decisions. Missing verdicts and two HOLDs earn no agreement. Report per-subject counts and unresolved causes.

Provisional continuation criteria are at least 20/24 audited first-pass acceptances, at least 22/24 original reviewer agreements, zero confirmed critical audit findings and complete evidence for every acceptance. The summary checks file presence and numerical outcomes. The coordinator must verify reviewer independence, evidence contents, map results and all unresolved flags. Passing these targets permits a recommendation for the next limited experiment only. The owner decides what follows.
