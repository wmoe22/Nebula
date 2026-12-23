# Phone-width verification

All six original drafts passed the production practice route under Flutter 3.44.0 on Linux at a 320 × 800 logical-pixel viewport. The check opened mixed practice, chose the new-question set, verified the stimulus and answer controls, submitted the keyed response, and confirmed the result displayed one correct answer. I inspected all six captured screens. PC2 used a scrollable screen with the full four-row passage visible at the top and all four choices visible farther down. Long rows wrapped at the unit without clipping. [Flutter output](widget-results.txt) · [PC2 stimulus](submission-PC2.png) · [PC2 response](submission-PC2-response.png)

PC1 accepted the canonical signed number and a signed decimal with a percent symbol. It rejected the unsigned decrease and an ending-base result. PC4 accepted the canonical whole number, a decimal equivalent, and the response with units. It rejected both the additive shortcut and the intermediate Tuesday amount. The practice flow submitted the decimal equivalents for both short items.

The widget test used Flutter's simulated text input. Physical-device keyboard behavior and calculator switching are pending. The pilot brief allows a basic calculator and can be used with an external calculator.

## Reproduce

From the repo root, run the validator and fixture generator with the run's absolute path in the shell variable `run`.

```sh
python3 scripts/ged_bank.py --bank "$run/bank"
python3 "$run/verification/fixtures.py"
```

Use a writable scratch copy of the Flutter project and copy `phone_test.dart` into its `test/` directory. For the Linux scratch environment used here, SQLite used the host library via `hooks.user_defines.sqlite3.source: system` in the scratch pubspec. Resolve the package lock with cached packages, then run the widget test in the scratch app from a shell with Flutter on its path.

```sh
flutter pub get --offline
GED_PERCENT_RUN="$run" flutter test --no-pub --reporter expanded test/phone_test.dart
```

The fixture generator uses the production bank stager and transient approval in test copies so the production parser receives the standard catalog shape. Screenshots belong to verification. The pilot bank contains text only.
