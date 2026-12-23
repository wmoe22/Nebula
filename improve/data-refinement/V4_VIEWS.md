# V4 isolated transcription · December 13, 2026

[Offline plan](V4_EVIDENCE.md) · [Source links](V4_LINKS.md) · [Modal run](https://modal.com/apps/wmoe22/main/ap-BQiWjCcptw7E5zbOavwSFT)

## Can a separate reading recover markers and options without rewriting the question?

The owner confirmed available credits for one follow-up. The [launcher](../../scripts/ged_refinement/view_run.py) verified the pinned 17 views (2,166,082 bytes, 12 held starts). It sent role and image only for each task. The [worker](../../scripts/ged_refinement/view_worker.py) used separate JSON schemas and the existing Qwen4 35B A3B deployment. No expected values, question IDs, Markdown or answer book entered the task prompts. A randomized six-digit control passed. All 17 raw choices were saved in order before comparison.

One A100 80 GB function ran with a 900-second limit. Modal generator functions reject an explicit retries setting, including zero. This was caught during local registration and removed before submission. The launcher uses an exclusive reservation and no retry loop. The worker stops after three consecutive unusable responses or before the next call would exceed the time allowance. The control checkpoint arrived at 350.1 seconds, the last reading at 384.9 seconds. The 34.7 seconds of additional work exclude startup. The application stopped successfully. These worker timings do not establish the charge or remaining credits.

## Evidence

Criteria were saved locally after submission and before any response checkpoint. Malformed, truncated, uncertain or empty readings cannot pass. Compare exact digit strings and each option in order under the existing tokenizer. Check all six contexts against the pixels. Keep the original image and every prior conflict. This is repeatability on selected cases with changed evidence and prompts. It does not measure library accuracy or isolate the effect of framing.

| Component | Result | Decision |
| --- | --- | --- |
| Seven clear markers | 7 exact, no uncertainty | Three also have unchanged bodies matching both source texts with no other prior issue. |
| Four lost choice sets | All 15 entries match the earlier ordered tokens. Three sets pass the certainty check. | Keep Science 809 held despite recovering the image-only fraction. The model flagged the set as uncertain. |
| Six contexts | All returned structured JSON, none flagged uncertainty | Retain all visuals. Structure and fidelity require separate review. |

Language 1870, Science 218 and tests 184 warrant independent full-record review first. The [component check](../../scripts/ged_refinement/view_review.py) compares the untouched V3 stem and options against both texts after checking the isolated digit. It creates no composite transcript. Language 6768 still has a text discrepancy. Math 7939 still includes the previous exercise in V3. Science 3096 retains an incomplete reading. Social 3797's fresh three unlabeled entries and digit agree, but the original body lost its choices.

The option images confirm the order for Social 1024, Social 3797 and tests 2712. In Science 809 the fraction is visible and agrees with V2. The native text still lacks it. Preserve the uncertainty flag for the whole set.

### Pixel review after response lock

| Context | Findings |
| --- | --- |
| Science 809 | Prose, question range, subscript, fraction and square were present. The formula was stored in the visual list. |
| Science 877 | Two headers and all four blank rows were intact. Eight selectable entries were put in the visual list instead of the label field. |
| Social 1024 | The graph's year ticks are unreadable in the source image. The transcription omitted them without uncertainty. Seek better source evidence. |
| Social 3704 | All seven numeric rows matched. The four ranking slots and selectable regions were present outside the structured rows. |
| Social 3797 | Timeline labels and legend are present. The visual list is empty and the text alone loses the spatial relationships. Preserve the original spelling and graphic. |
| Tests 2712 | The caption and credit are present. The model asserted a second door label that the pixels do not substantiate. Quarantine the description. |

**Decision.** Retain 43 frozen candidates and 57 holds. No generation or benchmark approvals. No automatic substitution, further paid retry or expansion. The run recovered useful components and exposed unflagged visual gaps. Next, separately encode blank cells, selectable entries and visual locations, then verify the three marker cases against complete pages and shared passages with a fresh reviewer. Use new evidence for any further repair. Count V3 and this targeted attempt toward the per-issue limit.

## Local verification

Use the [paired comparison](../../scripts/ged_refinement/view_report.py) and the pinned response hashes. The following commands are offline. Preserve the reservation. Do not resubmit.

```bash
python3 -m scripts.ged_refinement.view_run
python3 -m scripts.ged_refinement.view_report
python3 -m scripts.ged_refinement.view_review
make check
```

Under ignored `work/ged-refinement/`, keep `v4-views/` (criteria, reservation, control and raw choices), `v4-view-reports/b9b6033d4fcb4f13/` and `v4-component-review/9b61431b3d4bcc6e/`. The latter two are derived editions. The [tests](../../scripts/tests/test_ged_views.py) cover scope, ambiguous glyphs, a failed control, stopping, role schemas, option order, fractions and residual flags. Layout, brand, all 119 tests and Ruff checks on the new files passed.
