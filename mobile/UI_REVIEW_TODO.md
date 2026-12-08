# UI Review — Remaining Work

Source review: `UI_REVIEW.md`. Items below are what is **left to do** after the fixes
applied in this session (headers unified on `IosHeader(largeTitle:)`, `ZenTopBar`
deleted, Cupertino-only icons + `flutter_tabler_icons` removed from `pubspec.yaml`,
Study Hub / Paywall / Learn-phase / Kanji / Mock-result strings localized, raw ISO
exam date replaced with `AppDatabase.formatDateKey`, Mock result/intro/history/
question cards converted from Material `Card`/`ListTile` to `SurfaceCard`).

> ⚠️ **Nothing below has been verified yet.** No `flutter analyze`, `flutter test`,
> or `dart format` was run after these edits (Mock Test parenthesis changes in
> particular need a compile check). Verify before building on top.

## 1. Verify the current state (do first)

- [x] `flutter pub get` in `mobile/` (refresh `pubspec.lock` after removing `flutter_tabler_icons`)
- [x] `dart format lib test`
- [x] `flutter analyze`
- [x] `flutter test` — watch `test/hig_design_test.dart` (44pt targets), `test/low_end_layout_test.dart` (320×568 Auth + Practice Hub), `test/mock_test_test.dart`, `test/profile_screen_test.dart`

## 2. Auth screen — `CupertinoTextField` (was in progress, not started)

File: `lib/features/auth/auth_screen.dart:128-149`

- [x] Replace both Material `TextField`s in the `IosGroupedSection` with `CupertinoTextField` (`placeholder` = email/password labels, transparent decoration so the grouped card shows through)
- [x] Email: `keyboardType: emailAddress`, `textInputAction: next`, `autofillHints: [AutofillHints.email]`, `autocorrect: false`
- [x] Password: add show/hide toggle (44×44 `CupertinoButton`, `eye`/`eye_slash`, localized via `showPasswordLabel`/`hidePasswordLabel` — already added to `app_localizations.dart`), `textInputAction: done`, `onSubmitted: _submit`, autofill hint switching on `_isSignUp`
- [x] Add `bool _passwordVisible = false;` to `_AuthScreenState`

## 3. Pull-to-refresh — replace Material `RefreshIndicator`

Files: `lib/features/home/practice_hub_screen.dart:249`, `lib/features/study_guides/study_hub_screen.dart:97`

- [x] Convert each `RefreshIndicator(child: ListView(...))` to `CustomScrollView` with `CupertinoSliverRefreshControl(onRefresh: ...)` as first sliver + `SliverPadding`/`SliverToBoxAdapter` around the existing children
- [x] Set `physics: BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics())` explicitly (required for the Cupertino control to trigger, and makes it work in widget tests without `CupertinoScrollBehavior`)
- [x] Re-run the 320×568 layout test after conversion

## 4. Mock question-navigator sheet chrome

File: `lib/features/mock_test/mock_test_screen.dart:199` (`_openQuestionNavigator`)

- [x] Give the raw `showModalBottomSheet` the same chrome as `showIosSheet`: `backgroundColor: colors.surfaceLow`, top radius 24 (`AppRadius.sheet`), `clipBehavior: Clip.antiAlias`, and a 36×5 grabber handle above the `DraggableScrollableSheet` list

## 5. Practice Hub token pass (radius / borders / margins)

File: `lib/features/home/practice_hub_screen.dart`

- [x] `_ScoreOverviewCard`, `_TopFocusAreaCard`, `_CustomPracticeCard`: replace hardcoded `BorderRadius.circular(20)` and `Border.all(width: 1)` with `AppDesignStyle.of(context).cardRadius` and surface-style-aware borders (match `SurfaceCard` in `ios_components.dart`)
- [x] Screen margins: unify on `AppSpacing.screenHorizontal` (20) — Practice Hub list padding is 16 (`:254`), Study Hub list is 16 (`study_hub_screen.dart:104`), Mock intro is 24 (`mock_test_screen.dart:800`)
- [ ] Optional/deeper: route remaining hardcoded `TextStyle`s (w800 sizes) through `AppTypeScale` so Burmese weight/line-height rules apply everywhere

## 6. Lesson: explanations + touch targets

Files: `lib/features/lesson/lesson_screen.dart`, `lib/features/lesson/widgets/exercise_widgets.dart`, `lib/features/mistakes/mistake_bank_screen.dart`

- [x] Show the explanation on **correct** answers too — currently gated on `!session.isCorrect` (`lesson_screen.dart:727`); change to show `question.explanationMy` whenever non-empty
- [x] 44pt targets: add padded `ChoiceChip`s (explicit `padding` + `materialTapTargetSize`) in Practice Hub `_buildChoiceChip`, Mistakes filter chips, Mock intro mode chips; enlarge the eliminate `IconButton` in `exercise_widgets.dart` (~:136, currently `visualDensity: compact`) to a 44×44 target

## 7. Smaller Material leaks still open

- [x] `lib/features/lesson/question_report_service.dart:110` — note `TextField` → `CupertinoTextField`
- [ ] Decision left open: `ElevatedButton`/`OutlinedButton` are still used for CTAs app-wide (styled iOS-like via theme at `app_theme.dart:1376`). Migrating to `CupertinoButton.filled` was deliberately **not** done (large churn vs. preset button styles); revisit only if the Material look still bothers on device.

## 8. Explicitly not addressed (from review P2)

- [ ] 25 theme presets: contrast-audit each preset (only default light/dark are tested) or lock the default and demote presets
- [ ] No Dynamic Type / 200% text-scale testing; `_ScoreMetricColumn` shrink-to-fit (`FittedBox`) unchanged
- [ ] Floating pill tab bar kept as-is (selected tint was already `colors.primary`); native edge-to-edge iOS tab bar remains an open design decision
