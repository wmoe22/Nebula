# Project Progress Report

## 1. What Was Processed
- **Phase 0 (Inspection & Pilot)**: Inspected 13 chunk files in `learn1` (25 lessons; `AGENTS.md` excluded) and 6 chunk files in `learn2` (12 lessons). Built `work/chunk_index.json`, `logs/source_map.md`, and pilot `extracts/learning/learn1_1.json`. Normalized Markdown backslash escapes in `/work` copies.
- **Phase 1 (Extraction)**: Extracted structure-only JSONs for all 37 lessons into `extracts/learning/` (216 grammar entries, 1,635 vocab entries, 971 kanji entries, 19 `beyond_n5` items). Logged 10% spot-check checklist in `logs/qa_report.md`.
- **Phase 2 (Master Tables)**: Merged into `curriculum/master_grammar.csv` (177 unique tags), `curriculum/master_vocab.csv` (1,296 unique words, 125 gloss differences flagged), `curriculum/master_kanji.csv` (514 unique kanji), and `curriculum/coverage_gaps.md`.
- **Phase 3 (Curriculum Design)**: Built 10 prerequisite-ordered units (Unit 0 Script-First + Units 1 to 9 Can-do) and 37 micro-lessons (8 to 10 words, 3 to 5 minutes each) in `curriculum/units.json`, `curriculum/lessons.json`, and `curriculum/curriculum_overview.md`.
- **Phase 4 (Safety Checks)**: Wrote and ran `scripts/overlap_check.py` and `scripts/check_burmese.py`. Rewrote 42 initial n-gram overlaps and re-verified **0 overlap flags** and **0 Burmese encoding flags**.

## 2. What Was Flagged
- `learn1/AGENTS.md` excluded as non-book repository metadata.
- 125 vocabulary entries in `curriculum/master_vocab.csv` have differing Burmese glosses between `learn1` and `learn2` (`gloss_diff_flagged`).
- 19 grammar/pattern items across `learn1` L20–L25 and `learn2` L12 were flagged in `beyond_n5`.
- All `learn2` Burmese glosses and all `title_my_draft` strings in `lessons.json` / `units.json` are provisional and require native Burmese review.

## 3. Open Decisions for You (from `coverage_gaps.md`)
1. Confirm whether `master_kanji.csv` should restrict tested N5 kanji to the ~103 core N5 set and display furigana for the remaining ~411 textbook kanji.
2. Decide which borderline/beyond-N5 grammar points (`〜たら`, `〜ても`, `〜てあげる/もらう/くれる`, `〜んです`, `〜ので`, `〜ほうがいいです`, `〜とき`) stay in Unit 9 or move to N4.
3. Decide whether to author missing N5-boundary items (`〜てみる`, `Vます-stem + かた`) and JLPT exam-format reading/listening drills.
4. Select preferred Burmese glosses for the 125 `gloss_diff_flagged` vocabulary entries.

## 4. Top 10 Risks to Content Quality
1. **Native Burmese Naturalness**: `learn2` Burmese glosses and `title_my_draft` labels were generated/drafted and may sound stiff or overly literal without native Burmese editing.
2. **Gloss Discrepancies (125 items)**: Register or nuance differences between `learn1` and `learn2` could confuse learners if not standardized.
3. **Kanji Overload**: Exposing learners to all 514 textbook kanji without furigana gating will overwhelm N5 beginners.
4. **N4 Scope Creep**: Including L20–L25 / GENKI L12 items (`〜たら`, `〜てあげる`, `〜んです`) without clear N5-bridge labeling risks bloating N5 prep.
5. **Counter Sound-Change Gaps**: Counters (`〜匹`, `〜台`, `〜冊`, `〜杯`) are scattered across lessons and need dedicated phonemic (rendaku/sokuon) drills.
6. **Particle Contrast Interference**: Burmese postpositions (`က`, `ကို`, `မှာ`, `နဲ့`) do not map 1-to-1 to Japanese `は/が`, `に/で`, and `を`, risking L1 transfer errors.
7. **Script-First Retention**: Four script lessons in Unit 0 may be too dense for absolute beginners without spaced-repetition kana recognition drills.
8. **Plain vs. Polite Register Mixing**: Introducing plain forms in Unit 9 without clear social-context guardrails can cause learners to misuse casual speech.
9. **Vocabulary Unused in Curriculum**: `lessons.json` samples 8–10 words per lesson (~350 core words) out of 1,296 in `master_vocab.csv`; remaining N5 words need spaced-repetition or bonus decks in the next job.
10. **Question Blueprint Alignment**: `question_blueprint_ids` are empty placeholders; downstream question generation must strictly enforce prerequisite boundaries so untested grammar never leaks into earlier units.
