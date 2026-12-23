# GED difficulty estimates

For changes to an existing question, use the [difficulty fixer](DIFFICULTY_FIXER.md). This guide covers estimation and independent verification.

Use one independent blind reviewer (GPT-6.2 Sol, high) for all three judgments on an item. This is part of [ordinary review](REVIEW.md). Record the reviewer, model and effort once per round. Authors can specify the intended decision privately. Keep targets and examples out of the learner packet.

## During the blind solve

Use the shortest defensible solution with the actual choices, permitted tools and visible evidence. Record the answer, route, estimated level and one likely mistake before seeing a reference, target, key or prior opinion. A lucky guess is not a route. Describe a specific wrong inference or step, without predicting how many learners will make it.

| Level | Deciding feature | Math | Language Arts | Science | Social Studies |
|---|---|---|---|---|---|
| Easy | Retrieve a fact or apply a familiar procedure directly | Substitute into a supplied formula | Apply a local agreement rule | Read a labeled measurement | Locate an event on a timeline |
| Medium | Choose a method, connect evidence or infer a relationship | Recover a starting quantity from a percent change | Infer motive from two actions | Connect a trend to a prediction | Link a grievance to a right |
| Hard | Resolve competing explanations or interacting constraints through a strategic choice | Select a feasible model under competing limits and exclude a rival | Weigh conflicting evidence across texts and rebut a rival interpretation | Distinguish two plausible causes using controls and anomalous data | Reconcile conflicting accounts using provenance and chronology |

These examples assume the stated thinking is necessary. A long passage can support an Easy item. Several routine calculations alone do not justify Hard. If a shortcut works, rate that route and report any demonstrated skill bypass separately. Keep time, formal depth of knowledge and response format separate. Rate each sibling independently. For an extended response use the work needed to defend a position with evidence under its rubric.

## After locking the answer

The coordinator supplies a private reference matched on skill, response, evidence and available tools. Choose the match before seeing the estimate. Use the actual item including visuals. The private local sample in `work/ged-gap-analysis/calibration/` helps locate examples. Withhold the sample ratings until comparison is recorded.

The same reviewer records **below**, **comparable** or **above** for the candidate's thinking relative to the reference. Name the decision added, shared or removed. If no suitable comparison exists, record **unmatched** and the missing feature. A comparable Easy question can be appropriate.

Keep one line per revision in the review log, for example

> A12 v1 · Medium · Infer the original amount by reversing a discount · Likely mistake is adding the discount percentage to the sale price · Comparable to [reference ID] because both require choosing the original base.

Request a second fresh blind reviewer only for genuine uncertainty or a disputed route. Preserve both judgments. If unresolved, leave the estimate open. A missing match alone needs no second review.

Estimates guide planning. Bank difficulty remains optional. A missing label or mismatch never affects scoring, repairs, acceptance or batch progress. Keep actual defects under existing review rules. These comparisons do not certify [reference quality](../questionbank/ged_original/REFERENCE_BENCHMARK.md). Later compare predictions with [learner first attempts](../docs/product/GED_PREP_PRODUCT_VALIDATION.md), timing and observed errors, preserving the original estimates.
