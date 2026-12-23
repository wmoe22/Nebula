# Commissioning reserved GED forms

Copy `forms.template.json` to a working file before commissioning a batch. The template has one empty form per subject. Create another entry with a new ID for each additional form you intend one learner to take. Keep them together in the same file so the check can detect repeated passages and close variants across forms.

Each section is an ordered list. Have the subject lead choose the skill and response format for **every slot**. Difficulty observations do not affect assignments or availability. Repeated slots express the team's exact target mix. An unassigned slot looks like this:

```json
{"skill": "interpret-data", "format": "choice", "itemId": null}
```

Choose skill IDs from `skills.json`. Supported authoring formats are `choice`, `short`, `essay`, `drag-drop` ordering, `select-area` and `dropdown`. See the [authoring guide](README.md) for the required fields. For an RLA form, place a single `extended-response` essay slot in section 2. Its authored expected time must be 2,700 seconds. The section count, break position, calculator access and time limits come from the [GED subject descriptions](https://www.ged.com/about-test/test-subjects.html).

From the repository root, run:

```sh
python3 scripts/ged_forms.py questionbank/ged_original/forms.template.json
```

For each unassigned combination, the report shows how many slots need writing and how many approved, unused reserve variant families match. These counts precede passage grouping, so the same family can be a candidate for more than one combination. Assign specific stable item IDs, then run with `--require-filled` to check all assignments together. Keep every approved item that shares a passage in adjacent slots within one section. Use one close variant across the whole collection of forms.

Empty sections, unassigned slots, and partial passage groups fail the filled-inventory check. A passing result establishes that the team's specified slots have distinct, approved assignments within the published time budget. The subject lead must separately review the blueprint, actual learner pacing, reference sheets, calculator operation and interaction fidelity before enabling a full test in the app.
