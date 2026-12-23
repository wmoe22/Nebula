# Generate consistent JLPT study media

Use this guide for original listening audio, exam illustrations, and study visuals. Start with one reviewed N5 set. Use its approved tracks and images as references when producing later sets.

## Prepare the source

1. Pick the skill and decide what evidence the learner needs to answer. Use the official N5 item types and workbook to check the task format. Create original scripts and art. The official workbook includes material with separate reuse restrictions. [JLPT test sections and item types](https://www.jlpt.jp/e/guideline/testsections.html) · [Official practice workbooks and terms](https://www.jlpt.jp/e/samples/sampleindex.html)
2. Give every asset a question or lesson ID and a revision. Keep separate fields for spoken turns, visual directions, screen text, and reviewer notes. The existing `listeningScript` field sometimes mixes these. Split and approve those scripts before synthesis.
3. Have a reviewer solve the item with the exact audio and image the learner will receive. Place answer explanations and retellings in review mode. For study materials, include transcripts or equivalent text alongside the original media.

## Generate audio

1. Use a fixed Japanese voice roster with stable narrator and dialogue roles. Pick the roster by listening to a shared set of short examples, names, times, counters, and contrasting sounds. Record the provider, model, voice IDs, speed, and pause settings in the batch manifest.
2. For a single speaker, use the existing manifest and [audio script](../content/generate_audio.py). Its defaults are ElevenLabs Multilingual v2 and a speed of 0.85. Treat that speed as a trial setting. Compare it with the approved reference tracks before freezing the profile. For dialogue, synthesize each turn with its assigned voice and assemble the turns into one track.
3. Preserve the words the learner should hear. Remove speaker tags, visual directions, furigana markup, and internal notes from the synthesis input. Spell out readings when a time, name, or counter is ambiguous. Include spoken answer choices exactly where required by the item type and match their numbering to the app. [ElevenLabs text-to-speech guidance](https://elevenlabs.io/docs/overview/capabilities/text-to-speech/best-practices)
4. Keep volume and pauses consistent across a section. Use clear Japanese with natural phrasing. Keep speech free of music, abrupt cuts, and effects that obscure words. Check vowel length, small `っ`, counters, names, and any word that changes the correct answer.
5. Export MP3. Listen to the complete track on a phone and verify the result against the script with headphones. Record failures by question ID and verify saved playback in each supported mode, including offline lessons.

Keep the existing filenames for lesson manifests. For new mock tracks, use a versioned storage key such as `questionbank/gen-n5-t46-068/v1/audio.mp3`. Link the verified URL in the generated question's `audio` field. Publish only after checking that the intended app flow plays that URL. Use a new revision for a changed track so old caches can still identify the original file.

## Generate images

Use the [JLPT N5 listening illustration guide](JLPT_LISTENING_ILLUSTRATIONS.md) for official booklet examples, monochrome choices, and image prompts.

1. Classify the image. Use clean vector art or rendered layouts for exact objects, counts, directions, times, maps, grids, signs, schedules, and notices. Add labels and Japanese text in code or in the design file. Use generated illustration for scenes where a character's action or context is the evidence.
2. For illustrations, use one approved reference sheet per series. Keep the same line weight, palette, background, crop, and visual detail. Use high contrast and simple silhouettes for small screens. Use a consistent perspective for left and right. Distinguish choices with shapes or positions when color is incidental.
3. Specify the exact facts the image must show, what may vary, and what to exclude. Verify the final pixels against those facts. A clock hand, object count, character gesture, or sign can change the answer. Present choice panels with equal framing and visual weight, and add their numbers outside the image.
4. Use an accessible name and equivalent text in study mode. For a test that depends on visual interpretation, identify the visual for assistive technology without giving away the answer. Provide an equivalent accessible item where appropriate and review that it tests the intended skill. [WCAG 2.2 non-text content and test exceptions](https://www.w3.org/WAI/WCAG22/Understanding/non-text-content.html)
5. Keep editable source art and export an appropriately sized PNG or WebP. Check the smallest supported viewport, light and dark themes, image load failure, and reading order. Record the asset revision, model or source, prompt or editable file, reviewer, and usage rights. Retain seeds where the tool supports them.

The current seed script writes mock image URLs to `questionbank.questions.image_urls`. The current mock response and Flutter question UI need image support before a visual-dependent question can ship. New illustrations can be reviewed as assets while this delivery path is being built. [Question seed script](../scripts/seed_questionbank.py) · [Mock API schema](../backend/app/schemas.py)

## Example production brief

For a verbal-expression item about leaving home, draw a person with a bag stepping outside and a second person still inside. Put the arrow over the person leaving. Reuse the approved line weight, palette, and figure scale. Keep the doorway visible and leave the image free of speech bubbles and text. Record the arrow placement as a required fact so the illustration can be checked after export.

Give the narrator `矢印の人は何と言いますか。` and supply the numbered responses as separately approved spoken turns. Keep the scene brief out of the audio. Ask the reviewer to solve the item with the image and recorded options together.

## Approve a pilot before generating a batch

Use one original item from each N5 listening format and one image-based reading item. Include a single speaker, dialogue, a scene, and an exact diagram. Compare all clips and images together. Approve the voice roster and image reference sheet only after each item works in its intended mode and a reviewer confirms a unique answer. Record the version of those references in later batches.
