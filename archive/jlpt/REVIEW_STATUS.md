# Review fix status

This is the December 7, 2026 verification snapshot for the [code review](CODE_REVIEW.md) and [UI and UX review](UI_UX_REVIEW.md).

## Working locally

- **Backend and database.** Exam answer keys stay on the server. JWT validation and the Supabase proxy restrict access. Retrying a mock submission or progress sync does not create duplicate records.
- **Mobile.** Mock exams hide the navigation dock, keep **Submit** available, ask before exiting, and preserve answers when scoring fails. The app stores local progress by account. The review also fixed repeated-word exercises, listening controls, and question report retries.
- **Web admin.** The server checks admin access before serving the dashboard. Dialogs preserve keyboard focus, CSV imports can resume after a failed batch, and question lists paginate beyond 1,000 records.
- **Repository tooling.** The review removed the account-wipe script and the public MCP tunnel.

## Verification

All 142 automated tests passed in the review run.

- Backend from `backend/`. `pytest -q` passed 49 tests.
- Mobile from `mobile/`. `flutter test --no-pub` passed 52 tests.
- Web from `web/`. `npm test` passed 33 unit tests, and `pnpm exec playwright test` passed 8 browser smoke tests.
- Embedded PostgreSQL applied migrations `0001` through `0015`. The local database checks covered exam answer access, billing event ordering, and progress sync retries.

## Still open

- Discuss and pilot the [JLPT content-quality benchmark](docs/JLPT_BENCHMARK_PROPOSAL.md). Compare our questions and study materials with official JLPT references and established products.
- The [media generation guidelines](docs/CONTENT_MEDIA_GUIDELINES.md) cover listening audio and images. Production is deferred.
- Install the hosted recovery email template and verify learner password recovery on Android and iOS. [Mobile setup](mobile/README.md)
- Finish the accessibility audit. Check TalkBack and VoiceOver on the lesson feedback and mock navigator, then cover the remaining items in the [UI and UX review](UI_UX_REVIEW.md).
- Apply and verify the migrations on hosted Supabase. Verify progress restore with the same account on two physical devices, including an offline launch.
- Deploy migration `0018` and verify that the free diagnostic, Quick Mock, and Full Mock load against hosted Supabase. A read-only check confirmed that the hosted backend role lacked access to `mock_tests`. The local database check reproduced the denial and verified that both diagnostic and standard exams can create and score sessions after the grant.

## December 9 follow-up

- Mobile now requests saved progress at sign-in or launch. It merges lesson results and question attempts by ID and takes the higher XP and minute totals for each day. A fresh install also restores the exam date and daily minute goal when both were synced. A failed restore leaves local data available and can retry at the next launch or sign-in.
- The mock navigator now gives screen readers each question's position and whether it is current, answered, or flagged. Lessons announce correct or incorrect feedback, label question progress, and respect the system's reduced-motion setting for feedback transitions.
- The backend suite passed 50 tests and the existing Flutter suite passed 58. Embedded PostgreSQL applied migrations `0001` through `0016` and verified the restore data and account isolation. The Flutter suite covers existing flows. The new restore and screen-reader behavior still need device verification.
- The mobile sign-in screen offers learner password recovery by email code. The reset session stays separate from the signed-in learner session. Hosted email delivery and device behavior remain unverified.
- Mobile Settings groups sign-out, account deletion, support and legal links, and subscription status. Configure the published URLs and verify a disposable-account deletion after deploying migration `0017` and the account API. [Mobile setup](mobile/README.md)
- Recent progress is at the top of Practice in both languages. One card shows the accuracy ring, study time, streak, and labeled accuracy percentages for all four skills.

## Mobile release priorities

1. **Protect the first study session.** Verify sign-up, email confirmation, Google sign-in returning to the app, reset codes, and the path to a first completed lesson. Check a real Burmese-language session on a small Android device and an iPhone.
2. **Ship complete assessments.** Review one full learner-facing N5 set against the benchmark. Check that each served item has the stimulus it requires, correct scoring, and useful answer feedback. Keep audio- or image-dependent items out of scored sessions until their media works.
3. **Protect learner progress.** Test offline downloads and relaunch, restore on a second device, account switching, and mock interruption during a call, backgrounding, or failed submission. Make it clear what can resume and what needs a connection.
4. **Finish accessibility and accounts.** Check TalkBack, VoiceOver, large text, Burmese readability, and non-pointer alternatives for writing exercises. Provide a clear account and data deletion path, including an external link for Google Play, and put privacy and support information within reach. [Apple account deletion](https://developer.apple.com/go/?id=ar-ad-support) · [Google Play user data policy](https://support.google.com/googleplay/android-developer/answer/10144311?hl=en-GB)
5. **Verify the release environment.** Apply pending database migrations, prove recovery email delivery, and test purchases and purchase restoration in store sandboxes if Pro ships. Capture app failures and maintain a support route for content reports and lost access.

Existing web admins will need to sign in again after rollout. Legacy mobile progress remains on disk in the original local store. The app does not assign that progress to an account automatically.
