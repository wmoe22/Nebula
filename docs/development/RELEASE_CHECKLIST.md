# GED Prep mobile release checklist

Record the version, build number, commit and target platforms. Leave each box open until you have evidence for that build. Hold the release if any applicable item is open.

## Before building

**Hold** as of 2026-12-17. Android and unsigned iOS, version `1.0.0+1`. Candidate [`5c9307e`](https://github.com/wmoe22/Nebula/commit/5c9307e6457b8081c5e9b3f5273dff5a174ab909) is on `release/ged-mobile-1.0.0`.

- [x] Verify committed inputs. A clean checkout includes the GED app, test fixtures, API, recovery template and migrations 0016 through 0021. Private decks and signing credentials are absent. Owner review is off by default.
- [x] Verify service reachability. The configured API and Supabase Auth health checks returned HTTP 200. Auth used the local publishable key. GitHub lists the secret but hides its value.
- [x] Confirm the four Android [signing secrets](../CI_CD.md) exist in GitHub Actions. The new local key passed a test signature. GitHub hides the stored values.
- [x] First Play upload confirmed. Both signed files match the new local upload certificate. CI signing still needs verification on its own artifacts.
- [ ] Publish and verify GED support, privacy and terms pages. The [homepage](https://testtake.vercel.app/) advertises JLPT. Paths `/support`, `/privacy` and `/terms` returned 404. Set `SUPPORT_URL`, `PRIVACY_POLICY_URL` and `TERMS_OF_SERVICE_URL` after publication.
- [x] Run [Flutter checks](COMMANDS.md) and the [brand check](../BRAND_GUIDELINES.md). At base commit `50fbe55`, clean checkout analysis passed, 53 API tests passed and 92 Flutter tests passed. Two Flutter tests skipped the external pilot bank and private deck. The workspace passed all 99 Flutter tests with those inputs and passed the brand check.

Run `python3 scripts/validation/check_mobile_release.py` from the repository root with GitHub CLI access. It checks committed inputs, URL formats and secret names. Verify live pages and signing separately. Repeat the checks on the release commit.

## Before publishing

Release owner **wmoe22**. **Hold** until the open checks pass for each intended platform. Evidence links below point to local files.

- [x] Android `com.wmoe22.nebula.ged`, version `1.0.0+1`, target SDK 36. [APK and bundle verification](../../work/ged-publish.G1UMuM/verify.log) and [checksums](../../work/ged-publish.G1UMuM/SHA256SUMS) passed. Bundletool validated the AAB. Jarsigner reported a stream manifest ordering warning. [All three architectures](../../work/ged-publish.G1UMuM/checks.log) contain Flutter. Build with the default targets and allow Flutter to regenerate release plugins.
- [x] Installed the release APK on an Android 16 emulator. Verified [sign-in](../../work/ged-publish.G1UMuM/signin2.png), recovery navigation and [Burmese at 200% in dark mode](../../work/ged-publish.G1UMuM/dark.png). The language choice survived a same-version reinstall. [Sign-in tests](../../work/ged-publish.G1UMuM/auth2.log) passed in both languages and themes.
- [x] [Fixture tests](../../work/ged-publish.G1UMuM/flows3.log) verified diagnostic resume, timed scores and reconnect. The base suite covered timers, shorter sets, practice resume and Study plan.
- [ ] Use a test learner to sign in, receive a recovery code, change the password and sign in again. Check saved progress after an offline period and a real upgrade.
- [ ] Verify live question counts, timer, results and Study plan on a physical device. Review signed-in screens in both languages and themes with large text.
- [ ] Confirm the iOS bundle ID, build on macOS and verify installation and signing on iOS. The project still uses the JLPT identifier.
- [ ] Rebuild with verified public links. Recheck signatures, installation and live flows on the exact files selected for upload.

If a blocker appears during rollout, wmoe22 pauses distribution and retains the evidence. For this first release, prepare a corrected build with a higher version code. Keep learner data and migrations intact.

See [mobile configuration](../../mobile/README.md) and [CI and delivery](../CI_CD.md).
