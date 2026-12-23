# Source map and proposed chunk plan

## Scope and page references

Only files in `n5books/practice/` were inspected. It contains two PDFs and no audio files. Page ranges in the contents descriptions below are the books' printed folios; `manifest.json` coverage uses 1-based physical PDF page numbers. The pilot source page is PDF page 126, which also carries printed page number 126.

## OCR method and sample comparison

Both PDFs are image scans. `pdftotext -layout` returned only page separators, and `pdfimages -list` showed one full-page image on every page. OCR was run locally with Tesseract 5.3.4, `jpn+eng`, page segmentation mode 6, and `OMP_THREAD_LIMIT=1`. The Try! sample was rendered at 260 dpi; Sou Matome was rendered at 220 dpi from a 137 ppi scan.

For Try!, page 126 OCR preserved the question order but misread several kana and words. Page mode 6 gave better reading order than page mode 11. For Sou Matome, page 28 remained noisy with page mode 6; page mode 3 was also poor, and grayscale/contrast/upscaling did not materially improve it. Tesseract is useful for locating headings, but exact text from the Sou Matome scan will need page-by-page visual correction. Sou Matome includes Vietnamese translations. Per user direction, those translations will be omitted; OCR and transcription use Japanese and English only, so Vietnamese language data is not required.

## Book: `tryN5`

- **Source:** `dokumen.pub_try-japanese-language-proficiency-test-n5.pdf`, 155 pages, full-page raster scan at about 260 ppi; no text layer.
- **Layout:** Mostly single-column. It includes boxed instructions, tables, underlined target text, illustrated questions, reading materials such as emails and notices, listening picture choices, and rotated answer-sheet pages. The practice test separates into three section dividers and their question pages.
- **Languages:** Japanese with furigana, plus English translations and instructions. No other language was observed.
- **Structure from contents and headings:**
  - Front matter, learner/teacher guidance, grammar notation, and contents: printed folios 2-13.
  - Chapter 1, greetings: 14-19.
  - Chapter 2, electronics store: 20-36.
  - Chapter 3, yesterday's shopping: 37-50.
  - Chapter 4, the town of Ueno: 51-65.
  - Chapter 5, manga: 66-77.
  - Chapter 6, at the airport: 78-87.
  - Chapter 7, skiing and a hot spring: 88-98.
  - Chapter 8, lunch: 99-110.
  - Chapter 9, useful vocabulary: 111-120.
  - One practice test: physical PDF pages 121-146. Vocabulary/language knowledge is pages 121-126 (Mondai 1-4); grammar and reading is 127-136 (Mondai 1-6); listening is 137-146 (Mondai 1-4). Reading materials and their questions stay together.
  - Indexes, N5 Can-Do list, author/colophon, answer sheets, and back cover: physical PDF pages 147-155. The printed contents lists an Answers & Scripts supplement, but this file contains blank answer sheets rather than the answer key or scripts.
- **Proposed chunking:** Keep each chapter and its grammar-point exercises in reading order; use one chunk per review-question Mondai; for the practice test use one chunk per Mondai and one passage plus all of its questions per reading chunk. Put answer keys, explanations, and listening scripts in linked chunks only if their source is supplied. For this PDF, those answer/script links will remain null and the missing materials will be flagged.
- **Chapter 1 detail:** PDF pages 15-19 contain the lesson on greetings, with dialogue illustrations and referenced CD tracks; PDF page 20 contains review listening Mondai 1-2 (questions 1-10). The lesson is one chunk. Both co-located Mondai on page 20 share one chunk to preserve single-page ownership; picture choices are represented by neutral descriptions.
- **Chapter 2 detail:** PDF pages 21-36 contain two electronics-store lesson parts, grammar explanations, dialogue illustrations, number-reading tables, and counter-suffix tables. PDF page 37 contains one sentence-grammar group and listening Mondai 1-2. Lessons are split at the printed part and number-reference boundaries. Chapter drills receive IDs scoped by activity because printed numbering restarts; page 37's three co-located groups share one chunk while keeping separate question-ID sections.
- **Pilot selected:** Practice Test, vocabulary Mondai 4, PDF page 126, questions 31-35. The whole Mondai is on one page and includes its instructions and every option.

## Book: `souMatomeN5`

- **Source:** `nihongo-sou-matome-n5-all-in-one_compress.pdf`, 118 pages, full-page raster scan at about 137 ppi; no text layer.
- **Layout:** Mostly single-column lesson pages with compact study/practice blocks, tables, boxed notes, and illustrations. Review tests place multiple question items on a page. Some day pages also carry answers to the previous day's practice at the bottom; listening pages contain picture-based material.
- **Languages:** Japanese with furigana, English translations, and Vietnamese translations.
- **Structure from contents and headings:**
  - Cover, symbols, introduction, contents, use guide, and grammar terms: printed folios 1-14.
  - Weeks 1-2: kanji and vocabulary; each week has six study days and a day-7 summary test. Week 1 spans 15-28; week 2 spans 31-44.
  - Weeks 3-5: grammar and reading; each week has six study days and a day-7 summary test. Week 3 spans 47-60; week 4 spans 63-76; week 5 spans 79-92.
  - Week 6: listening practice and summary questions, 95-108.
  - Kanji, vocabulary, and grammar indexes begin at printed pages 111, 113, and 116; remaining back matter reaches page 118.
  - The review tests include 20 questions per week. The week-1 review test is PDF pages 28-29. Its page says the answer is in a separate booklet. Page 13 says answers, explanations, scripts, and vocabulary meanings for weeks 1-6 are in a separately attached supplement. That supplement and any CD audio are not present among the supplied files.
- **Proposed chunking:** Keep each day as a study unit and each review Mondai as a question group; keep each reading passage with all its questions. Separate answers/explanations/scripts into linked chunks if the supplement becomes available. Record the page-level answer strips as a layout risk before assigning final coverage.

## Layout and coverage risks and resolution

1. Some physical pages contain more than one Mondai (for example, TRY! practice-test pages 123-125). The approved working assumption is to preserve one owner per physical page by grouping complete co-located units into a shared chunk; the first instance is vocabulary Mondai 1-3. Some Sou Matome pages also mix one day's lesson with the previous day's answer strip; those page contents will stay together in one chunk and be flagged when processed.
2. Both books refer to separately bound answer/script material that is absent from the source folder. No answer or script chunk can be created from these PDFs without inventing content.
3. The Sou Matome scan is low resolution and OCR is unreliable for individual kana and options. Visual correction against the page images is required. Vietnamese translations are excluded by user direction and will be noted on affected chunks.
