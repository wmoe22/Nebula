# Reading Evidence V2

**The first prompts improved four control pairs, but neither target reliably required the intended evidence.** The full reviewer preferred V2 for RE1–RE4 and recorded tradeoffs for RE5 and RE6. The necessary changes came from testing what happens when information is removed.

[Brief](brief.md) · [Author notes](author-notes.md) · [Protocol](review/protocol.md) · [Blind comparison](review/blind.md) · [Editorial assessment](review/editorial.md) · [Dimension marks](review/ratings.csv)

## First comparison

A GPT-6.2 Sol author at medium reasoning drafted six practice items. Reviewers used GPT-6.2 Sol at high reasoning in separate contexts. The full reader locked 12 correct answers and paired judgments before seeing the keys. Four of six V2 originals cleared the first editorial screen. The later independent check caught one additional explanation error. No scores were rewritten to reflect repairs.

| Slot | V2 side | First score | Result and interpretation |
| --- | --- | ---: | --- |
| RE1 | 5A | 75 | Preferred. The lending arrangement unifies both paragraphs, although the broadest choice stands out. |
| RE2 | 2B | 76 | Preferred. A report of a night fault directly supports a claim about what morning rounds miss. An easy direct-evidence choice may contain sufficient information. |
| RE3 | 4A | 78 | Preferred. Attendance improved after a scheduling barrier was addressed. A second reviewer flagged an unsupported time-of-day claim in the explanation. |
| RE4 | 3B | 80 | Preferred. The father's earlier refusal helps explain Ana's indirect offer of rest. |
| RE5 | 1A | Blocked | Tradeoff. The volunteer leading borrowers back to the rack signals the answer without context. |
| RE6 | 6B | Blocked | Tradeoff. The ending alone gives the reason for comparing successive prints. |

## Why withhold the passage?

I prepared the first [learner pairs](review/learner/pairs.json) before the author finished editing. The [reconstructed snapshot](review/first-snapshot.json) preserves those learner fields and solutions. The [completed submission](bank/batches/submission.json) clarifies RE2's last sentence, RE4's explanation and RE5's stem, first option and explanation. The first paired preferences apply to the snapshot. The full reviewer documented the changes after reveal. A fresh solver reviewed the later candidate packet independently.

| Reviewer without passages | V1 correct | V2 correct | Decisive cues per version |
| --- | ---: | ---: | --- |
| [Original snapshot](review/masked.csv) | 6/6 | 6/6 | RE2, RE5 |
| [Completed drafts, shuffled options](review/control.csv) | 6/6 | 6/6 | RE2, RE5 |
| [After first repairs](final-review/masked.csv) | — | 5/6 | RE2 only |

The two initial readers each reported four decisive choices, five leans and three guesses across the 12 questions. Neither saw a key. Both used the same model family. Forced-choice success alone cannot distinguish a cue from a guess or predict student performance. RE1 and RE3 deserve closer controls in future batches because both readers favored the broad summary. [Reconciliation](verification/masked-results.txt) · [Reproduce the counts](verification/check_reading.py)

## Revisions

The [first revisions](repairs/bank/batches/attempt-1.json) join the four unchanged items in the [intermediate batch](final/batches/practice.json). The [fresh full reader](final-review/blind.md) and [decision record](final-review/decision.md) establish what changed.

- RE5 now requires matching a new borrower to the correct activity and speaker. The reader without the passage selected A. The full reader correctly selected B. Knowing only newcomer status leaves B and C. Knowing only who observed a loan request leaves B and D.
- RE6 still gave away its answer in the closing dialogue. The final retry tests an alternative that fits the opening only and one that fits the ending only.
- RE3 needed a correction to its explanation. The passage specifies an additional Thursday class but does not establish the same hour.

## Closing decision

Use the [six practice candidates](candidates/batches/practice.json). This batch supersedes the intermediate folder named `final`. The [RE3 explanation](repairs/explanation/bank/batches/revision.json) changes only the unsupported time detail. The [second RE6 revision](repairs/retry-2/bank/batches/attempt-2.json) replaces the printing story with a community theater display. The historical item ID was retained for revision tracking.

Three independent reviewers tested that new question. The [opening reader](repairs/retry-2/review/start.md) found C and D plausible. The [ending reader](repairs/retry-2/review/end.md) could support A or C. The [whole reader](repairs/retry-2/review/whole.md) chose C because the programs establish the venue changes and Mara’s cards invite recollections. The [editorial decision](repairs/retry-2/review/decision.md) supports the key and a medium estimate. The candidate carries medium difficulty and leaves the hard slot open. No third rewrite was commissioned.

[Flutter V1](verification/v1-widget.txt), [completed V2](verification/v2-widget.txt), [first revision](verification/final-widget.txt) and [last revision](verification/candidates-widget.txt) each passed six 320-pixel simulations. These checks load individual passages and choices and submit the keyed answer. The last test preceded the metadata-only change to medium. The [candidate bank validation](verification/candidates.txt) followed it.

Run from mobile with `flutter test --no-pub --dart-define=PILOT_BANK=../questionbank/ged_original/pilots/lan-reading-evidence/runs/v2-reading-01/candidates/batches/practice.json test/ged_science_pilot_test.dart`. Review time and billed cost were unavailable. AI judgments do not establish learner performance. No main-bank admission or publication occurred.
