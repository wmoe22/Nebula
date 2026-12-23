# GED originality policy

Use the reference collection to learn which tasks belong in each subject and how they work. Keep private material in the local workspace.

**Reuse the pattern.** Skill, response format, approximate reading load, conventional terminology, standard mathematical relations, factual history, stimulus structure and common misconceptions may recur.

**Create the content.** Write the passage, scenario, question, options, rationale and visual independently. Use independent factual sources for historical or scientific claims. Identify instructional reconstructions honestly. Never turn an invented statement into a historical quotation.

**Return for revision** when a new item copies distinctive language, closely paraphrases the same story, substitutes names or numbers in the same setup, traces a visual, recycles a distinctive dataset, or reproduces the same sequence of clues and distractors. Translation, reordering options and changing units alone do not establish originality. Compare entire stimulus groups as well as individual questions. For existing in-house variants, record the common family and exclude them from counts of fresh scenarios.

## Supervisor check

After the blind solve, from the repository root run the following on the new submission. Keep the output local. Replace the example path with the actual run folder.

```sh
python3 scripts/authoring/ged_originality.py work/NEW-RUN
```

An editorial directory scans the four subject Markdown files and companion `.keys.md` files where present. A single Markdown file scans just that file. A bank root with `batches/` or a JSON batch scans prompts, passages, options, figure descriptions and explanations. The comparison sources are all local subject Markdown references, approved items in the original bank batches and other blocks in the submission. Use repeatable `--inventory PATH` for additional verified inventories. Unverified private runs have no default role as examples or comparison inventories. A comparison inventory is never an author packet.

The report lists source locations and overlap leads. Markdown lines count from 1. For bank JSON use the item ID and field, with the prompt and options treated as successive lines. The defaults flag runs of eight matching tokens, five for complete lines, with at least four distinct terms. A second pass masks numbers. Clusters of shared three-word sequences can flag light edits. These are screening heuristics. Inspect short answers, equations, images, renamed stories and paraphrases manually. A mechanical match can be a routine editing instruction. No matches cannot establish independence.

For each group identify the closest source even when the tool is silent. Compare the situation, data, evidence order, question structure and option logic. Log the IDs, source location, shared feature and decision in the private supervisor notes. Clear generic similarities with a reason. Ask for a genuinely independent reconstruction when the source remains recognizable. Hold uncertain cases. Rerun the screen after revision. Supervisor clearance permits owner review only.
