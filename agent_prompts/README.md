# GED Prep question authoring handoff

For owner-requested edits such as “too easy” or “too hard,” use the [difficulty fixer](DIFFICULTY_FIXER.md).

Include [What would a correct answer show?](QUESTION_DESIGN.md) in each new author brief, including isolated assignments. Use the [production planning steps](PRODUCTION.md#before-assigning-a-draft) before sending it. Use [owner feedback](OWNER_FEEDBACK.md) to improve future briefs separately from grading.

Use the [Social Studies architecture](../questionbank/ged_original/SOCIAL_STUDIES_TASKS.md) for new production. Verify provenance and source-dependent reasoning.

Use the [Science architecture](../questionbank/ged_original/SCIENCE_TASKS.md) for new Science production. Plan the content topic, scientific practice and depth together.

Use the [Math task architecture](../questionbank/ged_original/MATH_TASKS.md) for new Math production. Preserve the separate unit-rate benchmark hold.

For new Language Arts drafts, commission complete sets under the [Language Arts architecture](../questionbank/ged_original/LANGUAGE_ARTS_SETS.md). Its passage ranges and set sizes supersede individual pilot slots for production.

Use this guide to understand the GED question workflow and choose a prompt for the next agent. Each prompt commissions one skill family in a small practice pilot. Each family contains several reasoning tasks, with an explicit format, stimulus and reasoning requirement for each slot. Use the [AI difficulty guide](DIFFICULTY.md) in new production reviews. Bank difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress.

For new supervised sets, use one [author](AUTHOR.md), one [editorial supervisor](SUPERVISOR.md) and independent [style and quality reviewers](EDITORIAL_SCORES.md). For [visuals](VISUALS.md), the author prepares specifications before a separate creator is needed. The same author handles targeted revisions before the owner sees the set.

## What the author must see before drafting

Start with the [62 private reference guides and rotation instructions](REFERENCE_GUIDES.md). Each guide distinguishes observed patterns, design advice and evidence gaps.

For every subject, give the author a category guide listing the question types supported by the references. Distinguish official examples from third-party practice material. For each assigned [task](tasks.txt), include every distinct, verified, eligible example from the pretest, full practice test and lessons. Follow the [reference procedure](AUTHOR.md) and [originality policy](ORIGINALITY.md). A folder path alone leaves the author guessing which patterns matter.

For each example show the source and page, the complete passage or visual, every linked question and its choices, and any verified key. Explain what the learner must notice, what reasoning connects that evidence to the answer, and why the alternatives are plausible. Check extracted text and visual labels against the original page. Mark missing evidence and unsupported types explicitly. Keep source material out of public files.

Match the structure and reasoning while writing original content. Change the situation, evidence, wording and options. Reject close paraphrases and name or number swaps. Check the finished group against the reference pattern and check originality separately.

Plan both standalone Social Studies tasks and groups of two or three that use different aspects of a shared source. Keep the source visible across the group. Each question must stand on its own without revealing a sibling’s answer. Show other documented formats separately, including maps, charts and text paired with visuals. Follow the examples for source length and group size.

## Where to start

For version comparisons use the [quality framework](../improve/question-generation/README.md) and [V2 experiment](../improve/question-generation/v2/HYPOTHESES.md). The six-slot comparison and the targeted confirmation run answer different questions.

All 20 initial assignments are recorded in the [finished pilots log](finish/finish.md). The [cross-pilot audit](PILOT_AUDIT.md) found 18 first-pass editorial repairs across 116 slots. These runs remain isolated drafts. The separate unit-rate benchmark is still on hold.

For a new assignment, identify the authorized skill and stage in the [production guide](PRODUCTION.md). Use the subject prompt as a source of slot specifications. Keep the original pilot frozen. For a confirmation run, freeze only the selected tasks and new counts in a new brief. Never repeat all the pilots just because the folders still contain prompts.

The recommended next check covers scientific evidence SE4–SE6. If no new batch has been commissioned, use the audit and [review record](REVIEW.md) to plan the check and stop before generation or intake.

| Folder | Prompts | Subject in the bank |
| --- | ---: | --- |
| [`math/`](math/) | 7 | `math` |
| [`lan/`](lan/) | 5 | `languageArts` |
| [`sci/`](sci/) | 4 | `science` |
| [`social/`](social/) | 4 | `socialStudies` |

Math has eight skill families in the bank. Unit rates supplied the first pilot, so the Math folder covers the seven subsequent families. Its artifacts remain useful for calibrating reviewers. The other three folders each cover every skill currently listed for that subject. [Skill IDs](../questionbank/ged_original/skills.json) · [Math rollout and deferred unit-rate work](../questionbank/ged_original/MATH_ROLLOUT.md)

## The product idea

GED Prep needs a large in-house bank so learners can practice a skill several times and then attempt a fresh problem. A learner who misses a rate should see a worked explanation and a distinct practice scenario. Close variants share a family because changing a name or number can leave the reasoning and recognition cues intact. Shared passages stay together when a set calls for them. Practice, diagnostic, and reserve placements let the product protect future checks and timed tests from heavy practice exposure. [Product plan](../docs/product/GED_PREP_PRODUCT_PLAN.md)

The prototype and book references let us examine question structure, test the app, and identify coverage gaps. They also help us decide what a figure or answer choice needs to show. The public bank uses independently authored questions, passages, figures, options, and explanations. The item validator and independent review gate control what qualifies for public staging. [Original-bank authoring guide](../questionbank/ged_original/README.md)

## Files and folders

| Location | What it contains and why we use it |
| --- | --- |
| [`saved/`](../saved/) | Local GED subject PDFs, the pretest, and answer explanations. Use the PDF viewer pages to verify source passages, choices, visuals, and keys during private editorial research. Availability depends on the checkout. |
| [Curated reference library](../keep/library/README.md) | Use the subject pretest, full practice test, format guide and topic chapters for supervised tasks. Previous exports are alternate copies, never extra examples. |
| [`questionbank/Missing GED Visuals.md`](../questionbank/Missing%20GED%20Visuals.md) | The index of missing images, charts, equations, and visual answer choices. Each marker points to the relevant item and PDF viewer page. Use the source image or raster equation during review when the extracted text does not carry that information. |
| [`docs/product/GED_REFERENCE_EXTRACTION_PLAN.md`](../docs/product/GED_REFERENCE_EXTRACTION_PLAN.md) | The extraction scope and inventory. It records what the counts cover, what was checked, and what the supplied sources omit. |
| [`questionbank/ged_original/BLUEPRINT.md`](../questionbank/ged_original/BLUEPRINT.md) and [`skills.json`](../questionbank/ged_original/skills.json) | The reasoning families and their machine-readable IDs. The blueprint explains the tasks the questions should measure. The IDs let the app and validator count consistent coverage. |
| [`item_template.json`](../questionbank/ged_original/item_template.json) and [the authoring guide](../questionbank/ged_original/README.md) | The JSON shape and submission rules. Use these to represent the item, stimulus, response format, grading data, worked explanation, and review record. |
| [`questionbank/ged_original/pilots/`](../questionbank/ged_original/pilots/) | Isolated draft runs. Each holds a frozen brief, original submission, figures, blind solves, first-pass judgments, any repairs, and verification. Use it to compare changes and retain mistakes that explain a later brief revision. |
| [`questionbank/ged_original/batches/`](../questionbank/ged_original/batches/) | The main original bank. Intake occurs after authorization and independent review. Pilot drafts stay in their isolated runs. |
| [`GENERATION_PILOT.md`](../questionbank/ged_original/GENERATION_PILOT.md) and [`REFERENCE_BENCHMARK.md`](../questionbank/ged_original/REFERENCE_BENCHMARK.md) | The small-batch workflow and the optional formal source-quality comparison. Keeping the checks separate lets a reviewed practice pilot move forward while a source benchmark still has coverage gaps. |
| [`MATH_ROLLOUT.md`](../questionbank/ged_original/MATH_ROLLOUT.md) | The percent-change slot plan, the unit-rate hold, and the seven exact reference gaps to revisit. |
| [`scripts/ged_bank.py`](../scripts/ged_bank.py) | Validates the bank schema and reports coverage by skill, placement, and distinct scenario. Its public staging mode requires approved practice and scored diagnostic items across the four subjects. |
| [`FORM_PLANNING.md`](../questionbank/ged_original/FORM_PLANNING.md) and [`scripts/ged_forms.py`](../scripts/ged_forms.py) | Plan full-length forms as explicit slot lists. The checker uses approved reserve items and checks timing budgets, duplicate families, and shared passages. A short practice pilot supplies no full-form validation. |
| [`docs/product/GED_PREP_PRODUCT_VALIDATION.md`](../docs/product/GED_PREP_PRODUCT_VALIDATION.md) | Learner pilot plan. Use real responses to check difficulty, pacing, feedback, and whether learners can transfer a skill to a fresh question. |

The private prototype media and catalog are under [`mobile/assets/ged/`](../mobile/assets/ged/). [`scripts/import_ged_preview.py`](../scripts/import_ged_preview.py) handles the preview import. The Flutter [catalog parser and grader](../mobile/lib/features/ged/catalog/ged_catalog.dart), [practice session](../mobile/lib/features/ged/practice/ged_practice_session.dart), and [figure control](../mobile/lib/features/ged/presentation/ged_figure.dart) define how submitted items behave for learners. The [GED admin workspace](../web/app/admin/workspace.tsx) and its [Supabase migration](../supabase/migrations/0020_ged_admin_items.sql) support editorial tracking and specification records. Prompts in this folder produce file-based pilot artifacts for review.

The prototype lists incomplete questions with their source page and missing component. This gives the team a visible repair list while playable items drive scoring and practice counts. For the private extracts, [the Math extractor](../scripts/extract_ged_math_reference.py) reconciles Math practice and answer sections. [The visual index script](../scripts/index_ged_reference_visuals.py) verifies page ranges and rebuilds the shared visual checklist from inline markers.

## What the main item fields do

| Field | Why it matters |
| --- | --- |
| `id`, `subject`, `skill` | A stable item ID preserves its history across edits. The subject and skill IDs drive coverage, progress, and set selection. |
| `variantGroup` | Identifies a family of closely related problems. A learner who saw one member of the family can be given a different scenario for fresh practice. |
| `passageGroup` | Identifies shared passage text or a figure. The bank checks that every item with the same group uses the same reference. |
| `difficulty`, `expectedSeconds` | Optional observation and required time estimate respectively. Calibrate with learner responses, timing and distractor selections. |
| `placement` | Assigns an item to `practice`, `diagnostic`, or `reserve`. Reserve inventory supports eventual fresh test forms. |
| `format`, `choices`, `solution` | Selects the interaction and defines how it is graded. Choice-based items use the exact keyed option. Short answers list accepted equivalents. RLA essays use a model response and rubric guidance. |
| `figure` | Points to an original PNG and its text equivalent. The text carries the information needed to answer, with the reasoning left to the learner. |
| `origin`, `author`, `reviewer`, `independentAnswer`, `status` | Establishes original authorship and separates drafting from approval. The reviewer solves the item before viewing the key. The validator checks these fields before allowing approved content into staging. |

## Decisions that came from the first pilot

- **Use small production checks.** The first experiment generated 48 drafts across three versions. v0.3 met the count threshold in both batches and repeated a table-rendering defect. The six-item v0.4 round tested the fixes directly. All six cleared independent editorial review and headless app verification after the graph description widget fix. Start new families with a targeted batch and report cost and review time per approved distinct scenario. [Three-version results](../questionbank/ged_original/pilots/math-unit-rates/RESULTS.md) · [v0.4 results](../questionbank/ged_original/pilots/math-unit-rates/runs/v0.4-targeted/RESULTS.md)
- **Test the reasoning rather than relying on the difficulty label.** For a conversion slot, the reviewer must perform a unit conversion. For a graph slot, the reviewer checks the easiest usable pair of points. For reading and evidence questions, the reviewer identifies the source detail that makes the answer defensible. Report structural fidelity separately from first-pass usability. Learner behavior supplies later calibration. [Generation and review plan](../questionbank/ged_original/GENERATION_PILOT.md)
- **Use the app’s real display and grading.** Practice passages display plain text, so compact, self-labeled rows work for simple data. Use reproducible original PNGs with units, readable labels, and text descriptions when spatial layout carries information. Review figure controls, short-answer equivalents, and scoring on the real practice path where available. A format or app defect goes to the responsible widget or brief. [Practice renderer](../mobile/lib/features/ged/practice/ged_practice_session.dart#L414) · [Graph source example](../questionbank/ged_original/pilots/math-unit-rates/runs/v0.4-targeted/figure-sources/parking_garage.py)
- **Treat reference matches as evidence with a scope.** The unit-rate comparison has five verified anchors and seven unmatched slots. The verdict stays pending and the 12-item unit-rate batch stays on hold. The archived drafts and findings can still inform other skills. For a formal comparison, use frozen anchors, matched reasoning and format, neutral labels, and independent solves. [Benchmark procedure](../questionbank/ged_original/REFERENCE_BENCHMARK.md) · [Deferred slots](../questionbank/ged_original/MATH_ROLLOUT.md#deferred-unit-rate-reference-work)

## Common workflow for every prompt

1. **Freeze the brief.** Record the slot list, skill, item type, format, stimulus, required inputs, tools, and model settings. A skill family can contain several question types. A question type describes the reasoning. A response format describes how the learner answers. Track variety by steps, combined inputs and passage or visual dependence.
2. **Write original drafts in an isolated run.** Use the run path in the prompt. Place submissions in its `bank/batches/` and newly authored media in its `bank/media/`. Each item gets a stable ID, an accurate `variantGroup`, and a `passageGroup` when it uses a passage or figure. Reuse a passage-group key only for identical shared material. Give unrelated scenarios different families.
3. **Validate and preserve the submission.** Run the command in the prompt. Save the original JSON and assets before repairs. The validator checks schema, identifiers, and media. The reviewer checks the reasoning, correctness, and quality.
4. **Review independently.** Send only the [learner packet](REVIEW.md) and allowed tools in a clean context. Keep this guide, the commissioning prompt and the full bank private until the solve is recorded. Record the answer, reasoning and necessary evidence before showing the key. Then check every applicable rubric rule. A choice question must have one defensible key and three distinct, plausible distractors. An extended response needs independent rubric and model-response review.
5. **Verify performance in the app where possible.** At phone width, check that the learner can read the passage, labels, or table and use the response control. For short answers, check the canonical response, valid equivalents where applicable, and a foreseeable wrong answer. Report an unavailable check as pending. Confirm a material repair with a fresh blind solve.
6. **Report and stop.** Record the original verdict for every slot, repairs, evidence, reviewer and author settings, time and cost where available, and a decision about the next batch. Retry affected slots. If the same cause survives two targeted retries, pause that type and identify whether the brief, grading rule, or app needs the fix. Submit the run for review before expanding or admitting items to the main bank.

**Scope of a pass.** A small pilot can show that the workflow produces reviewed practice candidates for a specific skill. A benchmark needs calibrated reviewers and matched references to support a source-quality claim. Learner response data supports claims about actual difficulty, pacing, and transfer. The authoring prompts leave those later decisions visible in the run report.
