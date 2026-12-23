# V3 Science confirmation · December 12, 2026

Can the [revised evidence requirements](../../../agent_prompts/PRODUCTION.md) prevent the same shortcuts in six unfamiliar situations? The [V2 Science review](../v2/RESULTS.md#scientific-evidence) found a working two-condition model, a single conspicuous uncontrolled variable and a synthesis task with high reading load. This is a replication on new material. There are no paired wins, losses or ties to count.

[Run and decisions](../../../questionbank/ged_original/pilots/sci-scientific-evidence/runs/v3-confirm-01/RESULTS.md) · [Frozen brief](../../../questionbank/ged_original/pilots/sci-scientific-evidence/runs/v3-confirm-01/brief.md) · [Rubric](../QUALITY_STANDARD.md)

## Decision rule

Keep the choice format, tools, intended difficulty and timing fixed within each task. Change the scenarios. Check each condition separately for SE4, remove the evidence distinguishing explanations for SE5 and withhold each result and then both results for SE6. A masked reader who guesses the key while naming viable alternatives has supplied weak evidence. A repeatable shortcut that uniquely identifies the key defeats the check. Also look for a design cue that lets readers skip reasoning about causation.

Count all six originals. Require two verified keys, both skill checks, all targeted checks and zero critical failures per type before recommending expansion. Report demand separately. Preserve lighter practice and leave the corresponding coverage gap open. Retry substantive failures in isolation and pause after two retries with the same cause. The 12-slot commissioning decision remains separate.

## Original evidence

Both independent readers solved all six originals correctly and rated all six easy. The editor accepted both SE4 cases and SE5A for lighter practice. Each model condition alone left two choices. SE5A required separating warmer air from warmer tile surfaces and using the follow-up to explain water loss. In SE5B one distractor said five fewer falls explained seven extra arrivals. Even without follow-up data, a reader could reject it using numbers printed in the choices.

The two SE6 tasks exposed a limitation in our test. Hiding either set left two viable answers in each case. Both partial readers guessed both keys anyway, citing a possible reversal at low confidence. The full readers found a stronger reason to revise. Every option stated the same causal limitation. SE6A could be solved without the pooled means and SE6B supplied the corrected magnitude. **Check whether the reader has to judge the causal limit as well as use both sets.** Balancing the tone across choices is useful, but repeating the correct inference gives it away.

The original result was 3/6 usable for practice, 0/6 at intended demand and zero critical overrides. SE4 cleared the two-restriction check on both new cases. Its medium demand remains unconfirmed. SE5 and SE6 need fresh confirmation before increasing volume. Reader familiarity with the reasoning patterns and choice elimination could lower AI estimates. We have no learner difficulty or timing evidence.

## Repairs and decision

| Task | Original usable | Final practice | Intended coverage | Decision |
| --- | ---: | --- | --- | --- |
| SE4 | 2/2 | Two easy originals | 0/2 medium | Keep both restriction checks. Reuse the method for easy practice. |
| SE5 | 1/2 | Easy tile original and easy conveyor retry 2 | 0/2 medium | Stop the conveyor scenario. The last version compares measurements and leaves the workers’ claims optional. |
| SE6 | 0/2 | Two medium first retries | 0/2 hard | Retain the revised response design for another small test. Keep hard coverage open. |

The first conveyor retry introduced **one critical ambiguity**. Five fewer falls is a net difference. Seven previously falling boxes could have arrived while two previously unfinished boxes fell. [The editor’s counterexample](../../../questionbank/ged_original/pilots/sci-scientific-evidence/runs/v3-confirm-01/repairs/review/editorial.md) prompted the second retry. It asks only about net changes. The key is now unique, with a narrower skill.

The revised SE6 options cross two possible data conclusions with two possible causal judgments. Each masked reader could reject the overclaims but still had two defensible possibilities. All six forced guesses matched across the three masks. This leaves a real concern about predictable direction, even with explicit counterexamples. The full reviewer needed both evidence sets and judged both tasks medium. One stream stratum still suffices for elimination.

**Do not expand the requested medium and hard mix.** Five distinct candidates passed for lighter practice, three easy and two medium. The sixth is an easy measurement example only. Its second retry scored 69 against the assigned task and remains outside the candidate set. Four revised submissions were reviewed across three scenarios. There were no unresolved critical defects in the selected versions. [Candidates](../../../questionbank/ged_original/pilots/sci-scientific-evidence/runs/v3-confirm-01/candidates/batches/practice.json) remain isolated drafts with only difficulty metadata adjusted. Original times are planning estimates. No human approval, learner calibration, reference parity, intake or release. The unit-rate hold continues. The [six-item review fixture](../../../questionbank/ged_original/pilots/sci-scientific-evidence/runs/v3-confirm-01/practice-review/batches/practice.json) includes the held example for reproducibility.

## Next experiment

Test two fresh SE6 cases with opposite outcomes after adjustment. Have one retain its apparent direction and the other reverse. Keep balanced causal alternatives and the same blind and masked procedure. Use separate readers for partial packets and avoid telling them the pair is balanced. Record whether one subgroup or a familiar reversal guess still suffices. Require the complete evidence and design judgment on both originals before expansion. Leave hard demand open if readers again find a short medium route. For SE5, diagnose how to require the causal judgment before commissioning another variant.

## Reproduction

Run from the repository root. The [archive checker](check.py) verifies hashes, label and choice mappings, full answers by text, evidence removals, ratings coverage and selected revisions. It cannot evaluate a reader’s reasoning. See the [run](../../../questionbank/ged_original/pilots/sci-scientific-evidence/runs/v3-confirm-01/RESULTS.md) for individual verdicts, time and evidence.

```sh
python3 improve/question-generation/v3/check.py
R=questionbank/ged_original/pilots/sci-scientific-evidence/runs/v3-confirm-01
for d in "$R" "$R/repairs" "$R/retry-2"; do
  python3 scripts/ged_bank.py --bank "$d/bank"
  python3 scripts/ged_quality.py "$d/review/ratings.csv"
done
python3 scripts/ged_bank.py --bank "$R/candidates"
(cd mobile && env FLUTTER_SUPPRESS_ANALYTICS=true /home/wmoe/snap/flutter/common/flutter/bin/flutter test --no-pub -r expanded --dart-define=PILOT_BANK="../$R/candidates/batches/practice.json" test/ged_science_pilot_test.dart)
```
