# Nebula project review

December 12, 2026 · GED Prep and the shared JLPT platform

**Recommendation — continue development, run a focused Math pilot, and hold the public GED launch.** The software is considerably more mature than the educational product. The most important question is whether learners can solve unfamiliar problems after studying with Nebula.

This review covers the working tree on the date above. Ratings are subjective judgments. The UI assessment is provisional because I reviewed implementation and design materials without a fresh physical-device walkthrough or learner observations.

## 1. Overall assessment

| Perspective | Rating out of 10 | Assessment |
|---|---:|---|
| Product vision | 8.5 | Meaningful problem and audience |
| Software engineering | 8 | Solid foundation with growing complexity |
| System architecture | 8 | Supports substantial expansion |
| UI design | 7.5 | Consistent visual direction |
| User experience | 7 | Thoughtful flows that need learner validation |
| Educational design | 7 | Promising direction, incomplete execution |
| GED content readiness | 2 | Major launch blocker |
| Content management | 8.5 | Strong independent review workflow |
| Security and privacy | 7 | Hosted verification pending |
| Testing and QA | 7.5 | Meaningful automated coverage |
| Maintainability | 6 | Increasing technical and organizational debt |
| Accessibility | 6 | Partial implementation and verification |
| Business readiness | 4 | Pricing and positioning unproven |
| Marketing | 4 | Product identity needs alignment |
| Scalability | 7 | Reasonable technical foundation |
| GED launch readiness | 3.5 | Suitable for private testing |

Overall, I rate the technical foundation **8/10**, product potential **9/10**, current GED maturity **5/10**, and commercial readiness **4/10**. These judgments reflect different aspects of the product and are not calculated averages.

## 2. Founder and strategy

Students may struggle to choose what to study, understand English explanations, afford tutoring, identify weaknesses, or judge readiness. Burmese explanations, independent practice and targeted revision give Nebula a plausible way to address those needs.

The main strategic risk is divided attention. GED, JLPT, an exam engine, editorial tooling, content production, subscriptions and a public website all require ongoing work. Keep Nebula as the parent brand, focus active development on GED, and preserve the Japanese product.

- **Nebula GED** covers Mathematics, Language Arts, Science and Social Studies.
- **Nebula Japanese** can grow from JLPT N5 into later levels when justified.
- **Shared infrastructure** supports accounts, payments, editorial work, progress and the design system.

## 3. Product management

The strongest product idea is helping a learner decide what to do after a mistake. The ideal sequence is practice, identification of a specific difficulty, explanation, guided practice, an unfamiliar follow-up question and a recommendation for the next session.

Three students might miss a percentage question for different reasons. One misunderstands percentages, another confuses the increase with the final value, and a third makes an arithmetic slip. A shared topic label cannot distinguish them. Use answer choices, repeated evidence and targeted follow-ups to decide when to recommend a lesson. Ask a diagnostic question when the evidence is ambiguous.

Prioritize reliable mistake identification, specific feedback, a short lesson, fresh follow-up questions and a delayed check several days later.

## 4. Teaching and educational design

Preserve the separation between practice percentages and official scores, between timed practice and complete mock exams, and between automatically scored items and extended responses. [Question selection](../../mobile/lib/features/ged/practice/ged_set_selection.dart) protects fresh inventory by tracking exposure, related variants, passage groups and reserved questions.

### The Math pilot needs aligned questions

The [validation plan](../../docs/product/GED_PREP_PRODUCT_VALIDATION.md) targets confusion between a starting value and a rate of change. The two [prototype questions](../../mobile/assets/ged/practice_sets.json) tagged for unit rates concern a kayaker’s average speed and the cost of six boxes of pasta. They can test useful arithmetic while leaving the pilot misconception unmeasured.

For example, a learner might see a tank starting with 12 liters and gaining 3 liters per minute, then report 12 liters per minute. Use a second item to establish the pattern. After instruction, change the context and representation to see whether the learner can distinguish the two quantities independently.

| Suggested question metadata | Example |
|---|---|
| Subject and topic | Mathematics, linear relationships |
| Skill | Interpret rate of change |
| Misconception | Confuses initial value with rate |
| Representation | Graph |
| Difficulty | Intermediate |
| Learning objective | Identify the amount gained per unit |
| Prerequisite | Division |
| Recommended lesson | Starting value and rate |
| Follow-up format | Table or word problem |

A good explanation shows why the answer works, why a wrong answer might seem plausible, which principle to remember and how to apply it elsewhere.

