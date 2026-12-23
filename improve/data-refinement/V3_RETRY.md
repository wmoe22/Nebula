# GED crop retries and exponent checks · December 13, 2026

[Baseline](V2_PILOT.md) · [Plan](README.md) · [Modal run](https://modal.com/apps/wmoe22/main/ap-WEFaVjEBikMo3ig4lDfaV4)

## V3 experiment

Does better framing recover previously held questions without losing choices or drifting into the previous question?

Keep the original 26 matching spans and three split proposals. Retry 71 held pilot starts and the separate division exercise. The 23 Math cases in this set each get two renderings, for 95 calls after the image control. They share one model and PDF source. Their agreement measures repeatability only.

The [crop preparation](../../scripts/ged_refinement/retry.py) reads the frozen V2 report. It widens vertical margins, trims whitespace, renders with Cairo and cuts off recognized answer pointers or new directions. Four short continuations from the earlier review are included. The second Math image uses a higher resolution and contrast adjustment. The [launcher](../../scripts/ged_refinement/retry_run.py) verifies the image hashes, exact retry set and size limit. It reuses the original Qwen worker, prompt, control and single A100 function limit of 1,500 seconds. No answer key or expected text enters the prompt.

For comparison, use the original three-way token check on the first reading. Report flags that appeared or disappeared. Keep the additional guards separate. A prior leading number, a dropped set of choices, a disputed digit, or a conflict between Math views prevents a proposal. The original fraction and division discrepancies remain explicit holds. The comparison is conditional on previously failing cases. It does not measure the full library's accuracy or how many previously successful items would regress on a fresh run.

## V4 local verification

The [numeric checks](../../scripts/ged_refinement/math_evidence.py) preserve digits, signs, exponents and blanks. A small integer must be raised and immediately follow one unique larger base before the checker interprets it as an exponent. Superscript Unicode and marked HTML are normalized separately from the V2 score. A new exponent candidate must match the Markdown, PDF coordinates and both Qwen bodies. Any model or validation flag blocks it. Preserve the original notation and source lines for inspection.

The [edge checker](../../scripts/ged_refinement/check_edges.py) found that widening the margin pulled earlier text into Math rows 12167, 6461 and 7939. It restored the initial upper boundary for local follow-up, checked the leading token and kept the original V3 crops unchanged. No further model call uses those tighter images in this experiment.

The [review edition](../../scripts/ged_refinement/edition.py) keeps the extra exercise outside the 100-item denominator. Joined spans keep their unconsumed lines. Proposed records are private development material, with generation and benchmark eligibility disabled.

## Local reproduction

Run from the repository root with the pinned sources, original pilot and saved responses. These commands do not submit work to Modal.

```bash
python3 -m scripts.ged_refinement.retry
python3 -m scripts.ged_refinement.status --retry
python3 -m scripts.ged_refinement.check_edges
python3 -m scripts.ged_refinement.retry_report
python3 -m scripts.ged_refinement.edition
make check
```

The [paired report](../../scripts/ged_refinement/retry_report.py) requires all 95 responses. Under ignored `work/ged-refinement/`, `v3-pilot/` holds immutable retry images and responses. The paired report includes local links to both generations of evidence and all detail views. Keep earlier attempts even if new proposals pass.

## Scoring changes prompted by the retry

Keep these exploratory checks separate from the original score. They were added after seeing responses and need testing on unfamiliar questions.

- The strict comparison requires digits alone. The local marker check also accepts a single trailing period when the exact same digits and period start both source texts. It never restores a hidden digit. Raw readings and original flags stay in the report.
- For unambiguous long-division notation in the Markdown, compare the printed divisor and dividend against the ordered operands in the transcription. Reject reversals, changed digits and unknown layouts. The check only identifies discrepancies. It cannot prove a disputed Markdown value.
- The original question boundaries and private source collection stay unchanged. A matching prefix must also end on a complete source line to enter the consolidated review edition.

## Results

Modal completed all 95 image requests after the visual control. The worker recorded 259.5 seconds through the control and 406.7 seconds through the final image. The latter includes model startup. Neither queue time nor the actual charge is established by this timer.

| Subject | V2 candidates | Additional | Combined | Held |
| --- | ---: | ---: | ---: | ---: |
| Language | 3 | 5 | 8 | 17 |
| Math | 3 | 4 | 7 | 18 |
| Science | 13 | 1 | 14 | 11 |
| Social Studies | 10 | 4 | 14 | 11 |
| Total | 29 | 14 | 43 | 57 |

Eight additional pilot starts met the original text rule on the new crop, including one matching prefix. Two more split proposals passed after the terminal-dot check. Four Math candidates required the separate exponent check. The latter six are exploratory. The consolidated 43 comprise 33 matching spans, six proposed splits and four exponent candidates. None has been cleared for benchmarking or generation.

The primary retry images reduced adjacent-material flags from 19 to two. Strict question-number flags rose from 16 to 25. Eight of the 25 were terminal dots confirmed by both source texts. Seventeen remain unresolved. Four cases lost previously returned choices. New and old incomplete flags each totaled 16, with six cleared and six newly introduced. All four expanded continuations remain held for other evidence or format checks. The blood pressure item recovered option D and the quadratic item recovered all four choices.

Across 23 Math image pairs including the extra exercise, 22 returned equivalent bodies after notation normalization. The two readings disagreed on the first long division. One reversed the operands and one preserved the bracket notation. Both readings of the extra exercise recovered the previously missed leading digit in 28.8. Both also reported incompleteness. Keep both division cases held.

## Private outputs and next test

- `work/ged-refinement/v3-reports/a9f2d7a1cdb3314d/REVIEW.md` links to paired evidence. The JSONL files preserve original and revised readings, conflicting values and checks.
- `work/ged-refinement/v4-review/44ad6cc983009409/` contains `pilot.jsonl`, `candidates.jsonl`, `held.jsonl` and `summary.json`.

The biggest remaining question is whether the printed marker and shared stimulus can be linked reliably without losing choices. Test separate marker and stimulus crops, using the three tighter local crops as regression cases. Keep printed numbering conflicts visible. Inspect alternate response formats and missing chart references before considering the underlying questions complete. Use fresh, previously unseen cases before extrapolating to the larger library.
