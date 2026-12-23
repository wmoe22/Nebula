# Math percent-change pilot · 20261211T081737Z

**Six of six original drafts passed the targeted checks.** There were zero critical failures and zero item repairs. Recommend approving one larger, independently reviewed practice commissioning batch. The six pilot items remain isolated drafts, with six distinct candidate scenario families and zero admitted to the main bank.

| Slot | First-pass result | Blind answer | Intended / reviewed difficulty | App or grading check | Repair status |
| --- | --- | --- | --- | --- | --- |
| PC1 | Pass | −15% (entered `-15`) | Easy / easy | Short entry and submission passed. Accepted `-15` and `−15.0%`. Rejected `15` and `-17.6%`. | None |
| PC2 | Pass | 25.0% | Medium / medium | Four independently labeled rows were readable at 320 px. Choice submission passed. | None |
| PC3 | Pass | $250.00 | Medium / medium | Choice submission passed. Applying the 18% increase reproduces $295. | None |
| PC4 | Pass | 800 gallons (entered `800`) | Hard / hard | Short entry and submission passed. Accepted `800`, `800.00`, and `800 gallons`. Rejected `774.74` and `920`. | None |
| PC5 | Pass | 11.0 percentage points | Easy / easy | Choice submission passed. | None |
| PC6 | Pass | 8 percentage points and 25.0% | Medium / medium | Choice submission passed. Both measures were legible in the wrapped options. | None |

The isolated validator found six draft practice items in the requested 2 easy, 3 medium, and 1 hard mix, with 2 short and 4 choice. The independent reviewer solved every item and estimated difficulty from the learner packet before the key and labels were revealed. The private reference chapter was used for editorial calibration. PC2 coincidentally shares a 25% decrease with a calibration item. The reviewer accepted its documented independent origin and the different scenario and row-selection task. [Original submission](bank/batches/submission.json) · [Validator output](verification/bank-validator.txt) · [Blind solves](review/first-pass/blind-solves.json) · [Editorial review](review/first-pass/editorial.md)

Applying PC4’s changes forward gives `800 × 1.15 × 0.80 = 736`. Adding the rates would imply an original amount of about 774.74 gallons, which the scorer rejects. All app checks ran headlessly on the production widgets at 320 logical pixels. Physical-device keyboard behavior and calculator switching remain pending. The difficulty estimates await learner responses for calibration. [App verification](verification/README.md) · [Widget results](verification/widget-results.txt)

The primary Codex GPT-6 author and separate Codex GPT-6 reviewer used default session settings. The recorded authoring interval was 50 seconds after initial orientation. The blind solve took 7 seconds and the editorial pass took 36 seconds, for 43 seconds of recorded review, about 7 seconds per passing distinct scenario. There were zero item retries and one harness rerun once the runner was working. The log also records tooling setup failures. Billed cost and token counts were unavailable. [Author settings and provenance](author-notes.md) · [Repair record](repairs/README.md) · [Original commissioning brief](../../../../../../agent_prompts/math/percent-change.md)
