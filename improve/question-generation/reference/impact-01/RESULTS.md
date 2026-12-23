# Reference impact 01 · December 13, 2026

[Protocol](PROTOCOL.md) · [Recovery decisions](RESUME.md) · [Reference cleanup](../../../data-refinement/README.md)

**Replicate before scaling.** PDF-checked cues produced one more usable first draft than Markdown cues. All of that difference came from one station-assignment question. Both conditions retained two medium drafts. The clearest change was structural resemblance. This experiment varied what the author saw in the brief. Cleaning a private collection alone would leave the usual author input unchanged.

## First submissions

Each condition has six slots, two per operation. All 18 drafts were present. No revisions. All 18 had distinct options, exactly one mathematically correct choice, agreement between the blind solution and key, correct author check values, and a sound rationale. Two failed on a defensible shortcut. No ambiguity or off-task flags.

| Cue in brief | Usable for practice | Usable and medium | Recovered feature | Weak distractors | Critical bypass |
| --- | ---: | ---: | ---: | ---: | ---: |
| Brief alone | 5/6 | 4/6 | 2/6 | 4/6 | 1/6 |
| Markdown | 5/6 | 2/6 | 3/6 | 4/6 | 1/6 |
| PDF-checked | 6/6 | 2/6 | 6/6 | 0/6 | 0/6 |

All eight medium drafts passed. The other ten drafts were rated easy. Difficulty is one independent AI reader's estimate. Weak options alone did not disqualify an item.

Each entry below gives the shuffled label, difficulty and any limitation. A star marks recovery of the specified structural feature. Only the two bypasses failed the practice screen.

| Slot | Brief | Markdown | PDF-checked |
| --- | --- | --- | --- |
| Cable kits | R06 easy, weak | R01 easy, weak | R18 medium ★ |
| Fabric panels | R04 medium | R11 medium, weak | R13 medium ★ |
| Spinner | R03 easy, weak, bypass ★ | R08 medium ★ | R14 easy ★ |
| Stations | R02 medium ★ | R05 easy, weak, bypass ★ | R15 easy ★ |
| Equation 1 | R17 medium, weak | R16 easy ★ | R10 easy ★ |
| Equation 2 | R07 medium, weak | R12 easy, weak | R09 easy ★ |

## What changed

- **Capacity.** Every draft was usable. Only the PDF pair used a proper fractional unit with a nonintegral quotient. Both retained medium difficulty. Each other pair had one medium draft.
- **Probability.** All six sets had four distinct proper fractions and varying denominators even after reduction. The recovered feature could not distinguish the two failures. R03 had only one option strictly below the first event's probability. R05 had only one below the second event's probability. A reader could choose correctly without combining the two events. R08, R14 and R15 allowed bounds that still used both events. R02 required accounting for removal. The Brief pair did not consistently reproduce independence or unequal group sizes. The frozen feature measures the lost option structure only.
- **Equations.** All six passed. The PDF pair recovered the negative constant and mixed integer and noninteger roots with integer options. Both were easy by substitution. The two Brief drafts had fractional options and were rated medium. Substitution legitimately verifies a proposed solution.
- **Distractors.** The reviewer flagged no PDF sets and four in each other arm. This secondary difference merits a second reader. A weak option and a shortcut are distinct outcomes.

The [post hoc diagnostic](diagnostics.py) counted choices below each event probability separately. Only R03 and R05 left one choice by this check. For the draw without replacement, the second event's unconditional probability differs from the conditional factor in the product. Apply this check only where the joint event is strictly less likely than each event alone. It cannot prove the absence of other bypasses.

## Recovery and limits

The owner authorized the restart and independent review. X's six saved drafts passed the completeness check and remained byte-identical. Y and Z were fresh GPT-6.2 Sol medium contexts. The original X conversation and settings were unavailable for independent verification. A fresh GPT-6.2 Sol high reviewer reported no prior exposure. The reviewer received shuffled learner material only, locked answers, exact inputs, reasoning, shortcut judgments and difficulty, then saw remapped keys and rationales. The same reviewer made the editorial decisions without the condition map. The checker used the reader's quantities for exact arithmetic. Interrupted sessions contributed no extra trials.

One author supplied each two-item cell. X supplied the Markdown probability pair, so excluding X as a sensitivity check leaves Brief 3/4, Markdown 4/4 and PDF 4/4 with different operations remaining. This removes the apparent PDF advantage over Markdown. It is an unbalanced subset. The shared output schema also suggested two probability factors in the uncued arm.

A post-lock comparison with the held probes found that R17 independently used the same polynomial as Math 10453 with a different option set and a different listed root. R13 also shares the per-unit fraction and three numerical choices with pretest 557. Neither author received source values. These similarities do not establish copying. Keep both isolated. Under a stricter rule that blocks the exact polynomial collision, Brief falls to 4/6 usable and 3/6 medium. Blocking both overlaps also reduces PDF to 5/6 usable and 1/6 medium. The primary table retains all original decisions.

This is a small exposed Math development screen. No learner study, formal editorial qualification, bank intake, source promotion or Modal job occurred. Agent costs and the original interrupted authoring time are unknown.

## Next test

Freeze new scenarios and new source families. Use multiple fresh authors per operation and condition, with each author seeing only one version of an operation. Separate the effect of repaired reference cues from an explicit instruction to keep at least two options viable under either marginal alone. Require independent blind readers to document a route for each bypass. Report usable medium separately and check overlap before considering reuse. Do not expand reference cleanup for generation quality on this evidence alone.

## Verification

Run from the repository root in the same private workspace. [Packet and arithmetic](check.py), [review locks and aggregation](review.py), [diagnostics](diagnostics.py) and [synthetic tests](test_check.py) preserve prior decisions. The replay requires the saved submissions, blind responses and editorial judgments.

```sh
D=improve/question-generation/reference/impact-01
python3 "$D/test_check.py"
python3 "$D/review.py" results
python3 "$D/diagnostics.py"
python3 "$D/verify.py"
make check
```

The ignored directory `work/ged-reference-impact-01/` contains the three author files, freeze, learner packet, mapping, blind record and lock, reveal, editorial record and lock, per-slot results, summary and two diagnostic files. The final manifest pins those 15 files. Five synthetic tests and 119 repository tests passed along with layout, brand and Ruff checks.
