# Transfer during editorial review · December 13, 2026

Read [the owner's direction](../../../HANDOFF.md), [repair protocol](PROTOCOL.md) and [execution record](RUN.md). This is the repair study for Impact 02, entirely separate from the locked [Impact 03 comparison](../impact-03/RESULTS.md). All original decisions and holds stand. No monetary costs are available. No paid processing, new generation, extra repairs or approval.

## Exact state
 
Panels 0 and 1 have all four locked judgment files (30 of 60 ratings). The remaining four follow-ups j2a, j2b, j3a and j3b were never dispatched. Their original solves are complete and locked. No tasks are still running.

The private sibling directory is `work/ged-reference-repair-02/`. All four authors delivered their one attempt. The 30 unique parents exactly match the rejected set. All four pairs of independent solves were locked before key access. All 60 blind responses matched the intended answer. Independent arithmetic using `inputs.txt` agreed under the intended readings. N46 and N24 trigger the additional count-grid and root-relation checks respectively. These are secondary observations only. No recovery results have been calculated.

## Next steps

1. Verify from the repository root. The final evidence manifest and results do not exist yet. The commands in RUN.md referring to the final manifest are for after completion.

```sh
R=improve/question-generation/reference/repair-02
W=work/ged-reference-repair-02
sha256sum --quiet -c "$R/checkpoint.sha256"
sha256sum --quiet -c "$R/freeze.sha256"
sha256sum --quiet -c improve/question-generation/reference/impact-02/evidence.sha256
sha256sum --quiet -c improve/question-generation/reference/impact-03/evidence.sha256
python3 -B "$R/test_repair.py"
ls "$W"/blind/*.judge.json
```

2. Preserve all existing judgments. Each reader is named j followed by panel and side, e.g. j2a for packet 2a. Use the original reader's follow-up turn if still accessible. Otherwise document the context change and use one independent fresh GPT-6.2 Sol high reviewer per missing judgment with no inherited context. Give each only its own packet, locked solution, panel key and [rating instructions](judge.txt). Do not share other votes, arm, repair history, diagnostics or maps. Never regenerate solves or reveal additional data. The original request format was “Use improve/question-generation/reference/repair-02/judge.txt with your own 2a packet and locked solve, and work/ged-reference-repair-02/blind/2.key.json. Save 2a.judge.json. Concise evidence.” For a replacement specify the exact paths to 2a.json and 2a.solve.json in that same blind directory. Substitute the correct panel and side.

3. Only after all eight judgment files are present, run `python3 -B "$R/analyze.py"` then `python3 -B "$R/economics.py"`. These scripts are prepared but their final aggregation has not run. Verify all 30 parent slots, disagreements and newly reported weaknesses against the private narratives. Keep prior holds N01, N11, N25 and N10, N44, N28 separate from raw editorial passes. The scoring script uses the pinned Impact 03 checks module with extra tests outside primary repair scoring. Preserve unresolved cases in the denominator.

4. Write RESULTS.md in this directory, report the requested economic comparisons and limitations, finish RUN.md, pin all private evidence and scoring scripts with SHA-256 in evidence.sha256 and rerun verification. Update improve/HANDOFF.md, improve/README.md and improve/question-generation/README.md. The Impact 03 results link to the future repair RESULTS.md. Keep the extensive uncommitted workspace intact.
