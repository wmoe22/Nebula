import json
import unittest

from scripts.bank.ged_forms import DEFAULT, inspect_forms


def slot(item=None, **changes):
    return {"skill": "interpret-data", "difficulty": "medium", "format": "choice", "itemId": item, **changes}


def row(item, **changes):
    return {**slot(), "id": item, "subject": "science", "placement": "reserve",
            "status": "approved", "variantGroup": item, "expectedSeconds": 60, **changes}


def form(*ids, name="science-a"):
    return {"id": name, "subject": "science", "sections": [[slot(i) for i in ids]]}


class TestGedForms(unittest.TestCase):
    def test_empty_template_requests_all_seven_section_mixes(self):
        report, gaps = inspect_forms(json.loads((DEFAULT / "forms.template.json").read_text()), [])
        self.assertEqual(len(gaps), 7)
        self.assertIn("45 min included", " ".join(report))

    def test_shortage_counts_independent_approved_families(self):
        items = [row("a"), row("b", variantGroup="a"), row("c", status="draft"), row("d", placement="practice")]
        _, gaps = inspect_forms({"forms": [form(None, None)]}, items)
        self.assertIn("2 open slots, 1 available variant families", gaps[0])

    def test_labels_do_not_change_assignment_or_supply(self):
        plan = {"forms": [form("a", None)]}
        items = [row("a"), row("b")]
        baseline = inspect_forms(plan, items)
        for item in items:
            item["difficulty"] = "hard"
        self.assertEqual(inspect_forms(plan, items), baseline)
        for item in items + plan["forms"][0]["sections"][0]:
            del item["difficulty"]
        self.assertEqual(inspect_forms(plan, items), baseline)

    def test_related_items_are_adjacent_and_stay_on_one_form(self):
        items = [row("a", passageGroup="ref"), row("b", passageGroup="ref"), row("c")]
        _, gaps = inspect_forms({"forms": [form("a", "b", "c")]}, items)
        self.assertEqual(gaps, [])
        self.assertIn("reserve the rest", inspect_forms({"forms": [form("a")]}, items)[1][0])
        with self.assertRaisesRegex(ValueError, "stay together"):
            inspect_forms({"forms": [form("a", "c", "b")]}, items)
        with self.assertRaisesRegex(ValueError, "stay together"):
            inspect_forms({"forms": [form("a"), form("b", name="science-b")]}, items)

    def test_failures_identify_wrong_assignments(self):
        for item, message in [
            (row("a", format="short"), "misses slot"),
            (row("a", status="draft"), "approved subject reserve"),
            (row("a", expectedSeconds=90 * 60), "response time"),
        ]:
            with self.subTest(item=item), self.assertRaisesRegex(ValueError, message):
                inspect_forms({"forms": [form("a")]}, [item])
        with self.assertRaisesRegex(ValueError, "repeat variant"):
            inspect_forms({"forms": [form("a"), form("b", name="science-b")]},
                          [row("a"), row("b", variantGroup="a")])

    def test_rla_essay_checks_section_and_clock(self):
        essay = slot("e", skill="extended-response", format="essay")
        spec = {"forms": [{"id": "rla", "subject": "languageArts", "sections": [[], [essay], []]}]}
        item = row("e", subject="languageArts", skill="extended-response", format="essay")
        with self.assertRaisesRegex(ValueError, "45 minutes"):
            inspect_forms(spec, [item])
        item["expectedSeconds"] = 2700
        self.assertEqual(len(inspect_forms(spec, [item])[1]), 2)
        spec["forms"][0]["sections"] = [[essay], [], []]
        with self.assertRaisesRegex(ValueError, "RLA part 2"):
            inspect_forms(spec, [item])


if __name__ == "__main__":
    unittest.main()
