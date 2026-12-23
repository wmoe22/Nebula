# Verification setup

Run `python3 scripts/ged_bank.py --bank <run>/bank` from the repository root. The hash records for the prior artifacts, frozen brief, and first submission are relative to the repo root and can be checked with `sha256sum -c`.

The Flutter probe uses the production stager and real GED Prep route. `fixtures.py` stages each item in memory as a single Math practice question, with filler subjects for catalog completeness. Fixture approval is transient and has no effect on any bank. The Flutter test parses each resulting catalog, calls the app's actual short-answer scorer, injects the staged figure via an asset bundle, opens practice, checks the passage or figure, and submits the answer through the prod widgets. It saves screenshots and exercises the real result page.

The run used Flutter 3.44.0 on Linux in a scratch copy, with existing cached packages, the local system SQLite hook setting in the scratch manifest, and only the headless runner's loopback connection. No app source or asset was modified. To rerun, use a Flutter project copy with the app's original pubspec and code, copy `render_test.dart` to its `test/` directory, set `GED_TARGETED_RUN` to this run's absolute path, and run `flutter test --reporter expanded test/render_test.dart`. Run `python3 <run>/verification/fixtures.py` first to populate both the historical and new fixtures.
