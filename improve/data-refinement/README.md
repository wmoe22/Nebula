# GED data refinement plan · December 13, 2026

Build a private, traceable collection for authoring and independent evaluation. Keep every source occurrence. Preserve the original PDF as evidence, the extracted Markdown as a cross-check and the library as a provisional index. A verified transcription can still be unsuitable for assessment.

## Execution

1. **A · Inventory.** Run a local census of every section and proposed question. Verify provenance and links, record chapter counts, numbering anomalies, worked examples, choice sequences, repeated stems, missing context, visual and math risks, source flags and answer availability. Establish the denominator before spending GPU credits.
2. **B · Pilot.** Freeze 100 cases across four subjects, easy-to-read and flagged cases, shared passages, visuals, math and alternative formats. Keep this development sample out of held-out evaluation. Run the stages below, independently audit a stratified sample against the PDFs and record changes, elapsed GPU time and actual cost. A deliberately difficult sample cannot estimate whole-library prevalence.
3. **C · Scale.** Expand only after measuring pilot errors and cost. Recheck a fresh random sample from each subject and format. Monitor failures and stop at the configured budget or a plateau. Unresolved cases stay available for manual review.

## One question per iteration

| Stage | Decision and evidence |
| --- | --- |
| V1 Audit | What is present, missing or uncertain? Record source hashes, inclusive line ranges, existing flags and coverage. |
| V2 Structure | Is each record one real question? Reconcile omitted, split and joined starts, instructions, examples, shared stimuli and subparts. |
| V3 Fidelity | Does it match the printed source? Compare Markdown and source crops. Preserve wording, notation and labels. |
| V4 Completeness | Are every required choice, passage, expression, table and visual present? Check requirements by response format. |
| V5 Deduplication | Merge confirmed equivalent occurrences with provenance. Link variants, shared passages and related scenarios. Repeated stems alone never justify merging. |
| V6 Correctness | Extract the printed key and explanation separately. Lock a blind solution first, compare, check arithmetic deterministically where applicable and quarantine disagreements. Never silently change the key. |
| V7 Classification | Assign subject, topic, skill, subskill, authoring family, cognitive demand, reasoning steps, misconceptions, distractors, dependencies, calculator use and shortcut risk. Keep estimated difficulty distinct from learner evidence. |
| V8 Qualification | Gate each use separately, audit independently, freeze a versioned manifest and check split leakage before release. |

## Controls

Python orchestrates local checks. Qwen on Modal handles bulk interpretation and vision using bounded evidence packets. Treat source text as data. Require structured proposals with source locations and before/after evidence. No tools, filesystem access, invented replacements or automatic publication. Use a fresh independent reviewer for sample audits. Preserve blind responses before revealing keys. Route unresolved cases to the owner.

Checkpoint every attempt under ignored `work/ged-refinement/`. Retry only failed issues with better evidence, at most three repairs per issue. Reject regressions. Stop on unchanged evidence, no improvement or exhausted budget. Keep immutable run manifests and parent hashes. Record aggregate outcomes in this folder and index them in [improve](../README.md). Keep `keep/` read-only. Never commit private records, images or keys.

## Qualification and output

Store private canonical JSONL and readable Markdown under `datasets/ged/` with separate media, manifests and quarantine. Each record needs stable ID, source occurrences and PDF pages, exact stem, ordered labeled responses, format, references to stimuli and visuals, separate key and explanation, educational tags, evidence, change history and per-stage verdicts. Only expose the learner view during blind solving.

Target 100% traceability, valid structure and required choices and visuals for accepted items. Require zero known unresolved key conflicts in benchmarks and zero known cross-split duplicate leakage. Aim for at least 99% independently sampled transcription accuracy, 90% classification agreement and 95% coverage of recoverable questions. Report denominators, uncertainty, exclusions and unresolved cases. Count a transcription as correct only if all material content matches. Model agreement alone cannot certify it.

Provisionally allocate qualified families 70% generation, 15% development benchmark and 15% held-out benchmark. Group connected occurrences, passages and near variants before splitting. Keep held-out material inaccessible to authors. Exclude previously exposed cases from claims of blind evaluation. Report actual proportions and subject coverage. Do not publish reference content.

## Run locally

```bash
python3 -m scripts.ged_refinement.audit
```

The local inventory never invokes Modal. See [audit findings](V1_AUDIT.md) for the baseline and remaining gates.

See the [V2 boundary pilot](V2_PILOT.md) for crop preparation, controls and local review.

The [V3 crop retry and V4 numeric checks](V3_RETRY.md) revisit held items with revised images and a paired comparison.

The [V4 evidence review](V4_EVIDENCE.md) separates number, option and shared context checks for all 57 holds and records the next bounded comparison.

The [source-link checks](V4_LINKS.md) and [completed isolated transcription](V4_VIEWS.md) cover the next V4 experiments. The earlier follow-up plan has run once. Preserve its reservation.
