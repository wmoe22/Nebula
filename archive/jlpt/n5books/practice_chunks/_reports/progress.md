# Progress

- Source folder confirmed as `/home/wmoe/Programming/Work/testtake/n5books/practice/`; it contains two PDFs and no audio files.
- Phase 0 inspection completed for both books: page counts, raster/text status, layout, languages, contents, question structures, and proposed chunk plans are recorded in `source_map.md`.
- Local OCR sample comparison completed. Chosen baseline: Tesseract 5.3.4, Japanese and English, PSM 6, one OpenMP thread; 260 dpi for Try! and 220 dpi for Sou Matome. Sou Matome requires visual correction. Per user direction, Vietnamese translations are excluded; no Vietnamese OCR data is needed.
- Pilot completed: `tryN5_T1_vocab_m4`, Practice Test vocabulary Mondai 4, PDF page 126, questions 31-35.
- User approved continuing after the pilot. Full local OCR completed for all 155 TRY! pages at 260 dpi with Tesseract `jpn+eng`, PSM 6.
- First test batch saved: vocabulary Mondai 1-3 (questions 1-30) and Mondai 4 (questions 31-35). PDF pages 121-126 are represented in the manifest.
- Chapter 1 saved: lesson pages 15-19 and review Mondai 1-2, questions 1-10, on PDF page 20. The page 20 illustrations are described in place; associated CD audio is absent.
- Chapter 2 saved: lessons and counter tables on PDF pages 21-36, plus review questions on page 37. The chapter drills and review questions have question IDs; the review includes one grammar group and listening Mondai 1-2.
- Current TRY! manifest coverage: 39 of 155 pages. The remaining 116 pages are explicitly pending; Chapters 3-9, front matter, listening test, and back matter remain.
- The verifier passes for the current partial manifest. Answer keys, explanations, and listening scripts are absent from the supplied PDF. Full-book verification and spot checks remain pending.
