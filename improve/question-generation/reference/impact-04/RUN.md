# Impact 04 execution · 13 December 2026

Both [Impact](PROTOCOL.md) and [calibration](../../reviewer-calibration/PROTOCOL.md) freezes verified at 06:01:03 UTC before dispatch. Calibration pins the Impact freeze, which includes all exact author packets, route rules, rubric, model assignments and scoring thresholds. Historical Impact 02, Impact 03 and repair evidence verified. The three permitted concurrent agent slots were shared between tracks. No paid jobs, PDF access, publication, repairs or bank changes.

## Assignment and handling

[Setup](setup.py) generated identical prompts across the three efforts for each final digit in the [assignment ledger](assignments.csv). Four authors per effort each received two items per subject. IDs starting with m, h and x used medium, high and xhigh respectively. Every assignment used gpt-6.2-sol without inherited conversation. Authors were instructed to use only their own file and local file I/O. Author x0 disclosed reading general repository orientation documents before its brief, with no other items or reference sources. Keep that batch. File access was instruction-based, without an OS isolation audit.

The [panel tool](panels.py) locked all twelve originals before masking. Nine individual JSON objects contained literal line breaks inside strings across h3, x1 and x3. The protocol counts invalid slots as failures but did not specify how to parse a partially readable batch. Before Impact ratings, the coordinator chose strict parsing per object and a permissive reader solely to present the same text to both graders. Each malformed object fails even if editorially sound. No original bytes changed. Report editorial-only and whole-batch rejection separately as post hoc sensitivity checks. The build count describes readable slots.

Each of six panels contained all four subjects and five or six items per effort. Each reader received a neutral stem and shuffled answers only. Both answers and their reasons were hashed before the anonymous key and explanation became available. Same-context follow-ups supplied the [rating instructions](judge.txt). No cross-panel tasks for these readers.

## Checks

The coordinator transcribed operands independently from stems into the private quantities file. [Arithmetic](arithmetic.py) checked 24 Math and 15 other key values including three cooling-material names from manual comparisons. For area roots, positive discriminant square roots were calculated separately. Turnout comparisons use change magnitude with direction checked by reading. Joint probability option counts under the two feasible grids were (2,4), (2,4) and (2,2) in effort order. All four choices survived both marginal bounds in each case. Textual judgment remains necessary. The normalized stem check covers this cohort only. Assigned scenarios and related mathematical structures are development material.

## Replay both studies

From the repository root with both original private folders and original timestamps. Setup and control builders are prospective inputs. Do not dispatch or regenerate originals. The replay uses immutable comparisons for existing artifacts.

```sh
set -e
I=improve/question-generation/reference/impact-04
C=improve/question-generation/reviewer-calibration
for d in "$I" "$C"; do
  sha256sum --quiet -c "$d/freeze.sha256"
  sha256sum --quiet -c "$d/evidence.sha256"
done
python3 -B "$I/verify.py"
python3 -B "$C/verify_controls.py"
python3 -B "$I/score.py" c
python3 -B "$I/score.py" i
python3 -B "$I/report.py"
for d in "$I" "$C" "$I"/../impact-02 "$I"/../impact-03 "$I"/../repair-02; do
  sha256sum --quiet -c "$d/evidence.sha256"
done
make check
```

## Recorded output

Saved author response bytes were 31,279 medium, 32,026 high and 31,212 extra high. The learner packets, solves, keys and ratings occupied 138,770, 41,664, 28,359 and 72,297 bytes respectively. These are file sizes, excluding hidden context and reasoning. Each arm supplied 32 of 96 items across equal-sized panels, so it receives one third of the 24 review turns.

The shared verification checks prompt equality, assignment counts, sibling separation, subject and effort balance, option mapping, solve locks, file ordering and rating coverage. The calibration control test checks eight families. Replay reproduced the decisions and hashes. Repository navigation, brand checks and 125 Python tests passed. Ruff flagged the single-letter path constant I in the frozen setup script (E741). Kept that input unchanged. All other Ruff checks passed. See [results](RESULTS.md).
