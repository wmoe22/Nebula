# Generator Prompt Feedback (Unit U5)

1. **Enforce `ဝိဘတ်` (never `အမှုန်`) across all fields.**
   `U5_L01` and `U5_L03` each had 1 stray `အမှုန်`. Run a post-generation lint check on the entire JSON file.

2. **Include `memory_hook` in the furigana check.**
   Add `漢字(かな)` on taught kanji and use kana for untaught kanji inside `memory_hook` (`U5_L02`, `U5_L04`, `U5_L05`).
