import unittest

from scripts.authoring.ged_owner_feedback import compare, recommendation


class OwnerFeedbackTests(unittest.TestCase):
    def test_difficulty_is_separate_from_editorial_advice(self):
        flags = dict(checks=["PASS"] * 3, critical=False, material=False, coordinator_hold=False)
        keep = dict(decision="Keep", edit=False)
        for level in (None, "Easy", "Medium", "Hard"):
            self.assertEqual(recommendation(dict(keep, difficulty=level), **flags), "Keep")
        self.assertEqual(recommendation(dict(keep, edit=True), **flags), "Revise")
        for flag in ("critical", "material", "coordinator_hold"):
            self.assertEqual(recommendation(keep, **{**flags, flag: True}), "Revise")
        for criterion in range(3):
            for result, expected in (("HOLD", "Check evidence"), ("BLOCK", "Revise")):
                checks = ["PASS"] * 3
                checks[criterion] = result
                self.assertEqual(recommendation(keep, **{**flags, "checks": checks}), expected)

    def setUp(self):
        self.mapping = {"Q1": "b", "Q2": "a", "Q3": "c"}
        self.predictions = {key: dict(decision="Keep", edit=False, reason="Direct task")
                            for key in self.mapping}
        self.feedback = [
            dict(slot="a", decision="Revise", note="Wording", response="private"),
            dict(slot="b", decision="Keep", note="Keep text, revise question"),
            dict(slot="c", decision="Pending", note=""),
        ]

    def test_compare_by_slot_without_inferring_edits_from_decision(self):
        report = compare(self.mapping, self.predictions, self.feedback)
        self.assertEqual(report["decided"], 2)
        self.assertEqual(report["exact"], report["always_keep"])
        self.assertEqual(report["by_decision"]["Revise"], [0, 1])
        self.assertEqual([r["slot"] for r in report["notes_to_compare"]], ["b", "a"])
        self.assertNotIn("private", str(report))

    def test_duplicate_slots_and_incomplete_predictions_fail(self):
        with self.assertRaises(ValueError):
            compare(self.mapping, self.predictions, self.feedback + self.feedback[:1])
        del self.predictions["Q2"]
        with self.assertRaises(ValueError):
            compare(self.mapping, self.predictions, self.feedback)
