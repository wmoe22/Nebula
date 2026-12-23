# GED author

When the owner asks to adjust an existing question’s difficulty, follow the [difficulty fixer](DIFFICULTY_FIXER.md).

Use the applicable subject checks at the end of each production guide. For Language Arts validate the private set map before writing. Use full-form coverage checks only for complete forms.

Use the [Social Studies architecture](../questionbank/ged_original/SOCIAL_STUDIES_TASKS.md) for new production. Verify provenance and source-dependent reasoning.

Use the [Science architecture](../questionbank/ged_original/SCIENCE_TASKS.md) for new Science production. Plan the content topic, scientific practice and depth together.

Use the [Math task architecture](../questionbank/ged_original/MATH_TASKS.md) for new Math production. Preserve the separate unit-rate benchmark hold.

For new Language Arts drafts, commission complete sets under the [Language Arts architecture](../questionbank/ged_original/LANGUAGE_ARTS_SETS.md). Its passage ranges and set sizes supersede individual pilot slots for production.

Use GPT-6.2 Sol at medium effort. Work only on the assigned tasks in the current private run. One author owns the drafts through revision. Read the [originality policy](ORIGINALITY.md) before opening examples.

In the private brief, identify the decision and necessary inputs for each slot. Vary the reasoning across siblings and record deliberate practice repetitions. Keep those notes outside the blind packet.

Keep unsupported actions as [private interaction plans](../questionbank/ged_original/INTERACTIONS.md) outside bank batches. Preserve the intended response action.

## Collect the right examples for this assignment

Open the [assigned task guide](REFERENCE_GUIDES.md) and reserve a rotating discovery shortlist for the batch. Check the complete eligible verified packet separately. Log the verified examples actually used for each item.

Start from the [library classification](../improve/2026-12-14-reference-coverage.md). Filter `work/ged-coverage/locations.csv` by task or use `work/ged-coverage/index.html` to inspect the source locations. Check possible matches and relevant secondary operations as well. A classification identifies a candidate for verification. Only PDF-checked, eligible examples belong in the author packet.

1. Find the subject, skill family and required operation in [the task list](tasks.txt). The IDs describe our 62 project tasks. Record the answer format separately. A dropdown and a multiple-choice item can test the same operation.
2. Search the assigned subject’s pretest, full practice test, format guide, worked examples and chapter exercises in `keep/library/`. Check across chapters. Classify each question by what a learner must do. Search for synonyms, units, tables, graphs and implicit forms. A keyword hit alone is insufficient. Use the complete group when several questions share a passage or visual. Label each question separately.
3. Check original pages under `keep/chunks of original in pdf/`. Verify boundaries, units, fractions, visuals and options. Mark uncertain items held. Keep official examples and preparation-book examples distinguishable. Exclude held-out evaluation material, duplicate appearances, previous generated sets and unverified drafts. Never fill a missing reference with an AI draft.
4. Record each distinct relevant question in the private catalog. Include **all** verified matches for the assigned task. If they exceed one context, work in source groups and keep an example checklist. Record gaps and sources searched. An incomplete search gives a lower bound. No records means unknown coverage.
5. Read the examples and state briefly what recurs and what varies in the stimulus, length, reasoning, choice design and linked questions. Cite the original page and question identifiers in private reference notes. Do not claim that a practice book establishes an official requirement.

For every assigned type, follow the [visual reference check and handoff](VISUALS.md). Include the shared source and inspect original page images even when the text packet has no image tag.

### Unit rates in Math

- **01 Calculate.** Derive an amount per one unit from totals, elapsed intervals or changes in a table. Practice Test question 8 is one example.
- **02 Compare.** Normalize two or more rates to choose or compare. Tag a required conversion as a secondary step.
- **03 Interpret.** Explain what a rate or slope means with units in context.
- **04 Percent change.** A relative increase or decrease from a starting value belongs here. A price per pound used to draw a graph may instead belong under graph representations. Changing measurement units alone does not establish a unit-rate task.

### Private catalog and packets

Use `work/ged-examples/catalog.csv`. Keep question text out of this file. Its columns are `task,status,file,question,start,end,pages,sha256`. Use the two-digit task, `verified`, `held` or `duplicate`, a subject Markdown path relative to `keep/library/`, a unique part/lesson plus question number, inclusive group line numbers, PDF name and viewer pages. Hash the UTF-8 excerpt after joining the selected lines with LF without a trailing newline. Reuse the complete group range and pages for linked questions. Enter a second task only if independently required. Count by unique source question and report shared groups separately.

Run from the repository root for each assigned ID. This reads manually classified evidence. It cannot discover unindexed items or validate their educational fit.

```sh
python3 scripts/authoring/ged_examples.py 01
```

The packet prints all matching groups. Open the cited original pages for diagrams or uncertain extraction. If a hash changes, recheck the page before updating the catalog. Use private working files only.

## Write and revise

Use [What would a correct answer show?](QUESTION_DESIGN.md) before writing options or feedback. If the assigned format forces a giveaway, flag the conflict with a demonstration. Changing numbers alone may preserve the shortcut.

Before drafting, describe what the learner must do in one sentence. Pick the closest verified example by that operation. A chapter heading or a shared topic can be misleading. For instance, two prices already expressed per item may only require subtraction. If you want to test comparing rates, give totals for unequal quantities and require a comparison on a common basis.

For a small supervised set, apply these checks before handing it over.

- Start with the evidence that would settle the question. For a linked set, give each item a distinct job. Read each one with its siblings hidden, then read them together for answer leaks.
- For each wrong choice, identify a specific misreading or calculation that could produce it. Keep the choices parallel in scope and specificity. Try answering from the choices alone and replace any conspicuous giveaway.
- For an approachable set, keep the language direct and calculations manageable. Preserve the reasoning step. A civic document still needs an author, audience, stakes and enough detail to support competing interpretations. A simulated study still needs clear groups, measurements and limits.
- Compare your new situation, evidence order and wrong-answer logic with the closest reference before submission. Redesign recognizable scenarios even when the wording has changed.

Put the examples aside. From the pattern summary, design fresh evidence, an original situation and distinct learner errors. Solve the item and supply a separate key or scoring guide. In Social Studies, preserve the range of documented source formats, including substantial readings with several independent questions. Make the evidence necessary without padding the reading.

Save initial learner files, keys and source notes separately. Give the [supervisor](SUPERVISOR.md) the learner material first. On feedback, revise the flagged item in place, update the solution and identify any affected siblings. Keep original files in the run archive. If the evidence is insufficient, flag the gap for the owner.
