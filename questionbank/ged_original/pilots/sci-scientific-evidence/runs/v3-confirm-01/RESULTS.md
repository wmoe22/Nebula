# Science · V3 confirmation 01 · December 12, 2026

[Brief](brief.md) · [Original bank](bank/batches/submission.json) · [Private author notes](author-notes.md) · [Validation](verification/validator.txt) · [Checksums](verification/frozen.sha256)

## First decisions

Three of six originals were usable as easy practice. Both readers matched every key with high confidence and independently rated every original easy. No critical overrides. All six intended levels remain open on first review. The lighter demand matters most where the choices let a reader avoid part of the skill.

| Original | Neutral label | Editor / reader letters | Verified answer | Target | AI decision |
| --- | --- | --- | --- | --- | --- |
| SE4A | Q004 | C / A | Drive 6 min, wait 2 | Medium | Keep easy. Arrival alone leaves two trips, charge alone leaves two. |
| SE4B | Q003 | B / C | West 8 L, east 4 L | Medium | Keep easy. Only this pair meets both the 12 L total and the 2 to 1 minimum. |
| SE5A | Q001 | B / C | Equal tile temperatures, faster air can account for loss | Medium | Keep easy. The surface record and separate test settle different questions. |
| SE5B | Q005 | B / B | Five fewer falls explain only part of seven extra hits | Medium | Repair. The options state the decisive difference and one says five explains seven. |
| SE6A | Q006 | C / C | More use on fast days, lower means within flow groups | Hard | Repair. One count and one column suffice. Pooled means and causation are optional. |
| SE6B | Q002 | B / D | Apparent +3°C, corrected −2°C | Hard | Repair. All choices give the corrected magnitude and insulation caveat. |

[Editor packet](review/round-1/editor.json) and [locked answers](review/blind-editor.md) · [Reader packet](review/round-1/reader.json) and [locked answers](review/blind-reader.md) · [Coordinator map](review/round-1/private-map.json) · [Editorial checks](review/editorial.md) · [Ratings](review/ratings.csv) · [Scores](verification/quality.txt)

## What the masks showed

Letters are local to each shuffled packet. [First set only](review/first.json) and [second set only](review/second.json) each left A and D viable for both synthesis items. Both [first](review/first.md) and [second](review/second.md) readers guessed both keys with low confidence. Both suspected a reversal. A different [reader](review/neither.md) with [both sets hidden](review/neither.json) retained all four choices for each, guessed the stream answer and missed the shed answer. The repeated causal clause gave no clue to the key. It also removed the need to assess causality.

With the follow-up removed the same third reader guessed both SE5 keys at moderate confidence. For the tile, equal temperatures appeared three times, but the follow-up could still support different mechanisms. For the conveyor, the choices themselves supplied the five-fall drop. Repeat hits remained possible. This was a response-quality defect, short of a complete bypass.

## Independence and verification

All subagents used GPT-6.2 Sol with fresh contexts, medium for authoring and high for review. The original author received the frozen brief and template. The two full readers first solved [shuffled calibration items](review/controls.json). [Editor](review/controls-editor.md) and [reader](review/controls-reader.md) identified C4’s middle-row coincidence and C3’s final-leader shortcut. C1 needs the fifth observation and C2 leaves three Cedar answers. Both recognized repeated material within calibration only. [Control provenance](review/private-controls.json). The Science packets had independent item and choice permutations. Answers were compared by text before editorial reveal. Masked readers each saw only one incomplete packet and supplied no ratings.

[Flutter](verification/widget.txt) loaded all six originals individually at 320 × 720 logical pixels, found the prompt and choices, tapped each key and verified 1 of 1 correct. This simulation does not establish physical-device reading comfort or learner pacing. The [benchmark](verification/benchmark.txt), [audit](verification/audit.txt) and [15 Python tests](verification/tests.txt) cover historical evidence and tooling.

## First retry

[Scope](repairs/brief.md) · [Three drafts](repairs/bank/batches/submission.json) · [Author checks](repairs/author-notes.md) · [Validator](repairs/verification/validator.txt) · [Widget test](repairs/verification/widget.txt) · [Fresh calibration](review/controls-check.md) · [Packet](repairs/review/round-1/check.json) · [Blind solve](repairs/review/blind-check.md) · [Editorial assessment](repairs/review/editorial.md) · [Ratings](repairs/review/ratings.csv) · [Scores](repairs/verification/quality.txt)

