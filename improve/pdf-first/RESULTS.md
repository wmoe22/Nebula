# GED PDF-first pilot

## Experiment

Can Qwen recover usable reference material from pages where Markdown extraction lost layout or content? The [sample](../../scripts/ged_pdf_trial/sample.py) uses PDF viewer numbers, clustered around visual markers and some adjacent pages. It includes 15 Math, 10 Science, 10 Social Studies and five Language Arts pages. This deliberately difficult sample cannot estimate book-wide quality.

The four source PDF hashes must match the cleaner manifest. Poppler renders each page at 1550 pixels on the long edge and extracts its native text. Separate 144 dpi PNG crops preserve embedded image regions, including small formulas. These may include fragments or decorations. The full page preserves vector drawings, captions and layout.

[Qwen4 35B A3B](../../scripts/ged_pdf_trial/vision.py) reads a random six-digit image first. Each page then gets two fresh conversations at temperature zero. One transcribes and one inventories numbered starts, choice labels, visual probes and math. The inventory sees only the same image. Both use the same quantized model, so both can make the same mistake. No earlier reviewer files, Markdown, PDF text, answer book or previous model response enter either prompt. Only solutions printed on the selected pages are in scope.

The [offline comparison](../../scripts/ged_pdf_trial/compare.py) uses private Git snapshot `90940fc14f74844414f86e108eebdcd3ae673b29`. Citation ranges can span adjacent pages. Stem checks require contiguous normalized words for stems of at least five tokens. A match ignores punctuation and case, so mathematical operators can still be wrong. Five-token overlap measures shared prose, including surrounding material. Headers, lessons and examples can lower coverage. A visual probe or expression counts if its whitespace-stripped text appears in the corresponding extraction. A short number may match by chance. All pages stay unverified.

## Reproduction

Run from the repository root with Poppler, ImageMagick, the local source PDFs and the private Markdown snapshot in place.

```sh
python3 -m scripts.ged_pdf_trial.sample
uv run --no-project --python /usr/bin/python3 --with modal==1.7.0 python -m scripts.ged_pdf_trial.run
python3 -m scripts.ged_pdf_trial.compare
```

Only the middle command uses Modal. It skips saved responses, including malformed ones, and allows two local launch reservations in total. One invocation has a 30-minute function timeout on one A100 80 GB. These limits do not set a billing cap. The private output under `work/ged-pdf-40/` includes page evidence in `pages/`, per-page checkpoints in `vision/` and a combined `comparison.json`. A partial run reports only saved pages. No promotion or source rewrite occurs.

## How to interpret the checks

- A number marker is a line beginning with one or two digits followed by a period and whitespace. The primary numbering check uses pages with one uninterrupted increasing run. Pages with numbering that restarts at 1 are reported separately using the final run. These are omission indicators. A lesson or worked example can also have numbered lines.
- Basic structure checks the presence and types of the main page fields plus key question fields. Missing optional-looking arrays are still flagged. For partial scoring only, absent arrays count as empty. Raw responses stay unchanged. The math comparison uses at most the requested first three probes per page. Extra probes get a flag.
- The transcription on Math 87 listed all 16 native markers from 9 through 24. The inventory listed only 9. On Math 424 the transcription returned 11 where the native text included a restarted sequence from 1 through 10. Requiring two Qwen passes to agree would lose useful material on some pages. Accepting the first pass alone would miss omissions on others.
- Page-level links to passages and visuals are model proposals. Continuations remain separate, with no automatic cross-page joins. A review flag can indicate an ordinary page break or a difference in scope. An unflagged page still needs evidence before use.

## Results from December 12

**Keep both sources.** Across 6,131 distinct five-token windows counted per native page, Markdown matched 4,718 (77.0%) and Qwen matched 4,520 (73.7%). Their union matched 5,513 (89.9%). That includes 795 observed only in Qwen and 993 only in Markdown. This is potential coverage before reconciliation. It cannot establish transcription accuracy or measure content absent from the PDF text layer.

| Subject | Pages | Proposed starts | Both passes agree on starts, pages | Matched native numbering on uninterrupted pages | Markdown coverage | Qwen coverage | Combined coverage |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Math | 15 | 63 | 9 | 52/53 | 724/1,363 | 822/1,363 | 1,030/1,363 |
| Science | 10 | 19 | 8 | 18/18 | 1,539/1,985 | 1,636/1,985 | 1,848/1,985 |
| Social Studies | 10 | 18 | 7 | 18/18 | 1,277/1,559 | 1,089/1,559 | 1,457/1,559 |
| Language Arts | 5 | 7 | 4 | 5/5 | 1,178/1,224 | 973/1,224 | 1,178/1,224 |

The transcription proposed 107 question starts, 178 choices, 23 passage records and 26 visual records including ten with table rows. Neither answers nor explanations were returned. Coverage of answer keys remains untested. The second pass proposed only 61 starts. The two passes agreed on starts on 28 pages and on starts plus choice labels on 26. On the 30 uninterrupted pages, transcription matched 93/94 number markers with one extra, while inventory matched 54/94 with one extra. On five pages with numbering restarts, transcription matched 11/23 final-run markers. The remaining five pages had no such markers.

Only 24/40 responses met the basic field check. There were flags on 34 pages, including 20 with continuation text. Of 95 stems at least five tokens long, 51 matched native text and 51 matched scoped Markdown. Image-only expressions and page breaks can prevent matches even when a reading is correct.

The 107 verified PNG crops span 29 pages. Qwen returned visual records on 24 pages. Of 25 nonempty visual probes, 22 appeared in its visual transcription. Only 24/40 Math expression probes matched on Math pages, with 28/44 across subjects. These are same-model consistency checks. True visual accuracy and total omissions need separate validated evidence.

### Run and cost

The [Modal job](https://modal.com/apps/wmoe22/main/ap-4wlccm3ijLHQiVkkxyz9ru) finished and stopped after one invocation. Startup through the visual test took 635 seconds wall time. The next 251 seconds covered 80 page calls (6.3 seconds per page for both passes). Total through the final checkpoint was 14 minutes 46 seconds. Account metered usage moved from $3.04 to $3.87, a $0.83 increase including any other account activity. Modal reported $0 billed after credits. This is an account observation, not an itemized job charge.

### Next experiment

Use native question numbers and existing Markdown as a checklist. Split at numbering restarts and give Qwen targeted crops of missing formulas, charts and choices with the surrounding page for context. Enforce required fields during decoding. Recheck Math 87, 94 and 424 and Language 94, then evaluate on fresh pages. Require source evidence for cross-page joins and changed numbers. Keep the original images available for unresolved cases. No source material or production questions were changed.
