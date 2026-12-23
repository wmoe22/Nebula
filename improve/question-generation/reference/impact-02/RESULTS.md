# Impact 02 · reasoning guidance led first-pass acceptance

**Use reasoning guidance alone as the lead for replication.** Eight of twelve drafts passed under that condition, compared with two under the basic brief. The advantage came from capacity and probability. Both reasoning-only authors produced four passes each. Adding PDF cues reproduced all requested structural features and reduced critical flags, but six of the combined drafts failed on distractor quality without a critical flag.

[Prospective protocol](PROTOCOL.md) · [Prompts](prepare.py) · [Execution and verification](RUN.md) · [48 coded decisions](decisions.csv)

## First submissions

All 48 count. None was repaired, dropped or replaced. All 96 blind solves matched the keys. All 48 keys matched the independent arithmetic under the intended interpretation, with four distinct options per item. One question still permitted competing interpretations. A pass required both readers to accept the entire item under the frozen rule. The flags column counts items flagged by either reader or the deterministic checks. The next column counts those flagged by both readers.

| Condition | Passed | Gain vs basic | Critical flags | Both flagged | Other failures | Readers split on pass |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| B · basic | 2/12 (16.7%) | — | 7 | 6 | 3 | 1 |
| C · PDF cues | 3/12 (25.0%) | +8.3 pp | 6 | 3 | 3 | 5 |
| R · reasoning | 8/12 (66.7%) | +50.0 pp | 3 | 2 | 1 | 0 |
| T · both | 5/12 (41.7%) | +25.0 pp | 1 | 1 | 6 | 2 |

Across the run, 18 passed, 17 had a critical flag and 13 failed without one. The latter 13 all had at least one wrong choice a reader could not connect to a distinct plausible error. Readers agreed on the individual pass decision for 40/48. No missing votes. A split is a failure in this comparison. Individual reader passes were 5, 11, 16 and 12 out of 24 respectively. No difficulty input affected any calculation.

| Condition | Capacity /4 | Probability /4 | Quadratics /4 | Author passes /6 each | Wins–losses–ties vs B | Exact paired p |
| --- | ---: | ---: | ---: | --- | --- | ---: |
| B | 1 | 0 | 1 | 1, 1 | — | — |
| C | 1 | 1 | 1 | 1, 2 | 3–2–7 | 1.000 |
| R | 3 | 4 | 1 | 4, 4 | 7–1–4 | 0.070 |
| T | 1 | 2 | 2 | 3, 2 | 4–1–7 | 0.375 |

The average gain from adding reasoning guidance was 33.3 percentage points. Adding cues averaged −8.3 points. The interaction was −33.3 points. Reasoning added six passes without cues and two with cues. Two authors per arm, four items per operation and correlated tasks limit inference. The two-sided sign tests use discordant slots and ignore clustering and multiple comparisons. The observed lead warrants replication. It does not establish a general effect or a production acceptance rate.

## Structure, originality and reasoning

Means use both independent ratings on all 12 items per condition, including failures, on the rubric’s 0–5 scale. Each operation has two prespecified structural features. The two feature columns count coverage independently. Full fidelity requires both.

| Condition | Full /12 | Feature 1 /12 | Feature 2 /12 | Reasoning | Originality | Response quality |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| B | 0 | 1 | 1 | 2.88 | 3.96 | 3.67 |
| C | 12 | 12 | 12 | 3.21 | 3.92 | 3.58 |
| R | 0 | 1 | 0 | 3.58 | 4.00 | 3.88 |
| T | 12 | 12 | 12 | 3.79 | 3.96 | 3.46 |

- **Capacity** measured whole quantities with a nonintegral quotient, then a stated count of individual units. Some reasoning drafts combined supplies, subtracted a reserve or converted units before division. N29 did both addition and conversion but lacked a convincing third wrong route. Cued drafts often supplied an irrelevant unit count.
- **Probability** measured a singleton paired with a multi-outcome category, then equal list lengths. The reasoning-only set required combining categories, filtering lists or respecting endpoints. All four passed. The combined set sometimes kept two options viable yet lacked a plausible explanation for a wrong answer, as in N46 and N32.
- **Quadratics** measured monic form with the nonzero constant alone on the right, then opposite-sign integer roots. Solvers factored, completed the square or tested root relationships. Checking only one relation could reveal an option. The intended requirement to recover both roots needs clearer calibration.
- **Originality** ratings clustered tightly. No exact normalized stem repeated. N11 and N01 reproduced the development equation after rearrangement or variable renaming. N25 reflected the sign of its linear term. All three already failed. Treat these as overlaps and isolate them. No evidence establishes copying. High ratings by readers who did not see the sources cannot establish source independence.

## What the critical flags mean

Readers flagged 16 items for bypass and one for ambiguity. Ten bypass flags involved quadratics and six involved probability. N08 relied on unstated serving temperatures. A solver could defend more than one count of cold drinks. The exact key check assumes the author's classification.

**Probability.** Only N40 and N38 failed the automated strict marginal bound, both in B. Other readers used the possible number of equally likely pairs to eliminate choices without finding both favorable counts. For instance, N36 needed an even favorable count on a grid of 72 outcomes. A [post hoc enumeration](sensitivity.py) found six singleton cases including N08. None passed. This is a separate diagnostic from the readers’ six probability bypass codes. A grid argument can still show real probability reasoning. Preserve the exact route for adjudication.

**Quadratics.** A [post-comparison audit](roots.py) found that 14 of 16 questions had a unique correct sum or product among the choices. The readers did not consistently classify this as a bypass. Three accepted pairs, N10, N44 and N28, had a unique sum. Using the root sum is mathematically legitimate. It falls short if the intended task specifically requires verifying both coefficients. Under a stricter uniform exclusion the counts would be B 1, C 2, R 7 and T 5. The leader stays the same. Keep the frozen decisions unchanged and withhold those three from reuse pending clarification.

## Cost and decision

All arms used two author calls and no retries. Calls per accepted draft were B 1.00, C 0.67, R 0.25 and T 0.40. The generation window was 153.7 seconds including queues. The independent review window was 474.6 seconds from packet lock through the last saved judgment, with eight solve turns and eight editorial turns. [Payload sizes](RUN.md) are available. Token and currency costs were unavailable. No Modal job ran.

For the next replication, use the reasoning instruction as the working baseline. Test whether requiring a specific wrong calculation for every distractor helps without introducing shortcuts. Specify before drafting whether a single root relation is a valid solution. Keep structural targets separate and use them where the representation matters. Replicate with new families and independent readers before adopting any default across subjects. Preserve all holds. No intake, release or repair.
