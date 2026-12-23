"""Synthetic controls. No private inputs required."""
import unittest
from fractions import Fraction as F

from audit import check
from results import compare, decision


class TestImpact(unittest.TestCase):
    def test_probability_both_directions(self):
        for inputs, expected in [([1, 5, 2, 4], [1, 3]), ([2, 4, 1, 5], [3, 1])]:
            result = check("P", list(map(F, inputs)), ["1/10", "1/5", "1/4", "1/2"])
            self.assertEqual(result["correct"], [0])
            self.assertEqual(result["survivors"], expected)

    def test_quotient_and_structure_separate(self):
        r = check("C", list(map(F, ["5.8", "0.2", 0])), ["28", "29", "30", "31"])
        self.assertEqual(r["correct"], [1])
        self.assertFalse(any(r["features"]))

    def test_duplicate_pair_reversed(self):
        r = check("Q", list(map(F, [1, -1, -6, 1])), ["3, -2", "-2, 3", "1, -6", "0, 3"])
        self.assertEqual(r["correct"], [0, 1])
        self.assertFalse(r["distinct"])

    def test_decision(self):
        good = dict(marks=[4]*9, usable=True, evidence="Verified", critical="none")
        for difficulty in (None, "easy", "medium", "hard"):
            self.assertTrue(decision(dict(answer=2), dict(good, difficulty=difficulty), 2)["passed"])
        for changes in (dict(critical="bypass"), dict(usable=False), dict(marks=[5]*8+[2])):
            self.assertFalse(decision(dict(answer=2), dict(good, **changes), 2)["passed"])
        self.assertFalse(decision(dict(answer=0), good, 2)["passed"])

    def test_pairs(self):
        baseline = dict.fromkeys(range(12), False)
        self.assertEqual(compare(baseline, baseline), (0, 0, 12, 1))
        self.assertEqual(compare({i: i < 5 for i in range(12)}, baseline), (5, 0, 7, 0.0625))


if __name__ == "__main__":
    unittest.main()
