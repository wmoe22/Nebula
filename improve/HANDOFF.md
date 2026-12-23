# Next agent handoff · GED authoring and review

## Current state · Online GED practice

[Supabase intake and delivery](2026-12-16-ged-online.md) supersedes the intake status below. The owner authorized a one-time override. All 273 candidates are approved and available through the authenticated practice catalog. Normal review rules remain active. Preserve both hold queues. The app, proxy and web changes still need release. The pilot and Impact studies remain paused.

## Completed · Private GED batch 04

[Generation and review results](2026-12-16-ged-editorial-04.md) · Open `work/ged-editorial-04/index.html` and `final/review.csv` inside that run. All 186 questions were reviewed. There are 110 candidates for owner review, 53 reference holds and 23 inspection cases. Keep the full fixture private. No bank admission, approval or publication. The original bank remains at 163 drafts. Preserve the earlier 23 holds separately. Await the owner’s next decision. The pilot and Impact studies remain paused.

## Completed assignment · Batch 04 instructions

The owner asked the next agent to **generate the next batch**. Start a fresh run in `work/ged-editorial-04/` with new IDs and original scenarios. Use the [previous batch](2026-12-14-ged-186.md) as the default scope unless the owner specifies a different size. That means 186 questions, one easy, medium and hard target for each of the [62 tasks](../agent_prompts/tasks.txt). The subject totals are 72 Math, 42 Language Arts, 36 Science and 36 Social Studies. Earlier stop instructions below describe past assignments. The 500-question pilot and Impact studies remain paused.

1. Follow [AGENTS.md](../AGENTS.md) and the [supervised authoring workflow](../agent_prompts/README.md). Rotate and log examples using the guides below. Check complete linked sources and original pages before drafting. Flag evidence gaps early, especially tasks 03, 18, 38 and 54.
2. Generate the questions, worked keys and explanations. Include full essay models and rubrics. Follow the [visual workflow](../agent_prompts/VISUALS.md) for figure specifications and separate rendering when requested. Flag missing figures. Check originality against the library and all 186 earlier questions using the private combined inventory at `work/ged-recovery-65/final/combined/batches/recovery.json`. Keep that inventory out of author prompts.
3. Lock independent solves before revealing keys. Record the [six scores and separate decisions](../agent_prompts/EDITORIAL_SCORES.md). Test for answer clues across siblings and choices that let learners skip a chart. After the first complete review, recheck only changed groups, including every sibling affected by changes to a key, passage or figure.
4. Deliver a private preview, item-level review ledger, linked phone checks and counts by subject and readiness. Report review workload and unresolved limitations. Keep the existing bank and recovery queues intact. This assignment covers generation and review only. Bank admission, approval and publication are separate owner decisions.

**Prior results · [Repair and private review](2026-12-16-ged-recovery.md).** All 65 historical holds were rechecked. Use the local preview at `work/ged-recovery-65/index.html` and `final/review.csv` inside that directory. The 42 candidates are already in the [original bank](../questionbank/ged_original/README.md) as private drafts in `batches/editorial03-recovery.json`. The bank now has 163 drafts and zero approvals. Leave the 23 partial-reference cases outside the bank, including five below a score target. Preserve the [intake snapshot](2026-12-15-private-intake.md) and all frozen siblings. The intake worklist describes the earlier snapshot. Keep owner acceptance, bank admission and publication separate.

