# First-pass editorial review · Algebraic expressions

OpenAI Codex (GPT-6) completed the [blind solves](blind-solves.json) before opening the bank, brief, author notes and private calibration material. Post-reveal review ran from 2026-12-11T08:36:22Z to 2026-12-11T08:37:24Z. Runtime sampling, reasoning effort and cost were unavailable.

**Result** 6 of 6 editorial passes, zero critical defects and zero repairs requested. The blind keys and difficulty estimates agree with the assigned keys and difficulty for all six slots. The original bank retains draft status.

| Slot | Verdict | Blind response | Intended / reviewed | Skill, correctness and explanation |
| --- | --- | --- | --- | --- |
| AE1 | Pass | C · p ÷ 6 | Easy / easy | The variable is the total count. Equal sharing requires one division with the total as dividend and the number of tables as divisor. The explanation shows both roles. |
| AE2 | Pass | 27 | Easy / easy | Substitute 6 to get 4 × 6 + 3. The explanation applies multiplication before addition and concludes with a single exact number. |
| AE3 | Pass | A · 9 + 6m | Medium / medium | Distinguish a fixed 9 feet from 6 feet for each of m microphones. The explanation justifies both terms and adds quantities in feet. |
| AE4 | Pass | −22 | Medium / medium | Substitute both signed values, square the entire negative value using parentheses and subtract 16 from −6. The explanation makes the scope of the squared negative explicit. |
| AE5 | Pass | D · 11x − 12 | Medium / medium | Distribute to obtain 8x − 12 and collect 8x + 3x. The explanation accounts for the constant and variable terms. |
| AE6 | Pass | B · −y − 9 | Hard / hard | Expand two groups with opposite multiplier signs and collect three variable terms and two constants. The explanation preserves the sign of every product and includes the standalone y. |

## Choices and scoring

| Slot | Distractor checks or numeric scoring specification |
| --- | --- |
| AE1 | A (6p) multiplies by the number of tables, B (p − 6) removes one packet per table from the total, and D (6 ÷ p) reverses the operands. The four expressions represent distinct functions of p. At valid totals p = 12 and p = 18 the options evaluate to (72, 6, 2, 1/2) and (108, 12, 3, 1/3), respectively. |
| AE2 | The instruction requests one number. `27`, `27.0` and `+27` all represent the keyed value and are listed. `36` is a foreseeable error from multiplying 4 by 6 + 3. |
| AE3 | B (6 + 9m) swaps fixed and per-microphone lengths. C (15m) applies both lengths to every microphone. D (6(m + 9)) treats the fixed 9 feet as nine additional microphones. The coefficient/constant pairs are (6, 9), (9, 6), (15, 0) and (6, 54). At m = 2 and m = 3, the option outputs are (21, 24, 30, 66) and (27, 33, 45, 72). |
| AE4 | The instructions define `b^2` and request a single number. `-22`, `−22` and `-22.0` are equivalent and listed. `10` is a foreseeable error from reading the square of −4 as −16. |
| AE5 | A (11x − 3) distributes only to 2x. B (5x − 12) subtracts the final 3x. C (11x + 12) loses the negative sign on the constant product. The coefficient/constant pairs are (11, −3), (5, −12), (11, 12) and (11, −12). At x = 1 and x = 2 the option outputs are (8, −7, 23, −1) and (19, −2, 34, 10). |
| AE6 | A (−y − 21) uses −6 for the product of −2 and −3. C (3y − 9) applies the negative sign to 4y but drops the multiplier magnitude, giving 6y − 4y + y. D (−2y − 8) reads the standalone y as a constant 1. The coefficient/constant pairs are (−1, −21), (−1, −9), (3, −9) and (−2, −8). At y = 2 and y = 3 the option outputs are (−23, −11, −3, −12) and (−24, −12, 0, −14). |

The identities above establish distinct options across each variable's allowed values. A particular input can make two options coincide, as at m = 1 in AE3. Trying a suitable input can still eliminate alternatives through the principle that equivalent expressions agree at every valid input. The key and explanation for each equivalence item directly use the commissioned operations.

## Stimulus, format and provenance

- All six original drafts follow the commissioned format, placement, order, timing and allowed tools. Directions and variable meanings appear in the prompts where needed. The four choice items offer parallel symbolic expressions and one key. The two text-entry prompts ask for numeric answers. All notation is plain text, including the defined caret in AE4. No item depends on a separate figure, passage, calculator or formula sheet.
- The repository normalizer handles explicit numeric equivalents, including decimal padding, a leading plus and Unicode minus. The phone-width interaction and actual scoring run are verified independently under the pilot's verification directory.
- The author documented fictional quantities and independently written text, choices, and worked solutions. The seed distribution and stage cable scenarios use distinct relationships. The numeric and symbolic slots vary in signed substitution, exponent use, scope of distribution, and number of groups. The six variant groups fit the submitted tasks.
- Private calibration used Lesson 6, worked examples and Practice 6.1 and 6.2. It supports the progression from translation or direct substitution to distribution with signed inputs and grouped expressions. The submitted scenarios, expressions, options and explanations differ from the examples inspected. This review records rubric calibration without scoring a matched reference benchmark.

[Author notes](../../author-notes.md) · [Frozen brief](../../brief.md) · [Original submission](../../bank/batches/submission.json) · [Bank validator](../../verification/bank-validator.txt) · [Generation rubric](../../../../../../GENERATION_PILOT.md)
