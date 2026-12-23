# Authoring the original GED bank

Start with `python3 scripts/ged_bank.py` from the repository root. It lists reviewed items, distinct scenarios, reserved items and drafts for every skill in `skills.json`, including empty skills. Treat the skill list as the first commissioning map. A content lead can extend it before assigning a batch.

## Choose the next batch

Use the [GED question generation blueprint](BLUEPRINT.md) for the subject coverage map and unit-rates slots. Follow the [generation plan](GENERATION_PILOT.md) for small targeted batches, independent review, and stopping conditions. Use the [reference benchmark](REFERENCE_BENCHMARK.md) for source-quality claims and controlled comparisons.

The first pilot covered Math unit rates. Use the [Math rollout note](MATH_ROLLOUT.md) for the next percent-change batch and the deferred unit-rate reference work. Keep the unit-rate transfer scenarios and reserved form slots in separate briefs.

Use the [agent prompt handoff](../../agent_prompts/README.md) to choose a Math, Language Arts, Science, or Social Studies pilot. It explains the workspace, the review workflow, and where each run saves its evidence.

Give the author the skill, required reasoning, response format, expected time, placement and required reference. Supply only the skill brief. Write original prompts, scenarios, passages, numerical data, figures and explanations. The preview PDF, its import and worked keys are excluded from the authoring inputs.

Plan reserved sets using the [form planning guide](FORM_PLANNING.md).

## Submit a batch

1. Copy the object in `item_template.json` into a JSON array in `batches/<batch-name>.json`. Use `status: "draft"`. Supply a stable ID such as `ged.math.<unique-slug>`. IDs survive reordering and editing. Give a materially different replacement a new ID.
2. Use a key from `skills.json`. Optionally record `difficulty` as `easy`, `medium` or `hard`. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. Set `expectedSeconds` to the time needed for this item. Choose `practice`, `diagnostic` or `reserve` placement. Close variants share a `variantGroup`; linked items share a `passageGroup`. Keep each group in one placement. A group label must continue to identify the same scenario in later batches.
3. For `choice`, include choices and the exact correct choice text in `solution.answer`. For `short`, include a list in `solution.accepted` with the canonical answer and all accepted equivalents. For `essay`, use the RLA extended-response skill and provide a model answer and rubric guidance under `solution.explanation`. Every format requires a worked explanation. For a single dropdown use `dropdown` with the choice fields. For `select-area` include an original figure, choice labels and a `regions` array in choice order. Each rectangle is [left, top, width, height] as fractions of image dimensions. For `drag-drop` provide an `orderOptions` array in starting order and the expected option texts joined by “ → ” in the answer. The app also offers labeled buttons for area selection and reordering.
4. Place original PNG figures in `media/`. Set `figure` to an object with `file` and `description`, and supply a `passageGroup`. The description must convey all information needed to answer, including axis units, legend and relevant data, without giving away the solution. For a shared passage, supply its text and group on each linked item. The validator rejects inconsistent references across a group. Shared passages can contain several skills. Keep their prompts solvable from one shared reference and judge each question independently.
5. Have a different reviewer solve the item **before viewing the key**, then record their name and `independentAnswer`. For a choice use exact option text, for a short answer use an accepted equivalent, and for an essay record the independent model response. Check distractors and alternate answers, independently inspect provenance for all text and media, and read the item and its figure description at phone width. Return disagreements to the author. Mark `approved` only after the reviewer signs off.
6. Run `python3 scripts/ged_bank.py` again. Use `--stage-public /tmp/ged-public-preview` only to inspect the legacy export. For learner delivery follow the [online practice workflow](../../docs/development/DATA_PIPELINE.md#online-ged-practice).

Keep the book, original batches and test fixtures outside the Flutter asset bundle.

## Review teaching explanations

The private [teaching drafts](teaching-drafts.json) cover 232 multiple-choice questions from the December 16 online snapshot. The 696 reasons are author drafts. They have not been independently reviewed. Keep this file outside public assets.

In **Question bank**, choose **Load explanations** and select the file. Loading only holds suggestions in the browser. Open a matching editable draft and choose **Apply draft explanations**. An approved question must be reopened before editing, which temporarily removes it from practice. Work in small batches to preserve availability. Check the passage, figure, answer and each reason before submitting for independent review. The reviewer should solve the question before revealing the explanations.

The correct choice uses the worked explanation. For each incorrect choice, explain the specific conflict with the evidence, calculation or rule. Avoid assumptions about what the learner thought. Store these notes in `solution.wrongReasons` using exact choice text as keys. Keep all incorrect choices covered when supplying this field. Old items without notes remain readable.

Apply migration 0022 before expecting the online catalog to include approved reasons. Skill guidance is maintained separately in `mobile/lib/features/ged/catalog/ged_strategies.dart`.


## Production content checks

Run `python3 scripts/ged_bank.py --bank "$RUN/bank" --check-content` for new authoring batches. The [blind packet command](../../agent_prompts/REVIEW.md) repeats this check with `--production` before writing files. Existing schema-only commands remain available for historical data.

The screen checks four options for ordinary choice items, feedback coverage for choice-based formats, visible duplicate options, common unfinished text markers, explicit answer annotations, explanations repeating only the answer and repeated questions within the supplied bank. The duplicate comparison uses prompt, passage, format, sorted options, image bytes and regions. It preserves case and exponents. Review flagged cases in context. Independent review still checks semantic duplicates, arithmetic, answer uniqueness, evidence, visual quality and instructional value.

## Answer position audit

Use `python3 scripts/ged_bank.py --bank "$RUN/bank" --positions` for authoring banks or `python3 scripts/bank/ged_positions.py snapshot.json` for a private admin export with rows containing id and item. Only ordinary four-option choices count. Review stored counts by status, subject and placement. Inspect skew and predictable sequences in the actual form. Small samples can be uneven by chance.

Suggestions show draft key positions that would bring counts within one per letter. Treat these as planning aids. Preserve natural numeric and chronological order, references to option positions and logical groups. Substitute a different eligible item when needed. Never change answer content for balance. Keep exact answer text and feedback attached to each choice. Save any approved reorder as a new draft revision for fresh blind solving. Neither command writes questions.

For an observed app run, use the matching snapshot subset and append `--displayed observed.json` to the snapshot command. Supply an object keyed by item ID with `choices` in rendered order, `key` as the letter accepted by grading and, when present, `wrongReasons` keyed by displayed letter. Collect these from the app independently. The audit verifies choices, grading and feedback against stored text. A null displayed distribution means runtime evidence is pending. Never infer a runtime pass from stored counts.
