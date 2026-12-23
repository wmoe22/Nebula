# Science SE6 · confirmation 02 · December 12, 2026

[Decision record](../../../../../../improve/question-generation/v3/SE6.md) · [Frozen brief](brief.md) · [Originals](bank/batches/submission.json) · [Author checks](author-notes.md) · [Validation](verification/validator.txt) · [320-pixel simulation](verification/widget.txt)

## Originals

**0/2 first-pass acceptances, 0 critical overrides, 0/2 at hard demand.** Two high-confidence correct solves per item concealed weaknesses. Both tasks rewarded taking the direction in the first set. The design-masked reader also selected both keys with high confidence. The editor required changes to both tasks. Neither original labeled the fictional study for the learner.

| Case | Neutral ID | Editor / reader | Calculation | Unintended route |
| --- | --- | --- | --- | --- |
| SE6A greenhouse | Q002 | D / B | Weighting schedules equally gives 60% versus 55%. Only the joint effect of seed mix and mat is estimable. | Pooling yields 70% versus 50%, which still selects the new setup. |
| SE6B classrooms | Q001 | C / C | Painted rooms ended cooler on average, yet cooled 3.5°C versus 4°C. Class schedules changed alongside paint. | The largest drop is 7°C in a reference room. Picking that group also scores. |

The greenhouse keeps the pooled direction after weighting. The classroom comparison reverses the impression from final temperatures when comparing changes. These adjustments differ. There is no basis for estimating a causal effect of the prompt change from these two cases.

[Editor packet](review/round-1/editor.json) · [Locked solve](review/blind-editor.md) · [Reader packet](review/round-1/reader.json) · [Locked solve](review/blind-reader.md) · [Mapping](review/round-1/private-map.json) · [Ratings](review/ratings.csv) · [Score output](verification/quality.txt) · [Editorial decisions](review/editorial.md)

## What was hidden

Each row used a different fresh reader. Letters are local to each packet. Responses were compared by text with the private key. The first three readers identified two possible choices per item. A coherent alternative matters more than a lucky guess.

| Visible information | Greenhouse | Classrooms | What the reader did |
| --- | --- | --- | --- |
| [First only](review/first.json) · [response](review/first.md) | D matched | B matched | Followed the visible direction at low confidence |
| [Second only](review/second.json) · [response](review/second.md) | C missed | B missed | Followed the visible direction at 55% and 60% confidence |
| [Neither](review/neither.json) · [response](review/neither.md) | A matched | D missed | Low confidence in the measurement, high in the causal reasoning |
| [Data without description](review/design.json) · [response](review/design.md) | B matched | A matched | High confidence in both. The wording suggested the bundled treatment and the fixed-gap argument follows from subtraction. |

With Set 1 hidden, reducing the daily new successes to 15/20 reverses the greenhouse choice. With Set 2 hidden, reducing alternate-day new successes to 1/10 also reverses it. For the classroom case, a first reference endpoint of 24°C or a second painted endpoint of 24°C each flips the cooling comparison. The numbers establish logical dependence even though first-set guesses scored. The design test brings a separate concern. Both choices about the added class name it, but one also claims a fixed difference survives subtraction. That claim fails independently of who added classes.

## Independence

All authors used GPT-6.2 Sol at medium reasoning. Full readers, editors and masked readers used GPT-6.2 Sol at high reasoning with no inherited conversation. Authors saw their specifications and template or affected drafts. Full readers solved [four calibration items](../v3-confirm-01/review/controls.json) before seeing any Science question. [Editor](review/calibration-editor.md), [reader](review/calibration-reader.md) and [retry editor](review/calibration-check.md) identified the middle-row and final-leader shortcuts. The first editor initially missed a second choice with the correct May gap and July leader. A [recheck](review/calibration-recheck.md) confirmed A and D before Science review. Repetition within calibration was visible. No prior Science recognition was reported by the two original readers.

The coordinator validated and hashed the drafts before creating the standard packet. Independent permutations changed question and choice order without changing text. Full answers were locked before disclosure. Masked readers received a single incomplete packet each. The design mask removes the introduction, so some facts can still be inferred from answer choices. These are small AI screens. The [regression log](verification/regression.txt) covers the historical audit, V2 comparison mappings and 15 Python tests.

