# Generator Prompt Feedback (Unit U2)

1. **Include `common_mistakes` and `memory_hook` in the furigana regex check.**
   Verify that every kanji in `common_mistakes` and `memory_hook` uses `漢字(かな)` (never inverted `かな(漢字)` like `ほん(本)` in `U2_L01` or untaught bare kanji like `お土産・お手洗い` in `U2_L07`).

2. **Do not modify `あそこ` / `あちら` with `Noun の`.**
   Avoid `ロビーの あそこ` or `ロビーの あちら` before spatial nouns (`そば`, `となり`, `うしろ`) are taught in `U5`.

3. **Do not substitute negated nouns (`がっこうじゃありません`) for missing words (`休み`).**
   Use positive, natural events (`四日は サッカーです。`) when a concept like "holiday" has not been taught yet.
