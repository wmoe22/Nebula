# GED question generation blueprint

Version 0.1 covers all four subjects and defines the first pilot for Math unit rates. The [reference inventory](../../docs/product/GED_REFERENCE_EXTRACTION_PLAN.md) contains 2,373 practice items and 161 pretest items. Use it to identify tested skills, prompt structures, response formats, and stimulus types. Use only abstract specifications from that analysis during authoring. Write original scenarios, passages, data, figures, choices, and explanations for the public bank.

## Commissioning a batch

For each item slot, specify the fields below and use the [authoring guide](README.md) and [item template](item_template.json) for the submitted JSON.

| Field | What the brief specifies |
| --- | --- |
| Subject and skill | One primary skill from [the current skill map](skills.json) and the exact evidence the learner must provide |
| Item type | The reasoning task, such as inferring a claim from two details, distinct from the response format |
| Format and stimulus | How the learner responds, what they must read or inspect, and any tools they can use |
| Reasoning and pacing | The reasoning steps, representations or constraints that create the challenge, and an estimated response time |
| Correct response | The result, the evidence or computation that makes it correct, and equivalent responses the app should accept |
| Distractors | For selected response, the distinct mistake each wrong choice diagnoses |
| Reference and placement | Any shared passage or figure, the variant family, and whether the item belongs in practice, diagnostic, or reserve |

Start an analysis pass by recording the subject, skill, item type, format, and stimulus for the existing references. Count shared-stimulus groups and near-duplicate scenarios alongside individual items. Mark references that are insufficient to infer a type, such as a figure without its axes or a dropdown whose options are hidden. Use the counts to see which patterns have enough examples to specify and which need further sources. The number of examples in a textbook reflects its teaching sequence. Set exam-form coverage from verified GED specifications and editorial decisions.

## Shared authoring and review rules

- Define the intended solution first. In a choice item, use one defensible key and three plausible distractors unless the brief calls for a different supported interaction. Use comparable wording, units, precision, and level of detail across choices. Check for equivalent options and accidental correct answers. Rotate the location of the key across the batch.
- Make each distractor traceable to a mistake in interpreting a prompt, a source, or a calculation. An explanation should show the reasoning that makes the key correct. Where useful, it should address the most likely wrong interpretation.
- Give every item the information needed to solve it. If several items share a reference, make each independently answerable from that reference. A wrong answer to one item should have no effect on the next.
- Use a supported format that preserves the intended task. The bank supports `choice`, `short`, `dropdown`, `drag-drop` ordering, `select-area`, and the RLA `essay`. When a source format requires an interaction the app lacks, keep it in the coverage map and commission an equivalent supported format only if it measures the same skill.
- Review clear tables and figures at phone width. Describe labels, units, and relevant features in the text alternative while leaving the inference for the learner. Record provenance for any factual passage, data, or media. Use independently authored material and verified factual sources.
- Progress from direct application to interpretation across representations and then to selecting a method, evaluating evidence, or handling a relevant constraint. Difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress. A trick, cumbersome wording, or tedious arithmetic adds friction without improving the measurement.
- Have a reviewer solve the item blind and record their answer before comparing it to the key. Review ambiguity, distractors, explanation, clarity, accessibility, originality, and fit with the app. Return disagreements to the author and retain approved items through the existing bank workflow.

## Math

Use the [Math task architecture](MATH_TASKS.md) for new Math production. Preserve the separate unit-rate benchmark hold.

