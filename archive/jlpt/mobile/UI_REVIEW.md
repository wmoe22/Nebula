# Mobile UI Review — JLPT N5 (`mobile/`)

**Verdict: 7/10 as an iOS skin.** The grouped-list / sheet / haptics language reads unmistakably iOS, and the design-system bones are real. What holds it back is consistency: four different headers, three icon families, and Material controls leaking through in the core flows. Reviewed from code (`lib/`, tests) — no device screenshots in the repo (`dark.png`/`exampletheme.jpg` are palette studies).

## What's working

- **A genuine HIG foundation, not a coat of paint.** `lib/core/theme/hig_tokens.dart` mirrors iOS type sizes (Large Title 34, Title 2 22, Body 17, Footnote 13), a 44pt touch-target token, 20pt screen margins, and `lib/core/theme/app_theme.dart:1229` forces `TargetPlatform.iOS` with Cupertino page transitions + `CupertinoScrollBehavior` on every platform.
- **Grouped surfaces feel like Settings.** `IosGroupedSection` (`ios_components.dart:83`) gets the details right: 0.5pt hairlines, 16pt-inset separators, uppercase 12pt section headers, chevron affordance in `IosGroupedRow`.
- **Sheets & pickers are properly iOS.** `showIosSheet` has the 36×5 grabber, keyboard-inset handling, and 24pt top radius; the date picker is a real `CupertinoDatePicker`; dialogs are `CupertinoAlertDialog`.
- **Feedback is native-feeling.** Top pill banner with blur (`ios_feedback.dart`), haptics on nearly every tap, `IosHaptics` abstraction.
- **Burmese is treated seriously.** Line heights 1.55–1.65, letter-spacing zeroed, weight capped at w400 (`hig_tokens.dart:157`) — most apps skip this entirely.
- **Lesson screen is the strongest screen.** Modal-style nav bar with ×, inline progress, timer pill; bottom check/feedback bar with `AnimatedSwitcher`; option tiles have animated selected/correct/error states, and the long-press strikethrough "eliminate" (`exercise_widgets.dart:99`) is a genuinely good exam feature.
- **Accessibility is tested, not aspirational.** `test/hig_design_test.dart` asserts 44×44 targets and WCAG contrast; `test/low_end_layout_test.dart` verifies 320×568.

## Problems, by severity

### P0 — Consistency breaks the illusion

1. **Four headers.** Practice uses a plain 28pt editorial title (`practice_hub_screen.dart:336`), Profile/Mistakes use `ZenTopBar` with a 40pt logo, Study Hub/Mock use `IosHeader` (22pt), Lesson/Onboarding use a real `CupertinoNavigationBar`. Native iOS has one pattern (large title collapsing to inline on scroll); none of yours collapse, and adjacent tabs shouldn't feel like different apps.
2. **Three icon families.** Cupertino (tab bar, Profile), Tabler (Practice Hub, Study Hub), and Material `*_rounded` (Lesson trophy/feedback, Paywall, Mock flag/grid, exercise strikethrough). SF Symbols vs. rounded Material shapes are noticeable side-by-side in the same screen.
3. **Material controls in core flows.** `ElevatedButton`/`OutlinedButton`/`ChoiceChip`/`ActionChip`/`ListTile`, raw Material `Card` throughout Mock Test results (`mock_test_screen.dart:459+`), Material `RefreshIndicator`, and a Material `PopupMenuButton` in Mistakes. Auth uses plain Material `TextField` with floating labels inside a grouped card (`auth_screen.dart:128`) — neither iOS grouped field nor Material done properly, no password visibility toggle, no text-input actions/autocomplete.
4. **Unlocalized English islands.** The "Study Hub" tab label is hardcoded (`main_tab_shell.dart:131`), and Study Hub, the Lesson learn-phase (Previous/Next Card), Paywall, and Mock results are English-only. In Burmese mode this breaks the surface immediately. Same category: exam date rendered as raw ISO string in the study-plan sheet (`practice_hub_screen.dart:90`) instead of the formatter used elsewhere.

### P1 — The token system is bypassed where it matters most

- `AppTypeScale`/`AppRadius`/`AppSpacing` are defined, then ignored in the biggest screen: Practice Hub hardcodes `BorderRadius.circular(20)`, 1pt borders, and raw `TextStyle`s with w800 — which also overrides the Burmese w400/line-height intent. Screen margins drift between 16/20/24 across screens. Switching to a "Sharp" preset (6pt cards) leaves Practice Hub cards round; the theme system only half-applies.
- **Tab bar is halfway between systems.** The floating blurred pill (`main_tab_shell.dart:70`, blur 20) is actually closer to the new iOS "glass" style than classic HIG — defensible — but the selected state is a grey fill + heavier weight rather than a tint, and 5 labels at 11pt will truncate Burmese tab names on narrow phones (untested; the 320px test doesn't mount the tab shell).
- **Feedback asymmetry:** explanations only show when the answer is *wrong* (`lesson_screen.dart:727`). Correct answers teach nothing.
- **Small targets:** `ChoiceChip`s (~32pt) and the compact eliminate `IconButton` fall below your own 44pt token.

### P2 — Scope creep diluting the iOS identity

- **25 theme presets** (Light/Dark/Colour in Profile) including serif typefaces and full-bleed cobalt/carmine fields. Fun, but: huge QA surface, only the default light palette is contrast-tested, and serif presets instantly break the SF-like feel. Consider locking the default and demoting presets to an explicitly "fun" mode.
- Default light palette is warm paper (`#F9F8F4`) and dark primary action is near-white — a fine brand choice, but it's *your* system wearing iOS chrome, not stock iOS (`systemGroupedBackground` grey, blue tint). Own that decision or move closer.
- Light-mode `streakOrange` is darkened to `#8F5A00` for contrast — it will read brown/olive, not flame-orange, in Top Focus and weak-skill bars.
- `showIosConfirmDialog` exists but Sign Out (`profile_screen.dart:469`) fires immediately with no confirmation.
- Mock's question navigator uses a raw `showModalBottomSheet` (no grabber, different radius) instead of `showIosSheet`.
- No Dynamic Type / large-text testing; `_ScoreMetricColumn` uses `FittedBox` shrink-to-fit, which silently shrinks instead of reflowing.

## Suggested fix order

1. One header component for all tabs (large-title style); reserve `CupertinoNavigationBar` for modal flows (Lesson, Onboarding).
2. Icon audit: Cupertino only, delete Tabler/Material imports outside achievements.
3. Swap the worst Material leaks: `CupertinoTextField` (Auth), `CupertinoSlidingRefreshIndicator`, `CupertinoButton.filled`, `SurfaceCard`/`IosGroupedSection` instead of `Card`/`ListTile` in Mock results.
4. Localize the hardcoded strings; route Practice Hub through `AppTypeScale`/`design.cardRadius`; pick one screen margin.
5. Decide the tab bar's identity (native edge-to-edge bar *or* committed floating dock), fix chip/icon-button targets to 44pt, show explanations on correct answers too, and confirm-before-sign-out.

The foundation — tokens, grouped sections, sheets, haptics, Burmese handling — is better than most "iOS-look" Flutter apps. It mostly needs a consistency pass, not a redesign.
