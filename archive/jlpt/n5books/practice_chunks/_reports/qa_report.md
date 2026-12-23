# QA report — current processing

## OCR sample checks

- **Try! page 126, 260 dpi, Tesseract `jpn+eng`, PSM 6:** The question order and section heading were recovered. Several characters were wrong, and Tesseract did not preserve underlines. The final chunk was checked against the rendered page image.
- **Sou Matome page 28, 220 dpi, Tesseract `jpn+eng`, PSM 6:** Heading and broad item order were recognizable, but stems and options had many wrong characters. PSM 3 and a grayscale/contrast/upscale pass did not produce reliable text. This sample is suitable for structure detection only; exact text needs visual correction.
- Sou Matome's Vietnamese translations are excluded from transcription per user direction; the OCR setup remains `jpn+eng`.

## Pilot visual check

Checked the complete page image for PDF page 126 against `tryN5_T1_vocab_m4.md`.

| Discrepancy type | OCR before | Final chunk after visual correction |
|---|---|---|
| Wrong characters | `ひろるく〈くないですずす` | `[underlined: わたしの へやは ひろくないです。]` |
| Wrong characters | Option 3 ended in `River.` | `3　わたしの へやは せまいです。` |
| Lost structure | The target sentence appeared without underlining | Each printed target sentence is marked `[underlined: …]` |

- The pilot contains questions 31-35, with options 1-4 for each; all five question IDs and option groups are continuous.
- Mondai 4 begins with its printed heading/instructions and ends after question 35's fourth option. No passage, question, or option list is split.
- No image appears in this Mondai. Other test pages contain illustrations and reading notices; those will be described and flagged in their chunks.
- **Missing text:** none found in the pilot after visual correction.
- **Wrong order:** none found in the pilot.
- **Wrong characters:** corrected as shown above.
- **Lost structure:** underlines restored as shown above; no table structure was present in this pilot.
- The chunk is about 475 estimated tokens, below the 1,500-token target because the complete Mondai is a single indivisible unit.
- No answer key or explanation is present in the supplied PDF. All five question IDs are reported without answer mappings.


## First test batch: vocabulary, PDF pages 121-126

The complete images for pages 121-126 were compared against the two vocabulary chunks. All 35 questions and their four options are present. The section divider on page 121 is included with questions 1-30; Mondai 1-3 are grouped because they share printed pages, keeping each page assigned to one chunk. Image descriptions were added for the supermarket/dog illustration (Q22, page 124) and calendar (Q28, page 125).

| Discrepancy type | OCR before | Final chunk after visual correction |
|---|---|---|
| Wrong characters | Page 123 option 15 was read as `白い` in multiple choices | The image shows options `自い`, `日い`, `目い`, `白い`; all four are preserved. |
| Wrong characters | Page 124 question 19 options were partly garbled | `読んで / 呼んで / 死んで / 運んで`, checked against the image. |
| Lost structure | Illustrations were absent from OCR text | Added neutral `[IMAGE: …]` placeholders at Q22 and Q28, with page numbers. |
| Unclear print | Page 124 question 20 options 2-4 are visually similar in the scan | Kept marked placeholders and added a review flag; no glyph was guessed. |

- Questions 1-30 and 31-35 each have complete option lists and continuous numbering. The shared-page group is about 1,412 estimated tokens and the indivisible Mondai 4 is about 475; both are listed as size exceptions.
- No answers, explanations, or listening scripts are present in the supplied PDF; all 35 vocabulary questions remain listed without answer mappings.

## Verifier result

`python3 n5books/_scripts/verify_chunks.py n5books/practice_chunks/tryN5/manifest.json` passed for the current partial scope. It reports pages 121-126 covered, the other 149 pages pending processing, 35 questions without answers, and both expected size exceptions. This is not a completed-book verification.

The 15-random-chunk visual check applies before finishing a full book. All 12 current chunks have had their source pages visually checked; full-book random spot checks and coverage verification remain pending.

## Chapter 1 batch: PDF pages 15-20

Pages 15-20 were compared visually with the lesson and review chunks. The Japanese dialogue, printed English headings, Mondai instructions, questions 1-10, and 1-3 answer labels are preserved. Illustrations are replaced by neutral placeholders and carry the PDF page number. The book refers to CD tracks 02-24, but no audio is supplied.

| Discrepancy type | OCR before | Final chunk after visual correction |
|---|---|---|
| Wrong characters | Page 18 OCR: `RE たずねる とき` | `家(いえ)を たずねる とき` |
| Wrong characters | Page 18 OCR: `たのお とき` | `たのむ とき` |
| Lost structure | Page 20 OCR interleaved picture labels and answer numbers | Restored as Mondai 1 questions 1-5 with picture placeholders and options 1-3, followed by Mondai 2 questions 6-10. |

No passage appears in this batch. No question or option list is split. Answer links remain empty because the cited supplement is absent. The lesson chunk is about 1,893 estimated tokens; the complete review page is about 529 tokens, below the target because the full printed question group occupies one indivisible page.

The verifier passed after adding support for three-option items and lesson chunks without numbered question IDs. Visual checks for other chunks and completed-book coverage remain pending.

## Chapter 2 batch: PDF pages 21-37

Every page image in this batch was compared with the four lesson chunks and the review chunk. Dialogue, grammar examples, printed exercise prompts, table entries, cloze questions, and answer labels were checked. Picture examples were described neutrally with page numbers. Page 37's three question groups stay together because they share one physical page; the manifest keeps their question IDs under separate group slugs. CD tracks 25-29 are referenced, but the audio is not supplied.

| Discrepancy type | OCR before | Final chunk after visual correction |
|---|---|---|
| Wrong characters | Page 28 OCR rendered the exercise lines as fragments such as `Vo PX BD ALC これ )` | Restored the printed birthday-present example and the numbered 1-3 dialogue prompts, leaving answer blanks intact. |
| Wrong order | Page 23 and 24 OCR separated a four-item correction exercise at the page boundary | Kept printed items 1-4 together in order in the page 21-25 lesson chunk. |
| Lost structure | Page 35 OCR flattened both counter-suffix grids into disconnected tokens | Rebuilt the two six-column grids as Markdown tables and preserved all rows 1-10 and `?`. |
| Lost structure | Page 37 OCR interleaved cloze blanks, options, and listening instructions | Restored the complete sentence-grammar passage, four option lists, and both listening Mondai with their own instructions and option labels. |

The four instructional chunks estimate 1,788-2,220 tokens each. The complete page 37 question group is about 458 tokens, below target because it is an indivisible page. The verifier passes; the 53 Chapter 2 exercise/review question IDs have no answer mappings because the cited supplement is missing. Full-book spot checks remain pending.