| Skill | Reasoning patterns to commission | Stimuli and answer design |
| --- | --- | --- |
| `number-operations` | Compare, estimate, and operate on signed numbers, fractions, and decimals | Numeric expressions, number lines, or short situations. Distractors may reverse order, mishandle a sign, or ignore place value. |
| `unit-rates` | Compute, interpret, and compare rates per unit | Tables, prices, simple graphs, or short situations. Make the requested unit order explicit. |
| `percent-change` | Calculate a change, find the base, or distinguish relative change from absolute change | Original prices, measurements, or data tables. Distinguish percentage points and percent change where relevant. |
| `algebraic-expressions` | Translate, evaluate, or simplify an expression | Equations rendered clearly and short scenarios. Base distractors on distribution, exponent, or order-of-operations errors. |
| `linear-equations` | Write or solve an equation, inequality, or system and interpret its result | Situations, equations, or coordinate grids. Ensure options reflect the solution set and any domain restrictions. |
| `graphs-and-functions` | Connect tables, equations, graphs, and verbal rules | Original graphs with visible scale and units. Target slope, intercept, rate, and function interpretation separately. |
| `geometry-measurement` | Find or compare measures and choose a relevant formula | Dimensions, original diagrams, and specified formula access. Check scale, rounding, and units. |
| `data-and-probability` | Interpret statistics or compute a probability from given data | Small tables, charts, or sample spaces. Distinguish count, proportion, mean, and median where applicable. |

Keep calculator and formula-sheet access explicit in the brief. Distinguish equation or notation rendering from a figure learners need to interpret. Keep quadratic reasoning visible as a taxonomy gap when mapping the source. The current skill map has no dedicated quadratic-equations ID.

## Reasoning Through Language Arts

For new Language Arts drafts, commission complete sets under the [Language Arts architecture](LANGUAGE_ARTS_SETS.md). Its passage ranges and set sizes supersede individual pilot slots for production.

| Skill | Reasoning patterns to commission | Stimuli and answer design |
| --- | --- | --- |
| `reading-evidence` | Identify central ideas, infer meaning, or select supporting evidence | Original informational and literary text. Wrong options may be true details that fail to support the asked conclusion. |
| `compare-arguments` | Compare claims, evidence, assumptions, and reasoning | Paired arguments with substantive positions. Key the answer to a specific difference, support, or weakness. |
| `grammar-and-usage` | Apply grammar, punctuation, agreement, or usage in context | Original workplace, community, or informational writing. Give enough surrounding text to make the answer unique. |
| `editing-and-revision` | Improve clarity, cohesion, organization, or fit to a stated purpose | Paragraphs or short drafts. Preserve intended meaning when testing a revision choice. |
| `extended-response` | Build a source-supported argument that evaluates competing evidence | Paired texts, one writing task, a model response and scoring guidance. Allow different defensible positions supported by the texts. |

Design passage groups around varied skills and avoid a keyed option quoting the same clue another question gives away. Give the reviewer a passage location for each reading key. Evaluate extended responses against argument, evidence, organization, and language rather than against a single model essay.

## Science

Use the [Science architecture](SCIENCE_TASKS.md) for new Science production. Plan the content topic, scientific practice and depth together.

| Skill | Reasoning patterns to commission | Stimuli and answer design |
| --- | --- | --- |
| `experimental-design` | Identify variables or controls, assess a method, or choose a better test | Original investigation descriptions and diagrams. Distractors may change more than one variable or confuse measurement with manipulation. |
| `interpret-data` | Read and compare results, describe a trend, or draw a supported inference | Tables, graphs, or measurement summaries. Key distinctions may involve scale, units, or the limits of the data. |
| `scientific-evidence` | Evaluate a claim, prediction, conclusion, or limitation | Short scientific passages or models. Supply the scientific context needed to reason from the evidence. |
| `quantitative-reasoning` | Use given measurements, calculate a rate or proportion, or interpret a quantitative relationship | Original data and any needed formula. State units, rounding, and valid equivalents. |

Track life, physical, and Earth and space science contexts separately from the skill. Make causal claims consistent with the study design. Distinguish real observations from invented instructional data.

## Social Studies

Use the [Social Studies architecture](SOCIAL_STUDIES_TASKS.md) for new production. Verify provenance and source-dependent reasoning.

