# JLPT content-quality benchmark proposal

The benchmark should tell us whether our generated N5 questions and study materials meet the quality learners can get from established JLPT products. Compare exam questions and teaching materials separately, with the same rubric for our content and each relevant reference. Apply a separate Japanese–Burmese review to our explanations. Use learner data later to test how questions perform and how well materials teach.

## Choose comparison products

- **Official JLPT N5 workbooks and item types.** Use these as the authority for level, the skill each item measures, instructions, and the use of written, audio, and visual stimuli. Use the repository's 91-question blueprint as an internal constraint. [Official practice workbooks](https://pop.jlpt.jp/e/samples/sampleindex.html) · [JLPT item types](https://www.jlpt.jp/e/guideline/testsections.html)
- **Migii JLPT.** Compare N5 mock questions and the answer-review experience by item type. Review how plausible the wrong choices are, whether explanations use evidence from the question, and whether listening review supplies the transcript and translation. [Migii product listing](https://apps.apple.com/id/app/migii-jlpt-jlpt-test-n5-n1/id1463267540) · [Migii practice test and review instructions](https://api2.migii.net/uploads/qrcodes/jlpt/pdf/MIGII_JLPT_EXAM_EN_626.pdf#page=1)
- **Bunpro N5 and TRY! N5.** Compare how the same grammar or vocabulary objective is taught. Check the explanation of form and use, the choice and progression of examples, and the practice task that follows. Start with the openly available Bunpro sample and ASK's publisher materials. Record any formats you have yet to inspect. [Bunpro N5 example](https://bunpro.jp/grammar_points/%E3%81%A7%E3%81%99) · [TRY! N5 publisher materials](https://ask-books.com/storage/uploads/books/9784866397320/bonus_materials/bonus_material_1.pdf)

Treat official exam alignment and product quality as separate judgments. Record defects in reference products as well as in our content. Use links, editions, and item identifiers to document the samples reviewers inspected. Use authorized copies and keep reference content out of training data and the shipped app. These are proposed comparison products. Only report parity after reviewers run the comparison.

## Build the reference set

- Match questions by N5 item type and skill, and match study materials by teaching objective and format. Compare our output to the reference in the same mode, such as answering a listening item before opening its explanation. Score unmatched dimensions as **Not applicable**. Keep original held-out cases separate from the external reference samples.
- For a first calibration round, propose three questions per N5 item type and four study examples per format for lessons, study cards, guides, and vocabulary entries. Include plausible near-misses such as two correct choices, a wrong reading in the audio, an image that exposes the answer, and a Burmese explanation that changes the meaning.
- Split by passage, scene, topic, or template family. Keep near-duplicates and deliberately broken variants with their original. Use a development set for prompt and rubric iteration, a fixed held-out set for comparisons, and fresh samples of each new batch to catch defects the fixed set misses. Keep held-out cases and labels out of the generator's examples and retrieval sources.
- Version the item inputs, learner-visible assets, expected judgments, and rubric. Store the response and evidence used to make each judgment. Compare current and candidate generators on the same tasks and rubric, with output order randomized and generator names hidden.

## Score questions and materials

Use four verdicts for each criterion. **Pass** means the learner can use the item as written. **Revise** means the reviewer can identify a specific defect to fix. **Block** means the item would misteach, mis-score, or be unusable. **Not applicable** requires a reason.

- **Every artifact.** Check natural Japanese, level and prerequisite fit, accurate and readable Burmese, originality, consistency with related content, and the complete learner-facing render.
- **Questions.** Check that the intended skill determines the answer, the key is uniquely defensible, distractors are plausible and wrong, instructions match the response format, and explanations support the key. Check script, image, choice numbering, audio pronunciation, and accessibility wherever they affect what a learner can do.
- **Study materials.** Check that the learning objective and explanation are accurate, examples support the rule, restrictions and register are clear, and the examples prepare the learner to use the concept in a new context. Keep the linguistic review distinct from a later test of learning gains.
- **Block publication** for wrong or ambiguous keys, facts or translations that teach the wrong meaning, missing stimulus media, and answer cues that invalidate the task. Review these by artifact and skill. An aggregate average can hide them.

For example, if the dialogue says the train leaves at 7:40 but the recording says 7:14, block the listening item even if the written script, answer key, and Burmese explanation agree. If an otherwise accurate study card uses an example learners have to translate before they can see the grammar point, mark the example **Revise** and say what makes it hard to use.

### Two preliminary comparisons

- **Listening question `gen-n5-t46-081`.** The prompt asks about a person indicated by an arrow. The draft has a scene description but no image or audio URL. Mark it **Block** for use in a scored mock. Official listening materials establish how the visual and recording form the task, and Migii supplies audio and explanations in its review flow. [Generated set 46](../questionbank/gen/jlpt_n5_generated_test_46.json) · [Official N5 listening booklet](https://www.jlpt.jp/samples/sample2018/pdf/N5L.pdf?mode=pc) · [Migii audio and review](https://apps.apple.com/id/app/migii-jlpt-jlpt-test-n5-n1/id1463267540)
- **Study material `U1_L01`, noun copula.** The lesson explains polite noun predicates, gives examples with Burmese translations, and points out the pronunciation of は. Bunpro gives separate formation examples for nouns and adjectives and explains a register distinction. Compare the shared noun objective first. Check whether our lesson makes the scope of its noun rule clear before the learner encounters adjective uses. [Generated lesson](../content/U1/U1_L01.json) · [Bunpro です lesson](https://bunpro.jp/grammar_points/%E3%81%A7%E3%81%99)

These observations are a document review of two samples. They do not establish scores or parity.

## Run the checks

1. Run deterministic checks over every artifact. Check IDs, required fields, key membership, applicable option counts, media references, category coverage, and exact duplicates. Use normalization and similarity search to flag near-duplicates and leakage for review.
2. Have two qualified reviewers score the calibration set independently. Cover Japanese teaching and Burmese fluency in the pair. Ask reviewers to solve questions with the final stimulus before showing the generated key. Adjudicate disagreements and save examples that explain the boundary between **Revise** and **Block**. Report agreement per criterion and retain disagreements for rubric revisions. [Standards for educational and psychological testing](https://www.apa.org/science/programs/testing/standards)
3. Pilot a separate model judge only as a triage tool. Compare it against the human labels by item type, including recall on critical defects, before assigning it any review work. Test whether reversing output order changes pairwise judgments. Route uncertain or conflicting judgments to people. [MT-Bench study of model judge limitations](https://arxiv.org/abs/2306.05685) · [Study of position bias in model judges](https://aclanthology.org/2025.ijcnlp-long.18/)
4. On a learner pilot, record the number of responses, proportion correct, option choices, and discrimination for each question. Use a corrected item–total association where the test supports it. Report uncertainty and treat low-count results as descriptive. For study materials, use short pretests and posttests with equivalent, unseen transfer items, and compare results with a baseline where feasible. Describe the learner cohort, conditions, and limits of any score interpretation. [Cambridge English pretesting](https://support.cambridgeenglish.org/hc/en-gb/articles/202843216-What-is-Pretesting) · [Cambridge item analysis](https://www.cambridgeenglish.org/images/206645-research-notes-59.pdf#page=7)

## Decide after the pilot

Report critical defect counts and denominators, pass rates by criterion and item type, and where our samples match, fall short of, or exceed the reference products. For example, report whether our explanations justify a correct answer as clearly as the matched reference answers. Also report paired changes against the current generator. Mark groups without enough evidence. Treat editorial level fit, measured item difficulty, and official JLPT scaled scores as distinct. [JLPT scoring FAQ](https://ns.jlpt.jp/sp/e/faq/)

Agree on who can adjudicate Japanese and Burmese decisions, how many artifacts reviewers can handle, what counts as an acceptable regression, and when learner data is sufficient to set thresholds. The calibration sample sizes and verdicts above are proposals. Keep the benchmark free of automated release thresholds until the pilot establishes reviewer agreement and failure patterns.
