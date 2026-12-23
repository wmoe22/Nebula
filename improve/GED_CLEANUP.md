# GED workspace cleanup · December 13

The current reference library is in [keep/library](../keep/library/README.md). The private files are local. Use this path instead of the earlier generated library and ZIP paths.

## Completed with approval

The following untracked copies were compared by relative name and file bytes before deletion. ZIPs were checked entry by entry. Their combined disk usage was about 67 MiB.

| Removed | Remaining copy |
| --- | --- |
| `work/ged-md-cleanup/clean/GED-clean-literal-labels/` | Cleaned Markdown in `keep/` and images in `keep/library/pages/` |
| `work/ged-md-cleanup/GED-clean-literal-labels.zip` | Byte-identical `work/ged-md-cleanup/GED-clean.zip` |
| `work/ged-chunks/preview/` | Same two chapters in `keep/library/` |
| `work/ged-chunks/GED-chapters.zip` | All 147 entries in `keep/library/` |
| `questionbank/Math Questions Copy/` | Nine identical files in `questionbank/Math Questions/` |
| `questionbank/Science Questions Copy/` | Five identical files in `questionbank/Science Questions/` |

All 164 kept files passed the post-deletion checksum comparison. The separate approved link repair changed only 106 relative paths in `keep/chunks of pdf turn into md and clean/GED tests.md`. The original exported link paths remain in the retained ZIP. The library verifier passed and the Markdown link scan found no missing local files in `keep/`.

## Preserve for now

- `work/ged-md-cleanup/cleaner/` contains the six exact inputs pinned by the library index and its required source ZIP. The cleaned Markdown in `keep/` is a different edition.
- `questionbank/MDs/` contains distinct raw Markdown and the OCR version of the tests PDF. Both tests PDFs have 106 pages but different text layers.
- `questionbank/Language Questions Copy/` has seven changed files and two extra practices. `questionbank/Social Studies Questions Copy/U.S. History.md` also differs.
- The older subject banks, backups, experiment records, model checkpoints and GPU reservation files remain. Review dependencies before any further cleanup. Some older scripts still expect the former `saved/` PDF paths.
- The private `keep/` folder is untracked and was not ignored at audit time. Avoid blanket staging of private source material.
