# Social Studies production architecture

[Readiness and open work](../../work/ged-gap-analysis/social-architecture/README.md) · [Machine profile](social_studies_tasks.json) · [Comparison plan](../../work/ged-gap-analysis/social-architecture/slots.csv)

## Standards and planning unit

Use the [GED Social Studies educator guide, pages 3–10](https://www.ged.com/content/dam/websites/ged/resources/assessment-guide-for-educators-social-studies.pdf#page=5) for approximate weights, practices, Depth of Knowledge and scenario sizes. Use the [official subject overview](https://www.ged.com/about-test/test-subjects.html) for the 70-minute budget, calculator access and formats. The guide announces removal of extended response. Exclude legacy SSP.9 writing tasks. Use the private preparation book for practical comparisons of evidence, reasoning and learner actions.

| Domain | Approximate weight | Local 34-slot plan |
|---|---:|---:|
| Civics and government | 50% | 17 |
| U.S. history | 20% | 7 |
| Economics | 15% | 5 |
| Geography and the world | 15% | 5 |

Plan about half the items around sources shared by two or three tasks. The local comparison form mirrors the book with 16 singles, six pairs and two trios. Apply this mix across forms, never as quotas for individual pilot batches. The plan describes operations, not verified source anchors. Its row order does not imply one-to-one reference matches.

## Source-first commissioning

1. Choose a disciplinary topic, one practice indicator from the guide, a compatible depth from 1 to 3 and the closest [bank task](../../agent_prompts/tasks.txt) from 51–62. CSV practice codes omit SSP. Record the shortest solution and what changes if a key fact is removed. A date lookup and an argument about causation require different reasoning.
2. Build a private source record for each stimulus. Record creator or institution, original title, creation and event dates, audience, purpose, jurisdiction or region, archive URL and page or locator, usage permission, exact excerpt or adaptation history, limitations and factual verification. Link each claim to its supporting source. Distinguish law enactment, effective date and subsequent implementation. Verify historical claims against primary records and corroborate disputed interpretations independently. Keep missing or contested evidence pending.
3. Prioritize verified public documents, period testimony and contrasting accounts. Preserve necessary attribution, meaning and historical context. Label invented data and simulations. Never invent historical quotations or imply a simulation is a real record. Keep proprietary reference content private and write original tasks under the [originality rules](../../agent_prompts/ORIGINALITY.md).
4. Aim for 60–150 words per ordinary source and occasional 170–230-word arguments. Use brief introductions for maps and graphics. These are local ranges. Count shared evidence once. Distinguish silence from opposition, a stated purpose from consequences, chronology from causality, and publication date from events described. Compare speaker incentives against changes in conditions over time.
5. For shared evidence freeze one canonical stimulus and passageGroup with adjacent, independently solvable siblings. Use distinct operations. Include a pair where neither prose nor graphic alone resolves the synthesis task. A shared diagram need not be essential to every sibling. Record this separately per task. Verify mixed-skill delivery, source access and timing before intake.

## Disciplinary and visual checks

- Civics requires applying a source-specific rule or institutional relationship. Hide the charter, court route or exception to test whether common sense gives away the key.
- History requires plausible alternatives from the same period. Reject distractors that merely substitute an unrelated speaker, place or policy. Require direct support for any asserted cause.
- Economics requires correct units, denominators, time windows and assumptions. Keep the distinction between absolute and per-resident changes. For market reasoning, distinguish a curve shift from movement along a curve.
- Geography requires spatial reasoning. Verify projection, legend, class boundaries, direction, geography date and normalization. Avoid inferring totals from density or exact values from color bands. Explain distortion when comparing maps.
- For posters and cartoons, require interpretation of the intended message through specific visual evidence. Check the original caption, issuer and audience. Give a descriptive text equivalent that leaves the inference for the learner.

Use [existing renderers](../../work/ged-visual-guides/renderers/README.md) for supported displays. Flag unsupported maps or illustrations for separate creation and owner review. Check actual phone rendering. Record essential, optional, feedback or none for each item. Remove both image and alt text in the bypass test. A rasterized table does not establish map literacy.

## Delivery and acceptance

The local response comparison is 26 choices, two entries, two marks, one ordering and three category sorts. Test entries for units, equivalence and rounding. Marks require valid nonoverlapping regions. The admin drag-drop control grades a sequence. Keep category sorting pending genuine grouping and scoring support. A dropdown is available for suitable practice outside this calibration mix. Never count substitutions as the intended interaction.

Require an independent blind solve, fresh editorial assessment, [acceptance checks](GENERATION_PILOT.md) and [separate scores](../../agent_prompts/EDITORIAL_SCORES.md). Preserve evidence for factual accuracy, unique answer, relevant misconceptions, sources, original reasoning, visual dependence and reference demand. Record alternative interpretations and why each fails. Inspect stored and displayed answer positions. Recheck all affected siblings after edits. Keep planning metadata private and only send supported fields through the validated admin workflow. No approval, import or publication follows from structural validation.

Use the [interaction architecture and private plan schema](INTERACTIONS.md) for unsupported actions.

## Check disciplinary sources

The comparison plan checks representation within each domain. Record a verifiable locator in source and the relevant date, issuer, audience and limitation in evidence for documentary tasks. For testimony, distinguish the date of recollection from the event. For geographic comparisons identify what the map cannot resolve. For the court sequence test the jurisdictional exception. For the market pair remove the shock description and graph in turn and identify the surviving rival in each case. A display label alone cannot verify authenticity or the need for both sources.
