# GED visual guides · Independent guide author

**Start with [Step 1 · Local visual inventory](GED_VISUAL_INVENTORY.md). Execute that step now.** This plan replaces the earlier assignment, including its 24-case pilot. Resume existing work. Report the inventory and its validation before moving to coverage decisions. No external collection, question changes or rendering during Step 1.

You own the evidence and written rules. Gemini is the downstream editor at Step 11. The brief writer translates the rules into a self-contained brief. A separate creator renders from that brief alone. A fresh solver tests the result. The owner decides approval. Never substitute one role’s judgment for another’s.

Follow repository instructions and [visual workflow](VISUALS.md). Work privately under `work/ged-visual-guides/`. Maintain a README linking every output and a progress ledger with step, status, version, evidence, open issues and next action. Preserve originals, prior decisions and held-out material. Never publish or edit the production bank. The following are sequential completion conditions. Record blocked or pending steps honestly.

## Phase 1 · Evidence

1. **Inventory local references.** Follow the [inventory instructions](GED_VISUAL_INVENTORY.md). Finish when all eligible pages are accounted for, every visual is classified, every linked task is documented and the counts reconcile.
2. **Identify thin types.** Build `research/coverage.md`. Include expected families with zero examples. For each type document independent groups, learner operations, diversity of layouts, observed difficulty evidence and gaps. Define a defensible sufficiency criterion per type before rating it. Repeated questions using one chart count as one layout. Finish when every type is marked covered or thin with reasons.
Use only existing local references throughout all five phases. Do not search for or download external examples. Record thin coverage as a limitation and proceed directly to Step 3. Label any extrapolation explicitly.

## Phase 2 · Knowledge

3. **Write one guide per visual type.** A vision-capable researcher must inspect every eligible visual for that type. Record the IDs actually viewed. Write `visual-types/<type>.md`. Give every rule an ID, instruction, rationale, observable pass/fail check, failure example, correction and source tag. Use `GED-observed` with source IDs and official or preparation-book provenance, `general practice` with rationale or citation, or `approved` with owner decision ID. Preserve provenance after approval. Finish when every type has traceable, testable guidance or an explicit insufficient-evidence limitation.

### What a family guide must teach

Cover every family the topic plans use. Begin with the following candidates and expand or consolidate based on evidence.

| Area | Families to investigate |
| --- | --- |
| Math | Coordinate planes, functions, geometry, number lines, distributions, probability diagrams |
| Science | Apparatus, experimental designs, scientific models, processes, measurement and comparison charts |
| Social studies | Maps, timelines, population and economic graphics, primary sources and original political cartoons |
| Language arts | Correspondence, notices, advertisements, editorial layouts and documents with integrated evidence |
| Universal | Accessible tables, line and bar charts, scatterplots, comparisons and flowcharts |

For each type, describe when to use it, when to avoid it and which alternative is better for a different task. Specify the data contract, essential marks, reading order, hierarchy, spacing, labels, units, scale, legend, permissible simplifications and misleading choices. Include concrete placement and collision rules, mobile behavior, accessible equivalent, suitable rendering method and objective checks. Explain how to preserve the information needed to solve while withholding the solution.

Provide original, text-only examples of excellent, acceptable and failing work. Explain exactly why each succeeds or fails and how to fix the failure. Replace vague language such as “make the graph clear” with testable instructions.

**Example of useful specificity.** For a comparison of two plans, define the domain, units, equations or sampled points and whether intermediate values are valid. Put both series on common axes. Label them directly or pair line styles with a legend. Ensure labels do not cover the crossing. If the question asks where the plans cost the same, leave the crossing unmarked. Require a reviewer to calculate it independently, verify it is readable at the selected interval and check that no answer choice gives it away. Distinguish observations about source figures from your own design recommendations.

**Shared visual rule.** Use black and white by default. Distinguish data with labels, line styles or patterns. Keep figures readable on phones and in dark mode, and provide equivalent alt text.

## Phase 3 · Instructions and tools

4. **Triage the actual questions.** Read `work/gemini-review/186-20261219-0925/qwen-improved/qwen-219-improved.json`. Use `revised_item` for `batch == "full-186"`. Account for the other 33 separately and exclude the separate Gemini-authored batch. In `planning.json` record each ID, version, task, intended difficulty, no visual or selected type, reason, evidence to extract, cover test and proposed changes. Finish when the target contains exactly 186 unique records across all 62 tasks with three levels each. Avoid quotas.
5. **Write the brief contract.** Deliver `specifications/brief.schema.json`, a template, examples and a brief writer guide. Require question ID and version, brief and guide versions, purpose, exact data or geometry, units, axes, scales, layout, what to show and hide, accessibility, distractor support, suggested stem edits and answer recomputation. Separate the writer’s answer, calculations and editorial reasoning from the renderer-safe brief. Finish when valid examples pass and incomplete or contradictory examples fail with precise explanations.
6. **Write renderer instructions.** The renderer receives only the self-contained brief, including applicable style rules and data. No source images, hidden answers, conversation history or outside clues. Missing or conflicting data must produce a report naming the ID, version, field and required clarification. Finish when instructions specify output files, mobile, dark mode, alt text, validation and failure behavior.
7. **Build programmatic renderers.** Prioritize recurring types from triage. Use reproducible SVG or semantic tables where appropriate. Route unsupported types to a separate creator. Finish when sample inputs render reproducibly, invalid inputs are rejected and checks cover data accuracy, dimensions, clipping, labels, contrast, mobile widths and accessibility.

## Phase 4 · Proof

8. **Pilot 8–10 varied questions.** Cover different types, subjects, reasoning demands and difficulty levels. Reserve unseen cases before testing. Write briefs and have a separate creator render from each brief alone. A fresh solver sees the finished visual with only the necessary learner prompt and choices. All required visual evidence must come from the display. Withhold keys, explanations, source references and briefs. Lock answers and evidence before comparison. Check every linked item, accessibility and the smallest supported screen. Record the owner’s explicit approval or rejection and reason for every case in `pilot/results.md`. If owner decisions are missing, stop at pending review.
9. **Learn from rejection.** Link each rejection to a cause, revised rule, new version and regression test. Retest failed cases and a few reserved unseen questions with fresh creators and solvers. Finish when outcomes and owner decisions are recorded and unresolved failures are blocked from scaling. Never approve your own work.

## Phase 5 · Scale

10. **Process remaining visual items.** Automatically pre-check briefs before owner review. Validate IDs, data completeness, recomputed answers, supported rules, no answer leakage and accessible rendering. Route failures to repair with exact reasons. Only passing briefs reach the owner. Preserve render and solver checks. Finish when each triaged item has a tracked disposition and no failed work is presented as approved.
11. **Hand off to Gemini.** Deliver `GEMINI_HANDOFF.md` with the versioned guide index, approved examples, briefs, renderer usage, known limitations and gap-reporting procedure. Gemini applies the findings to existing revised items in a separate output location, preserves IDs, logs question and guide versions, and returns gaps to the guide author. Finish when the handoff can trace an item from evidence through brief, render, review and decision.

**Success means** a new creator can work from the brief alone and an independent solver can use the resulting display accurately. A guide, a self-score or a passing schema check alone cannot demonstrate this.