A new author revised three items. The fresh reviewer identified both historical shortcuts and independently matched all three keys. All three passed the same Flutter test. The stream (Q002 A) now asks if the overall and within-flow comparisons agree. A reader can still check a single stratum after reading the overall means. The shed (Q001 C) now requires comparing absolute gaps, 3°C before and 2°C after correction. Each data answer is paired with two competing judgments about the study design.

All six forced synthesis guesses matched. [Set 1 only](repairs/review/first.md), [set 2 only](repairs/review/second.md) and [neither](repairs/review/neither.md) each left two answers per question after causal elimination. The readers provided counterexamples or conditions under which their guesses would fail. Directional expectations remain a risk, especially the expectation that grouping reverses a result. A fresh test should include cases where the comparison survives adjustment.

The conveyor (Q003 B) no longer leaked the five-fall difference. Without follow-up the reader retained all four possibilities and guessed incorrectly. Both author and blind reader independently flagged the difference between a net change and tracking individual boxes. A provisional [explanation edit](repairs/clarification/bank/batches/submission.json) would still leave the question open to that reading. It was an intermediate authoring input only. The [second retry](retry-2/brief.md) addresses the question itself.

## Second retry · conveyor only

[Draft](retry-2/bank/batches/submission.json) · [Author notes](retry-2/author-notes.md) · [Validation](retry-2/verification/validator.txt) · [Phone simulation](retry-2/verification/widget.txt) · [Packet](retry-2/review/round-1/last.json) · [Blind solve](retry-2/review/blind-last.md) · [Mask](retry-2/review/neither.md) · [Editorial decision](retry-2/review/editorial.md) · [Ratings](retry-2/review/ratings.csv) · [Scores](retry-2/verification/quality.txt)

The fresh reviewer initially overlooked a second C2 choice with the same final gap in [calibration](review/controls-last.md). A [letter-by-letter recheck](review/controls-last-recheck.md) established that B and D both fit July before the Science packet was shown. No Science key or earlier verdict was disclosed.

Q001 A compares net totals. One count per box rules out repeat hits, and falls dropped by five while arrivals rose by seven. The masked reader guessed C after assuming every box arrived or fell. The video supplies a third outcome, boxes still on the belt. The full reader verified the unique key. The [private notes](retry-2/author-notes.md) describe C and D in reverse bank order. Bank C combines repeats with an equal drop, D combines repeats with a smaller drop. This correction concerns reviewer documentation only.

Keep as easy measurement and evidence practice. The reader can ignore the workers’ claims and need not evaluate the study limitation. Do not count it toward medium SE5. Stop this scenario after two retries.

## Final disposition

| Slot | Original points | Retry 1 | Retry 2 | Selected use |
| --- | ---: | --- | --- | --- |
| SE4A | 86 | — | — | Original, easy |
| SE4B | 86 | — | — | Original, easy |
| SE5A | 82 | — | — | Original, easy |
| SE5B | 69 | Critical ambiguity | 69, revise | Hold outside candidates. Easy measurement example only |
| SE6A | 67 | 83 | — | Retry 1, medium |
| SE6B | 68 | 84 | — | Retry 1, medium |

**Five distinct candidates, zero approved.** All six assigned difficulty slots remain open. The one critical failure occurred on the first conveyor retry. Aggregate totals cannot identify individual transitions. The second retry clears that ambiguity but misses the assigned reasoning. [Five candidates](candidates/batches/practice.json) · [Validation](candidates/verification/validator.txt) · [Phone check](candidates/verification/widget.txt). The [six-item review fixture](practice-review/batches/practice.json) also includes the held item and passed [validation](practice-review/verification/validator.txt) and [simulation](practice-review/verification/widget.txt). Only difficulty metadata changed from the selected drafts. Keep expected seconds as the original planning estimates. No production edits, intake, human review, release or learner trials.

The [start log](verification/start.txt) records the brief freeze, initial validation and completion of the initial masks. The two retry validations were logged [here](repairs/verification/start.txt) and [here](retry-2/verification/start.txt). From 03:11:50 UTC to the [verification finish](verification/finish.txt) was about 14 minutes including authoring, parallel review, four revised submissions and checks, roughly 2.8 elapsed minutes per candidate. The first draft interval was about 3 minutes 35 seconds. Active author and review minutes, per-agent cost and cost per candidate are unknown. No approved-item denominator exists.

See the [V3 decision and reproduction commands](../../../../../../improve/question-generation/v3/RESULTS.md). The next proposed test is a fresh pair of SE6 comparisons, including one that keeps its direction after adjustment. The unit-rate hold remains separate.
