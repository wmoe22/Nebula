# Nebula product gap review against Acely

## Product decision

Make **Today's plan** the first action learners see in Nebula. A learner with a JLPT N5 date and ten minutes should be able to open the app, see why a task matters, and start it in one tap. Nebula already has much of the machinery for this. The gap is how the diagnostic, practice, mistake review, and mock results work together across days.

This review compares Acely's public product descriptions with Nebula's current repository. Nebula capabilities described here are present in source. Their production availability and learner adoption were outside this review.

## Gaps by learner need

### 1. Know what to study next

Acely sets daily priorities using a learner's baseline, target score, and exam date. It updates the plan as the learner practices and takes mocks. [Acely study plan](https://acely.com/how-it-works)

Nebula stores a goal score, daily study time, and exam date. It has a baseline diagnostic, a weakest-skill shortcut, adaptive weak-spot drills, and a mistake review queue. The missing piece is a single daily plan that schedules these activities, marks them complete, explains the recommendation, and revises it after new results or a missed day. [Practice screen](../mobile/lib/features/home/practice_hub_screen.dart) · [Mock and diagnostic generation](../backend/app/routers/mock_tests.py) · [Mistake bank](../mobile/lib/features/mistakes/mistake_bank_repository.dart)

### 2. Trust the result of a practice exam

Acely advertises full and section-specific mocks, along with score and pacing reports. Nebula already offers short and full mock modes, a countdown, result history, and pacing feedback. Its full mock requests 91 questions and budgets 90 minutes with one overall deadline. The JLPT N5 has three separately timed test sections and two scoring sections. Build section timers, reviewed mock forms with an explicit coverage blueprint, and a result screen that recommends the next drill based on actual section performance. [Acely SAT prep](https://acely.com/sat-prep) · [Nebula mock screen](../mobile/lib/features/mock_test/mock_test_screen.dart) · [JLPT test sections](https://www.jlpt.jp/e/guideline/testsections.html) · [JLPT scoring](https://ns.jlpt.jp/sp/e/guideline/results.html)

### 3. Know whether I am getting ready

Acely markets score estimates and progress reports. Nebula reports skill accuracy and a score labeled as a prediction. The mobile code scales practice accuracy to 180, and the backend uses a heuristic for pass probability. Give learners trends by skill, recent timed-mock results, sample sizes, and a clear explanation of the evidence behind the readiness label. A score forecast needs validation against real exam outcomes before it carries a precise number or guarantee. [Acely progress reporting](https://acely.com/sat-prep) · [Nebula readiness calculation](../mobile/lib/features/progress/readiness_repository.dart) · [Mock scoring](../backend/app/mock_test_service.py)

### 4. Get help when stuck on a question

Acely offers contextual hints, explanations, and follow-up questions. Nebula already has Burmese explanations, authored mini-lessons, and code for distractor rationales and rule-based coaching. I found no interactive tutor conversation in the learner flow. Start with a Burmese hint, an explanation of the selected answer, and a short retry using a different question. Add optional follow-up chat after checking explanation quality. Keep assistance outside timed exam mode. [Acely AI tutor](https://acely.com/ai-sat-tutor) · [Nebula coaching logic](../backend/app/routers/study_hub.py) · [Existing tutor roadmap](../plans/adaptive_study_and_tutor_plan.md)

### 5. Share progress with someone helping me

Acely offers a parent activity feed and a study calendar. I found no equivalent separate portal in Nebula. Test demand from Japanese-language teachers or study groups with a learner-controlled weekly progress summary before investing in a separate account system. [Acely parent portal](https://acely.com/parents)

## What to build first

1. **Today's plan.** Make the free baseline diagnostic the first action and show its results before the upgrade decision. Then offer one task using existing practice and due reviews. Explain why the task was chosen and show how many questions it includes. Record completion for the day.
2. **Weekly progress and mock quality.** Show what improved, what remains weak, and when to take the next mock. Ship separately timed N5 sections and validate listening audio and answer keys on a reviewed set of exam forms. Verify the learner experience in English.
3. **Burmese question help.** Use approved content and wrong-answer explanations to guide a learner to a successful retry. Expand to follow-up questions after verifying accuracy and usefulness.

Build and verify the English N5 experience first. Keep Burmese copy and content changes for a later phase. Defer a parent portal, additional exam levels, and score guarantees until there is evidence of demand or calibration.

## How to measure the first release

- **Activation.** Track the share of new learners who complete their first recommended session. Track diagnostic completion separately so it is clear where people stop.
- **Return.** Track the share who complete another recommended session within seven days, split by diagnostic and starter-session entry paths.
- **Learning.** Track accuracy on fresh items testing the same skill after remediation. Compare practice on new items separately from retries of the same question.
- **Quality.** Before recommending a task, verify that it can open and has enough reviewed content. Track broken links, incorrect-answer reports, and missing listening audio.
