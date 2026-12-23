# GED owner review

The signed-in admin can open **Blind review** at `/admin/calibration` on the local web server. Start any subject, answer or skip, and give a separate editorial verdict. Use Unsure if the wording or your own reasoning leaves doubt. Submit locks one response. Leave between questions and resume on the same server with the same admin account. All four sets unlock the answer comparison and full JSON download. A partial download contains only saved responses.

This is one former test taker's perspective. Never count a wrong answer as a defective question, a correct answer as approval or an opinion as population evidence. Check flagged wording, plausible alternate answers and shortcuts independently. Treat elapsed time as approximate wall time including breaks. Keep historical AI judgments and this review separate. No automatic admission, edits or release of holds.

## Data

The v1 selection in [storage.ts](../web/app/admin/calibration/storage.ts) picks one original for each of 32 Impact 04 briefs, eight per subject. It deliberately includes earlier disagreements and rejections. It excludes the two historical audit cases discussed with the owner. This is a convenience sample of multiple-choice practice tasks. Do not report its accuracy as a GED score or estimate how often all AI reviewers reject good questions. Do not expose owner decisions to ongoing independent reviewers.

The server reads the pinned local archive at `work/ged-reference-impact-04/results.json`. Each account's first responses are separate private files under `work/ged-owner-review/v1/<hashed-account>/`. They are excluded from Git. Back up the download privately before cleaning work directories. The archive and persistent filesystem must be available on the server. No responses are sent to Supabase for storage. The admin session uses existing Supabase authentication. Answer indices start at zero, skipped choices are null, and the panel label reflects the two archived editorial judgments. Do not reorder a version in place.

An isolated mock-auth browser run checked login redirection, all four sets, skipped answers, saved progress after reload and completion on a narrow viewport. The storage test runs when the private archive exists. The owner subsequently completed the review.

## Owner exclusion · 24 responses retained for calibration

Exclude the entire Social Studies session from owner calibration, performance, timing and AI agreement analyses. Preserve all eight raw records. The owner flagged a mismatch in the set design. Use that comment to guide reference preparation only. This exclusion applies to the owner session, not the original independent AI studies.

## Historical record · 32 saved responses before exclusion

| Subject | Accept | Improve | Reject | Unsure |
| --- | ---: | ---: | ---: | ---: |
| Math | 6 | 2 | 0 | 0 |
| Science | 7 | 1 | 0 | 0 |
| Language Arts | 6 | 0 | 0 | 2 |
| Social Studies | 1 | 1 | 6 | 0 |

The owner flagged the Social Studies set as unlike the exam and wants concrete examples of real task types supplied to authors. Five of the six rejected items had passed both original AI reviews. The sixth had split judgments. These are judgments about practice suitability, separate from whether the owner answered correctly. Individual causes were not recorded for the six rejects. Keep these results private from independent grading panels.

All eight [archived Social Studies briefs](question-generation/reference/impact-04/briefs.txt) explicitly required fictional material. The sample favored local scenarios and included standalone numerical comparisons. The design constrained authors before drafting. The responses do not establish that all fictional contexts or calculations are inappropriate.

### Direction for future authoring

Review Social Studies first. Map each proposed task to the [official GED Social Studies study guide](https://www.ged.com/content/dam/websites/ged/resources/GED-Study-Guide-Social-Studies.pdf) and check the private library against its source pages. The guide includes a speech and questions about purpose on pages 7–8 and a visual data task starting on page 17. Keep official examples distinct from third-party preparation material.

For each supported type, give authors a verified example with provenance, a description of the source or visual, the specific inference or calculation, and how the options test it. Use contrasting examples to explain what a generic word problem would miss. Check the mix of historical documents, civic reasoning, economics and geographic evidence across the set. Require original questions and fact-checked context. Flag unsupported formats for review before drafting. Judge subject fit separately from answer accuracy and editorial quality. Do not change frozen scores, resume generation or launch Impact 06 on this evidence alone.
