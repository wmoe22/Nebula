# Private workspace cleanup

The owner approved removing four generated directories under `work/ged-review-mobile/`. Removed only `build/`, `.dart_tool/flutter_build/`, `.dart_tool/hooks_runner/` and `android/.gradle/`. Allocated space under `work/` fell from 2,916,302,848 to 1,123,696,640 bytes, freeing 1.67 GiB. The [mobile build script](../scripts/authoring/mobile_review/build.sh) regenerates the build outputs when needed.

Before removal the staged APK passed the deck, 1,300 page image and entry point checks. Both generated APKs matched the retained `work/ged-review.apk` by SHA-256. The matching private deck, source, browser reviewers, backups and historical evidence remain at their original locations. Verified the [bank handoff](2026-12-15-bank-handoff.md) queue manifest and frozen submission hashes after cleanup. The new local guide `work/README.md` groups active work and archived runs without moving any files.
