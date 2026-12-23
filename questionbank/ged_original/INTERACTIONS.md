# GED interaction architecture

This is a design contract for private planning. Keep unsupported slots out of admin imports, bank batches, learner packets and release counts. Store one [version 1 plan](interaction.schema.json) per slot and revision with the private brief. The brief owns the prompt, evidence, explanation and asset references. The schema describes controls and accepted states. Only the configuration and accessible instructions belong in a blind preview. Keep accepted states private.

## Current implementation audit

Checked [authoring](../../scripts/bank/ged_bank.py), [admin validation and export](../../web/lib/gedAdmin.ts), [online projection](../../supabase/migrations/0023_ged_online_questions.sql), [catalog parsing](../../mobile/lib/features/ged/catalog/ged_catalog.dart) and [practice controls](../../mobile/lib/features/ged/practice/ged_practice_session.dart). This is a source audit. Actual delivery still requires device tests.

| Existing format | Available behavior | Boundary |
|---|---|---|
| choice | One selected answer | No multiple selection |
| short | Enter an accepted text equivalent | No symbolic equivalence engine |
| essay | Language Arts model and rubric self-review | No automatic essay grade |
| dropdown | One menu below the prompt | No passage insertion |
| select-area | One disjoint rectangular figure region | No free plotting or text highlighting |
| drag-drop | Ordered permutation | No pairing or category assignment. Verify online scoring because the index uses accepted answers for written items and admin export only retains that array for short answers. |

## Coverage by subject

| Plan | Pending actions |
|---|---|
| [Math](MATH_TASKS.md) | Seven of 46. One line, one point, one dot plot, one interval, two assemblies and one match |
| [Science](SCIENCE_TASKS.md) | Four of 36. Three matches and one contextual menu |
| [Social Studies](SOCIAL_STUDIES_TASKS.md) | Three of 34. Three category sorts |
| [Language Arts](LANGUAGE_ARTS_SETS.md) | True contextual menus and text highlighting where required. No fixed slot quota |

Multiple selection is an optional future action. No fixed plan requires it. Prioritize matching and sorting together, then contextual menus, Math construction and optional actions. Preserve the requested action when an equivalent control is unavailable.

## State and grading

Start empty except for locked dot counts and the supplied stimulus. Use stable IDs, never visible letters, labels or screen coordinates. Each accepted array entry represents a complete alternative. Validate every key against the configuration before delivery. Compare one complete response with each alternative. Award full credit for any match. No partial credit in this proposed version. Keep blank, unfinished and invalid states distinct in saved progress. Invalid configuration blocks delivery. The JSON Schema checks structure. The following cross-field rules require a future implementation.

| Kind | Configuration, legal moves and comparison |
|---|---|
| point | Place or move one point. Axis tick indices run from zero through ticks inclusive. Display origin plus index times step. Snap to the nearest tick and compare exact indices. Reject out-of-grid input. |
| line | Place two distinct points. Accept any two in-range points on the keyed infinite line. Test both by integer cross products in tick coordinates, including vertical lines. Ignore endpoint order. |
| dot-plot | Supply one locked count per tick. Add or remove only new marks. Compare final counts by tick. Require exactly addCount additions and no decrease below initial counts. |
| interval | Place lower and upper bounds and toggle open or closed circles. Null denotes the corresponding unbounded ray. Begin unanswered. Require an explicit selection for the whole line. Compare both endpoints and inclusion flags. Reject reversed bounds and equal bounds unless both closed. |
| assemble | Place one tile ID per slot in reading order. Allow unused tiles. Repeated symbols need distinct tile IDs. Compare complete token sequences by displayed symbol, accepting only listed equivalent expressions. Reject reused IDs and incomplete sequences. |
| match | Assign each item to one distinct target. Allow surplus targets. Compare the full item-to-target map independent of insertion order. |
| sort | Assign each item once to a category. Many items can share a category. Compare maps and ignore ordering within categories. |
| inline | Place one menu at each unique double-bracketed menu ID such as [[gap1]] in the versioned stimulus. Each menu needs two or more distinct options. Compare the complete menu-to-option map. Keep sibling choices private to their item. |
| multi-select | Toggle distinct option IDs. Require at least two available options. Compare unordered sets within the inclusive selection limits. |
| highlight | Toggle predefined, nonoverlapping spans in the exact stimulus revision. Use zero-based Unicode code point offsets, end exclusive, on grapheme boundaries. Compare unordered span IDs within limits. |

Reject unknown IDs, duplicate assignments, duplicate JSON keys, missing required entries and impossible limits. Selection limits must satisfy 1 ≤ minimum ≤ maximum ≤ available IDs. For plots, use labeled axes with units and exact decimal steps. Pixel tolerance belongs to input handling only. Use deterministic renderers for displays. A static image cannot grade construction.

## Delivery checks before enabling a format

1. Add support across authoring, admin round-trip, online index and payload, app parsing and grading. Reject unsupported versions on older clients. Verify that scoring status agrees between index and detail.
2. Test every valid alternative, a plausible wrong answer, blank and partial states, illegal moves, reset and undo. Check feedback against stable IDs after reordering.
3. Provide keyboard and touch alternatives to dragging, accessible labels and equivalent nonvisual input. Preserve the tested reasoning without revealing targets. Test at phone width and increased text size.
4. Save by item ID and revision. Restore partial work, selection, passage position and elapsed time after navigation and restart. Invalidate stale states on revision change. Verify submission, review and timed expiry.
5. Record independent solving and application evidence before changing the subject mapping. Keep matching, sorting and ordering separate in coverage reports.
