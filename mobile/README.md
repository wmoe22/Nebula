# Nebula mobile

## Learner password recovery

The phone app requests an email code from **Forgot password?** on the sign-in screen. The learner enters the code, chooses a new password, and returns to sign-in. The recovery session stays separate from the learner session.

The local Supabase configuration loads [the bilingual recovery email](../supabase/templates/recovery.html). Before releasing the app, install that template in the hosted Supabase **Reset password** email settings and confirm that SMTP delivers it. Use a test learner to verify delivery, wrong and expired codes, resending, completing the reset, and signing in with the new password on Android and iOS. [Supabase recovery email templates](https://supabase.com/docs/guides/auth/auth-email-templates)

## Flutter setup

Settings uses the /support, /privacy and /terms pages on https://testtake.vercel.app when build values are blank. Override them with `--dart-define=SUPPORT_URL=…`, `--dart-define=PRIVACY_POLICY_URL=…`, and `--dart-define=TERMS_OF_SERVICE_URL=…`. Android release CI reads the matching repository variables. Settings marks an invalid or non-HTTPS override as unavailable.

Deploy the account API and migration `0017` before verifying **Delete account** with a disposable account. Check that it signs out, removes the account’s study progress and submitted reports, and leaves a second account intact. Verify subscription management separately in each store.

See [local setup](../docs/development/SETUP.md) and the [GED feature map](../docs/architecture/OVERVIEW.md). From the project root, run `./run mobile -d DEVICE_ID`. Run `flutter test` inside `mobile/`.
