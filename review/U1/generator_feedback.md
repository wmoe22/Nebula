# Generator Prompt Feedback (Unit U1)

1. **Extend bare-kanji and untaught-kanji checks to `common_mistakes` and `exam_note`.**
   `U1_L04` `common_mistakes[1].wrong` used `違います` (`違` is untaught and had no furigana). Run the furigana and kanji whitelist check on `common_mistakes[].wrong` and `common_mistakes[].right` too.

2. **Enforce `ဝိဘတ်` (never `အမှုန်`) via a post-generation lint check.**
   Four instances of `အမှုန်` slipped into `U1_L01`, `U1_L02`, and `U1_L04`. Add a hard check that rejects `အမှုန်` in all `.json` and `.md` outputs.

3. **Respect pragmatic rules taught in the same lesson (`せんせい` vs `きょうし`).**
   Never use `わたしは せんせいです` in a dialogue right after teaching learners not to use `せんせい` for their own job (`U1_L01`), and never ask a listener `〜さんは きょうしですか` (`U1_L02`).
