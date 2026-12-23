# How our GED practice questions compare with published material

**December 12, 2026 · Editorial calibration 01**

Our strongest evidence is for Reading and Science. Both panels rated four of our original drafts stronger and one weaker. They disagreed on three. **Sixteen other pairs were too different to support a verdict.** The most useful improvement was specifying the exact operation before writing. Four additional Math and Social Studies drafts commissioned that way all found a match.

[Protocol](PROTOCOL.md) · [Source and draft inventory](freeze.json) · [Reviewer evidence and reproduction](README.md) · [Pair decisions](outcomes.csv) · [Item results](scores.csv)

## What the reviewers compared

I used six local publisher practice items per subject and the six corresponding V2 first submissions, including the frozen Reading snapshot. Each source has its original PDF viewer pages, item number and matching answer-book pages. I checked Math directly, including the chart images. Three independent curators checked the other subjects. The Social Studies financial graph was represented by a labeled transcription with approximate values. Its pair was unmatched.

The first panel split 48 mixed items between two AI reviewers. A fresh third reviewer solved all 48 independently. Both panels matched every supplied key. They locked responses, judged the pairs without keys, then rated skill and demand, clarity, answer design and explanation with neutral keys. No reviewer reported exact recognition. Fictional labels, writing style, passage length and graphics could still reveal origin. All subagent reviews used GPT-6.2 Sol high in separate contexts. Authors did not receive publisher material.

| Original comparison | Draft stronger | Comparable | Draft weaker | Unmatched |
| --- | ---: | ---: | ---: | ---: |
| First panel | 6 | 0 | 2 | 16 |
| Second panel, reversed order | 5 | 0 | 3 | 16 |

The first panel’s six stronger drafts all appeared on the right. Both left-side drafts had advantages too, but a single meaningful deficit triggers a weaker verdict under the existing rule. The [reversed review](REPLICATION.md) changed the reviewer as well as order, so it cannot isolate a position effect. Both panels independently matched the same eight pairs. Five verdicts held. Do not combine the two panels as independent batches.

| Stable finding | Reason |
| --- | --- |
| RE4 and RE6 stronger | The character motives and competing purposes are plausible. Explanations connect events across the text. RE6 still has unresolved difficulty and earlier evidence of a shortcut. |
| SE2 and SE5 stronger | The draft explanations limit conclusions to what was observed and distinguish a competing cause from unrelated limitations. Both panels questioned how firmly the published SE2 causal claim followed. Treat that comparison cautiously. |
| SE1 weaker | Only one option uses the relevant time measure. The reference offers observations that bear on different parts of a claim. Improve the alternatives even when the explanation is good. |
| RE1, RE2 and RE3 disputed | Reviewers weighted competing details, supporting evidence and breadth differently. Preserve those disagreements. No reliable preference follows. |

All six Math and all six Social Studies pairs were unmatched. The remaining gaps were RE5 and SE3, SE4 and SE6. A median from a list and one from a frequency table require different operations. Inferring a writer’s audience differs from identifying an advocated principle. See the complete [first Math and Science](X-match.csv), [first Reading and Social Studies](Y-match.csv) and [reversed](second-match.csv) reasons.

## Are the reviewers too strict?

A correct masked answer alone would reject many published questions. Two additional readers saw independently shuffled choices with passages, graphs and setup hidden. Responses include guesses. Three numeric items lacked values and were excluded. Questions that still reveal relevant facts or permit outside knowledge remain possible to solve.

| Item source | Reader M correct | Reader N correct | Both correct and both called decisive |
| --- | ---: | ---: | ---: |
| Published practice | 20/23 | 19/23 | 5/23 |
| V2 originals | 20/22 | 19/22 | 7/22 |

These are repeated views of the same items. The two readers share a model. The counts describe this sample only. The same high hit rate can come from recognizing an implausible distractor, direct evidence selection, a guess or a genuine shortcut. A reader could infer the makeup of a standard deck without seeing the setup. A different reader guessed the correct comparison of two boxes with no usable counts.

Full panels agreed on difficulty for 44/48 and on the presence or absence of bypass for 40/48. That latter count includes many negatives. The first panel flagged six references, the second zero. Both flagged the same four drafts (SE1, SA2, SA4, SA6), and the second also flagged RE2 and RE5. These are screening signals. The panel missed some documented historical routes, including using the wrong column in DP4. Keep the arithmetic regression checks.

**Editorial change.** Require a concrete route before blocking. Write down what information was missing, what operation the reader bypassed, and whether another answer remained defensible. For a disagreement, change a decisive fact while retaining the choices and ask a fresh reader to solve it. If the task is selecting evidence, the relationship between the claim and a choice may itself be the intended reasoning. Preserve previous ratings.

## Hard-question investigation

Only the RE6 pair supplied a close comparison for an intended hard slot. The first panel called both items medium. The second called both hard. One reviewer’s interpretation of a contested scene can move both sides of a pair. No publisher difficulty label was established. The single-set probability, incomplete fossil record and household document-selection references cannot calibrate our other three hard targets.

For the next hard trial, use two independently necessary facts and show what interpretation each fact eliminates. In Reading, test whether changing a later event reverses the supported interpretation of an earlier one. In Social Studies, have both records address the same question and vary which record is stronger. Verify priority, scope and date separately. Retain a lighter candidate if it works for practice. Keep hard coverage open until independent evidence supports it. Do not increase passage length just to make an item harder.

## Separate follow-up on coverage

One medium-reasoning author received only the [abstract task requirements](../../../../questionbank/ged_original/pilots/verification/reference-calibration-01/brief.md). A new full reviewer matched all four pairs, then rated the drafts. Two new masked readers supplied [additional checks](followup.csv). All eight keys matched the full solve. The four new drafts passed [validation](../../../../questionbank/ged_original/pilots/verification/reference-calibration-01/validation.txt) and the [320-pixel practice simulation](../../../../questionbank/ged_original/pilots/verification/reference-calibration-01/flutter.log).

| New task | Draft compared with reference | Decision |
| --- | --- | --- |
| List median, DP4 reference | Weaker | The only decimal suggests the key. Both masked readers leaned toward the correct answer for both versions. Improve the draft alternatives. |
| One changed probability, DP6 reference | Stronger | The draft explicitly states equal likelihood and explains the stale total. Both readers missed both versions without counts. This is easy practice. |
| Stated viewpoint, SA1 reference | Weaker | The writer’s endorsement is explicit and two alternatives merely change times. Use competing actors’ actual positions. |
| Fact supporting an opinion, SA4 reference | Stronger | All choices concern the same issue. Both readers still identified both keys decisively. Review the passage dependence before considering intake. |

These are four new tasks with one comparator. They reuse four references and cannot replace any V2 outcome. All four drafts were rated easy. They are isolated experiments without production approval.

## Decision

Use the [updated review rules](../../../../agent_prompts/REVIEW.md) and freeze the required operation, response and evidence before authoring more items. Continue targeted hard calibration before scaling the remaining families. Track effort per distinct scenario, first-pass acceptance, difficulty retained and substantive retries. Cost and active review minutes were unavailable here.

This is a small purposive sample from a single private practice collection. It provides no official GED equivalence, learner success rate or production qualification. The separate [unit-rate benchmark](../../../../questionbank/ged_original/MATH_ROLLOUT.md) still has five of twelve verified matches. The conveyor hold and V3 history are unchanged.
