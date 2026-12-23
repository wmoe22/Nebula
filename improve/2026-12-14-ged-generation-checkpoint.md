# GED question generation — where we are and why

14 December 2026 · **Setup first. Generation and further scoring are paused.**

## Our goal

Build a reliable in-house supply of original GED practice questions for Math, Language Arts, Science and Social Studies. A learner should recognize the kind of task, understand the wording and need the intended skill to answer. The owner should be able to see why a question was accepted, ask for a specific correction and make the final decision without rewriting every draft.

Reliable is enough. Stop revising when the question works and only preferences remain. Difficulty is optional. The latest sample aimed for lower-medium practice, which has yet to be tested with learners.

## What made us rethink the process

- The [owner review](2026-12-13-owner-review.md) exposed a Social Studies problem. A question could read well and still feel wrong for the subject. Give the author complete source groups, including substantial passages with several linked questions where the references support that format. Keep the eight excluded Social Studies responses out of calibration.
- Reference examples help the author reproduce structure. A separate check must establish whether the learner actually needs the passage, data or calculation. In the latest sample, every blind answer matched the key, yet six questions needed revision. One Science question had only one option about time, so a reader could guess the answer without consulting the experiment.
- Earlier [reviewer diagnostics](question-generation/reference/feasibility/DIAGNOSTICS.md) found inconsistent judgments on identical choices. Adding more scores will only help if reviewers can explain deductions and apply the same standards consistently.

## What we have

| Resource | Current state |
| --- | --- |
| [Reference library](2026-12-14-reference-coverage.md) | 2,018 initial matches across 57 of 62 internal reasoning tasks. The 62 tasks sit within 21 families. These are project categories. The preparation book does not establish an official GED blueprint. |
| [Classification review](2026-12-14-reference-reassessment.md) | 301 uncertain records received a separate reassessment. Keep provisional labels, owner confirmations and PDF-verified examples distinct. The optional 230-card review covers 105 pretest and 125 full practice test matches. |
| [Supervised sample](2026-12-14-supervised-sample.md) | 12 original questions, three per subject. The author read all 93 clear matches for those tasks and checked the closest PDF groups. Six questions were revised once. The supervisor cleared all 12 for owner review. |
| Scoring attempt | A style editor assessed all 12 and suggested seven minor improvements. A separate blind solve was recorded. Further scoring stopped before the setup was agreed. There is no complete calibrated scorecard. |

Open `work/ged-editorial-02/index.html` for the latest questions and explanations. The same folder contains `v0/`, `blind.md`, `SUPERVISION.md`, `originality.txt` and the preliminary `style.json`. Keep the private materials local. No owner approval, learner validation, bank admission or publication has occurred for this sample.

## Working decisions for the next set

1. Use the classifications already available. For each assigned task, inspect all matching candidates and give the author every eligible verified example with its complete context. Check uncertain details against the PDF. Record gaps. Keep generated drafts out of the reference pool until the owner verifies them.
2. Follow the [originality policy](../agent_prompts/ORIGINALITY.md). Reuse the skill, format and approximate reading load. Create fresh situations, passages, evidence, data, visuals and options. A renamed story or number swap fails. Combine automated overlap screening with manual comparison to the closest source.
3. Keep the same author through targeted revisions. Preserve the original, explain the specific defect and recheck affected siblings. The existing supervisor guide allows three revision rounds before unresolved items go to the owner. Avoid polishing indefinitely.
4. Show questions privately with answers hidden. The owner makes the final decision. Keep editorial opinions separate from observations of actual learners.

## Proposed review setup to test

The 12-question sample used an author and supervisor. The following four roles are the proposed next design. Use GPT-6.2 Sol at medium effort for routine authoring and high effort in fresh contexts for independent reviews.

| Role | Assignment |
| --- | --- |
| [Author](../agent_prompts/AUTHOR.md) | Study the example groups, write fresh material, solve it, supply separate keys and explain the learner error behind each wrong choice. |
| [Supervisor](../agent_prompts/SUPERVISOR.md) | Compare with verified examples, cite the closest group, check originality, reconcile findings and return concrete revision requests. |
| Human-style editor | Read the learner version without the key or prior opinions. Flag robotic phrasing, implausible situations, unclear instructions and awkward flow. This is an AI editor. |
| Quality reviewer | Lock an independent answer before seeing the key. Check premises, competing answers, shortcut routes, distractors, explanations and clues from sibling questions. |

### Proposed scorecard for each question

| Measure | What the reviewer must explain |
| --- | --- |
| Reference fidelity /100 | How closely the operation, stimulus, choices, reading load and presentation match documented examples. |
| Human naturalness /100 | Whether the writing and situation sound believable to an adult reader. |
| Logical consistency /100 | Whether the premises, evidence, units and conclusion agree. |
| Reasoning quality /100 | Whether solving requires the intended skill and relevant evidence. |
| Distractor quality /100 | Which plausible mistake each alternative represents and what rules it out. |
| Clarity and readability /100 | Whether the task is unambiguous, concise and easy to follow. |
| Answer correctness · pass or fail | Whether the key and explanation hold up to an independent solve. |
| Originality · pass or fail | Whether the content is independent of the closest sources. |

Show each score with a reason and a specific deduction where applicable. Mark missing evidence as unresolved and inapplicable measures as unscored. A high score cannot cancel a wrong key, copied content or a demonstrated skill bypass. Keep material defects separate from optional improvements.

**Open decision.** The [earlier scoring draft](../agent_prompts/EDITORIAL_SCORES.md) has four scores. This proposal separates clarity from naturalness and reasoning from logic. Test whether those distinctions help reviewers give different, useful feedback without penalizing the same defect twice. The suggested 85/100 reference-fit target is provisional. No overall grade or automatic acceptance threshold has been validated.

## Next checkpoint before another batch

1. Reconcile the four-score draft with the six proposed measures. Write examples of excellent, borderline and unacceptable work for each measure. Define how to handle missing references and disagreements.
2. Prepare a small calibration set from existing material across the four subjects, including known sound items, documented defects and borderline cases. Keep prior decisions hidden. Keep calibration material separate from future evaluation sets.
3. Have independent reviewers assess identical items. Check missed defects, false alarms, score differences and whether optional edits cause rejection. Keep only the measures that help decisions. Document what changed before using them again.
4. Plan an owner view with the question, hidden solution, scores, evidence for deductions, revision history and feedback. Revisit the existing 12 before commissioning more questions.

**Where to resume:** step 1, rubric design. This checkpoint does not start calibration, Impact 06, the 500-question pilot or any paid run. Preserve historical results and existing holds.
