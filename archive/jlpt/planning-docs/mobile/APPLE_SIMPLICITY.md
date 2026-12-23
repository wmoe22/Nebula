# Apple Simplicity — What to Remove / Simplify

Goal: keep the UI simple like Apple's — **one primary action per screen, flat grouped lists, system colors/fonts, and no decoration that doesn't carry information.**

## Delete entirely (biggest wins)

1. **All 25 theme presets.** This is the #1 anti-Apple thing in the app. Apple apps don't offer themes — they follow system light/dark. Delete `kThemePresets` (~490 lines in `app_theme.dart`), `design_taste_presets.dart`, the custom-theme notifiers, the Appearance picker sheet in Profile, and per-preset Google Fonts (Geist/Fraunces/serifs…). Keep: system light + system dark, one font for Latin, MasterpieceUniRound only as Burmese fallback. Probably ~1,000 lines gone, and every screen suddenly looks consistent — while you're at it, the radius/button-style variants (`Sharp/Soft/Round`, pill/solid/tonal) die too.
2. **Duplicated stats.** Predicted score + goal + days-left card on Practice Hub, readiness % card on Profile, skill bars on *both* Hub and Profile, streak/XP/minutes strip on Hub *and* a stats card on Profile. Apple Fitness shows the summary in one place. Keep it on Home; Profile becomes just account + settings rows.
3. **The streak/XP gamification layer** (flame icon, sparkles, XP numbers) — pure Duolingo cliché. If you keep anything, keep a plain "3 day streak" text row. Same for the 80pt trophy on lesson-complete: replace with a simple checkmark + score line.
4. **The "Adaptive Exam Coach" card** on Study Hub — brain/sparkles icon, habit bullet list, weak-concept chips, two CTA buttons. That's three features in one card with AI-marketing naming. Study Hub should be boring: search field + plain grouped list of vocab/guides.

## Replace with the plain native version

5. **Floating pill tab bar → standard tab bar.** The blurred floating dock with pill-selected state is an iOS-26/Duolingo copy. Native = edge-to-edge, translucent, hairline on top, selected = tint color only. Cheaper to render, too (no `BackdropFilter` blur).
6. **Cards everywhere → grouped rows.** Practice Hub stacks five bordered/shadowed cards before the user reaches content. Apple-style: score as a plain large number (no card), Top Focus as one grouped row with chevron, skill bars in one grouped section. Also delete `SurfaceCard`'s 3px **gradient accent strip** — that's a decoration cliché with zero function.
7. **Chips → segmented controls / picker rows.** Skill filters, question counts, modes, goal minutes, goal scores — all border-and-fill `ChoiceChip` wraps (Material cliché). You already use `CupertinoSlidingSegmentedControl` in Onboarding; use it everywhere, or a checkmarked row list in sheets.
8. **Full-width pill button in every card → one per screen.** Top Focus has one, Custom Practice has one, Mock results stack *three* full-width buttons. Keep one filled button; make the rest plain rows or text buttons.
9. **Mock result score block** shows the same result four ways: `/180`, `x/y`, percent, and a "Pass Prob %" pill. Keep one score + plain breakdown rows. Delete the pill.

## Remove the decorative clichés

10. **Sparkles/rosette/premium iconography** — sparkles on chips and avatars, rosette on Paywall and lesson-complete. SF Symbols should label actions, not decorate.
11. **Colored badges** — difficulty pills (Easy/Medium/Hard) in Lesson and Mock, timer pills, status pills ("Ready to pass", "Early estimate"). Plain secondary text carries the same info.
12. **Auth screen triple headline** (app name + headline + subtitle, centered, 112px logo). Apple sign-in: small logo, one title, fields, button.
13. **Onboarding recommendation card + Apply button.** Compute the recommendation silently and pre-select it; the card and button explain a default the user never asked about.
14. **Double chrome** — segmented controls inside bordered/padded containers (Onboarding), cards inside cards (Mock history inside the intro scroll). One container level maximum.
15. **"N5 Only · Original questions reviewed by human experts" footer** under Practice and Mock — trust-marketing line that repeats identically; say it once in About, or never.
16. **Paywall feature list with checkmark icons.** Apple subscription sheets are: title, price, subscribe, restore, terms. Five marketing bullets with green checks is App Store cliché.

## What a simplified Home looks like

```
Practice (large title)
142 / 180 · 60 days left        ← plain text, no card
Top Focus: Grammar — particles  →   ← one grouped row, tap = start
Skill bars (grouped)                 ← the only section card
[ Practice ]                         ← the one button
```

## Suggested order

1. Kill presets (biggest consistency + maintenance win)
2. Tab bar + card diet on Home/Profile
3. Chips → segmented controls
4. Delete duplicate stats and the coach card

That alone probably removes ~1,500 lines and gets most of the "Apple feel" — because Apple-feel mostly comes from *less*, not from more faithful widgets.
