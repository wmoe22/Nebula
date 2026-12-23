# GED reference extraction plan

Extract the questions and worked examples from the four subject PDFs in `saved/`. Organize the material by the book’s topics and keep it as a private reference for the GED question blueprint.

## Inputs and destinations

- `saved/GED Language.pdf` → `questionbank/Language Questions/`
- `saved/GED Math.pdf` → `questionbank/Math Questions/`
- `saved/GED Science.pdf` → `questionbank/Science Questions/`
- `saved/GED Social.pdf` → `questionbank/Social Studies Questions/`
- `saved/GED pretest.pdf` → a separate `Pretest.md` in each subject folder
- `saved/GED Answer Explanations.pdf` → answer and explanation sections in the matching topic and pretest files

## How the files will read

1. Create one Markdown file per topic or chapter. Use the book’s lesson headings to sort the material within each file. Put cumulative chapter exercises under their own heading and retain the source numbering. Each question or group gets its source PDF and page number.
2. Use separate sections for **Practice Questions** and **Worked Examples**. Include prompts, choices or response instructions, and any passage or other material needed to answer. Put source answer keys and explanations at the end of the matching file. Mark any missing or uncertain answer link for follow-up.
3. Divide the pretest into the four subjects. Preserve the item order, numbering, and shared passage groups in each `Pretest.md`.
4. Inventory the existing Language files, including `.md.save` files, against the source before adding material. Keep those files intact. For partially covered topics, add only the missing questions or explanations in a companion file.

## How to handle figures

Keep readable tables as Markdown when they can be transcribed faithfully. For any image, chart, graph, map, diagram, unreadable equation, or visual answer choice that needs the original figure, insert a placeholder where the learner needs it. Record the PDF filename, PDF page, question number or range, and a short description. Keep a shared figure with the questions that depend on it.

Maintain one **missing visuals checklist** for all four subjects so every flagged figure is easy to find. Use the page number shown by the PDF viewer and distinguish it from any printed page number.

## Execution and checks

1. Map chapter, practice, and answer boundaries across the six source PDFs. Compare a text extraction with rendered pages to see which layouts need visual inspection.
2. Extract one topic end to end and check the question order, choices, references, and answer matching against the PDFs. Use that format for the remaining topics.
3. Extract by subject and then process the four pretests. Match explanations using subject, section, and item number, since numbering restarts throughout the book.
4. Reconcile expected and extracted items by section, including questions that span pages. Verify that grouped questions still have their material, that existing Language files are preserved, and that every inline visual placeholder has a matching checklist entry. Summarize the question and worked-example counts per subject and list any unresolved items.

## Extracted reference inventory

| Subject | Chapter practice items | Pretest items | Worked examples and excerpts | Intro format samples |
| --- | ---: | ---: | --- | ---: |
| Language Arts | 459 | 48 | 61 groups | 5 |
| Math | 1,499 | 40 | 211 labeled examples or groups and 16 in-text excerpts | 5 |
| Science | 196 | 38 | 15 | 5 |
| Social Studies | 219 | 35 | 13 | 5 |
| **Total** | **2,373** | **161** | | **20** |

Language Arts includes 51 questions linked from the nine original files, 391 newly extracted numbered questions, and 17 separately instructed response activities. The original files passed a byte-for-byte hash check. The Language pretest count includes the ten extended-response process activities.

Each subject folder contains a `Pretest.md`. Topic files preserve the relevant source answer explanations. Open responses with no keyed answer, source numbering errors, and inconsistencies in the source answers are annotated beside the affected items.

The [missing visuals checklist](../../questionbank/Missing%20GED%20Visuals.md) indexes diagrams, charts, visual options, and raster equations by source PDF page and Markdown location. Most entries are Math expressions embedded as images. The supplied Science pretest refers to a coin diagram on PDF page 93, but the diagram is absent. Several intro samples show closed drop-down menus, so the option lists are unavailable in those PDFs.

For future blueprint work, use this inventory to compare topic coverage, response formats, stimulus requirements, and answer structures. Keep the extracted material as a private reference for drafting original items.
