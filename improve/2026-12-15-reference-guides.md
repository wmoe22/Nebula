# Reusable GED reference guides · 15 December 2026

Start at `work/ged-guides/README.md` on the private workstation. The [command guide](../agent_prompts/REFERENCE_GUIDES.md) shows how to select examples, inspect linked groups and log actual use. The [bank handoff](2026-12-15-bank-handoff.md) remains the intake plan. No new questions were generated, no historical reviews were changed and no records entered the bank.

## What authors get

Three GPT-6.2 Sol High assignments covered Math 01–24, Language Arts 25–38 and Science plus Social Studies 39–62. The private notes distinguish observed patterns from original design choices, flag likely shortcuts and classification mismatches, and cite the closest available evidence. Each compiled guide links to its complete candidate packet, scan pointers and supplementary guidance. Use the assigned guide and a manageable selection first. A supervisor can inspect the full collection independently after solving blind.

The discovery index contains 2,018 initial matches and 288 provisional reassessments. The reviewers processed all 1,377 Math, 514 Language Arts and 415 Science and Social Studies records programmatically. They inspected representative examples in depth and reported 40, 29 and 29 page checks respectively. Checks can overlap. These counts do not certify the extraction or skill fit. Only three questions in the separate range-and-hash catalog were verified at build time. Task 03, 18, 38 and 54 guides mark related evidence only. Tasks 06, 41 and 55 have fewer than three local matches. Never silently fill gaps with generated items.

## Reuse and verification

The [local selector](../scripts/authoring/ged_guides.py) indexes candidates in SQLite. It prioritizes least-selected IDs while balancing sources and avoiding repeated groups when possible. Selection is stable by task and batch. The optional extraction includes indexed siblings and displays shared text once. Printed page context must still be checked. The separate use log links a batch and draft ID to a verified catalog question, source hash and description of what informed the draft. Preserve the notes, database and catalog with the private data.

An in-memory rotation test covered every candidate, including 406 for task 08, before repeating IDs within each task. The first 20 selections for task 08 span 20 page pointers. All 142 repository tests passed. Tests cover replay, source diversity, empty pools, linked groups, stale evidence and usage conflicts. This checks retrieval, not a quality gain. Future batches should compare material revision rates, distinct scenarios, references used per accepted item and repeated use of the same groups. Keep these results separate from learner outcomes.
