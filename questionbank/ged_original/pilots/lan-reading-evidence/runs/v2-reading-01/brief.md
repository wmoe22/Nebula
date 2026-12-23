# Pilot reading evidence in Language Arts

Run one isolated practice pilot for subject `languageArts` and skill `reading-evidence`. Measure reading comprehension through evidence from original informational and literary passages.

## Batch and slots

Submit 6 original drafts in the order below. Use `placement: "practice"` and `status: "draft"`. The mix is 2 easy, 3 medium, 1 hard, with 6 choice. Use original passages with accessible English and preserve meaningful reading demand. Use fresh scenarios and keep any deliberately shared passage identical across linked items.

| Slot | Reasoning task | Difficulty | JSON format | Estimated seconds | Evidence the task must require |
| --- | --- | --- | --- | ---: | --- |
| RE1 | Identify the central idea | easy | `choice` | 60 | Choose the main point of a short informational text from the entire passage. |
| RE2 | Find supporting evidence | easy | `choice` | 60 | Select the detail that directly supports a stated claim. |
| RE3 | Identify the central idea | medium | `choice` | 90 | Distinguish a central idea from a true but narrower detail in a multi-paragraph text. |
| RE4 | Infer from evidence | medium | `choice` | 90 | Infer a character motive, situation, or relationship from details in an original literary passage. |
| RE5 | Find supporting evidence | medium | `choice` | 90 | Choose the strongest evidence for an inference where several options quote true details. |
| RE6 | Infer from evidence | hard | `choice` | 120 | Integrate evidence from two parts of a text to choose an inference about implication, purpose, or character development. |

## Specific review checks

- Record the exact passage lines or paragraph numbers supporting each key. The blind reviewer must be able to locate them.
- Build wrong choices from overbroad inferences, secondary details, and plausible readings the text contradicts or fails to support.
- Control difficulty through evidence integration. Check that outside knowledge or a repeated phrase does not decide a reading item.

Use a distinct passage per slot. RE5 uses competing true details on the same topic whose relevance depends on their context. RE6 requires explaining how a later action changes interpretation of an earlier one. Check whether each half alone suffices. Keep option wording parallel without repeating the key in the prompt. Use no external tools for learners. Include private author notes for evidence, shortest route, plausible errors, and a reusable reading principle in explanations.