## 5. Content production and assessment quality

The [private prototype catalog](../../mobile/assets/ged/practice_sets.json) contains 106 items.

| Subject | Items |
|---|---:|
| Mathematics | 18 |
| Language Arts | 50 |
| Science | 21 |
| Social Studies | 17 |

The repository’s [original GED bank](../../questionbank/ged_original/README.md) contained **zero approved original items** at review time. Public staging correctly stopped because Math had no approved practice items. Keep the reference catalog private.

Measure usable inventory after exclusions. Three Language Arts diagnostic questions share passages with other items. Their groups contain 16 questions in total, all excluded from ordinary fresh practice while protected for the diagnostic. Count independent scenarios and available sets by skill, including the effect of reserved forms and prior exposure.

| Stage | Suggested reviewed original items |
|---|---:|
| Focused pilot | 30–60 |
| Small closed beta | 300–500 |
| Initial commercial release | 1,200–2,000 |
| Mature product | 3,000+ |

These are planning estimates, not official requirements. Adjust them for study duration, passage grouping, skill coverage and assessment reserves. Quality takes priority over volume.

The [editorial workspace](../../web/app/admin/workspace.tsx) supports drafts, specifications, figures, revisions, review and approved exports. The [database migration](../../supabase/migrations/0020_ged_admin_items.sql) enforces independent approval and limits changes during review. Use that workflow for a real batch before expanding it.

## 6. Visual design

The [brand guidelines](../../docs/BRAND_GUIDELINES.md), shared components, typography, theme roles, light and dark modes, navigation dock and automated checks give the app a consistent direction. Keep the visual tone calm and credible for adult learners.

| Screen | Dominant action |
|---|---|
| Practice | Start or continue practice |
| Study | Learn the recommended skill |
| Results | Understand mistakes |
| Review | Correct previous mistakes |
| Profile | Manage preferences |
| Exam | Answer the current question |

### GED mobile UI update

- [Practice](../../mobile/lib/features/ged/practice/ged_practice_page.dart) highlights the recommended topic and gives learners a button to practice or retry it. When there is no recommendation, the diagnostic stands out as the first step.
- [Multi-question practice sets](../../mobile/lib/features/ged/practice/ged_practice_session.dart) show the current question number, set size and progress bar. A border and fill reinforce the selected radio answer.
- [Answer review](../../mobile/lib/features/ged/presentation/ged_tab_pages.dart) separates the learner’s answer and the correct answer from the worked explanation. Burmese labels now cover answer status, explanation headings and the retry action.

Test Burmese line height, clipping, long labels, mixed English and Burmese sentences, mathematical notation, large system fonts, small Android screens, low-resolution displays and dark mode.

## 7. Learner experience

A useful first session lets a learner choose an explanation language and subject, try a short diagnostic, understand the result, learn one concept and solve a new question. Then offer to save progress.

The configured [GED account gate](../../mobile/lib/features/ged/ged_account_gate.dart) currently sends signed-out visitors to authentication. Test a short sample lesson before registration so learners can experience the teaching quality.

Practice now explains why it recommends a topic, including how many questions the learner missed. Test whether naming the specific skill and estimating the time would help learners decide what to do next.

> **Recommended for you**
>
> You answered two questions about unit prices incorrectly. Let’s practice finding the cost of one item. About 4 minutes.

The [practice set chooser](../../mobile/lib/features/ged/ged_app.dart) offers familiar questions when available. If no set is available, **Go to Study** opens the Study tab. It does not select a related lesson. Observe whether learners can find the right lesson or return to an unfinished set without help.

## 8. Software engineering

Keep Flutter, Dart, Riverpod, FastAPI, PostgreSQL, Supabase, Next.js, TypeScript, Python tooling and GitHub Actions. The stack suits the current stage. Strengths include explicit learning state, separate question selection, account-specific progress, saved attempts, failed-save recovery, offline behavior, migrations and release safeguards.

| GED source file | Lines at review |
|---|---:|
| ged_practice_session.dart | 1,184 |
| ged_app.dart | 856 |
| ged_tab_pages.dart | 592 |
| ged_practice_page.dart | 569 |
| ged_study_plan.dart | 567 |
| Entire GED feature | 5,868 |

Several files combine navigation, persistence, session decisions and presentation. As features change, extract domain logic for assessment, progress and recommendations, data adapters for the catalog and sync, and smaller presentation components for practice, study, review, diagnostics, results and settings. Avoid a major rewrite during validation.