## Retry 1 · same two scenarios

[Revised instructions](repairs/brief.md) · [Bank](repairs/bank/batches/submission.json) · [Notes and counterexamples](repairs/author-notes.md) · [Validator](repairs/verification/validator.txt) · [Phone test](repairs/verification/widget.txt) · [Fresh full packet](repairs/review/round-1/editor.json) · [Locked solve](repairs/review/blind-editor.md) · [Mapping](repairs/review/round-1/private-map.json) · [Editorial review](repairs/review/editorial.md) · [Ratings](repairs/review/ratings.csv) · [Scores](repairs/verification/quality.txt)

A fresh author made both causal choices study-specific and asked for the size of the difference. The first painted classroom’s before and after readings both moved down 2°C. That preserves its change and gives a distinct 1.5°C endpoint gap. Both studies now identify themselves as fictional. A fresh full reviewer solved Q001 greenhouse and Q002 classrooms, both D in the shuffled packet, with very high confidence. The unused reader permutation is archived for traceability. No second full solve is claimed on retry.

| Visible information | Greenhouse | Classrooms |
| --- | --- | --- |
| [First only](repairs/review/first.json) · [response](repairs/review/first.md) | A missed | A matched |
| [Second only](repairs/review/second.json) · [response](repairs/review/second.md) | B missed | A matched |
| [Neither](repairs/review/neither.json) · [response](repairs/review/neither.md) | D missed | D matched |
| [Data without description](repairs/review/design.json) · [response](repairs/review/design.md) | D missed | C missed |

All three numerical masks left two amounts plausible. Every numerical guess selected the smaller amount. This worked on the classroom item each time. The first reader used the first viable letter as a tie-breaker. The other two suggested a smaller reversal or averaging. Holding either classroom pair fixed and changing the other painted room’s starting temperature to 28°C gives a 1°C deficit instead of 0.5°C. For the greenhouse, changing the daily new successes to 17 or alternate-day usual successes to 9 gives a 2.5-point lead instead of 5. These alternatives keep both subgroup directions intact.

With only the data the reader calculated both amounts correctly and guessed both competing factors incorrectly at low confidence. Fertilizer and shades were held constant. Surface and occupancy changed. Swapping which factor changed would flip the correct choice without changing the arithmetic. Both sets and the description now contribute distinct evidence. All four choices disclose direction, so the retry measures magnitude and a possible competing explanation. It cannot establish that a learner independently detected a reversal.

## Decision and limits

**Keep the two revised scenarios as medium practice drafts.** Both initial submissions required repair (68 greenhouse, 66 classrooms). Neither retry verifies a hard slot. No critical overrides were recorded. A further greenhouse shortcut reinforces the lower demand. Because 18 and 8 are both even, the fractions with denominator 20 and those with denominator 10 all convert to multiples of ten percentage points. Equal weighting can yield a multiple of five but cannot yield the 2.5-point distractor. Recognizing this uses both schedules but skips calculating the full comparison.

[Selected versions](candidates/batches/practice.json) differ only in difficulty from the two reviewed revisions. Both retain the original 120-second planning estimate. [Candidate validation](candidates/verification/validator.txt) and [phone simulation](candidates/verification/widget.txt) covered both. Each widget run opened the individual item, located the prompt and options, submitted the key and verified a score of 1 of 1 at 320 × 720 logical pixels. This does not establish physical-device comfort or learner pacing.

[Checksums](verification/frozen.sha256) and the [archive verification](verification/archive.txt) cover original and repaired evidence. The [timestamps](verification/times.txt) record brief freeze, original validation, original probe collection, retry probe collection and verification close. [Retry validation time](repairs/verification/times.txt) was recorded separately. Authoring through original validation took approximately 2 minutes 45 seconds. Active review minutes and model costs are unknown. No approved scenarios, intake, human sign-off, publication or learner results. The two versions of each scenario count once. Do not use the repaired result to commission a larger hard batch.

Elapsed time through verification was 11 minutes 14 seconds including the two retries and overlapping reviews, or 5 minutes 37 seconds per retained scenario. The revised greenhouse scored 80 and classrooms 83. The rubric routes both to “human check.” The decisions recorded here are delegated AI judgments only.
