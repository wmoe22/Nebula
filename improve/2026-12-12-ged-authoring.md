# GED question authoring improvements

December 12, 2026

## What prompted the change

The handoff told agents to pick an unfinished prompt even though all 20 had results. Reviewers could also receive an assignment that disclosed the intended difficulty before they estimated it. The [project review](../docs/reviews/PROJECT_REVIEW.md) described the empty main bank. The [pilot audit](../agent_prompts/PILOT_AUDIT.md) adds the separate evidence from 116 isolated drafts.

## Changes and reasons

| Problem | What changed | Expected benefit |
| --- | --- | --- |
| The queue was exhausted | Updated the [handoff](../agent_prompts/README.md) and linked the [production guide](../agent_prompts/PRODUCTION.md). | A coordinator can distinguish a completed pilot, a proposed confirmation and authorized intake. |
| Repair counts hid recurring patterns | Added a [report checker](../scripts/ged_pilot_audit.py) that compares first-pass rows with the log and checks prompt coverage. | Reproduce the 98 editorial passes and 18 repairs without overwriting first-pass evidence. |
| Blind reviewers could see author cues | Updated all 20 prompts and the [generation plan](../questionbank/ged_original/GENERATION_PILOT.md). Added a [packet generator](../scripts/ged_blind_packet.py) and [review procedure](../agent_prompts/REVIEW.md). | Reviewers can solve shuffled questions without keys, original IDs, slot labels or difficulty fields. The coordinator retains a separate mapping. |
| A correct key could reward a shortcut | Updated [frequency tables](../agent_prompts/math/data-and-probability.md), [time comparisons](../agent_prompts/social/interpret-data.md) and [scientific evidence](../agent_prompts/sci/scientific-evidence.md) using actual repair cases. | Catch questions that can be answered without performing the intended reasoning. |
| A pass could obscure missing evidence | The review record separates explanation quality, potential misconceptions, originality, app checks, editorial outcome and learner calibration. | Editors can locate pending checks before considering admission. |

## Verification

From the repository root, run:

```sh
python3 scripts/ged_pilot_audit.py
python3 -m unittest discover -s scripts -p test_ged_bank.py
PYTHONPATH=scripts python3 -m unittest discover -s scripts/tests
```

The audit reconciled all 20 reports. Reviewers rated 16 of 18 repaired items easier than intended. The other two matched intended difficulty but allowed shortcuts. All ten bank, form and packet tests passed. The [packet test](../scripts/tests/test_ged_review.py) checks learner fields, neutral figure filenames, private mapping and overwrite prevention. A separate temporary run built packets from all 116 original items. Local documentation link targets were checked.

## Limits and next decision

The audit used recorded verdicts. No questions were independently re-solved, commissioned, admitted or published. Archived runs are unchanged. The packet generator cannot remove clues inside prose or images. The coordinator must inspect the content and give a fresh reviewer only the learner files.

The next proposed experiment is two new scenarios each for SE4, SE5 and SE6. Measure whether the revised prompts prevent the previous failures. Learner testing and the separate unit-rate benchmark remain open.
