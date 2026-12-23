# Social Studies interpret-data author notes

- Author and settings — OpenAI Codex, GPT-6.2 Sol with medium reasoning. Exact sampling settings and model cost were unavailable.
- Authoring started at 2026-12-11T08:53:22Z. Frozen submission, packet and figure were checked at 2026-12-11T08:55:10Z, 108 seconds after start. Zero retries after handoff.
- Provenance — All six datasets, named locations, scenario wording, choices and explanations are original fictional instructional material. Each learner-facing stimulus identifies the invented data. ID1 uses an original chart authored in Python with Pillow and DejaVu Sans. Private calibration content was excluded from authoring.
- Verification — The bank validator counted six drafts. The author checked the slot mix, passage and scenario uniqueness, numeric controls, exact learner-packet correspondence, figure description against the source counts, and byte-for-byte chart reproduction from the editable source.
- Original submission SHA-256 — `26ba160055d6d68b75260042b18945d7d570665af792a4f77da77d1bb8080966`.
- Blind packet SHA-256 — `aa00dd5d6e3f54747aa281a6c0051e8f982d30f39c138ad3f2e9c5e679a863b8`.
- Chart PNG SHA-256 — `3d005f4ceab8f420cc0019b7bdc3759f91ec3315864a8605adf3f6fe59c6203b`.
- Editable chart source SHA-256 — `dca6e9fcaf4371b4192990b2cc12d2a558abb8f06a151ab82b1910f798707a50`.

| Slot | Context tag | Evidence and designed error |
| --- | --- | --- |
| ID1 | Civics | The South bar aligns with 24. Each other choice reads a different ward. |
| ID2 | History | The 1913 row gives 48 new connections, measured in homes. Expected input is `48`, with `48.0` as a numeric equivalent. The 1914 value `43` is a wrong-row check. |
| ID3 | Economics | The gap narrows from 16 to 1 stall and the leading market changes. Wrong choices use the intermediate month, reverse the early sequence, or keep the wrong leader at the end. |
| ID4 | Geography | Each season needs its own surveyed-worker denominator. The shares are 20% and 25%, a difference of 5 percentage points. Check `5` and `5.0`, and reject `25` for the autumn share alone. |
| ID5 | Geography | Only Willow’s share increased during the period. Wrong choices overlook the 2023 tie, mistake a percentage for an absolute count, or project beyond the displayed period. |
| ID6 | Civics | Alder leads by number enrolled and Bridge leads by share of its own eligible homes. Wrong choices infer rates from raw counts, infer counts from rates, or use all wards’ enrollments as the denominator. |

[Editable chart source](figure-sources/street_trees.py) · [Chart PNG](bank/media/street-trees-2024.png) · [Bank validator](verification/bank-validator.txt)