The [catalog parser](../../mobile/lib/features/ged/catalog/ged_catalog.dart) uses preview IDs math.8 and math.30 as a fallback for unit-rate classification. Isolate preview assumptions and use explicit metadata for original content.

## 9. Architecture and product identity

| Surface | Current identity |
|---|---|
| [Root README](../../README.md) | JLPT N5 Prep |
| [Default Flutter entry point](../../mobile/lib/main.dart) | GED Prep |
| [Alternative entry point](../../mobile/lib/main_jlpt.dart) | JLPT |
| [Public website](../../web/app/page.tsx) | JLPT N5 |
| Main editorial workspace | GED |
| Backend package naming | JLPT |

Make the audience, build target and destination clear for each product before marketing. A visitor should know which app the website leads to.

Bundled content is practical for reliable offline study. As publication frequency increases, introduce versioned subject packages, incremental downloads, integrity checks, item correction and retirement, progress migration and separate reserved inventory. The goal is to fix questions without requiring a new app release.

## 10. Security and privacy

Positive foundations include Supabase authentication, database access policies, backend-controlled JLPT mock scoring, account deletion, account-specific local progress, independent editorial approval and tests for access behavior.

Before launch, verify hosted policies and migrations, account deletion and password recovery on devices, isolation on shared phones, offline restoration and two-device behavior. Define learner data retention, review analytics collection, verify editorial roles and rehearse backup restoration.

Local GED questions and solutions support offline formative practice. Decide separately how to deliver and score controlled assessments if future results require stronger integrity guarantees. This review does not certify security.

## 11. Quality assurance

| Check performed | Result |
|---|---|
| Backend tests | 52 passed |
| Web unit and component tests | 37 passed |
| GED question bank tests | 4 passed |
| GED form planning tests | 5 passed |
| Brand consistency | Passed |
| Original bank coverage | 0 approved items |
| Public staging in a temporary directory | Correctly blocked |

**98 automated tests passed in the original review.** The full Flutter and browser end-to-end suites remain unverified. Add dedicated GED bank and form tests to [CI](../../.github/workflows/ci.yml).

**GED mobile follow-up.** The targeted Flutter run passed 18 repository tests and two temporary preview checks. One optional science test was skipped because no pilot bank was supplied. A new [regression test](../../mobile/test/ged_practice_page_test.dart) verifies that learners can reach Study from an unavailable topic. Dart analysis of the edited files and `python3 scripts/check_brand.py` passed.

Rendered previews covered Practice, answer review and retry in English light mode and Burmese dark mode. The Burmese preview used a 320 logical pixel width and 145% text scaling. Physical-device checks and learner observations are still pending.

### Real-world test scenarios

- Force-close after answering and restart during timed practice.
- Lose connectivity during sync, switch accounts and use one account on two phones.
- Change timezone, switch languages mid-lesson and increase system font size.
- Exhaust a topic, update the catalog during an unfinished set and reinstall the app.
- Check TalkBack and VoiceOver on question navigation and feedback.

For each approved question, check accuracy, ambiguity, alternate answers, distractors, diagram readability, explanations, translations, accessibility, difficulty and alignment with the intended skill.

## 12. Learning analytics

The primary measure should be the share of learners who solve unfamiliar questions after targeted instruction for a previous mistake. Check again later to distinguish immediate success from retention.

| Metric | What it helps assess |
|---|---|
| Diagnostic completion | Onboarding friction |
| Time to first useful lesson | Speed to learner benefit |
| First practice completion | Approachability |
| Mistake review rate | Engagement with feedback |
| Fresh follow-up accuracy | Transfer of learning |
| Seven-day retention | Voluntary return |
| Delayed skill retention | Lasting understanding |
| Question abandonment | Potential friction |
| Question reports | Possible content defects |
| Free-to-paid conversion | Perceived commercial value |

Collect these observations manually for the small pilot. Document who was eligible for each measure and distinguish fresh attempts from repeats.

## 13. Business and monetization

Test willingness to pay through learner interviews and actual purchasing behavior. Potential sources of value include trustworthy questions, natural Burmese explanations, realistic assessments, personalized revision and offline access.

| Proposed free offering | Proposed premium offering |
|---|---|
| Initial diagnostic | Complete question bank |
| Introductory practice | Multiple mock assessments |
| Basic explanations | Detailed weakness analysis |
| Selected lessons | Personalized study plans |
| Basic progress | Complete offline packs and extended history |

