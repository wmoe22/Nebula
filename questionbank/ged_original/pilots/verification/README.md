# Shared phone-width pilot check

From the repo root, run `python3 questionbank/ged_original/pilots/verification/fixtures.py <run>`. The generator stages a transient copy of each draft through the production bank stager. To add expected scorer checks, use a `verification/scoring-probes.json` map from slot to response/outcome pairs.

Copy `phone_test.dart` into `test/` in a writable Flutter scratch project with the production source and assets. Set `GED_PILOT_RUN` to the run's absolute path and run `flutter test --no-pub --reporter expanded test/phone_test.dart`. Use Flutter's normal dependency setup before testing. The Linux scratch runner may use the system SQLite library through `hooks.user_defines.sqlite3.source: system` in the scratch pubspec.

The probe opens the practice route at 320 × 800 logical pixels, uses the learner's response control, and checks the result. It saves PNG captures in the run's verification directory. The text fields use simulated input. Physical-device keyboard or external tool behavior requires a device check.
