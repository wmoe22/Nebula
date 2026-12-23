# GED book export cleanup

The six new files in `questionbank/MDs/` are full-book exports. They are separate from the earlier 38-file reference collection. The [source manifest](../scripts/ged_md_cleanup/sources.json) pins their original bytes. The PDF has an OCR text layer. Poppler extracts it one page at a time so that repeated numbering across pages cannot cause accidental joins.

The [Modal runner](../scripts/ged_md_cleanup/run.py) sends numbered text segments to [Qwen](../scripts/ged_md_cleanup/remote.py) on a single A100. It sends neither an editable directory nor a Git credential. Each local launch consumes one of two reservations. Each invocation has a 30-minute timeout. The second reservation is for manual recovery. No service stays deployed.

Qwen identifies line numbers for paragraph joins, fused options and possible OCR damage. The [builder](../scripts/ged_md_cleanup/build.py) uses source characters only for the educational text. It limits joins to plausible prose continuations and splits only consecutive choice labels. Complete literal A–D runs can be split without a model suggestion. Tables stay together, mathematical superscripts and underlines survive, and picture text is enclosed in labeled blocks. PDF pages link to local JPEGs. Reflowed text remains a transcription that requires comparison with the originals before use as reference material. Intentional language errors, missing choices and ambiguous mathematical expressions must not be silently corrected.

## Local output

- `work/ged-md-cleanup/clean/` contains five cleaned Markdown books and `GED tests.md` plus its page previews.
- `work/ged-md-cleanup/REVIEW.md` contains the owner checklist. Source line numbers refer to the original Markdown or to the individual page returned by `pdftotext -layout`.
- `work/ged-md-cleanup/audit.json` records line joins, splits and flags. The adjacent `summary.json` records hashes and totals.

From the repository root, the following commands resume missing packets and assemble the private edition. Only the first can request a GPU. It exits immediately if all checkpoints exist. Use the existing frozen inputs and scanner version with this checkpoint directory.

```sh
uv run --no-project --python /usr/bin/python3 --with modal==1.7.0 python -m scripts.ged_md_cleanup.run
python3 -m scripts.ged_md_cleanup.build
```

The builder compares non-whitespace content after accounting for known option markers and picture block syntax. This detects accidental text changes. It cannot establish OCR correctness, column order, missing images or whether two lines belong together. The checklist is preserved on rebuild, and edits to existing output Markdown stop replacement.

## December 13 run

The [Modal job](https://modal.com/apps/wmoe22/main/ap-rILn9hd2V7PQPLiOCH41Ij) completed 276 segments in one invocation. The last checkpoint recorded 535.1 worker seconds. No malformed packets or out-of-range IDs were observed. Across the six outputs, 862 joins and 278 line splits were applied, 5,056 option rows were formatted and 492 picture blocks were labeled. The checklist has 1,284 flagged lines including 826 in Math. It puts 100 empty labels or isolated numbers first. Flags indicate uncertainty and can include false positives.

All six input hashes remained unchanged. A local rebuild reproduced the output hashes. The review links, all 106 page previews and the private 112-entry archive at `work/ged-md-cleanup/GED-clean.zip` were checked. The archive contains the six cleaned books and their page images. The review checklist remains in the workspace with links to the sources.

## Explicit choice letters

The reported repeated lowercase labels did not reproduce in the six stored Markdown files. To avoid automatic alphabetic list interpretation, the builder now emits literal bold letters inside bullet items, for example `- **B.** text`. Four consecutive identical choice bullets block the export. No answers were reordered or relabeled. Across all six outputs, MarkdownIt rendered all 5,209 lettered bullets in their original order. This includes existing bullets as well as the 5,056 rows grouped by the cleaner. Reversing the bold markup restored the previous Markdown bytes. The earlier edition remains in the private `before-literal-labels` folder.
