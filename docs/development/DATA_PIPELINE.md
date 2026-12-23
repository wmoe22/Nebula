# GED reference and question workflow

## Find the evidence

The local collection follows the source through four stages.

| Path under `keep/` | Purpose |
| --- | --- |
| `Original/` | Full source books |
| `chunks of original in pdf/` | Page evidence for transcription and diagram checks |
| `chunks of pdf turn into md and clean/` | Extracted Markdown for comparison |
| `library/` | Curated chunks and supporting page images |

For a disputed fraction, choice label or visual, check the PDF page. Preserve the Markdown as a separate comparison. Flag unresolved discrepancies for review.

Older checks read PDFs via `saved/`. Inspect `ls -ld saved` before setup. If the alias is absent and the PDF chunks are present, run this from the root on Linux.

```bash
test -d 'keep/chunks of original in pdf' && test ! -e saved && test ! -L saved && ln -s 'keep/chunks of original in pdf' saved
```

Writes through this link affect the originals. Use `work/` for all new output.

## Trace a processing run

The Markdown cleaner reads `questionbank/MDs/`. The chapter builder uses pinned inputs from `work/ged-md-cleanup/cleaner/` and writes to `work/ged-chunks/`. Separate workflows use `work/ged-cleaner/` for repair decisions and `work/ged-pdf-40/` for PDF experiments. A completed run can still contain review flags. See [script commands](../../scripts/README.md).

## Author and evaluate

Use the [authoring instructions](../../agent_prompts/README.md) and [original question bank](../../questionbank/ged_original/README.md). Keep source transcripts separate from original practice items. Preserve frozen submissions and blind decisions. Record each version's hypothesis, first-pass usability, structural fidelity and revisions separately in [improve](../../improve/README.md). Track reasoning steps, inputs combined and reliance on passages or visuals. Difficulty observations are optional and never affect acceptance. Passing a validator alone does not approve publication.

## Online GED practice

Use the web administration workspace to import eligible original batches as drafts. The importer accepts up to 200 items per file. Attach figures in the private `ged-admin-figures` bucket. Preserve the private review ledger separately. A different administrator must review each submitted item and supply an independent answer before approval. Approval makes eligible content available to the next authenticated catalog request.

[Migration 0021](../../supabase/migrations/0021_ged_online_practice.sql) exposes approved practice and diagnostic questions. Drafts, items under review, retired items, incomplete questions and reserved forms stay out of the learner catalog. Test the migration in an isolated database with [the SQL checks](../../supabase/tests/ged_online_practice.sql).

Apply migrations through [0023](../../supabase/migrations/0023_ged_online_questions.sql) and deploy the FastAPI proxy with the new practice routes before distributing the updated app. Configure the publishable key and either the Supabase proxy URL or API base URL. Both mobile release jobs require these settings. After sign-in, the app requests selection metadata from `ged_practice_index`. It fetches question content from `ged_practice_questions` by ID when a learner starts or resumes a session, advances to another practice group or opens a review. Older builds can still use `ged_practice_sets`. Local progress and test fixtures do not provide an offline question bank.
