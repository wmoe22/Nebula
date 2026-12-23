# V4 source links · December 13, 2026

[Previous evidence](V4_EVIDENCE.md) · [Local checks](../../scripts/ged_refinement/source_links.py) · [Plan](README.md)

## What can the full book settle?

The pinned original and chapter PDFs share the same rendering defects. The original also contains vector glyphs and a linked table of contents. The local checks use both to investigate ten partial digits, six page pointers and twelve disputed context links. These overlap across 25 of 57 held starts. No source edits, changes to prior decisions or approvals.

### Leading digits

The PDF places eight disputed leading digits under explicit clipping paths. Two other markers (Language 6540 and tests 3908) had been conservatively marked partial during contact-sheet inspection. Neither has a clipping path on its leading glyph. Preserve that distinction and the original pixel judgments.

For each saved marker region, locate one glyph by coordinates in the full book's Poppler SVG, before consulting the expected number. Hash the outline path and compare it with the visible 1 and 2 controls on Math PDF 273 (full PDF 709). All ten matched the expected leading digit, five of each. The check reads the underlying shape. It cannot make clipped pixels readable or serve as independent evidence of the entire number. Keep the original images, raw mismatches and separate control hashes. The two digits and the regions were selected on this development sample. Stop rerendering the same clipped pixels.

### Printed page references

The printed references have no direct page links in this ebook. Use the linked contents to locate the lesson or test, check native page text across both files, then inspect the cropped regions. These are five candidate spans for six starts. Exact print boundaries remain unverified. Preserve the formula sheet as an optional resource shared across test sections, with each section's own calculator instructions.

| Held start | Printed page | Chapter PDF | Full PDF | Evidence |
| --- | ---: | --- | --- | --- |
| Language 4058 | 140 | Language 169 | 303 | Transition chart |
| Science 2994 | 560 | Science 129–131 | 1214–1216 | Motion and forces lesson before Practice 5 |
| Social 1521 | 444 | Social 59–61 | 983–985 | World power lesson before Practice 4 |
| Social 3572 | 486 | Social 146–148 | 1070–1072 | Humans and environment lesson before Practice 5 |
| Tests 1393 and 2068 | 593 | tests 34–35 | 1264–1265 | Test introduction and formula sheet |

### Group scope

The nine inherited headings have matching printed and Markdown ranges that exclude the held number. Propose excluding just the inherited stimulus for Math 4939, 7017, 12004 and 12167, Science 877, Social 1521, pretest 557 and tests 3412 and 3793. Keep their original group IDs, inline visuals, directions, page pointers and other dependencies. A heading mismatch cannot establish that the task is self-contained.

For split review, connect Language 4775 and 4809 to the outline and reflection starts 4783 and 4823. All four participate in one writing task. Connect Language 6768 to 6761 and 6772 using the printed 7–9 heading. Protect all seven starts from held-out use. These are proposed links, without merging or assigning a final split.

## Verification

Run `python3 -m scripts.ged_refinement.source_links` locally with Poppler, Pillow, the pinned original book and previous editions. Both runs produced `work/ged-refinement/v4-links/2f06becc014ee323/`. The private links file retains reasons and coordinates. Candidate images are stored by SHA-256 under `v4-links/images/`. The script checks question pages before the answer section. No original book pages or keys were sent to the vision worker by this check.
