#!/usr/bin/env bash
# Run from a local checkout containing the private review library.
set -euo pipefail
cd "$(dirname "$0")/../../.."
python3 scripts/authoring/mobile_review/prepare.py
cd work/ged-review-mobile
flutter pub get --offline
flutter build apk --release --no-pub --target-platform android-arm64 --dart-define=GED_OWNER_REVIEW=true
python3 ../../scripts/authoring/mobile_review/verify_apk.py
cp build/app/outputs/flutter-apk/app-release.apk ../ged-review.apk
