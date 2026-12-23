# GED source library · December 13

The earlier subject folders provided the naming and organization examples only. The [source manifest](../scripts/ged_chunks/sources.json) pins the six Markdown files in `work/ged-md-cleanup/cleaner/`. The adjacent ZIP contains the same six documents plus 106 test-page images. The builder checks the ZIP hash and all six document hashes before reading those images. No existing question bank or answer book enters the pipeline.

## Division of work

The [source reader](../scripts/ged_chunks/source.py) uses printed chapter, lesson, practice, pretest and test headings. Qwen4 35B A3B runs on [Modal](https://modal.com/apps/wmoe22/main/ap-mvMugUEuwhGjynbF6QOeTI) and identifies passage groups, question starts, worked examples and suspected layout issues. The [worker](../scripts/ged_chunks/remote.py) sees numbered excerpts of at most 135 characters per line. It skips fenced OCR, page links and table rows. It returns row IDs and has no write access to the source files. A long passage or packet can span multiple requests. The returned IDs are proposals.

The [builder](../scripts/ged_chunks/build.py) applies decisions only where compatible with the Markdown. A numbered line that Qwen did not select stays in the chapter and goes to review. The script keeps full-length source lines and table and picture content locally. Labels come from the printed text. An answer-page reference points to the original book and supplies no answer key. Check the original source before using an incomplete item.

## Reading the edition

Start at `keep/library/README.md` after the [workspace cleanup](GED_CLEANUP.md). Each subject folder contains format material, individual chapters, its pretest and its practice test. General test directions appear once. Each numbered practice appears with its lesson and each cumulative practice has its own section. Each section has an ID derived from the book and source line. The index references the Markdown instead of making copies of passages for each question.

In `index.json`, first and last are one-based inclusive source lines, and output_start and output_end refer to the corresponding chapter file. The events contain Qwen-selected lines with their printed question number, proposed shared group and test page where available. These are provisional boundaries. A question can depend on a previous diagram or passage that the model did not recognize. Check `REVIEW.md` for uncertain rows.

The checker requires contiguous nonoverlapping input ranges. It compares repeated stems of at least 24 characters and checks immediately attached A–D alternatives when available. It also checks four-word sequences for substantial overlap between long complete items. Repeated questions can use different contexts. Preserve source fidelity and review the matched locations before counting them as independent bank questions. This does not certify semantic uniqueness or completeness.

## Reproduction

Run from the project root with the pinned private inputs present. Only the first command can request a GPU. Saved decisions are reused. The builder refuses to replace an existing edition.

```sh
uv run --no-project --python /usr/bin/python3 --with modal==1.7.0 python -m scripts.ged_chunks.run
python3 -m scripts.ged_chunks.build
python3 -m scripts.ged_chunks.verify
```

## Run results

All 408 packets returned in one invocation. The last checkpoint was at 822 worker seconds. The [builder](../scripts/ged_chunks/build.py) produced 38 source files with 420 indexed sections, including 25 chapters, 160 lessons, 191 lesson practices and 25 cumulative sets. The 2,166 question starts, 349 proposed groups and 216 example starts are model classifications. They do not count verified questions. The bundle includes 106 page images.

The checks found 24 groups of repeated stems, with no complete exact or high-overlap option sets detected by the limited comparison. No ambiguous material was deleted. Another 853 source locations need review, including 50 empty stems. All 69 local tests passed. The [verifier](../scripts/ged_chunks/verify.py) checked source range coverage, normalized body text, Qwen provenance, section and question offsets, links and archive bytes. The earlier books and banks remain untouched.
