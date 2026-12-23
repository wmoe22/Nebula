# Private mobile reference review · 14 December 2026

The owner can check the 2,018 existing labels on Android. The 301 [originally uncertain items](2026-12-14-reference-reassessment.md) remain in the separate browser review. The initial labels remain unchanged.

## Using GED Review

Install the private ARM64 APK in `work/ged-review.apk` and open **Classify** in the bottom dock. The separate application ID ends in `.owner`. The screen is in English. Keep the APK private because it contains the book pages.

- Swipe right to accept the displayed type, left to reject it or down to record uncertainty. The buttons do the same thing. Short, diagonal and upward drags can be canceled without a decision.
- Tap a card or **Source** for the question, label definition, shared passage, surrounding text and zoomable original pages. Page locations are estimates. Check nearby pages if needed. A shared source line can contain several exercises. Use the reviewer note to identify the printed number.
- Use the back arrow to revisit a decision. Saving a revision keeps the previous event in the history. **Edit / note** lets you assign a different type within the subject, add feedback or flag a source issue.
- Filter by subject, test section or decision. Choose **Rejected** or **Unsure** to revisit decisions later. Reviewed cards stay out of the pending queue when the app restarts. Filters reset on restart.
- Use the download button to save a JSON snapshot with Android's file picker. The app stores progress on this device. It does not synchronize with the browser. Export before uninstalling, clearing data or switching devices. You can import the snapshot in `work/ged-coverage/review.html` for inspection. Keep the original JSON for the complete revision history.

## Build and data

The [staging script](../scripts/authoring/mobile_review/prepare.py) copies the Flutter project to `work/ged-review-mobile/`. Only the staged copy adds the deck, 1,300 JPEGs, the export bridge and separate application identity. The regular app has no extra assets or tab. The owner tab is gated by the compile-time flag `GED_OWNER_REVIEW`. The [build command](../scripts/authoring/mobile_review/build.sh) uses the local Flutter SDK, cached packages and Android tools. It requires the existing private coverage outputs and PDF chunks. The owner build uses local debug signing for installation.

The [review code](../mobile/lib/features/ged/classification/) keeps an atomic local snapshot per deck revision. Each decision includes the source ID, suggested type, choice, verdict, issue flag, feedback and UTC time. The export retains history and the latest result for each reviewed item. Rejections do not imply a replacement label. Unsure items and flagged source issues also have no confirmed training label.

To join a snapshot with its exact deck, run `python3 scripts/authoring/mobile_review/labeled.py /path/to/export.json`. The converter creates a new private JSONL file in `work/` and refuses to overwrite an existing one. Keep the matching `assets/owner/deck.json` from the staged project with the export. A future build can change the deck revision.

The resulting records are candidates for classifier development. Resolve missing context and visuals before using them. Split by passage or source group before training, and keep a separate evaluation set. Since this review shows a proposed label, measure independent classification performance separately. No training, publication or reference approval is performed here.

## Checks

The Flutter tests cover direction handling, short drags, corrections, feedback, restart, failed writes, queue filtering and JSON export through a mocked Android bridge. The local deck test checks all 2,018 records and the test-section counts. The real Android file picker needs a device check. The Python tests cover label selection, duplicate IDs and deck mismatch.

Nine targeted Flutter tests and 133 repository tests passed. Static analysis reported no issues in the changed Flutter files. The private release excludes the development integration-test plugin after its initial registration prevented compilation. Android signature verification passed. The APK verification compared the complete deck and every page against the staged assets. No physical phone installation was performed.
