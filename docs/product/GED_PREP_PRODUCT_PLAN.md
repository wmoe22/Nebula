# GED Prep product plan

**Implementation plan.** The current app is a working prototype that makes the learner journey visible. The public product will use a large, original, in-house question bank. The 106 bundled prototype questions helped exercise the interface. Their count is not a launch target, and the book-derived material is for the prototype only.

The learner should be able to answer three questions after a session. What did I struggle with? What can I practice next? Can I solve a fresh problem using the same skill?

## Current implementation scope

1. Inventory the omitted prototype questions against the PDF. Show their subject, number, source page and missing reference or component in a visible placeholder. Keep these slots outside scoring, coverage denominators, diagnostics and timed practice.
2. Remove daily minute goals, clarify progress and timing labels, preserve the dock, and improve the path into relevant practice.
3. Prepare local exposure-aware selection, saved sessions and shortage handling. Clearly identify the device scope until account synchronization has been verified.
4. Deliver a generation handoff with machine-checked authoring metadata, original-source and independent-review requirements, coverage reporting and a public catalog gate. Do not generate questions or build an APK in this pass.
5. Full-length forms, instructional pilots and public rollout depend on reviewed original inventory. Validate each form against its subject blueprint and official timing before offering it.

## Generation handoff

- In the private preview, expand **Incomplete questions** under a subject to find 64 omitted positions. Each entry names the source PDF page and the missing component. The 106 playable questions continue to drive progress and scoring.
- Ordinary practice offers untimed sets of up to 5, 10, or 20 questions with pacing feedback. Timed subject practice offers up to 10. The app shows the actual available size, preserves shared references, labels familiar-item review and saves interrupted assignments on the device.
- Start commissioning with the in-house unit-rates batch, including two independently reviewed scenarios for the post-lesson check. The app uses existing unseen items for that check and reports shortages. [Authoring guide](../../questionbank/ged_original/README.md)
- Plan full forms using the approved reserve pool and explicit blueprints. The planning tool verifies the published time budgets and highlights missing assignments. A full-test experience still needs the section, break, calculator and formula-sheet flow verified with a completed form. [Form planning guide](../../questionbank/ged_original/FORM_PLANNING.md)
- Account exposure sync has an append-only Supabase migration and is best effort until verified across two devices. Assignments and answers are device-local. Keep the device-scoped freshness wording and verify offline recovery, row-level ownership and notification delivery before launch.

## 1. Clarify the experience in the existing app

- Remove the daily minutes goal from Profile, Study Plan, and reminder messages. Existing learners should keep their progress, exam date, score goal, and notification preferences. Replace already scheduled messages that mention the old minutes goal.
- Keep opt-in study reminders at the learner’s chosen time and the exam countdown at 30, 14, 7, 3, and 1 day before the saved date. Tapping a reminder should open an appropriate practice activity. If two reminders coincide, present one useful prompt.
- On a first visit, offer a short diagnostic and a direct subject-practice option. On a return visit, lead with a specific next activity and the reason for it. For example, “Practice unit rates. Last time, you calculated rides per dollar when the question asked for dollars per ride.”
- Label progress according to what it measures. Show “8 of 18 tried” for coverage, and “5 of 8 correct” for accuracy when all eight are scored. Show skipped and self-reviewed responses separately. Keep official subject scores distinct from in-app results.
- Use “Timed subject practice” for the current shortened sets. Introduce “Full practice test” as each subject gains a complete, reviewed form. Let learners choose ordinary practice by subject, skill, or set size without committing to a daily target.

## 2. Build one bank for practice and assessment

Author original questions, passages, charts, diagrams, answer keys, and worked explanations in-house. Give every item a stable ID and record its subject, skill, estimated difficulty, response format, expected time, shared passage or scenario, and review status. Group close variants so changing numbers or names does not make an exposed problem count as fresh.