**Reference tools · [62 authoring guides](2026-12-15-reference-guides.md).** Before any later generation, read `work/ged-guides/README.md` and [how to select and log examples](../agent_prompts/REFERENCE_GUIDES.md). Of 2,306 discovery candidates, only three were catalog-verified at build time. Follow the [reference workflow for later authoring and repairs](2026-12-15-bank-handoff.md#reference-workflow-for-later-authoring-and-repairs). Preserve the SQLite history and check actual source groups. The 186 source drafts remain unchanged.

**Previous work · [186 GED practice drafts](2026-12-14-ged-186.md).** The owner commissioned a private batch after the [setup checkpoint](2026-12-14-ged-generation-checkpoint.md). The original run deferred artwork. The repair above supplied it. Use the [visual reference index and handoff](../agent_prompts/VISUALS.md) for future questions. Earlier assignments below are historical context.

Exclude the eight Social Studies owner responses from calibration and performance analysis. For future drafting, supply [complete examples by question type](../agent_prompts/README.md#what-the-author-must-see-before-drafting), starting with shared Social Studies sources and their linked questions. Owner direction for future authoring is recorded in the [completed owner review](2026-12-13-owner-review.md#direction-for-future-authoring). Keep owner feedback out of blind reviewer packets.

## Current supervised authoring guidance · 14 December 2026

Use [all eligible examples per task](../agent_prompts/AUTHOR.md) and the [originality policy](../agent_prompts/ORIGINALITY.md). See the [implementation record](2026-12-14-originality.md). The owner subsequently commissioned a [library classification](2026-12-14-reference-coverage.md). The [classification review](2026-12-14-reference-reassessment.md) separates owner judgments on 2,018 initial matches from one agent’s review of the 301 uncertain items. The [private mobile review](2026-12-14-mobile-reference-review.md) collects the owner’s judgments. Await an owner export before treating any suggestions as confirmed. Keep both separate from the verified catalog. Start with the private task browser at `work/ged-coverage/index.html` and its source locations. These counts identify likely examples. The separate PDF-verified packet catalog is still partial. Keep previous generated sets out of the reference pool pending the owner’s review. The classification work itself did not launch generation. The later [supervised sample](2026-12-14-supervised-sample.md) used these classifications.

## Earlier reviewer consistency assignment

Run one diagnostic study using existing archived questions. Determine which review criteria produce inconsistent decisions on identical material and how often optional improvements are treated as required fixes. **Impact 06 and the 500-question pilot stay paused.** No authoring, repairs, paid processing, live rubric changes, intake, publication or changes to holds. The previous stop remains in force for the feasibility cases.

### Freeze before dispatch

1. Read [AGENTS.md](../AGENTS.md), [Rubric 1.1](question-generation/QUALITY_STANDARD.md), [blind review](../agent_prompts/REVIEW.md), [prior calibration](question-generation/reviewer-calibration/RESULTS.md), [the audit investigation](question-generation/reference/impact-05-follow-up/RESULTS.md) and [feasibility diagnostics](question-generation/reference/feasibility/DIAGNOSTICS.md). Verify [prior evidence](question-generation/reference/feasibility/RUN.md). Check whether context, wording or scoring inputs differed in the earlier identical-option comparisons using existing logs only.
2. Select 30 distinct archived scenarios across all four subjects. Aim for ten prior clear passes, ten documented substantive failures and ten disputed or borderline cases. Balance subjects within groups where possible. Exclude feasibility nominations, development families and related versions. Use one version per scenario. Treat prior decisions as sampling labels only. Document any shortfall without generating replacements or weakening exclusions.
3. Freeze and hash the protocol, selection, anonymous packets, assignments, prompts, decision rules, analysis and missing-data policy. Keep a private mapping and raw evidence in ignored `work/ged-reviewer-consistency/`. Document the study under `improve/question-generation/reviewer-consistency/`. Reserve these scenarios from future held-out evaluation.

### Measure the current workflow first

- Collect five independent reviews per question, targeting 150 judgments. Use GPT-6.2 Sol high with fresh isolated contexts (`fork_turns="none"`). No reviewer sees a question twice, reviews its own work or sees prior scores, other judgments, selection groups or study hypotheses. Keep each item's text, options, order, stimuli and instructions identical across repeats. Balance batch positions and report reviewer assignments.
- Follow the existing blind procedure. Lock solves before key release. Preserve criterion marks, evidence, critical flags, mechanical checks and original decisions before analyzing any proposed alternative. Leave difficulty optional and unscored. Record missing judgments and deviations.
- Report unanimous, 4–1 and 3–2 decisions, pairwise agreement, criterion-level variation and critical disagreements. Trace each split to concrete evidence, interpretation of rubric language, threshold effects, unsupported preferences or unresolved uncertainty. Separate reproducible defects from judgment calls. Explain which checks can be automated. Shared model judgments measure repeatability, not learner outcomes or independent ground truth.

### Assess the proposed decision policy offline

Have an independent adjudicator inspect disputed cases and critical claims against the frozen rubric and source evidence before seeing vote totals. Require a concrete demonstration for critical rejection, such as a competing valid answer or a route that bypasses the skill. Record unresolved evidence separately and keep it on hold. Compare three proposed outcomes with the original decisions.

- **Reject** when a documented substantive defect requires correction.
- **Accept with suggestions** when the item meets requirements and remaining edits are optional.
- **Accept** when no change is needed.

Report which decisions would change and why, including any documented defects that would slip through. Do not treat majority votes as truth or restate simulated outcomes as new approvals. Recommend specific rubric clarifications only where supported. Retain the existing policy if the evidence is inconclusive.

Run relevant checks, verify frozen evidence, update [the improvement index](README.md) and handoff, and stop with a recommendation. No further experiment is commissioned.

---

## Historical record · feasibility decision

## Completed · 13 December 2026

[Phase 1 evidence](question-generation/reference/impact-05-follow-up/RESULTS.md) · [Phase 2 decision](question-generation/reference/feasibility/RESULTS.md) · [Replay and assignments](question-generation/reference/feasibility/RUN.md)

Ranking passed 2/4 confirmed failures versus 3/4 for direct rewriting. Both evidence readers caught 5/5 with zero false alarms on four controls. Both samples fell short. Keep manual checks. The unresolved issue is inconsistent review of identical options.

Stop here for the owner. Neither mechanism cleared the frozen screen. Do not dispatch Impact 06, the pilot or another pass on these cases. Preserve work/ged-feasibility/ with its timestamps and exclude every nominated family, development example and related version from future held-out use. Existing holds, submissions and scores remain unchanged.

## Completed assignment · original investigation and screening instructions

Finish Phase 1, then run only the two small Phase 2 checks below if the evidence supports them. The goal is to decide which ideas deserve a fresh experiment. **Impact 06 and the 500-question pilot remain paused.** No new full questions, paid processing, production changes, intake, publication or changes to holds. Preserve the baseline, optional difficulty policy and all frozen results. Skip further prompt tuning, reasoning-effort comparisons and bulk reference cleanup.

## Phase 1 · Investigate Impact 05

Use existing evidence only in this phase. If a follow-up already exists, verify and reuse completed work.

1. Read [repository instructions](../AGENTS.md), [Rubric 1.1](question-generation/QUALITY_STANDARD.md) and [Impact 05 results](question-generation/reference/impact-05/RESULTS.md). Verify the frozen evidence using the [replay guide](question-generation/reference/impact-05/RUN.md). Preserve originals, private directories and manifests. Report missing evidence explicitly.
2. Reconstruct each [audit finding](question-generation/reference/impact-05/audits.csv) against its assigned skill, both blind solves, editorial decisions and auditor rationale. For U078 test whether the original confound can be skipped. For U093 work through signed changes and magnitudes. For DH3 test whether quorum and denominator alone isolate the answer. Show the shortest decisive route or competing readings. Distinguish evidence about what the review missed from hypotheses about why. Keep the two historical findings separate from the one fresh finding.
3. Reconcile all 14 split rows in [fresh decisions](question-generation/reference/impact-05/f.csv) against both reviewers’ evidence. Classify each as a substantive defect, unclear skill or rubric, editorial preference, or unresolved. Record the evidence and proposed decision rule for each. Summarize recurring patterns by subject and defect. Preserve original scores and thresholds.
4. For each missed defect, specify a repeatable review check and test it against the archived failure and a comparable clean case where available. Implement isolated regression tests for mechanically checkable rules. For judgment calls, document a reviewer checklist and limits. Avoid checks keyed to record IDs or answer positions. Report false alarms and gaps. Keep private question text local.
5. Write findings and test results in `improve/question-generation/reference/impact-05-follow-up/`, outside the frozen study. Run relevant tests, replay evidence checks, document which failure types are confirmed and use those findings to select eligible mechanisms for Phase 2.

## Phase 2 · Small feasibility checks on archived copies

Use separate ignored storage under `work/ged-feasibility/` for private material. Only temporary option sets and diagnostic edits to copies are in scope. Record protocols, code and aggregate findings under `improve/question-generation/reference/feasibility/`. Treat Phase 1 examples and all cases used for development as exposed. Keep related drafts, repairs and scenario siblings together and outside the test set if any were exposed.

Before scoring, freeze and hash the hypothesis, supporting evidence, difference from prior work, comparator, selection rules, case IDs, independent reference decisions, effort budget, success and failure criteria and resulting decision for each check. Use separate development examples. Target six confirmed failures and six comparable clean controls per mechanism, at most 12 archived parents each. Verify labels independently of the reviewers under test. If suitable unseen cases are scarce, report the shortfall and mark the result exploratory. Do not silently reuse exposed cases or generate replacements.

Use GPT-6.2 Sol medium for option authoring and high for independent review per [AGENTS.md](../AGENTS.md). Use fresh isolated contexts with only assigned materials. Keep selectors, authors and evaluators separate. Hide condition, archive labels and prior verdicts during review. Lock blind answers before revealing keys. Measure calls, elapsed time and any available costs by condition.

### A · Generate and rank alternative distractors

Test whether selection improves weak choices beyond simply rewriting three options. Use four-choice items with sound stems and keys. Hold the stem, evidence and correct answer fixed. Compare a single direct set of three new distractors with a pool of 10–15 candidates ranked down to three. Use the same brief and no retries. Screen for equivalence, plausible error routes, duplicates and shortcuts across the complete set. Independently evaluate randomized anonymous versions including the archived original. Report weak-choice fixes, ties, regressions on clean controls, ambiguity and new bypasses. Treat plausibility as editorial judgment until learner data exist. See [overgenerate-and-rank research](https://aclanthology.org/2024.bea-1.19/).

### B · Test whether essential evidence is actually necessary

Compare ordinary blind review with review aided by controlled changes to evidence on the same archived cases. Specify the expected result before each change. Remove a required input, vary a decisive fact or change an irrelevant detail. Check when the answer should become indeterminate, change or stay fixed. Preserve coherent scenarios and independently verify the expected answer. Require a reproducible shortcut on the original before flagging a bypass. A lucky guess or a legitimate alternate route is insufficient. Report additional true detections, misses and false alarms on clean controls. See [CheckList](https://www.microsoft.com/en-us/research/publication/beyond-accuracy-behavioral-testing-of-nlp-models-with-checklist/) and [contrast sets](https://aclanthology.org/2020.findings-emnlp.117/).

### Decision and stop

Decide separately for A and B. As a screening rule, require a net gain of at least two confirmed failures fixed or detected versus the comparator across six failures, no new critical defects or additional false alarms on six controls, and effort within the frozen budget. Report paired counts and uncertainties. This small sample can justify further testing only. Drop approaches with no gain or harmful regressions. Treat marginal or incomplete evidence as inconclusive. Do not tune on the test set or combine interventions to rescue a weak result.

Run relevant tests and frozen evidence checks. Update [the improvement index](README.md) and this handoff. Report what to keep, drop or leave unresolved, and what specific decision a future study would change. Stop for the owner’s decision before Impact 06.

## Historical assignments only

---

## Completed · 13 December 2026 · hold the pilot

[Impact 05 results](question-generation/reference/impact-05/RESULTS.md) · [Replay](question-generation/reference/impact-05/RUN.md) · [Audit decisions](question-generation/reference/impact-05/audits.csv)

All three tracks are complete. The strongest fresh arm passed 17/24, agreement was 82/96 and the independent audit flagged three of 174 accepted records. Fresh validity was 96/96. Historical medium and extra-high branches reached 94/96 and 96/96 before audit. Two of five targets were met. Do not launch the 500-question pilot.

Keep the original evidence and all prior holds. Preserve private work/ged-impact-05/ and work/ged-repair-05/. Keep medium U002 and U066 quarantined and withhold audit findings U078, U093 and DH3. No further work is authorized by this assignment. The original commissioning instructions follow for reference.

## Completed assignment · 13 December 2026

Run the three tracks below and report whether a 500-question pilot is justified. This is a separate study. The previous no-repair instruction still protects the original Impact 04 run. Only use copies for the new repair experiment. No pilot launch, paid processing, bank intake, publication or changes to existing holds.

Read [AGENTS.md](../AGENTS.md), [Rubric 1.1](question-generation/QUALITY_STANDARD.md), [Impact 04 results](question-generation/reference/impact-04/RESULTS.md), [calibration](question-generation/reviewer-calibration/RESULTS.md) and [the repair audit](question-generation/reference/repair-02/RESULTS.md). Replay the [prior checks](question-generation/reference/impact-04/RUN.md#replay-both-studies) first. Calibration agreement was 31/32 on selected controls and 82/96 on actual Impact 04 drafts. Measure both reviewers independently again.

### Freeze the design before dispatch

Use separate private directories under `work/` for new drafts and historical repairs. Record aggregate evidence under `improve/question-generation/reference/impact-05/`. Hash both protocols, prompts, assignments, validation code, scoring rules, exclusions, repair policies and analysis plans before any author calls. Predefine valid alternate routes and what constitutes bypass for each skill. Difficulty remains optional and unscored. Prepare B and C in parallel while implementing A. Use the same tested submission path for both.

### A · Prevent formatting losses

Use schema-constrained output where available or a deterministic serializer from structured fields. Retain original bytes, IDs, hashes and validation errors. Verify required fields, types, unique IDs, complete slot coverage, options and key consistency. Test multiline text, escaping, Unicode, duplicate keys, truncation and mixed valid/invalid batches. Allow only unambiguous lossless encoding fixes with an audit trail. Quarantine uncertain cases. Never infer missing content. Report raw validity and final validity separately.

Replay the [96 original decisions](question-generation/reference/impact-04/decisions.csv) against preserved evidence. Nine had format failures. Six passed both readers and three also failed editorial review. Verify unchanged wording, answer order and keys before counting mechanical recoveries. Preserve all historical scores.

### B · Prevent editorial failures on fresh drafts

Use 24 fresh matched briefs, six each in Math, Science, Language Arts and Social Studies. Generate each once in all four conditions for 96 first attempts. Use GPT-6.2 Sol medium throughout. Keep the direct reasoning baseline, tools, format and reference access identical. Vary only these short additions.

| Condition | Added instruction | Drafts |
| --- | --- | ---: |
| Baseline | None | 24 |
| Shortcut check | Try solving from the choices or partial evidence. Remove cues that bypass the intended skill while preserving valid alternative methods. | 24 |
| Distractor check | Make every wrong choice follow from a plausible learner error. Check that only one answer satisfies the question. | 24 |
| Both | Apply both checks. | 24 |

Use multiple balanced author contexts per condition. Separate matched variants across authors and reviewers. Randomize and balance panel assignments across subjects and conditions. Freeze first attempts with no replacements. Compare paired wins, losses and ties, each intervention’s effect alone and together, bypasses, weak choices, originality and disagreement. Keep missing or unusable submissions in the denominator. Treat subject splits as exploratory.

### C · Compare repair effort on the same failures

Account for all 28 Impact 04 rejects. Separate the six format-only cases. For the other 22, including the three overlapping format failures, use validated copies and identical targeted feedback for two independent branches per item, medium and extra high. Keep any unrecoverable input in the denominator and report it separately. Preserve skill, scenario and task constraints. No replacement questions. Stop each branch at first acceptance or after two repair attempts, then quarantine remaining failures. Keep feedback and revisions separate between branches.

Report recovery after each round out of 22, matched outcomes, regressions, attempts, review effort, elapsed time and cost if available. Show total yield per branch out of 96, starting with 68 original passes, adding verified format-only recoveries and unique editorial recoveries. Never combine the best result from each branch. Keep historical recovery separate from fresh first-pass results.

### Review, verification and decision

Use fresh isolated agents under [AGENTS.md](../AGENTS.md). Require two independent high-effort blind solves per reviewable draft or revision. Lock both answers before revealing anonymized keys and explanations. Hide conditions, prior verdicts and author identities. Require both reviewers and mechanical checks to pass. Log disagreements without changing primary scores. Have a separate high-effort reviewer audit accepted outputs for critical defects and originality. Flag unresolved cases and report audit coverage.

Use the following provisional engineering targets to recommend whether to proceed. Look for at least 20/24 first-pass editorial passes in a fresh arm, at least 87/96 usable after bounded recovery in a single historical branch, 100% valid final submissions across assigned fresh slots, at least 90% reviewer agreement on fresh reviewable drafts and zero critical defects observed in the independent audit. Report raw counts and uncertainty. These cohorts cannot demonstrate end-to-end performance on fresh questions. The pilot would test that directly.

Run study checks, verify frozen evidence and run `make check`. Document execution, deviations, anonymized decisions, reproducible metrics and recommendation. Update [the improvement index](README.md) and this handoff. Stop after the report.

---

## Completed · Impact 04 and reviewer calibration · 13 December 2026

Both studies were frozen before dispatch, run in parallel and verified. [Impact 04](question-generation/reference/impact-04/RESULTS.md) yielded 24/32 medium, 23/32 high and 21/32 extra high. Keep medium for routine submissions. Ignoring format failures gives 24, 24 and 26 editorial passes respectively. [Calibration](question-generation/reviewer-calibration/RESULTS.md) found zero false accepts in 28 known-defect ratings and one disputed false rejection in 28 expected-clean ratings. No monetary costs were available.

No outstanding study tasks. Preserve both manifests and private directories `work/ged-reference-impact-04/` and `work/ged-reviewer-calibration/`. Keep these families out of held-out sets. All earlier holds remain. No repairs, publication or intake. See [joint replay](question-generation/reference/impact-04/RUN.md#replay-both-studies).

## Owner direction as commissioned · completed

The owner approved both studies. The owner requested parallel coordination in this workspace. Read [AGENTS.md](../AGENTS.md), [Rubric 1.1](question-generation/QUALITY_STANDARD.md), [Impact 03](question-generation/reference/impact-03/RESULTS.md) and the [repair audit](question-generation/reference/repair-02/RESULTS.md). Preserve all historical evidence and holds. These instructions supersede the previous stop on new generation only for this experiment.

### Freeze the rules first

Write and hash both protocols, matched briefs, assignments, grading rules, disagreement policy and analysis plan before dispatch. Define which solution routes demonstrate each skill. In particular, specify when checking one root or a single coefficient is sufficient and when the learner must verify both. Distinguish a valid alternate solution from a skill bypass. Keep difficulty optional and outside acceptance scoring.

### Track 1 · Impact 04

Test GPT-6.2 Sol author reasoning effort across Math, Science, Language Arts and Social Studies. Prepare eight fresh scenario briefs per subject, including known failure patterns in new contexts. Run each of the 32 briefs once at each effort level. That gives 96 first attempts, 32 per effort and 24 per subject.

| Author effort | Math | Science | Language Arts | Social Studies | Total |
| --- | ---: | ---: | ---: | ---: | ---: |
| Medium | 8 | 8 | 8 | 8 | 32 |
| High | 8 | 8 | 8 | 8 | 32 |
| Extra high | 8 | 8 | 8 | 8 | 32 |

Use Impact 03’s direct reasoning instruction adapted to each subject. Hold the prompt, scenario constraints, response format, tool access and reference support constant within each matched trio. Use no additional PDF cues, mandatory blueprints or distractor maps. Balance fresh author contexts and batch sizes across arms. Keep every assigned slot in the denominator, including missing or invalid responses. Freeze all originals before review. No repairs or replacement drafts.

Use two independent high-reasoning blind reviewers per draft. Hide conditions, author identity, keys and notes. Randomize presentation, separate matched variants across panels and lock both solves before releasing anonymous keys for editorial judgment. Run deterministic checks where possible. Report first-pass acceptance, matched wins/losses/ties, critical failures, shortcuts, weak distractors, originality, reviewer disagreement, elapsed time and cost per accepted draft if available. Keep subject results exploratory with eight slots per cell. This tests reasoning effort across subjects. It cannot isolate the effect of the prompt itself without a separate prompt control.

### Track 2 · Reviewer calibration

Use separate agents and material. Include independently checked references, previous passes, known failures, deliberately defective variants and borderline cases. Establish and freeze expected decisions with evidence independently of the graders under test. Historical acceptance or publication alone cannot establish correctness. Keep unresolved cases outside error-rate denominators and report them separately. Include clean counterparts to defective cases.

Blind reviewers to provenance, expected verdicts and prior ratings. Use fresh repeated judgments and the same frozen rubric as Track 1. Report agreement, repeatability, false acceptance and false rejection with counts and denominators by defect type. Keep calibration examples out of author packets, Impact 04 scoring and future held-out sets. If calibration exposes a grading flaw, preserve the primary scores and report a separate sensitivity analysis. Do not change rules midway.

### Deliverables

Use separate new private directories under `work/` for both studies. Record aggregate results, verification commands and limitations in `improve/question-generation/reference/impact-04/` and `improve/question-generation/reviewer-calibration/`. Update the [improvement index](README.md) and this handoff. Run `make check` and study-specific verification. Recommend an effort level only after considering grader reliability and effort per usable item. No paid Modal runs, publication, bank intake or changes to prior holds.

## Completed · 13 December 2026

The [Impact 02 repair study](question-generation/reference/repair-02/RESULTS.md) is complete. After the [transfer](question-generation/reference/repair-02/CHECKPOINT.md), four independent replacement reviewers finished the remaining ratings. One attempt recovered 19/30, for 37/48 raw passes. Reasoning alone led combined guidance 10/12 to 9/12 with lower effort per pass on both measures. No monetary costs were available. See the [execution and verification record](question-generation/reference/repair-02/RUN.md).

The repair study is closed. Preserve all six prior holds and the private evidence in `work/ged-reference-repair-02/`. No further work on those drafts is authorized.

[Impact 03](question-generation/reference/impact-03/RESULTS.md) finished and was locked before any repairs. Direct reasoning A and blueprint C tied at 11/12, explicit distractor maps B passed 8/12 and both D passed 9/12. All 48 first attempts, 96 blind solves, 96 judgments and the independent diagnostics are preserved in `work/ged-reference-impact-03/` and the [execution record](question-generation/reference/impact-03/RUN.md). Keep five equation relatives isolated. Retain all earlier holds. Do not modify the hashed protocol, results, code, decisions or private evidence.

The following instructions record the completed study specification. The owner explicitly requested independent authors and reviewers for these studies. Keep all author and reviewer contexts separate.

## Completed owner direction · Impact 03 and separate repair study

Read [Impact 02 results](question-generation/reference/impact-02/RESULTS.md) and its [protocol](question-generation/reference/impact-02/PROTOCOL.md) first. The optional-difficulty update is complete. Use [Rubric 1.1](question-generation/QUALITY_STANDARD.md). This is an isolated GED Math development experiment. No publication, bank intake, paid Modal jobs or changes to existing holds.

### 1. Freeze the design before drafting

Does a separate design step or requiring a specific misconception behind every wrong answer improve first-pass usability? Use Impact 02's reasoning-only instruction as the provisional baseline in every arm. Keep reference support identical across arms, with no additional PDF cues. Generate 48 new drafts using the same 12 fresh matched slots per arm. Stay with text-only Math to make the comparison interpretable. Keep the three operation families and calculator policy comparable to Impact 02. Use new scenarios, numerical structures and independent author contexts. Exclude source and prior experiment relatives from held-out use.

| Arm | Design step before writing | Specific misconception per distractor |
| --- | --- | --- |
| A | Direct generation | Baseline instruction only |
| B | Direct generation | Required |
| C | Separate blueprint | Baseline instruction only |
| D | Separate blueprint | Required |

For C and D, save a short structured blueprint before writing the question. Include the skill, scenario, necessary information, reasoning operations, expected answer and shortcut tests. Only B and D require a reproducible wrong calculation or misconception for every distractor. Keep author-only material out of blind review. Record the extra effort for each intervention.

Before commissioning, define each slot's required skill and acceptable solution routes. For root-pair tasks requiring both coefficients, test whether sum or product alone identifies the key. If either relation is a legitimate complete solution for a different objective, record that distinction. For probability, test each event alone and enumerate feasible outcomes. A valid alternate method is a bypass only when it avoids the specified skill. Record concrete evidence. Use prior failures as regression controls, never as new test items.

### 2. Evaluate before any repair

Freeze assignments, instructions, rubric, ownership of each decision and analysis rules in a new Impact 03 protocol. Match model, reasoning effort, task balance and reviewer procedure across conditions. Keep every first attempt, including missing or invalid submissions. Use two independent blind solves per item with shuffled choices. Lock answers before revealing keys. Independently verify the calculations, distractor rationales and source overlap. Preserve disagreements.

Primary outcome is first-pass acceptance out of 12 per arm. Report critical failures, weak distractors, originality, structural fidelity, author variation, timing and available cost data separately. Compare B with A and D with C for the distractor effect, C with A and D with B for staging. Check whether the combination changes either effect. Treat small differences as exploratory. Keep difficulty optional. Record results and reproducible checks in a new folder under `improve/question-generation/reference/` and update `improve/README.md`.

### 3. Test repair economics separately

After locking Impact 03, give each of the 30 rejected Impact 02 drafts one targeted repair based on the recorded failure. Use a new sibling directory for derived copies. The original submissions, verdicts, overlap holds and accepted items stay frozen. Retain infeasible or unrepaired cases in the denominator. Apply the original comparable acceptance rule with fresh blind review and report any stricter new diagnostics separately. Measure recovery by original arm and failure severity, new defects, final usable count out of 12 per arm, and effort per usable item including initial generation and review. Keep Impact 03 first attempts separate. Do not infer missing monetary costs. Report whether combined guidance becomes more economical after repair.

## Standing owner direction · difficulty is optional

For future GED authoring and evaluation, easy, medium and hard are optional observations. An absent label or a mismatch with a requested level must never lower a quality score, trigger a rewrite, reject an otherwise usable question or block a batch. AI estimates have not been calibrated against learner performance.

The active briefs, rubric, scoring code and tests have been updated. Keep the label-invariance tests passing. Keep frozen protocols, historical scores and existing holds intact.

Judge first-pass usability on correctness, a defensible answer, clear wording, GED skill alignment, plausible distractors where applicable, accurate explanations and originality. Keep checking for trivial shortcuts. If a probability question can be solved using just one of two required events, flag the skill bypass even if the key is correct.

Track variety through observable reasoning steps, information that must be combined and dependence on passages or visuals. Report structural fidelity separately from usability. Revisit difficulty calibration when learner responses, timing and distractor selections are available.

## Previous experiment · Impact 02

The owner commissioned a four-condition comparison with independent blind reviewers. See [Impact 02 results](question-generation/reference/impact-02/RESULTS.md), [protocol](question-generation/reference/impact-02/PROTOCOL.md) and [verification](question-generation/reference/impact-02/RUN.md). Preserve all of `work/ged-reference-impact-02/` and the original Impact 01 directory. No repairs or intake. All 48 drafts and 96 blind solves are locked. Keep the new development families from Math PDF pages 41 Q5, 218 Q7 and 416 Q18 out of held-out work.

Reasoning guidance alone led with 8/12 accepted. Both interventions yielded 5/12, PDF cues 3/12 and basic briefs 2/12. Both cued arms achieved 12/12 structural matches. The combined arm had the fewest critical flags. Treat the result as a lead for replication. Clarify the intended root-pair reasoning before further experiments. Retain all holds, including the post hoc overlap and shortcut cases in the report. The earlier checkpoints below describe prior work.

## Implementation checkpoint · complete

[Rubric 1.1](question-generation/QUALITY_STANDARD.md) now applies to future work. See the [change and verification record](2026-12-13-optional-difficulty.md). All 20 briefs retain their 116 slots. Use the new [review sheet](question-generation/review.csv) and report first-pass usability separately from structural fidelity. Earlier requests for a particular difficulty or retention rate below are historical. Do not reuse a frozen experiment’s checker for a new batch.

The label invariance tests passed. The probability check reproduced only R03 and R05 on the six archived cases. V1 output is unchanged. All holds remain in effect. No new authoring, intake, release or paid processing was started.

## Previous experiment · reference quality

The owner asked the earlier agent to take over and explicitly authorized fresh independent authors and review. [Impact 01 results](question-generation/reference/impact-01/RESULTS.md) supersede the interruption below. The [frozen protocol](question-generation/reference/impact-01/PROTOCOL.md) and six X submissions are unchanged. Read the [recovery record](question-generation/reference/impact-01/RESUME.md). All 18 first submissions were scored. Preserve the complete private directory `work/ged-reference-impact-01/`. Check it with `python3 improve/question-generation/reference/impact-01/verify.py`.

PDF-checked cues yielded 6/6 practice candidates versus 5/6 each for Markdown and Brief. Only 2/6 PDF drafts retained medium difficulty, tied with Markdown. Both failures were one-event probability shortcuts. The one-draft difference does not justify scaling. Keep the held sources and overlapping variants isolated. No revisions, new Modal work, intake or release. Replicate on fresh scenarios before inferring a generation benefit. The older SA6 work remains paused.

## Historical interruption · resolved

The owner stopped this session and wants the earlier agent to take over. No further work is running here. The new question is whether repaired reference information improves first-pass GED question generation. The V4 reference cleanup below remains intact. Read [the exploratory protocol](question-generation/reference/impact-01/PROTOCOL.md) first. It compares a brief alone with cues abstracted from old Markdown and PDF-checked cues. Authors normally receive only briefs, so reference cleaning alone does not directly change their inputs.

Private drafts under `work/ged-reference-impact-01/` at interruption:

- X — 6 entries saved, unreviewed
- Y — no file saved
- Z — no file saved

The [partial checker](question-generation/reference/impact-01/check.py) was written but never run or tested. No blind packet, independent scoring or results were produced. No Modal job was launched for this experiment. Do not count interrupted author sessions as completed trials. Preserve the saved files and the frozen protocol. If the owner resumes the experiment, check draft completeness, keep the condition rotation, and document any replacement or restart before scoring. Coordinate directly with the owner about delegation. This handoff does not authorize new subagents.

## Earlier cleanup checkpoint

The user wants reliable in-house authoring and independent benchmarking. Qwen Vision on Modal performs bulk transcription. Python controls scope, checks, checkpoints and local review. Keep originals and previous decisions intact. Record each experiment under [data-refinement](data-refinement/) and index it in [improve](README.md).

- The library contains 2,166 provisional starts. The development pilot has 100 distinct starts, 25 per subject, plus one division exercise excluded from that count. Never include the pilot or related groups in held-out evaluation.
- V2 yielded 29 candidates. V3 crops added eight under the original rule. Two punctuation checks and four exponent checks raised the total to 43. These last six use exploratory rules. The edition contains 33 unchanged spans, six proposed splits, four exponent candidates and 57 holds. Zero are approved for generation or benchmarking.
- All three Modal runs ended. No GPU job is active from these experiments. Actual charges and remaining credits are unknown. Preserve reservation files. Do not relaunch the previous jobs. V2 and V3 each had a 1,500-second cap. The isolated V4 run used one A100 80 GB function capped at 900 seconds. The plan allows up to three targeted repairs per issue with changed evidence. Stop at a plateau or budget limit.
- Private outputs are local and ignored by Git. From the root, look under `work/ged-refinement/` for `v1-audit/8930ebfa891fb624/`, `v2-structure/9244c9f1e7c0af00/`, `v2-reports/050b33b9029b2f1c/`, `v2-proposals/d58388edfc985736/`, `v3-reports/a9f2d7a1cdb3314d/` and `v4-review/44ad6cc983009409/`. The V3 paired JSONL contains the detailed checks. The V4 held JSONL identifies the 57 active cases. Join by ID. Crops and raw responses remain in `v2-pilot/` and `v3-pilot/`.
- Check the local state with `python3 -m scripts.ged_refinement.status --retry` and `make check`. The latest run passed 119 tests. Code is under [scripts/ged_refinement](../scripts/ged_refinement/). The workspace contains extensive uncommitted work. Preserve it. Never delete without permission.

## Earlier cleanup next steps

Read [the inventory](data-refinement/V4_EVIDENCE.md), [source links](data-refinement/V4_LINKS.md) and [isolated results](data-refinement/V4_VIEWS.md). Under `work/ged-refinement/`, preserve `v4-evidence/aca7db70218d461a/`, `v4-followup/79f054ca00cde342/`, `v4-links/2f06becc014ee323/`, `v4-views/`, `v4-view-reports/b9b6033d4fcb4f13/` and `v4-component-review/9b61431b3d4bcc6e/`. The 17-view plan ran once. Never relaunch it.

Prioritize independent page and context review for Language 1870, Science 218 and tests 184. Their isolated markers match and their old bodies agree with both texts. All three remain held. Keep the seven related Language starts in the two proposed groups out of held-out evaluation. Test separate fields for response slots, selectable entries and visual relationships using the saved images. Preserve the uncertainty on Science 809, unreadable axis on Social 1024 and unsupported sign reading on tests 2712. Exact printed pagination remains unverified. Check remaining attempts and budget before any new paid work.

Keep the 43 prior candidates frozen. Use distinct new output paths. Check shared stimuli, source fidelity, deduplication and answer links before qualification. Keep the separate answer PDF out of blind prompts. The remaining roadmap is in the plan. Do not publish or stage data in the application.

---

## Historical handoff · Nebula GED Prep · 2026-12-12

## Historical checkpoint · SA6 calibration complete

Read the [SA6 findings](question-generation/v3/SA6.md). Keep both drafts isolated and stop retries. Neither met the hard target. The changed-record test caught ambiguous comparisons even when the predicted answers matched.

## Reference calibration

Read [results](question-generation/reference/v1/RESULTS.md) and the [audit guide](question-generation/reference/v1/README.md). The 24 original comparisons produced eight matches, four consistently stronger drafts, one consistently weaker and three disputed. Four additional operation-matched Math and Social Studies drafts were evaluated separately. All are isolated. Run `python3 scripts/ged_reference_trial.py check` in the existing workspace. Private packet data is ignored by Git. Preserve it locally.

Next, test two fresh RE6 stories. Only RE6 had a close reference for an intended hard slot, and the panels disagreed on difficulty. Freeze the intended inference and a credible rival before drafting. Test each scene alone and change a late event with fixed choices. Require readers to justify any changed answer. Record first-pass acceptance, retries, review effort and difficulty separately.

Track effort and first-pass results before expansion to the remaining families. No claim of learner validity or formal unit-rate parity. Older pause and Science instructions below are historical.

## V3 Science complete

**Both Science confirmations are complete.** [Confirmation 01](question-generation/v3/RESULTS.md) retained five lighter candidates. [Confirmation 02](question-generation/v3/SE6.md) retained two medium revisions. Neither round demonstrated the intended difficulty. Preserve the isolated runs and the separate conveyor hold. No admission, release or unit-rate change.

## V3 Math, Reading and Social Studies complete

See the [final confirmation](question-generation/v3/CONFIRMATION.md). All 12 scenarios have isolated candidate copies. Four passed initially, five after one revision and three after two. No hard coverage. Preserve all versions. Stop retries on this set. Only DP4 and RE5 passed both fresh original skill checks. The SA6 follow-up is recorded above. No learner, production, release or unit-rate changes.

## Archived pause instructions · superseded by the completed confirmation

The user requested a stop and transfer. Resume only when asked. Read [AGENTS.md](../AGENTS.md), [current experiment](question-generation/v3/CONFIRMATION.md), [rubric](question-generation/QUALITY_STANDARD.md), [benchmark](question-generation/BENCHMARK.md) and [blind procedure](../agent_prompts/REVIEW.md). Preserve untracked work, all frozen originals, mappings and logs. Do not regenerate existing packets. No publication, intake, APK, learner results or production qualification.

All 12 originals validated, matched the independent full solves and passed the 320-pixel Flutter practice flow. Four passes are documented. Math and Reading have final original ratings. Social Studies has provisional decisions only. No final candidate bundles exist for these three runs.

1. **[Math](../questionbank/ged_original/pilots/math-data-and-probability/runs/v3-confirm-01/RESULTS.md)** — DP4A/B passed at easy and low medium. DP6A/B blocked for bypass. Both retries are frozen, validated and passed the phone test. Start a fresh high-reasoning reviewer with only `repairs/review/full.json` and a basic calculator. Lock `full.md` before calibration and reveal. Verify old totals, unchanged entire groups, favorable counts, rounding, comparison and both first-attempt shortcuts. Extend [math_routes.py](question-generation/v3/math_routes.py) to recheck the new values. No retry verdict yet.
2. **[Reading](../questionbank/ged_original/pilots/lan-reading-evidence/runs/v3-confirm-01/RESULTS.md)** — RE5A/B passed at low medium. RE6A/B blocked because one scene sufficed. The retry author was interrupted before writing anything. Only `repairs/brief.md` exists. Give a fresh author that brief, the original brief and the two affected drafts. Keep IDs, two-paragraph format and original scenarios where possible.
3. **[Social Studies](../questionbank/ged_original/pilots/social-source-analysis/runs/v3-confirm-01/RESULTS.md)** — the original reviewer was stopped before saving `review/editorial.md` or `ratings.csv`. Preserve `full.md`, calibration and all masked responses. Have an independent high-reasoning editor finalize the original rubric records first. The prior preliminary recommendation was SA4A/B repair for weak causal support and direct route/date matching, SA6A/B block for bypass because two unrelated facts replace comparing source usefulness for one historical question. Reassess independently. Both retry briefs are saved, including `repairs/supplement.md` adding SA4A. No Social retries written.
4. **Verification and consolidation** — use fresh contexts, GPT-6.2 Sol medium for authors and high for reviewers. Keep author notes, old examples, keys and verdicts private until full responses are locked. Use the [controls](../questionbank/ged_original/pilots/sci-scientific-evidence/runs/v3-confirm-01/review/controls.json) after the learner solve and before ratings. Separate fresh readers for each masked view. Keep guesses distinct from justified answers. Preserve difficulty downgrades. Stop after two failed retries of the same cause. Update run reports, the improvement index and cross-family findings. The shared prompt checks were edited, but the previous production guide still points to Science.

Run from repository root. Set R to a specific run or its repairs directory. For new drafts only, validate and hash after author freeze, then create a new packet and probes. The Math retry already has these files.

```sh
python3 scripts/ged_bank.py --bank "$R/bank"
sha256sum "$R/bank/batches/submission.json" "$R/author-notes.md" >> "$R/verification/frozen.sha256"
python3 scripts/ged_blind_packet.py "$R/bank" "$R/review/round-1"
python3 -B improve/question-generation/v3/confirm.py "$R"
```

Save `review/answers.json` (full responses by neutral label), `guesses.json` for masks, per-view Markdown and rubric files as in the originals. The original run reports are working drafts and some links point to pending files. Run `python3 scripts/ged_quality.py "$R/review/ratings.csv"` and save verification/quality.txt. Repeat the widget command below for each revised bank, including the selected candidate file. The SDK cache requires escalation here. The no-argument [confirm.py](question-generation/v3/confirm.py) expects completed reviews and candidate bundles and has not yet run end to end. Check hashes, dispositions, all links and metadata before closing. Preserve these working directories even if not tracked by Git.

## Archived assignment before confirmation 01

You are coordinating in-house GED practice question generation in `/home/wmoe/Programming/Work/testtake`. The user wants reliable practice at a sustainable effort. Spend time understanding each failure before generating more. Document each iteration in [improve](README.md) with the question tested, evidence, decision and next action.

**Resume at V3 Science confirmation.** This was the recommended next experiment when the user requested a handoff. No V3 drafts were generated in this session. Check for newer work first. When the user asks you to continue, execute this one experiment through review and verification.

## Read first

1. Read current [AGENTS.md](../AGENTS.md) and the project handoff at `/home/wmoe/.codex-acc3/memories/ged-prep-01a25e23.md`. Follow current user instructions and repository state. Many existing changes are uncommitted or untracked. Work in this same workspace, preserve them and avoid reset or cleanup.
2. Read [V2 conclusions](question-generation/v2/RESULTS.md), [Science run](../questionbank/ged_original/pilots/sci-scientific-evidence/runs/v2-evidence-01/RESULTS.md), [production decisions](../agent_prompts/PRODUCTION.md) and [Science brief](../agent_prompts/sci/scientific-evidence.md).
3. Use [blind review](../agent_prompts/REVIEW.md), [benchmark](question-generation/BENCHMARK.md), [rubric](question-generation/QUALITY_STANDARD.md) and [iteration template](question-generation/experiments/TEMPLATE.md). The earlier reviews are in [project review](../docs/reviews/PROJECT_REVIEW.md), [authoring review](2026-12-12-ged-authoring.md) and [roadmap](question-generation/ROADMAP.md).

## What is settled

V1 covered 116 submissions in 20 pilots. V2 compared 24 original pairs. Of nine changed tasks, two favored V2, two favored V1 and five were tradeoffs. Across all 24 V2 drafts, 15 were usable on first review including difficulty changes. All 24 eventually became practice candidates. Independent AI judgments do not establish learner difficulty, official equivalence or human approval. No intake or release was authorized. Preserve the separate unit-rate hold.

The strongest finding was that correct answers can hide a shortcut. In Social Studies both masked readers solved both original targets without the records. A fresh full reader solved the replacements, while the reader with only labels missed both. All six final Social Studies candidates were classified easy. Keep difficulty fit separate from correctness and practice usability.

## V3 experiment

**Can the improved Science instructions prevent the same shortcuts on unfamiliar scenarios?** Create a fresh run such as `questionbank/ged_original/pilots/sci-scientific-evidence/runs/v3-confirm-01/`. Preserve all prior runs. Freeze a brief before authoring. Use six distinct fictional practice scenarios, two per target including a tricky case each. This confirmation replaces the usual SE1–SE6 mix. All six are choice drafts.

| Target | Settings | Test |
| --- | --- | --- |
| SE4 × 2 | medium, 90 seconds | Require both model restrictions. Ignoring either should leave multiple plausible answers. Include a boundary case. |
| SE5 × 2 | medium, 90 seconds | Give two plausible alternative explanations. Supply evidence ruling one out. Check that matching a single uncontrolled detail cannot solve the task. |
| SE6 × 2 | hard, 120 seconds | Use conflicting evidence with readable aligned data. Hide each data set in turn. Check whether one alone or the only cautious phrase gives away the conclusion. |

- The user delegated editorial review to independent AI agents. Use fresh contexts without inherited conversation. Per AGENTS use `gpt-6.2-sol` medium for authors and high for reviewers. Give the author only abstract specifications and bank fields. Keep old questions, private references, keys and verdicts away from the author and blind solvers.
- Save original `bank/batches/submission.json` and private author notes. Wait for author freeze, validate and hash before making packets. Keep the mapping private. Lock blind answers, shortest routes, difficulty and uncertainty before revealing keys. Use separate fresh readers for masked probes so they cannot remember the full evidence. Record alternatives and confidence. A correct guess alone proves little.
- Rate originals using the rubric and [review CSV](question-generation/review.csv). Report every slot, including failures. Repair only substantive defects in separate folders and use fresh independent review on each changed item. Pause a type if the same cause survives two retries. Preserve usable easier items while recording coverage gaps. Require verified keys, skills, targeted checks and zero critical failures before expanding that type. The 12-slot commissioning rule is separate.
- Record original and final decisions, independent AI roles, distinct scenarios, timing and cost if known. Write run RESULTS.md, link it from the V3 record and update the improvement index. Recommend the next experiment based on results. Keep all candidates isolated. No publication, APK or production bank edits.

## Commands from the repository root

Set RUN to the actual new run. Use fresh packet directories and repeat validation and phone checks for revisions.

```sh
RUN=questionbank/ged_original/pilots/sci-scientific-evidence/runs/v3-confirm-01
python3 scripts/ged_bank.py --bank "$RUN/bank"
python3 scripts/ged_blind_packet.py "$RUN/bank" "$RUN/review/round-1"
python3 scripts/ged_quality.py "$RUN/review/ratings.csv"
python3 scripts/ged_benchmark.py
python3 scripts/ged_pilot_audit.py
PYTHONPATH=scripts python3 -m unittest discover -s scripts/tests
python3 -m unittest discover -s scripts -p test_ged_bank.py
(cd mobile && env FLUTTER_SUPPRESS_ANALYTICS=true /home/wmoe/snap/flutter/common/flutter/bin/flutter test --no-pub -r expanded --dart-define=PILOT_BANK="../$RUN/bank/batches/submission.json" test/ged_science_pilot_test.dart)
```

Flutter may require permission to write its SDK cache. The widget test exercises the 320 logical pixel practice flow. The benchmark verifies historical V2 mappings and two known shortcuts. V3 requires its own saved probe evidence. For UI changes follow the brand guidance and run `python3 scripts/check_brand.py`.
