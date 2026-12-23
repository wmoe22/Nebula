# JLPT N5 release checklist

## What the app supports today

- **Accounts and study goals.** Create an account or sign in with a configured account provider. Set a daily goal, pick an exam date, and adjust the study plan in the app.
- **Free diagnostic.** Take an N5 baseline of up to 20 questions in 15 minutes. See the score and skill breakdown, then return to Today’s Plan. Today’s Plan recommends due review, a weaker skill, or mixed practice.
- **Practice.** Choose Vocab, Grammar, Reading, Listening, Mixed practice, or Kanji Writing. Pick 5, 10, or 15 questions. Use Free time to record answering time without a countdown or Timed to practice within a limit. Both show per-question pacing after the session.
- **Explanations and concept help.** Check the answer in either pace mode. Read the available explanation or, after a missed question, open an English concept lesson and try a fresh question when matching content exists.
- **Mistake review.** Revisit mistakes when they are due. Search the mistake list and filter by skill or review schedule.
- **Guides and vocabulary.** Browse the strategy guides or search the vocabulary bank for Japanese words, readings, and meanings.
- **Mock exams.** Choose a 20-question or 91-question mock when the account has access. Review the skill breakdown, pacing, and missed answers after submitting.
- **Progress and settings.** View recent practice accuracy by skill, track daily plan completion on the device, and change the app language or study goal. Report a question from practice.

These features are implemented in the app. Account creation, the diagnostic, vocabulary lookup, and other online flows depend on the configured backend and published content.

## Finish the content for the first learner test

Start with the questions learners see in the free diagnostic and the three practice sets. Build one complete, reviewed mock before expanding to more forms.

- [ ] **Review each question and answer.** Ask a Japanese reviewer to solve every question in diagnostic set 1, practice sets 38–40, and the first full mock. Check the answer key, distractors, natural Japanese, N5 level, difficulty, and duplicates. Check that each explanation supports the keyed answer and that concepts match the questions used for retries.
- [ ] **Finish Burmese translation.** After the Japanese and English content is stable, translate instructions, explanations, vocabulary glosses, and guides. Have a native reviewer check terminology, tone, and Unicode rendering. Keep the Japanese exam passages, answer choices, and audio in Japanese where the learner is being tested on them.
- [ ] **Produce and verify listening audio.** Record or generate clips from the reviewed Japanese scripts. Check pronunciation, speed, loudness, pauses, and speaker changes. Attach each clip to its question and play it on a phone in both Practice and Mock. The four local source sets each have 24 listening questions and zero audio references. Check the hosted records separately.
- [ ] **Add question images where the answer depends on them.** Prioritize maps, schedules, signs, and picture choices. Confirm rights to use them and prepare legible mobile sizes. The seed already accepts image URLs. Carry them through the learner API and mobile model, then verify image placement, zoom, and loading errors.
- [ ] **Check lesson and retry coverage.** Open the English concept lesson for common misses. Verify that the fresh question tests the same rule with a new prompt. Fill gaps in the vocabulary, grammar, reading, and listening concepts learners miss most.

## Check the learner flow on Android

- [ ] **Run the free learner path against the release backend.** Install the APK on a phone, sign in as a new free learner, finish the diagnostic, see the result, and start the recommended practice. Confirm that eligible older accounts can continue without repeating their baseline.
- [ ] **Check practice and review on a phone.** Cover Vocab, Kanji Writing, both practice pace modes, Review search and filters, and Study tabs. Check listening with headphones, interrupted sessions, poor connectivity, and retry behavior.
- [ ] **Review a full mock as an exam.** Verify section order, section timers, audio playback rules, and the approved question mix. Show raw results or clearly labeled practice estimates until there is evidence to support a JLPT score prediction.
- [ ] **Try it with JLPT N5 learners.** Watch a short first session. Record where learners hesitate, whether they understand their diagnostic results, and whether they can find the next task without help.

## Prepare the release

- [ ] **Verify the deployed backend and its data.** Check the configured HTTPS API, published question sets, media links, report submissions, progress sync, and access for both free and Pro accounts.
- [ ] **Set up the store build.** Replace the current Android label `jlpt_n5_mobile` with the learner-facing app name. Verify the release signing key, application ID, version, and Android App Bundle. Test a purchase and restoration in the store test track if the release includes Pro.
- [ ] **Prepare the listing and support.** Finalize screenshots, the privacy notice and store data disclosures, the support contact, and the process for reviewing reported questions.

## After the first learner test

- [ ] **Add weekly progress.** Show which skills improved, what still needs practice, and when to take the next mock. Use enough recent answers per skill to make the comparison meaningful.
- [ ] **Expand the reviewed bank.** Publish more mock forms and practice questions after the question, translation, and media review process works on the first sets.

Related plans

- [Acely product gap review](acely-product-gap-review.md)
- [JLPT N5 blueprint audit](questionbank/jlpt_n5_blueprints_audit.md)
- [CI and release runbook](../docs/CI_CD.md)
