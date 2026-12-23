# Language Arts passage architecture

[Architecture status, working files and readiness checklist](../../work/ged-gap-analysis/language-architecture/README.md)

**Ready for private draft generation.** Commission one complete set at a time. This standard governs new Language Arts production, including work using older per-skill prompts. Preserve frozen pilot protocols and existing records. Generation does not authorize intake or publication.

## Standards in priority order

1. Use the GED Testing Service [RLA Assessment Guide](https://www.ged.com/content/dam/websites/ged/resources/en/assessment-guide-for-educators-rla.pdf) for the general set model (p. 13), extended response traits (pp. 21–24) and passage ranges and mix (p. 25). The [subject overview](https://api.ged.com/about_test/test_subjects/) also lists select-an-area. These are design targets, not a guarantee about every live form.
2. Use the preparation book for authentic reading demand, evidence distance, distractors, organization and pacing. The [reference inventory](../../work/ged-gap-analysis/language-architecture/inventory.md) and its plan.csv describe one book test only. Never copy its prose, impose its exact counts or shorten a passage solely to match that sample.
3. Use [the machine-readable profile](language_arts_sets.json) for local commissioning choices and skill routing. Keep this metadata in the private brief, outside the admin payload.

## Choose the set before the items

| Set | Source words | Responses | Required design |
|---|---:|---:|---|
| Literary fiction | 400–900 | 6–8 | Track character, viewpoint and change across scenes |
| Informational | 400–900 | 6–8 | Relate central idea, local evidence and structure across sections |
| Argument | 400–900 | 6–8 | Distinguish claims, assumptions and strength of support |
| Text with graphic | 400–900 | 6–8 | Integrate prose and an essential chart or diagram |
| Paired viewpoints | 400–900 combined | 6–8 | Compare positions, common ground and competing evidence |
| Editing document | 350–450 | 4–8 | Edit a coherent document for grammar, clarity, cohesion and audience |
| Extended response | 550–650 combined | 1 essay | Evaluate competing positions using both sources in 45 minutes |

The guide gives 6–8 as its general set design. The editing count is a local range informed by the book. Counting multiple texts together is our implementation convention. Count visible source prose once, excluding directions, questions, options, labels and repeated copies. Vary length within ranges without padding. Across the reading pool aim for 75% informational and 25% literary stimuli. For planning, count each reading set once, track editing and essays separately and rotate science, social studies and workplace contexts. A single commission need not realize the pool ratio.

## Generation workflow

Choose a profile and reference locator. Map each slot to one operation from the profile, one existing skill and a task in [tasks.txt](../../agent_prompts/tasks.txt) where applicable. Preserve finer operations in the brief when a task is only an approximate match. Plan a mix of evidence locations and at least three different operations per non-essay set. Include a cross-section inference in reading sets. Record the easiest valid solution before designing plausible distractors. Keep each response independently answerable. Use the reference procedure in [AUTHOR.md](../../agent_prompts/AUTHOR.md).

The profile lists eligible formats, not quotas. Use choice for single best answers, dropdown for contextual edits, drag-drop for ordering and select-area for nonoverlapping regions on a supplied graphic. The current admin schema cannot represent free text highlighting or arbitrary sorting through those controls. Track unsupported actions separately. The learner menu appears below the prompt. Keep true inline placement pending. For essays include a model, evidence from each source, alternative defensible positions and separate 0–2 guidance for argument and evidence, organization and development, and command of written English.

## Planning contract

1. One owner plans the complete set. Record a stable set ID, revision, reference locator, genre, audience, source provenance, section, reading budget and response sequence. Plan distinct scenes, paragraphs, source voices or chart regions and the relationships between them before writing prose.
2. Map each slot to its own skill, operation, required evidence locations, plausible error, response action and answer time. Include local evidence and synthesis across separated details in each reading set. A paired set must require both sources for comparison. A chart set must include an operation that fails without the chart. Editing decisions should use document context where needed, with a stable unedited text for every slot.
3. Review the map as a whole. Reject repeated operations disguised by new wording, independent mini-passages joined by a heading, questions that supply sibling answers and sets solvable entirely from one paragraph. Keep plausible local-detail items. Use the evidence map to distinguish them from intended synthesis.
4. Freeze one canonical stimulus per revision. Blind-solve the set before revealing keys. Recheck with siblings hidden and remove cited evidence to test dependencies. Record per-item editorial scores separately from the set verdict. Changes to shared text invalidate affected evidence and require sibling rechecks.

## Storage and delivery contract

Use the existing passageGroup for the complete unit. Expand the canonical passage identically onto each item at export. Keep distinct item IDs and reserve variantGroup for close alternatives. Preserve intended order explicitly in the planning record. The online catalog currently orders IDs within a group, so verify the resulting order. Never publish individual siblings from an incomplete set. Allocate initial reading time once across the group because mobile sums item durations.

Before calling a set deliverable, test whole-group selection, adjacency, passage access while changing questions, preserved reading position, returning to an earlier answer, and scoring for each response action. A skill-filtered session currently excludes groups containing other skills. A session with insufficient slots or time skips the group. Offer whole sets through a compatible session and distinguish them from single-skill drills. Keep unavailable actions pending instead of silently converting them to ordinary choices.

## Existing inventory and checks

Retain the existing 24 approved non-essay groups and 36 draft singletons as short-practice inventory for assessment. Do not concatenate unrelated passages, retire records or bulk-assign new IDs. Evaluate reusable themes against the evidence map before selecting any for redevelopment. Audit the 12 essays separately. No item is reclassified by this plan.

Run `python3 work/ged-gap-analysis/language-architecture/check.py` to check the production profile and regenerate the separate historical comparison inventory. No prior set needs rewriting to start a new draft. Use [editorial scoring](../../agent_prompts/EDITORIAL_SCORES.md) and [acceptance rules](GENERATION_PILOT.md) before intake. Record any missing app or reviewer evidence as pending.

Use the [interaction architecture and private plan schema](INTERACTIONS.md) for unsupported actions.

## Check a production set

Copy the [evidence map header](../../work/ged-gap-analysis/language-architecture/evidence.csv) into the private run. Use one file per set revision. Run `python3 work/ged-gap-analysis/language-architecture/evidence.py path/to/map.csv` before commissioning and again with final word counts. Use the production profile names and operations. Record the same total source words on each row, with a unique slot, a credible rival reading or error and precise locations separated by pipes.

- Reading sets need local detail (`local`), a link across separated sections (`cross`) and a judgment about the complete text (`whole`). Name locations such as p2|p7. For paired comparisons use A:p2|B:p3. For text with a graphic include a cross task integrating both, such as text:p2|graphic:legend.
- Editing needs a `context` decision using more than one location. Verify that the change preserves audience, voice and purpose across the document. Local grammar remains useful.
- Extended response uses `whole` and both source prefixes. Identify an evidence-supported alternative thesis and check the model's treatment of each source.

The map records intent. After the blind solve, verify that the full text earns its length. In fiction trace the change in motive or perspective across scenes. In nonfiction trace the development of a claim across paragraphs. A reader who can settle every major inference from one paragraph has exposed a set-level defect. Keep the historical book inventory separate.

After reviewers lock the solve, record each removed location and observed consequence as a JSON object in the existing stimulus_dependency cell, keyed by the exact map locations. Include the surviving alternative reading or lost evidence in surviving_rival. Run the map command again with `--review path/to/review.csv`. Require matching slot and revision, essential evidence and complete removal results before set clearance. Verify the result against the actual passage. If evidence overlaps, test combinations and explain which locations are truly indispensable. Preserve failures and revise overstated maps.