Compare monthly subscriptions with a time-limited option such as a 90-day preparation package. Test demand before expanding billing. Long-term advantages could come from reviewed content, a detailed understanding of common mistakes, trusted assessment and affordable access on everyday phones.

## 14. Marketing and branding

Nebula can support multiple educational products. A possible GED message is:

> **Know what to study next for your GED.**
>
> Practice realistic questions, understand your mistakes, and learn difficult concepts with clear Burmese explanations.

Use the interactive sample approach from the JLPT site. Let a visitor answer a GED-style question, see a tailored explanation, study a short lesson, try a different question and continue in the app.

## 15. Repository and engineering management

The working tree had 174 changed or untracked entries at review time. The root mixes production code, reference books, design experiments, archives, generated assets and plans. Clarify what is active, historical, private and distributable before moving anything.

Keep mobile, web, backend, Supabase, scripts and workflows easy to locate. Separate GED and JLPT banks. Organize documentation by architecture, brand, product, education and operations. Give design materials and private references clear storage boundaries.

Maintain a current architecture overview, active roadmap, development setup guide, content publishing guide and release checklist. Prefer small, independently reviewable commits.

## 16. Strengths to protect

Preserve exposure tracking, reserved assessment inventory, independent editorial review, score transparency, offline study, shared design components and the targeted lesson workflow. The [eight-learner validation plan](../../docs/product/GED_PREP_PRODUCT_VALIDATION.md) is especially valuable because it tests what students actually do after receiving feedback.

## 17. Work to defer

Pause additional exam products, major redesigns, more dashboards, advanced AI tutoring, complex gamification, large-scale generation, infrastructure expansion, architectural rewrites and extensive billing customization. Revisit each when learner evidence or operating needs justify it.

## 18. Suggested 90-day plan

The timing is illustrative. Learning outcomes and content readiness should determine the launch date.

### Weeks 1–3 — Prove the learning experience

Choose one Math skill and define its misconceptions. Create 30–60 original items, independently review them and prepare English and Burmese explanations. Run one complete learning sequence with eight learners. Observe where they struggle and measure performance on unseen questions.

**Success criterion** — Learners apply the concept to unfamiliar problems and can explain their reasoning.

### Weeks 4–7 — Build a credible Mathematics product

Expand high-priority skills, grow the reviewed bank, refine onboarding and recommendations, verify progress recovery and sync, test lower-end Android devices and establish regular content review.

**Success criterion** — Learners voluntarily return and can study independently.

### Weeks 8–10 — Closed beta

Recruit approximately 30–50 learners. Monitor question quality, accessibility, retention, recurring friction and willingness to pay.

**Success criterion** — Learners continue using the product and can explain its value.

### Weeks 11–13 — Commercial preparation

Align website and app identity, define the initial offering, verify hosted infrastructure and privacy workflows, establish support, prepare store listings and test the release pipeline.

**Decision** — Review the evidence and decide whether to launch or continue testing.

## 19. Prioritized improvements

| Rank | Improvement | Priority |
|---:|---|---|
| 1 | Produce independently reviewed original GED content | P0 |
| 2 | Validate learning outcomes with real students | P0 |
| 3 | Align lessons, misconceptions and follow-up questions | P0 |
| 4 | Clarify GED and JLPT identities | P0 |
| 5 | Verify production accounts and progress | P0 |
| 6 | Improve the first-time learner experience | P1 |
| 7 | Establish meaningful learning metrics | P1 |
| 8 | Test Burmese typography and accessibility | P1 |
| 9 | Improve content inventory planning | P1 |
| 10 | Add automated content checks to CI | P1 |
| 11 | Organize the repository and documentation | P1 |
| 12 | Gradually separate large Flutter components | P2 |
| 13 | Introduce versioned content updates | P2 |
| 14 | Validate pricing and payment preferences | P2 |
| 15 | Expand into additional examination products | P3 |

## 20. Final opinion

I would continue investing in Nebula. The editorial infrastructure, assessment design, offline functionality and targeted teaching approach make it worth pursuing. I would hold the public launch until the team can answer one question with evidence.

> Can a student use Nebula for two weeks and become meaningfully better at solving questions they have never seen before?

The most valuable next step is to watch learners use the existing product and see which explanations change their reasoning.

---

**Scope and limits.** This was a repository and documentation review with the checks recorded in section 11. It did not include a live infrastructure audit, external market research, physical-device testing or observed learner sessions. Business proposals, content volumes and timelines are hypotheses for validation.