Build a coverage map for each subject and use it to commission items. Count independently reviewed items and distinct scenarios per skill. A large total can hide a shortage of geometry diagrams, science experiments, or paired arguments. A second reviewer should solve each item before seeing the key, check plausible alternate answers, and verify that the material works at phone size. Ship from an approved original-content catalog with a release check that excludes the prototype import and book-derived assets.

### How sets should work

1. **Ordinary practice** favors new items for the chosen skill. A clearly labeled mistake-review activity deliberately revisits previous items. Explanations can then lead to a different problem testing the same skill.
2. **Fresh practice sets and full tests** select from eligible items using a subject blueprint that specifies skill mix, difficulty range, formats, timing, and passage groups. Reserve enough inventory for these sets so heavy practice does not exhaust a learner’s future tests.
3. **Track exposure when the learner sees the question.** Count items opened in diagnostics, lessons, practice, reviews, and earlier tests, including questions skipped or abandoned. Exclude exposed items and close variants when promising a fresh set. Keep intentionally grouped questions from one passage together within a form.
4. **Keep an assigned set stable.** Reopening a session restores its questions, order, answers, and timer policy. A signed-in learner’s exposure history should follow the account across devices. An offline device can use a previously reserved set. Until history can be reconciled, describe freshness only to the extent the app can verify it.
5. **Handle shortages honestly.** If the bank cannot produce a fresh full test with the required coverage, offer a shorter fresh set or a labeled review set. Never silently recycle questions into a test advertised as unseen.

Test the selection rules with a new learner, a heavy user, a skipped question, an interrupted test, a near-duplicate item, and a learner switching devices. The launch criterion is the number of complete, distinct forms the team can reliably deliver for each subject after realistic practice usage.

## 3. Make full tests credible

Use the official subject durations: Math **115 minutes**, Reasoning Through Language Arts **150 minutes**, Science **90 minutes**, and Social Studies **70 minutes**. Follow the published section, break, and calculator rules for each form. The 45-minute extended response is inside the RLA total. Build and test the relevant tools and response formats, including charts, formula sheets, calculator access, and interactive questions. Applying an official timer to a short prototype set would give learners a misleading pacing experience. [Official GED subject formats](https://www.ged.com/about-test/test-subjects.html)

Report raw practice accuracy, pacing, unanswered items, and skill-level evidence. For essays, provide an annotated rubric, contrasting sample responses, and a revision task. Avoid estimating an official scaled score or pass probability until there is evidence for that interpretation. Learners seeking an official readiness estimate can use GED Ready. [GED Ready](https://www.ged.com/study/ged-ready.html)

## 4. Prove that feedback improves learning

Start with the existing unit-rates path. A learner misses a problem, sees why the units are reversed, works through an example, and attempts two unseen questions without hints. Repeat with a second Math skill, then adapt the pattern to interpreting a science chart, evaluating a historical source, and revising an argument. Test Burmese instructional support with Burmese-speaking learners while preserving the English reading demands of exam practice.

Use the existing eight-learner pilot to compare what learners would study unaided with what they choose after feedback. Record whether they explain the mistake, choose relevant practice, solve fresh questions, and return for another session. Count and investigate cases where the recommendation sends someone in the wrong direction. Use these results to decide which lessons to author while work on the larger bank continues. [Pilot protocol](GED_PREP_PRODUCT_VALIDATION.md)

## Delivery order

1. **Fix the learner-facing promises.** Remove the daily goal, update reminders and labels, clarify the first action, and verify the topic-feedback-to-practice flow on a small phone.
2. **Deliver one complete Math example.** Author and review an original skill cluster, track exposure, generate a fresh set, and run the feedback pilot. Use it to establish the authoring and review process for the rest of the bank.
3. **Expand by blueprint.** Commission the four subject banks, implement the missing response formats, and test saved progress and exposure across restarts and devices.
4. **Release full tests subject by subject.** Verify duration, sections, tools, scoring, accessibility, and fresh-set availability. Public builds should contain only approved launch material.

Before setting a launch bank size, decide how many unseen full forms a learner should be able to take per subject after ordinary practice. That product commitment determines how much material to commission and how much to reserve.
