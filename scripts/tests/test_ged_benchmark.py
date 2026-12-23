import unittest

from scripts.benchmarking.ged_benchmark import comparison_results, joint_probability_probe


class ProbabilityTest(unittest.TestCase):
    def test_check_each_event_and_allow_equality_by_default(self):
        choices = ["1/8", "1/4", "3/8", "1/2"]
        self.assertIsNone(joint_probability_probe(choices, "1/8", "1/2", strict=True))
        self.assertIsNone(joint_probability_probe(choices, "1/8", "1/4"))
        self.assertEqual(joint_probability_probe(choices, "1/8", "1/4", strict=True), "bypass")
        with self.assertRaisesRegex(ValueError, "violates"):
            joint_probability_probe(choices, "1/4", "1/4", strict=True)


class ComparisonTest(unittest.TestCase):
    def setUp(self):
        self.mapping = {"SA": {
            "1A": dict(slot="SA4", version=2, id="new"),
            "1B": dict(slot="SA4", version=1, id="old"),
        }}
        self.row = dict(slot="SA4", focus="target", v1_id="old", v2_id="new",
                        blind_side_v1="1B", blind_winner="A", reason="Evidence", reviewer="AI")

    def test_side_is_not_version(self):
        for winner, expected in [("A", "V2"), ("B", "V1"), ("Unresolved", "Unresolved")]:
            results = comparison_results([dict(self.row, blind_winner=winner)], self.mapping)
            self.assertEqual(results["target"], {expected: 1})
            self.assertFalse(results["control"])

    def test_mismatches_are_not_counted(self):
        for change in [dict(blind_side_v1="1A"), dict(v2_id="old"), dict(reason=""),
                       dict(blind_winner=""), dict(reviewer="")]:
            with self.assertRaises(ValueError):
                comparison_results([dict(self.row, **change)], self.mapping)
        with self.assertRaises(ValueError):
            comparison_results([self.row, self.row], self.mapping)
