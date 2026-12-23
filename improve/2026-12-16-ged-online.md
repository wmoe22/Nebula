# Online GED practice · 16 December 2026

Supabase initially received 273 private drafts under the existing administrator. The owner selected the 163 earlier candidates and the 110 candidates from [batch 04](2026-12-16-ged-editorial-04.md). All 99 holds remain outside Supabase. The earlier authoring files, private reviews and frozen evidence remain in place.

| Subject | Earlier | Batch 04 | Supabase drafts |
| --- | ---: | ---: | ---: |
| Math | 62 | 37 | 99 |
| Language Arts | 39 | 33 | 72 |
| Science | 34 | 18 | 52 |
| Social Studies | 28 | 22 | 50 |

The import used the web editor's draft parser and validation, cleared reviewer fields, retained author provenance in notes and used the designated administrator as draft owner. The database transaction applied the authenticated role and designated administrator identity, skipped existing IDs and compared all stored items with the expected drafts before commit. All 12 private PNG downloads matched their source bytes. Private working files are in `work/ged-online/`.

Only [0021](../supabase/migrations/0021_ged_online_practice.sql) was deployed. The remote migration history omits 0016 through 0019. Reconcile their actual schema changes before a future general database push. No other migration history was changed.

A live non-admin query returned zero visible drafts, figures and practice sets. Both anonymous practice calls returned HTTP 401. An isolated PostgreSQL run tested the approval transitions, excluded reserve and draft content, and produced a catalog from copies of the 273 questions. The Flutter parser accepted every ID and figure link. No live question was approved. A second administrator is needed for independent approval. Approval of an eligible practice or diagnostic question makes it available online.

The app and server changes are local. Release the updated proxy before distributing the online app. Android and iOS release jobs no longer copy question files into builds. The old JSON remains a test fixture. The Flutter asset bundle check found no GED catalog or question media. See [delivery instructions](../docs/development/DATA_PIPELINE.md#online-ged-practice).

## Owner-authorized publication · 16 December 2026

The owner explicitly authorized a one-time override for all 273 imported candidates. A single transaction locked the table, matched the original drafts and revisions, suspended the approval trigger for the update and restored it before commit. Each record identifies the override and carries the independent answer from the earlier editorial review. No second administrator signed off.

The live authenticated learner role returned 99 Math, 72 Language Arts, 52 Science and 50 Social Studies questions and could access 12 figures. Its catalog exactly matched the isolated test catalog. It could read zero admin rows. The workflow trigger was enabled after commit. Both hold queues remain excluded.