| Skill | Reasoning patterns to commission | Stimuli and answer design |
| --- | --- | --- |
| `source-analysis` | Identify point of view, purpose, context, or a supported inference | Verified sources or clearly identified original instructional texts. Provide enough date, attribution, and setting to interpret them. |
| `historical-arguments` | Compare accounts, assess evidence, or reason about historical relationships | Timelines, excerpts, and paired sources. Avoid a recall requirement when the intended skill is interpretation. |
| `civic-evidence` | Apply civic concepts and interpret institutions, policies, or arguments | Accurate scenarios, public documents with verified provenance, or original explanatory text. |
| `interpret-data` | Compare groups or trends, interpret maps or charts, and distinguish claims from data | Label units, dates, geography, baselines, and populations. Separate absolute figures from rates. |

Track civics and government, U.S. history, economics, and geography as context tags in the coverage analysis. A correct inference should follow from the supplied stimulus or from a civic principle explicitly targeted in the brief. Do not present fictional quotations as authentic historical records.

## First pilot · Math unit rates

**Evidence of mastery.** The learner computes or compares a quantity per one unit of another quantity and interprets what the resulting units mean.

The source distinguishes direct computation from interpreting a plotted rate. It also illustrates how a fixed initial amount can affect a calculation when the learner divides a single pair of coordinates instead of finding a rate of change. The compare-two-rates family below is a proposed coverage choice. [Decimal Operations, Practice 2.2](../Math%20Questions/02%20Decimals%20and%20Fractions.md) · [Slope and Equations, Practice 9.2](../Math%20Questions/06%20Equations%2C%20Inequalities%2C%20and%20Functions.md)

| Item type | Choice | Short |
| --- | ---: | ---: |
| Compute a rate in the requested unit order | 2 | 2 |
| Compare two rates for a decision | 3 | 1 |
| Interpret a rate across representations | 3 | 1 |

These are editorial pilot targets. Include both direct division and a task that requires selecting the relevant quantities. Start comparisons with parallel units, then introduce one necessary conversion. Use an original table and an original graph in the interpretation family. For one graph item, distinguish slope from a fixed initial amount. Use a 60–120 second estimate per item and revise it after timed solves. Commission the two independent transfer scenarios from the authoring brief using new scenario families. Reserve-form slots follow a separate brief when the subject form mix is ready.

For choices, tie distractors to errors such as taking the reciprocal, comparing totals without normalizing, skipping a required conversion, or multiplying instead of dividing. Select only errors that plausibly apply to that item and yield distinct results. In short answers, state the expected units and precision and configure accepted numeric equivalents within the app’s grading support. Include the unit cancellation or an equivalent explanation of why the units have the requested order.

### Validate a question type

Use the [generation plan](GENERATION_PILOT.md) to check a type with a small batch, then commission reviewed practice items. Use the full slot matrix above for a 12-item unit-rates batch. Use the [reference benchmark](REFERENCE_BENCHMARK.md) when claiming comparable quality to reviewed source items or when a controlled comparison will inform a model or blueprint decision.

## From a practice bank to fresh sets and full forms

Keep `practice`, `diagnostic`, and `reserve` placements in the existing bank. For a set labeled fresh, choose from item, variant, and passage groups the learner has yet to see, then balance skills, reasoning steps, combined inputs and stimulus dependence. Keep linked items together when the set requires a shared stimulus. If the eligible pool cannot meet the slot mix, report the inventory gap. Track distinct families and complete passage groups so the coverage report reflects how many fresh sets can actually be assembled.

Before commissioning full forms, validate the subject framework, item types and mix, allowed tools, timing, and reference sheets against authoritative materials. Record which statements are published requirements and which are editorial choices. Handle formula sheets and calculator instructions as reference assets with a documented source or in-house authorship. Use the existing [form planning workflow](FORM_PLANNING.md) to allocate and validate the approved reserve pool.
