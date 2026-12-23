# Impact 04 · medium led usable submissions by one item

**Keep medium for routine authoring under the current submission workflow.** It delivered 24 usable first attempts from four author turns. High delivered 23 and extra high 21. Extra high led on editorial quality alone. The ranking depends on output validity and reviewer judgment, so the results do not justify changing the routine default. No billing data were available.

[Prospective protocol](PROTOCOL.md) · [32 briefs](briefs.txt) · [Assignments](assignments.csv) · [96 decisions](decisions.csv) · [Execution and verification](RUN.md) · [Reviewer calibration](../../reviewer-calibration/RESULTS.md)

## First attempts

All three conditions used gpt-6.2-sol. Each author produced eight items in one turn. Each draft had two blind solves and two ratings at high effort. Every solve matched the key. There were no omissions or retries. All assigned items count, including malformed submissions.

| Effort | Passes | Math /8 | Science /8 | Language Arts /8 | Social Studies /8 | Passes by batch 0–3 | Author turns/pass |
| --- | ---: | ---: | ---: | ---: | ---: | --- | ---: |
| Medium | 24/32 (75.0%) | 6 | 6 | 6 | 6 | 8, 4, 7, 5 | 0.167 |
| High | 23/32 (71.9%) | 5 | 6 | 7 | 5 | 6, 7, 8, 2 | 0.174 |
| Extra high | 21/32 (65.6%) | 5 | 6 | 4 | 6 | 8, 3, 7, 3 | 0.190 |

| Matched comparison | Wins | Losses | Ties | Pass difference |
| --- | ---: | ---: | ---: | ---: |
| High vs medium | 4 | 5 | 23 | −1 |
| Extra high vs medium | 2 | 5 | 25 | −3 |
| Extra high vs high | 4 | 6 | 22 | −2 |

The four author turns per arm represent the same number of calls. They do not measure compute. Review added eight equivalent turns per arm when allocated by panel occupancy. Combined turns per pass were 0.500, 0.522 and 0.571 respectively. Generation took 681.8 elapsed seconds and review 738.8, including scheduling alongside calibration. Token counts, active work time and monetary cost per pass were unavailable.

## Why answers that solved correctly failed

| Effort | Critical items | Bypass | Weak distractors | Reader splits | Both rejected | Invalid JSON objects | Mean originality /5 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Medium | 4 | 4 | 4 | 4 | 4 | 0 | 4.06 |
| High | 3 | 3 | 5 | 6 | 2 | 2 | 4.02 |
| Extra high | 3 | 3 | 3 | 4 | 2 | 7 | 4.06 |

Each critical or weak count includes a flag from either reader. Format failures overlap editorial decisions. Readers agreed on 82/96 decisions. They both passed 74, both rejected eight and split on 14. All ten critical items involved shortcuts. All twelve other editorial failures involved weak options. No normalized stem repeated within the cohort. Blind originality marks cannot establish source independence. The three inheritance items used the same parental cross, for example.

- All three veto tasks allowed the required threshold to identify the choice without checking the recorded vote. All three filter comparisons drew shortcut flags for option cues or reliance on one rate. Readers split on four of those six decisions.
- Every missing-score item drew a weak-choice flag. Reviewers questioned why a learner would select a nearby or copied score. Two probability items drew weak-choice flags even though all three passed both one-event tests.
- The other shortcuts involved skipping the original experimental setup, a replicate, one letter or the paragraph whose function was requested. These are reader judgments. No independent key or probability check triggered a blocker.

## Sensitivity and recommendation

| Rule | Medium | High | Extra high |
| --- | ---: | ---: | ---: |
| Primary, both readers and valid item | 24 | 23 | 21 |
| Prespecified, one passing reader and both solves correct, retaining mechanical gates | 28 | 28 | 24 |
| Post hoc, both readers with format ignored | 24 | 24 | 26 |
| Post hoc, reject every item in any malformed batch | 24 | 21 | 15 |

Nine objects contained unescaped line breaks. One high and five extra-high drafts failed solely on format. The [execution record](RUN.md) explains how the original bytes were retained and the affected slots identified. Under a workflow that reliably produces valid JSON, the editorial comparison warrants a new test of extra high.

Calibration found 0/28 individual false accepts and 1/28 false rejects against resolved references. Its two-reader decision repeated on 14/16 cases. The disputed editing reference and the 14 Impact splits argue against treating small differences as stable. Calibration cases were deliberately selected and remain separate from these scores. Panel assignments also cluster odd and even slots, so panel differences mix reviewer and content effects. Eight items per subject cell and four author contexts per arm support exploratory comparisons only. The instruction was constant, so its effect cannot be isolated. No learner outcomes, release decisions or changes to existing holds follow from these results.
