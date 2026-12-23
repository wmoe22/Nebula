# V3 Science · second confirmation · December 12, 2026

## What this checks

In [confirmation 01](RESULTS.md), all six guesses on partially or fully hidden SE6 data matched the revised keys. Each reader could still defend an alternative. Both adjusted examples changed the apparent story. Did the question format reward expecting a reversal?

[Run evidence](../../../questionbank/ged_original/pilots/sci-scientific-evidence/runs/v3-confirm-02/RESULTS.md) · [Frozen brief](../../../questionbank/ged_original/pilots/sci-scientific-evidence/runs/v3-confirm-02/brief.md)

Hold format, skill, tools, hard target and 120 seconds constant. Use different fictional settings. Vary whether adjustment changes the direction. Cross two data interpretations with two judgments about causality. Reviewers receive no indication of the balance. This is a two-case confirmation, with no historical preference pairs or learner scores.

## How to decide

1. Calibrate two independent readers on the historical shortcut examples, then lock their answers to separately shuffled full packets before revealing the keys.
2. Use fresh readers for set 1 alone, set 2 alone and neither. Record viable alternatives, confidence and forced guesses. Test the design separately by withholding the assignment or comparison details. A guess counts as a concern if the reader can explain how the visible information rules out the other answers. Verify proposed counterexamples against all visible quantities.
3. Check that the reader must combine the evidence and evaluate causality. Reject a unique answer from one subgroup, one data set or cautious wording. Keep difficulty separate from skill. Preserve a usable easier item without filling a hard slot.
4. Require both verified originals to pass the targeted checks with no critical failures before recommending expansion. Keep the 12-slot commissioning gate separate. Repair only substantive failures and pause a type if the same cause survives two retries.

## Results

**Keep the revised method for medium practice. Do not expand hard SE6.** Neither original passed. Both revisions passed as medium practice with distinct scenarios. No critical overrides occurred in either round. The two original full readers and the fresh retry reviewer all independently estimated medium demand. No human or learner validation was conducted.

| Test | First submission | First retry |
| --- | --- | --- |
| Full blind answers matching keys | 4/4 | 2/2 |
| Forced guesses matching keys with either or both sets hidden | 3/6 | 3/6 |
| Forced guesses matching keys with the description hidden | 2/2, high confidence | 0/2, low confidence in the causal choice |
| Editorial acceptance for practice | 0/2 | 2/2 |
| Hard slots filled | 0/2 | 0/2 |

The first visible set happened to give the correct direction twice. In the greenhouse question even pooling counts with the wrong weights earned credit. In the classroom question the largest temperature drop pointed to the key. The clearest defect appeared when the study descriptions were removed. Readers could infer the bundled treatment from the answer choices and reject the claim that a fixed difference survived subtraction.

The revisions paired each of two possible effect sizes with two plausible competing factors. The study description specifies which factor changed. The [reader without the description](../../../questionbank/ged_original/pilots/sci-scientific-evidence/runs/v3-confirm-02/repairs/review/design.md) calculated both sizes correctly but chose the wrong factor twice. The author also showed how changing only the hidden observations or the controlled factor changes the key. Those checks give a stronger reason to keep the method than the guess count alone.

The greenhouse choices also allow a numerical shortcut. Both 20-tray successes are even (18 and 8), so both rates are multiples of ten percentage points, as are the rates with denominators of ten. Their equally weighted difference must be a multiple of five, eliminating 2.5 without calculating every rate. This still uses both schedules. The revised answers supply the direction. A learner can earn credit without identifying the reversal independently. The numerical masks also favored a smaller-gap guess, which worked on the classroom task three times. Two examples with different adjustment methods cannot establish reliability across a family. Preserve the failed originals, and keep the [two candidates](../../../questionbank/ged_original/pilots/sci-scientific-evidence/runs/v3-confirm-02/candidates/batches/practice.json) isolated. Neither the held conveyor nor unit-rate status changes.

## Next decision

Move to V3 Math data and probability before spending another round on Science difficulty. Freeze two unfamiliar median cases and two updated-probability cases using the [V2 findings](../v2/RESULTS.md#math--data-and-probability). Test the wrong column, middle row and unchanged denominators. Check the shortest route and grade the response in the app. Retain the existing practice and commissioning rules. A future hard SE6 trial should require a signed comparison without supplying its direction.

## Reproduce

Run from the repository root. The [checker](check_se6.py) reuses the first confirmation’s packet checks and verifies the archived answers by text, the masked introductions and the exact selected versions.

```sh
python3 -B improve/question-generation/v3/check_se6.py
R=questionbank/ged_original/pilots/sci-scientific-evidence/runs/v3-confirm-02
for d in "$R" "$R/repairs"; do
  python3 scripts/ged_bank.py --bank "$d/bank"
  python3 scripts/ged_quality.py "$d/review/ratings.csv"
done
python3 scripts/ged_bank.py --bank "$R/candidates"
(cd mobile && env FLUTTER_SUPPRESS_ANALYTICS=true /home/wmoe/snap/flutter/common/flutter/bin/flutter test --no-pub -r expanded --dart-define=PILOT_BANK="../$R/candidates/batches/practice.json" test/ged_science_pilot_test.dart)
```
