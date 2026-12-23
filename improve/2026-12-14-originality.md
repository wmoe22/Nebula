# Reference packets and originality checks

The owner wants the author to see every eligible example of the assigned type. Unverified generated questions remain separate. No new test or generation run was requested.

- [Author](../agent_prompts/AUTHOR.md) and [supervisor](../agent_prompts/SUPERVISOR.md) now work from the same source groups. All 20 subject briefs direct supervised authors to the curated library. The [task list](../agent_prompts/tasks.txt) includes the separate unit-rate family. Historical experiment controls remain specific to their original runs.
- [Example packets](../scripts/authoring/ged_examples.py) use reviewed task labels and checked line ranges. The private catalog is at `work/ged-examples/catalog.csv`. Starter packets 01 and 04 demonstrate one practice-test rate calculation and two percent-change questions from a pretest and a lesson. PDF viewer pages checked were GED tests 38–39, GED pretest 33 and GED Math 170–171. These are three examples for testing the workflow. No full audit or claim of library coverage.
- [Originality policy](../agent_prompts/ORIGINALITY.md) and [screen](../scripts/authoring/ged_originality.py) separate textual overlap from the supervisor’s assessment of scenarios, data and visual evidence. The screen correctly located all three known source excerpts against 37 subject files. No prior generated question set was assessed or used as a reference. The original bank has no JSON batches in this checkout.
- [Tests](../scripts/tests/test_ged_authoring.py) cover number substitutions, repeated choices, phrase clusters, shared passages, extra inventory, missing material, deduplicated source groups and changed source excerpts. Run `make check` from the repository root.

Keep private packet outputs and source pointers under ignored `work/`. Back up the catalog alongside the private library before local cleanup. The library and historical holds remain unchanged.
