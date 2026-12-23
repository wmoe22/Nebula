# Learning from owner edits

For a requested change in challenge, follow the [difficulty fixer](DIFFICULTY_FIXER.md). Preserve the original export and treat the written note as part of the request.

Use this exercise privately to improve future briefs. Keep task, source, feedback, originality and set decisions unchanged. Editorial predictions have no role in admission or scoring.

## Private practice recommendations

When the owner requests this workflow, lead with individual editorial recommendations. Keep the blind technical votes, the separate preference forecast and bank readiness visible as distinct results. Only a received owner decision counts as their judgment. In this workflow the owner alone assigns difficulty. Leave it blank by default and keep it outside grading and review progress.

Use `recommendation` in [the feedback tool](../scripts/authoring/ged_owner_feedback.py) after independent decisions are locked. Keep sound, direct tasks even when an alternative method is easier than expected. Record a concrete reason for required changes. A repeat alone or another sibling's failure affects bank clearance separately. A shared factual error affects every item it undermines. Do not clear missing essential evidence or convert a predicted Keep into approval.

## Before drafting

Use [question design](QUESTION_DESIGN.md) for the author's short instructions. Ask the coordinator to compare the proposed scenario with earlier work before the author writes the full item. Look for reused situations, decisive measurements, historical episodes and diagram coordinates. Reserve one fresh scenario per independent task or linked set. A change of names or numbers may leave the scenario intact.

For a shared source, identify one job per sibling. Sketch the closest rival for each question. Read the other prompts and choices with the decisive evidence hidden. If they give away the answer, adjust that sibling while the source is still an outline. Repeat on the final set. In an authorized repair preserve good siblings, version the change and recheck the complete affected group.

## Compare editorial judgment after an owner review

1. Save the original export privately. Before showing it to a fresh calibration reader, give the reader only the learner packet and the editorial guidance available before that review. Keep calibration separate from blind grading. Record the model, effort and any prior exposure.
2. Ask for one prediction per neutral label. Use a JSON object such as `{"Q001":{"decision":"Keep","edit":true,"reason":"The passage works. The question asks about an incidental prop. Ask about the action that changes the next scene."}}`. The edit flag means the reader would request a change even if retaining the material. Freeze this file before revealing the export.
3. The coordinator supplies a private JSON object mapping neutral labels to the export's slot IDs. Run the comparison locally. Keep the report private.

```sh
python3 scripts/authoring/ged_owner_feedback.py "$RUN/slots.json" "$RUN/predictions.json" "$RUN/feedback.json" > "$RUN/comparison.json"
```

4. Compare the reasons for every written note, including praise and Keep with requested edits. Check which component the owner wants preserved, what the learner could skip, and the smallest useful change. Review misses on Revise and Remove separately from unnecessary edits. Blank notes supply no rationale. Pending decisions stay outside agreement counts.
5. Save a short lesson with the scope and a counterexample. For instance, identical purpose phrases help isolate a mechanism, but give away the purpose if inferring it is required. Apply the lesson to future briefs. Test it on a later unseen export before claiming improved agreement. A replay using lessons from the same export is practice only.

Report the gap between passing the assigned checks and full acceptance separately. Count each affected slot once, distinguishing direct holds from otherwise clear siblings. Name the specific blocking items so the next author can preserve the rest.
