# Impact 05 execution · December 13, 2026

[Fresh protocol](FRESH.md) · [Repair protocol](REPAIR.md) · [Agent ledger](ASSIGNMENTS.md) · [Results](RESULTS.md)

## Order and scope

First replayed [Impact 04 and calibration](../impact-04/RUN.md#replay-both-studies), including previous hashes, controls and repository checks. The archived decisions reproduced. Implemented a common intake path while preparing both cohort designs. The [46-entry freeze](freeze.sha256) verified at 06:36:33 UTC before any author call. It pins both protocols, all first-round packets, assignments, route rules, rubric, scoring, intake, previous evidence references and the adaptive repair policy. All three original repair packet pairs matched byte for byte. Later report and verification scripts summarize the pinned rules. Keep the private directories `work/ged-impact-05/` and `work/ged-repair-05/` local. No originals were replaced or old holds changed.

All contexts used gpt-6.2-sol with no inherited conversation. Each author received one private file. Reviewers received one anonymous packet and the same-context rating turn after solve locks. Auditors received only their anonymous keyed packet and audit instructions. Context separation was enforced through assignments and instructions, without an OS-level access audit. File timestamps include scheduling across the three available agent slots. Durations are overlapping elapsed windows. Provider tokens, compute seconds and monetary costs were unavailable.

## Encoding and recovery

Authors received the same [serializer instructions](submit.txt). The coordinator independently parses raw UTF-8, rejects duplicate keys and verifies field types, four distinct options, a valid answer index and exact slot membership. Only a fully delimited document can enter per-object validation. The permissive boundary scan never fabricates truncated content. Canonical serialization preserves the parsed fields, including line breaks and Unicode. The validation ledgers retain raw hashes, errors, IDs, normalized objects and before/after hashes for escaped controls. Tests exercise missing or repeated slots, missing content, invalid choice sets and mixed validity alongside escaping, duplicate keys, truncation and non-ASCII text.

The previous 96 objects were read from original files, compared with the locked mappings, then checked against shuffled learner wording, choice order, answer permutations, both reader verdicts and the original CSV. Of 87 strictly valid objects, 68 passed editorially. All nine malformed objects round-tripped unchanged as text. Six passed editorially and three needed content repair. This raises the baseline on validated copies to 74/96. Historical scores remain 68/96.

## Interpretation

Each spreadsheet row uses a coded assignment. A fresh assignment concatenates condition and brief. A repair assignment concatenates branch and historical parent. IDs within review packets are local to the stage. The anonymous keys never label authors or conditions. The raw rating files retain evidence and dissent. The mechanical probability test enumerates products with either favorable count hidden, which also enforces both strict bounds. Counts are transcribed from item text separately. Audit concerns receive separate reporting without overriding either vote. Matching tasks share intended structures. No source clearance or learner performance is inferred.

## Replay

Use the original workspace with private data and its original timestamps. Run from the repository root. Check all manifests before replay. Existing evidence must compare byte for byte. No model calls are needed. Historical study replay commands are [here](../impact-04/RUN.md#replay-both-studies).

```sh
set -e
D=improve/question-generation/reference/impact-05
for f in "$D"/freeze.sha256 "$D"/retry.sha256 "$D"/evidence.sha256; do
  sha256sum --quiet -c "$f"
done
python3 -B "$D/test_intake.py"
python3 -B "$D/verify.py"
python3 -B "$D/report.py" fresh repairs audits overlap
sha256sum --quiet -c "$D/evidence.sha256"
for d in "$D"/../impact-02 "$D"/../impact-03 "$D"/../repair-02 "$D"/../impact-04 "$D"/../../reviewer-calibration; do
  sha256sum --quiet -c "$d/evidence.sha256"
done
ruff check "$D"
make check
```

The [assignment and panel script](study.py) uses plan f and plan r before the first freeze. After all author responses in each stage, prepare locks original files and generates masked panels. The key operation checks the pair of solve files and saves their lock before writing the key. The grade operation checks and locks judgments, then writes decisions. The s plan depends on the r decisions and was frozen in [retry.sha256](retry.sha256) before author dispatch. The audit operation groups the carried, fresh and successful repair outputs. [Verification](verify.py) replays these steps, confirms panel isolation and timing, and checks audit membership against accepted IDs. [Reporting](report.py) derives counts from saved decisions. A replay does not reproduce the stochastic author or reader calls.

## Verification outcome

The three intake tests, 96-row historical crosswalk, fresh assignment balance, repair eligibility, answer-key masking, timing and audit membership checks passed. The 19 author calls comprised eight fresh, six first repair and five second repair contexts. Sixteen independent reviewers supplied 296 solves and 296 editorial ratings in 32 turns. Thirteen other contexts audited 174 records. No missing responses or model substitutions. No protocol change or replacement draft. Timing is reported in [fresh](FIRST_PASS.md) and [recovery](RECOVERY.md) results. Hash replay preserved all coded decisions and private evidence. The prior studies, Ruff, repository navigation, brand checks and 125 Python tests passed.
