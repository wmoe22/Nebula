# Mathematical Reasoning production architecture

[Architecture status, working files and readiness checklist](../../work/ged-gap-analysis/math-architecture/README.md)

Ready for private planning and draft generation within existing commissioning decisions. Use one independent mathematical task as the production unit. Preserve the [unit-rate benchmark hold](MATH_ROLLOUT.md), existing records and frozen pilots. No automatic intake or publication.

## Standards and calibration

1. Follow the GED [Math educator overview](https://www.ged.com/content/dam/websites/ged/resources/2024/08/MASTERING-MATH-SKILLS-2.pdf#page=5) for the approximate 45% quantitative and 55% algebraic mix, a calculator-free first part followed by a calculator-permitted second part and 115-minute test. Use the [official Math page](https://www.ged.com/about-test/test-subjects/math.html) for formula sheet use and the [educator guide](https://www.ged.com/content/dam/websites/ged/resources/assessment-guide-for-educators-all-subjects.pdf) for skill depth. Treat instructional examples as benchmarks, never templates to copy.
2. Use the [preparation-book inventory](../../work/ged-gap-analysis/reference.csv) for the practical comparison. Inspect complete original pages, tools and graphics via the [author procedure](../../agent_prompts/AUTHOR.md). Compare the shortest valid solution and required learner action before comparing prose length. The one book test defines our local calibration exercise, not a universal GED form specification.
3. Use [math_tasks.json](math_tasks.json) and the [46-slot plan](../../work/ged-gap-analysis/math-architecture/slots.csv) for new production. Each row is an operation brief. Its row number maps to the book's response action only. Find a separate matched reference for skill and demand. Record missing anchors as pending. Do not apply whole-form quotas to small skill batches.

## Commissioning decisions

- Plan 21 quantitative and 25 algebraic tasks per comparison form. Keep all eight bank skills represented. Route by the operation required, not by the story. The 24 existing task codes are broad reference routes. Preserve a more precise operation label for systems, inequalities, quadratics, rational expressions and other extensions. Leave unmatched skill mappings pending review rather than mislabeling them.
- Aim for 46 independent situations. At least 42 of 46 items should have a unique situation. A common formula sheet or calculator is a tool. No item may require an earlier answer. Compare mathematical structure, numerical relationships and solution paths across the bank. Reused scenarios with different numbers, visual variants and equivalent prompts count as one family. Use one sibling per calibration form.
- Mix bare symbolic work, realistic applications, geometry, data and representation changes. Use roughly 10–35 words for symbolic prompts and 30–80 for applications when natural. Allow concise notation and longer evidence-rich tasks. Avoid repeated pricing narratives and unrelated facts added to inflate reading load.
- Keep direct computation alongside inverse reasoning, constraints, combined inputs and transfer between equations, tables and graphs. Identify the learner's decision before calculation. Require evidence from both representations for mixed tasks. Record estimated time separately from difficulty. Audit total pacing against 115 minutes including test overhead.
- Slots 1–5 are calculator-free. Verify hand-solvability. Permit a calculator for the remaining 41. Include formula lookup and selection, check that required formulas are supplied and avoid cueing the operation. Verify section transition and tool availability before delivery.

## Responses and displays

The practical benchmark contains 28 choices, 11 independently entered answers, four plots, two assemblies and one matching action. Preserve the action through review. A choice that identifies a graph does not demonstrate graph construction.

| Action | Evidence and delivery |
|---|---|
| Choice | Four distinct plausible options. Explain the error behind each distractor. Test back-substitution, length clues and operation giveaways. |
| Entry | Use short answer with checked accepted strings. Test fractions, decimals, unit conventions, signs, rounding, valid equivalents and near misses. Keep unrestricted algebra pending if the grader cannot evaluate equivalence. |
| Plot, assemble, match | Specify starting state, allowed moves, correct end states, tolerance and invalid cases. Keep these seven specifications pending interaction support. A rendered diagram alone cannot score construction. |
| Other practice actions | Use dropdown for menus, drag-drop for ordering and select-area for disjoint figure regions when appropriate. Track these separately from the book actions. |

Use [shared renderers](../../work/ged-visual-guides/renderers/README.md) first, then [deterministic Math renderers](../../work/ged-visual-guides/codex-verification-184/math-visuals/README.md). Flag unsupported graphics. Do not use AI images. Classify every display as essential, optional or feedback, or record none. Hide the figure and its equivalent together to test necessity. Distinguish information supplied by captions from reasoning about the display. Check actual phone rendering, labels, units, scale, endpoints, accessible equivalents and unintended hints. Move revealing diagrams to feedback. Never count optional aids toward essential visual reasoning.

## Review and checks

Use independent blind solving, [editorial scores](../../agent_prompts/EDITORIAL_SCORES.md) and [acceptance checks](GENERATION_PILOT.md). Verify keys, units, domain restrictions, calculator behavior, distractors and instructional reasoning. Recheck repaired versions independently. Review coverage separately from correctness. Report duplicates, repeated story frames, missing actions, shortest-solution shortcuts, essential display counts and stored and displayed key positions. For 28 four-choice slots, flag fewer than four or more than ten occurrences of a letter for inspection. This local warning does not establish bias. Verify actual runtime choice order and corresponding feedback. Never alter correct mathematics to balance letters.

Run `python3 work/ged-gap-analysis/math-architecture/check.py` at the repository root. Append a private draft manifest CSV path to audit a full calibration form. Start with the four columns in slots.csv and add the following fields in any order.

- id, family, situation (stable nonempty identifiers), calculator (off or allowed), formulaSheet (unused, available or required), visualRole (none, essential, optional or feedback)
- decision, unit (or unitless), reference, bypassCheck, visualCheck for displays, equivalenceCheck for entries
- adminFormat (choice, short or pending for the comparison form), key (A–D for choices)

Keep these fields in the private brief. Export only supported items through the existing admin schema. The checker measures declared coverage. It cannot certify originality, app behavior or learner performance. Report planned, drafted and playable counts separately.

Use the [interaction architecture and private plan schema](INTERACTIONS.md) for unsupported actions.

## Check transfer across the comparison form

The full-form validator requires an independently entered symbolic algebra answer and a contextual assembly slot. Preserve these alongside inverse reasoning. For inverse tasks, identify the unknown starting quantity and check the result in the forward direction. For modeling, identify which constraint determines the relationship and whether the prompt gives that relationship away. For symbolic manipulation, verify exclusions before and after simplification. Record the checks under reasoning_steps and evidence as applicable. Treat a diagram that completes the learner's intended modeling step as a practice aid. Keep construction slots pending until supported.
