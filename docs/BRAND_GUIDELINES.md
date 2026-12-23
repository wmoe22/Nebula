# Nebula brand guidelines

These rules apply to Nebula GED Prep, the web landing page, and admin UI. For new UI and restyles, use the shared theme and components for each platform.

## Identity

- Use **Nebula GED Prep** as the full app name on launchers, sign-in screens, store listings and in notifications. Use **Nebula** for the brand and **Nebula Pro** for the subscription.
- Use `AppLogo` in Flutter and `NebulaLogo` on the web. Keep the artwork square and preserve its proportions and fill colors.
- Use `Nebula White.svg` (Warm White and Charcoal) in light mode and `Nebula Black.svg` (#141414 and #F4F4F4) in dark mode. The bundled copies are `Logosec.svg` and `Logo.svg` respectively. The web copies are `/nebula-white.svg` and `/nebula-black.svg` respectively. Both contain only the symbol. Keep the app name in live text.
- Use Nebula White for iOS, Android and Flutter web launchers. Center the visible symbol, scale uniformly and leave room for platform masks.
- Give the mark an accessible name when it is the only label. Treat it as decorative when adjacent text already names Nebula.

## Flutter screens

Use [Practice](../mobile/lib/features/ged/practice/ged_practice_page.dart) as the design reference throughout the learner app. Give the screen a clear title, draw attention to the next useful action and group related controls on quiet surfaces. [Profile](../mobile/lib/features/profile/profile_sections.dart) uses the same hierarchy for account identity and settings.

- **Page titles.** Align the title with the leading edge of the cards. Use `AppTypeScale.pageTitle(context)` inside `Semantics(header: true)` on top-level pages. Allow 24 logical pixels above the title, 20 at the sides and 20 before the first section. The title style sets Latin text at 48 and Burmese at 34 with extra line height. Use smaller headings for detail screens and rows.
- **Cards and rows.** Use [`SurfaceCard`](../mobile/lib/core/widgets/ios_components.dart) for grouped content. It uses `NebulaTheme.card(context)` for the neutral fill, fine border, rounded corners and soft shadow. Group related settings with `IosGroupedSection` and `IosGroupedRow`. Separate rows with fine dividers.
- **Featured content.** Reserve `SurfaceCard(featured: true)` for a focal point such as **Diagnostic Test** or the profile identity card. The navy gradient stays dark in both modes. Use `NebulaTheme.onBanner` for text and `NebulaTheme.mint` for highlights. Keep secondary actions on neutral cards.
- **Interaction.** Give a tappable card a button or `InkWell` that covers the full target. Keep the Material ink response visible and clipped to the card corners. For custom decorations under an `InkWell`, use `Ink` on the same Material. Check that keyboard focus is visible even over the gradient.
- **Icons.** Use `AccentIcon` with `NebulaTheme.accents(context)` for a tinted tile that adapts to brightness. Pair each subject name with its familiar symbol and accent wherever it appears.

| GED subject | Symbol | Accent |
| --- | --- | --- |
| Math | Calculator | `violet` |
| Language Arts | Open book | `coral` |
| Science | Flask | `teal` |
| Social Studies | Globe | `amber` |

## Color and state

Use warm neutral surfaces in light mode and charcoal surfaces in dark mode. The archived [brand guide](../design/branding/brand-guide.pdf) and [theme guide](../design/branding/theme-guide.pdf) document the logo colors and the original Midnight Mint UI proposal. The current UI values live in [Flutter theme](../mobile/lib/core/theme/app_theme.dart) and the [shared web stylesheet](../web/app/brand.css).

- Use the page role for the canvas, the card role for grouped content, and the raised role for inset or elevated content. In Flutter these are `background`, `surfaceLow`, and `surfaceHigh`.
- Use themed `FilledButton` or `ElevatedButton` controls in Flutter. The theme pairs navy with light text in light mode and mint with navy text in dark mode. Use `--brand-action` and `--brand-on-action` on the web. Use the selected fill for active choices and a visible focus ring for keyboard focus.
- Use subtle borders for decoration and control borders to identify inputs. Reserve success, error, and warning styles for those states. Pair state color with a text or icon cue and expose selection to assistive technology.
- Keep text contrast at 4.5:1 or higher for normal text and 3:1 for large text. Keep essential control boundaries and focus indicators at 3:1 or higher against adjacent colors.
- Keep question diagrams and third-party marks faithful to their source. Put answer-critical colors in content assets and keep learners' controls on shared tokens.

### Choosing a role

These shared roles come from `AppColors.of(context)` and the web stylesheet. Flutter’s themed buttons use the navy and mint pairs above. Check the rendered result separately if you add opacity, an image, or an overlay.

| Use | Flutter | Web |
| --- | --- | --- |
| Canvas, card, inset | `background`, `surfaceLow`, `surfaceHigh` | `--brand-page`, `--brand-surface`, `--brand-raised` |
| Body, supporting text | `textPrimary`, `textMuted` | `--brand-ink`, `--brand-muted` |
| Base action, hover, label | `primary`, `primaryDark`, `onPrimary` | `--brand-action`, `--brand-action-hover`, `--brand-on-action` |
| Selected option | `primaryContainer` | `--brand-selected` |
| Divider, input edge, focus | `border`, `controlBorder`, `focusRing` | `--brand-line`, `--brand-control-line`, `--brand-focus` |
| Success, warning | `success`, `streakOrange` | `--brand-success`, `--brand-warning` |
| Error text and its background | `error`, `errorContainer` | `--brand-error`, `--brand-error-surface` |

For a selected answer, keep the question legible in the body color and show a checked radio or checkmark. On submission, include “Correct” or “Incorrect” in the learner's language. Keep keyboard focus visible independently of selection and correctness.

## Type, layout, and copy

- Use Instrument Serif Regular for the main Latin display titles and Instrument Sans for body text, controls, and smaller headings. Keep Masterpiece Uni Round for Burmese and Noto Japanese for Japanese. Use `AppTypeScale` or the app text theme. On the web, inherit the root font stack and mark text with its language where it differs from the page.
- Use the Burmese theme's regular weight and zero added tracking. Keep the established Burmese line heights and allow labels and study text to wrap as text size increases.
- Reuse existing buttons, fields, sheets, and navigation. Use `AppSpacing` and `AppRadius` for Flutter layouts. Use the shared `--brand-radius-*` values for standard web controls and cards. Keep standalone controls at least 44 logical pixels on mobile or 44 CSS pixels on the web.
- Name actions by what they do, such as **Start diagnostic** or **Review mistakes**. Use localized strings for learner UI. Keep feedback specific to the result or next action.

Use the [Flutter type and spacing tokens](../mobile/lib/core/theme/hig_tokens.dart) as the reference for app screens. Body text starts at 17 logical pixels, screen gutters at 20, and spacing steps at 4, 8, 12, 16, 20 and 24. Shared corner radii are 10 for small controls, 14 for medium panels and 20 for cards. On the web, use the matching `sm`, `md` and `card` tokens.

## Release checks

Run `python3 scripts/check_brand.py` from the repository root. CI runs the same check. It compares the shared Flutter and web palette roles, checks contrast for text, actions, control edges and focus in both modes, and flags new literal colors, common Tailwind palette utilities, and hard-coded font families in UI source. Use `AppColors.of(context).textSecondary` or `var(--brand-muted)` for secondary text.

The [exception baseline](../scripts/brand_exceptions.tsv) records existing uses by file, value, and count. Reduce the count as you migrate a style, and remove the entry when the count reaches zero. Update shared tokens in both platforms together.

The JLPT web editor still uses fixed light surfaces. Keep it in light mode until its fields, dialogs and preview components can switch together. The exception list tracks remaining styles. A passing check alone cannot certify a screen.

Before releasing a changed screen, run the relevant [component tests](development/COMMANDS.md) and review the following.

- Check light and dark modes at phone and desktop widths. At 320 logical pixels in Flutter or 320 CSS pixels on the web, with text at 200%, confirm labels wrap, actions stay reachable and the page does not scroll horizontally.
- Check English, Burmese and Japanese where used. Look for clipped vowel marks, missing glyphs and incorrect line breaks.
- Tab through web controls and dialogs. Check visible focus, keyboard activation, dismissal and focus return. Verify accessible names and selection announcements.
- Inspect default, hover, focus, selected, disabled, loading, error and success states where applicable. Verify control sizes and contrast against the actual surrounding surface.
