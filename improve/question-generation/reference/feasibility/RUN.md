# Feasibility execution · 13 December 2026

Read [protocol](PROTOCOL.md), [A references](SELECTION.md), [B references](DIAGNOSTICS.md) and [outcome](RESULTS.md). Private storage is ignored by Git. No source PDFs or published bank edits. Treat all nominated families as exposed going forward. Preserve original timestamps for sequencing checks.

## Assignment ledger

Every row used gpt-6.2-sol with fork_turns none. Individual agents could access the workspace under instructions to use only their assigned files. Isolation is procedural. IDs and key indices in the private folder are local and zero-based where applicable. No substitutions or retries.

| Context | Reasoning | Input → output within work/ged-feasibility | Turns |
|---|---|---|---|
| reference_a | high | aref → ar, 12 independent solves and error assessments | 1 |
| reference_b | high | bref → br, 12 solves, reference decisions and predicted changes | 1 |
| probe_reference | high | probes → verified, nine diagnostic checks without predictions | 1 |
| direct | medium | brief → direct, 30 alternatives | 1 |
| pool | medium | brief → pool, 100 alternatives | 1 |
| rank | high | brief and pool → rank, ten selections | 1 |
| left | high | original → leftsolve, then bkey → leftjudge | 2 |
| right | high | original → rightsolve, probes → probeanswers, then bkey → rightjudge | 3 |
| panel0, panel1, panel2 | high each | respective panel → solve, then corresponding key → judge | 2 each |

The coordinator selected nominations from archived metadata and compared independent solves to mapped keys. Reference agents received no archived verdicts. prepare.py draws original wording from the preserved maps. Its case lists include exclusions. The private ainclude and binclude lists are authoritative. include.json is an unused duplicate of ainclude. packets.py setup and diagnostic generated the author and evidence packets separately. The freezes bind the decision rules and reference files. The aggregate score script was hashed separately before panel scoring. The A panels operation combines unchanged selected text with the original key and shuffles the options. No reviewer sees two A versions of a parent. The B aided reader received probes only after both original solves were locked. Keys operations followed solve hashes. The replay verifier was added for provenance checks and does not set scoring rules.

## Read-only replay

From the repository root with the local files present, run the [Impact 05 replay](../impact-05/RUN.md) and these commands. Do not rerun packet builders or agent calls.

```sh
set -e
R=improve/question-generation/reference
python3 -B "$R/impact-05-follow-up/test_routes.py"
python3 -B "$R/feasibility/verify.py"
python3 -B "$R/feasibility/score.py" a b
python3 -B "$R/feasibility/overlap.py"
ruff check "$R/impact-05-follow-up" "$R/feasibility"
make check
```

## Timing and limitations

Use UTC filesystem times on 2026-12-13. Freeze-to-output windows include scheduling and coordinator overhead. The common reference packets were saved at 07:22:57, ar at 07:23:57 and br at 07:25:18. Probe copies were made at 07:25:39 and independently checked before the 07:26:12 B freeze. Both reference answers were hashed before comparing them with the source maps. The A freeze at 07:25:00 preceded direct at 07:25:45, pool at 07:27:02 and selection at 07:28:11. Mixed panels were made at 07:28:22, with keys at 07:29:19. The first panel1 dispatch encountered a concurrency limit before any context ran. After a slot opened it ran once. The preliminary verifier stopped at an absent judgment while panels were active. Only the completed replay counts. No author or evaluator output was retried.

A single judgment per version or condition confounds reader differences with treatment. Additional edits cannot be hidden from their recipient. Same-model agreement is not human validation. No provider billing, token totals or learner responses were available. No paid jobs or production operations ran.

Panel0 raised a question about modular elimination during judgment. The coordinator reiterated independent application of the existing rule and checking arithmetic and unstated integrality. No verdict, key change, other panel results or condition information was supplied. This extra coordinator message is recorded separately from the solve and rating calls.
