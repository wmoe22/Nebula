# Independent review of GED items

## Prepare a blind solve

The coordinator keeps the commissioning prompt, slot list, source references, author notes, answer key, any difficulty notes, previous verdicts and reviewer mapping private. Use a reviewer with no inherited author conversation or access to those materials. Record any prior exposure and replace an exposed solver.

From the repository root, set RUN to the isolated run directory. For a repaired bank, use its own bank path and a new output directory.

```sh
python3 scripts/ged_blind_packet.py --production "$RUN/bank" "$RUN/review/round-1"
```

The tool validates the bank, shuffles whole groups and independent items, assigns neutral labels and copies figures with neutral filenames. For each shared group, place siblings in intended array order in one input file. The packet preserves that order with neutral group labels and one-based sequence numbers. Compare the packet with the frozen membership and sequence before release. Keep `private-map.json` with the coordinator. Inspect the learner text, descriptions, option order and images for accidental hints or embedded answers. The tool filters fields but cannot judge what they say. Share **only the contents of learner/** plus the permitted tools and learner-facing response instructions. For essays include the learner rubric without the model response.

Give the reviewer this instruction:

> Solve each question using only the supplied material. Record its label, answer, shortest defensible reasoning, evidence used and any ambiguity. Identify any way to answer without using the apparent skill. For an essay, outline a response and explain how another position could earn credit. For new production reviews also identify one likely mistake and rate the shortest defensible route. Easy requires direct retrieval or a familiar procedure. Medium requires choosing a method, connecting facts or drawing an inference. Hard requires resolving competing explanations or interacting constraints through a strategic decision. Ignore length alone. Stop before comparing with a key.

Save the response before revealing anything else. Only after locking the answer and estimate, have the same reviewer compare the matched reference under the [difficulty guide](DIFFICULTY.md). Keep the neutral mapping for that exact round. A material change requires a new packet and a fresh solver.

## Interpret a shortcut test

The [reference comparison](../improve/question-generation/reference/v1/RESULTS.md) found frequent key matches even when readers lacked the original material. Before blocking a question, name the required operation and show exactly how the reader can avoid it. Distinguish a lucky guess, a useful clue, direct evidence selection and a complete bypass. Cite a credible alternative if any survives. If readers disagree, change one relevant fact while keeping the choices fixed and test whether the best answer changes. Escalate actual bypasses under the existing rubric. Keep the original verdict and any follow-up separate.

For a probability task requiring two events, hide each event in turn and keep the options fixed. Test whether the remaining event alone identifies the key, including by bounding the joint probability. For example, if P(A) is 0.2, only 0.1 survives among 0.1, 0.3, 0.4 and 0.5 for P(A and B). Record a surviving rival for each omission or flag a demonstrated one-event solution as `bypass` even when the key is correct.

For every task, record which facts must be combined and what fails when each is omitted. Keep unresolved disagreements visible. Use the [AI difficulty guide](DIFFICULTY.md) in new production reviews. Bank difficulty is optional. A missing label or a mismatch never affects scoring, repairs, acceptance or batch progress.

## After the reveal

Compare the locked route with the assigned decision. In the existing evidence field, state what the correct answer actually demonstrates. With the decisive fact hidden, explain why a partially informed learner might still pick the closest rival. An option that survives only on paper offers little evidence of understanding. Check the [question design distinctions](QUESTION_DESIGN.md) independently before seeing author notes.

Separate a demonstrated bypass from a useful but shallow distinction. Apply the assigned rubric to the former. For the latter, suggest a specific improvement and explain the extra understanding it would reveal. Keep legitimate easy tasks easy. This adds no score or automatic rejection.

Complete the [evidence and reasoning review](../improve/question-generation/QUALITY_STANDARD.md#evidence-and-reasoning-review) on the same sheet. Compare the observed route with the intended skill only after locking the solution.

| Subject | Test |
| --- | --- |
| Math | Try substitution, estimation and the easiest graph points. Identify the decision that remains necessary. |
| Language Arts | Hide the decisive passage detail and test the strongest rival. Check whether siblings reveal the inference or repeat the same evidence. |
| Science | Change a control, data point or model feature. Identify which conclusion becomes unsupported. |
| Social Studies | Remove provenance, chronology or a map layer. Check whether general knowledge alone settles a source-based task. |


Apply the [existing acceptance rules](../questionbank/ged_original/GENERATION_PILOT.md) and the skill-specific checks. Record the [production comparison](../questionbank/ged_original/REFERENCE_BENCHMARK.md#routine-production-comparison) separately from the difficulty judgment. Apply the [40-point editorial rubric](EDITORIAL_SCORES.md). Complete one record per slot in the run’s editorial notes. Leave the bank schema unchanged.

| Record | Evidence to preserve |
| --- | --- |
| Identity | Run, slot, item ID, revision, neutral label, author and reviewer settings |
| Blind solve | Link to original response and evidence for any disagreement |
| Structural fidelity | Record separately whether the requested structure was reproduced. Identify necessary passage details or visual features and test what happens when hidden. |
| Required reasoning | Easiest valid method, information it needs, result of trying the tempting shortcut |
| Correctness | Key comparison, units, accepted equivalents, alternative defensible answers or rubric evidence |
| Mistakes | For each distractor, likely wrong step and a useful correction. For open answers, test a likely error. Treat a single response as tentative evidence. |
| Explanation | Check accuracy, readable steps, why the method works, a likely error and a principle usable in another context. Record the failing sentence and proposed fix. |
| Originality | Closest prior item or reference, shared reasoning and cues, scenario differences, family assignment |
| App | Screen width, device or simulation, stimulus and controls, submitted answers, actual grading or essay self-review, evidence link |
| Decision | Original verdict, defect cause, revision, retry result and links. Keep schema, editorial, app, intake and learner checks separate. Mark missing evidence pending. |

A correct solution can still fail the skill check. For example, a frequency-table median must require frequencies. Try selecting the middle row without reading its counts. For a time comparison, hide the first period and try eliminating all but one choice.

Compare against earlier runs and the main bank before assigning a new family. Review the sequence of operations, representation, option logic and recognizable cues. A change of names or numbers may leave an existing variant. Keep identical shared material grouped and check placement boundaries with the validator. Document unresolved matches for the editor.
