# GED inventory and pilot preparation · December 13, 2026

[Plan](README.md) · [Audit code](../../scripts/ged_refinement/audit.py) · [Boundary preparation](../../scripts/ged_refinement/structure.py)

## What we have

The existing verifier checked the six pinned cleaner inputs against the local library, saved Qwen decisions, links and section offsets. The library contains 420 sections, 216 worked-example events, 349 proposed groups, 216 answer references and 2,166 provisional starts. The separate 298-page answer book is fingerprinted. No answer has been attached or validated in this run.

| Subject | Starts | A–D in order | Other label sequence | No line choices | No page lead |
| --- | ---: | ---: | ---: | ---: | ---: |
| Language | 487 | 355 | 23 | 109 | 9 |
| Math | 1,176 | 395 | 121 | 660 | 355 |
| Science | 232 | 177 | 18 | 37 | 0 |
| Social Studies | 271 | 218 | 17 | 36 | 0 |
| Total | 2,166 | 1,145 | 179 | 842 | 364 |

The label scan reads line starts outside fenced OCR and recognizes an inline A option. Labels can also mark directions or subparts. A numeric response may have no choices. A complete A–D sequence gives no assurance that its content or boundaries are correct.

## What to fix first

1. **Separate joined tasks before editing labels.** There are 44 spans with repeated labels, including 36 with multiple full A–D runs. In `language-row-3651`, a stray period before the next printed number hid the boundary. The broader V2 queue contains 138 leads including inline numbers that might be ordinary text. Check the PDF before moving a boundary.
2. **Recover omitted tasks.** The original 853 flagged locations include 213 outside proposed question spans. Seven active Language sections have zero starts. Check writing tasks and directions individually. There are also 196 flagged numbered lines, 131 forward jumps and one restart. These counts overlap and cannot establish the number missing.
3. **Review Math visually.** All 50 empty first lines and 355 of the 364 spans without page leads occur in Math. Search for equations and diagram-only stems. Across subjects, 707 spans have visual or table cues and 170 have math notation cues. These are heuristic lower-confidence leads.
4. **Protect shared context.** 1,156 starts carry a group ID. The 24 repeated-stem groups touch 59 starts. Recheck context before merging or splitting the dataset. Keep every occurrence.
5. **Check answer links after boundaries stabilize.** An answer pointer can apply to multiple questions. Match section, task and printed number before comparing with a blind response.

## Frozen development pilot

The deterministic sample includes 25 starts per subject, with at most one start per proposed group. It contains 52 visual cues, 77 shared groups, 16 unusual label sequences, 22 without line choices and eight multiple A–D runs. These categories overlap. The pilot cannot detect all omitted questions, so keep the separate outside-span and empty-section queues.

Local PDF search uses two or more distinct six-token sequences unique to a page within the book, plus indexed test page hints. For unresolved spans the pilot tries a narrow interval between nearby page leads. A single matching printed number occurred in the searched pages for 97 cases. Two had multiple markers and one lacked a bounded interval. All 100 remain unverified. The next step is to check the three ambiguous locations and use Qwen Vision to compare individual crops, adjacent boundaries and shared context. Keep keys separate. No Modal job ran during inventory.

## Reproduce

From the root, with Poppler, the private PDFs, the library, pinned cleaner inputs and saved chunk decisions available, run the following.

```bash
python3 -m scripts.ged_refinement.audit
python3 -m scripts.ged_refinement.structure
```

The selected private editions live under `work/ged-refinement/`.

- `v1-audit/8930ebfa891fb624/` holds counts, source hashes, section ranges, question leads, review flags and the pilot selection.
- `v2-structure/9244c9f1e7c0af00/` holds provisional source spans, candidate page numbers and separate review queues. It contains private text.

Each edition has a hash manifest. Repeated runs check saved content. The structure command pins the recorded audit and rejects changes. If extraction software or source inputs change, compare the new audit before deliberately updating the pin. No held-out set, cleaned canonical records or production data were created.
