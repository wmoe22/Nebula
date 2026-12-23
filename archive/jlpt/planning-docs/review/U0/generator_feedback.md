# Generator Prompt Feedback (Unit U0)

1. **Enforce locked Burmese grammar terminology (`ဝိဘတ်`).**
   Never translate "particle" as `အမှုန်`. Always use `ဝိဘတ်` as specified in `PHASE_1_2_SCHEMA_AND_STYLE_LOCK.md`.

2. **Avoid unnatural particle-less noun mashups and `X は Y` location shortcuts.**
   When `grammar_tags` is empty (`U0`), never write `はは、かさ。` for "Mom's umbrella" or `カメラ は かばん。` for "The camera is in the bag", and avoid hanging `を` phrases (`あさ、パン を。`). Use natural noun phrases (`あおい カメラ。`), exclamations (`でんわ！`), or genuinely natural elliptical phrases (`きょう は がっこう へ？`).

3. **Require decodable `script_drill_only` words for every `script_points` row.**
   Never use isolated single characters (`ヤ`, `ユ`, `ヨ`) as `examples` in `script_points`. Generate 3 everyday kana-only words composed strictly of taught characters and mark them `script_drill_only: true`.

4. **Cross-check visual and phonetic rules within and across lessons.**
   Verify that `explanation_my` and `common_mistakes` never contradict each other (e.g., `シ` dots vertical vs `ツ` dots horizontal in `U0_L05`, `つ` = `tsu` in `U0_L01`), and regenerate `.md` directly from `.json` after every edit so they never desync.
