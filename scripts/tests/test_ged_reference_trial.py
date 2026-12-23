import tempfile
import unittest
from pathlib import Path

from scripts.benchmarking.ged_reference_trial import answer_code, indexed, verdict


class ReferenceComparisonTest(unittest.TestCase):
    def test_one_deficit_overrides_multiple_wins(self):
        for side in ("L", "R"):
            self.assertEqual(verdict(["L", "R", side, side], side, True), "weaker")
            self.assertEqual(verdict(["=", side, "=", "="], side, True), "stronger")
            self.assertEqual(verdict(["="] * 4, side, True), "comparable")

    def test_partial_matches_cannot_pass(self):
        self.assertEqual(verdict(["R"] * 4, "R", False), "unmatched")
        for invalid in (["L"] * 3, ["L", "R", "=", ""]):
            with self.assertRaises(ValueError):
                verdict(invalid, "R", True)

    def test_scoring_uses_answer_text_after_shuffle(self):
        self.assertEqual(answer_code(["8", "12"], "12"), "B")
        self.assertEqual(answer_code(["12", "8"], "12"), "A")
        self.assertEqual(answer_code([], "12"), "12")

    def test_missing_duplicate_and_malformed_reviews(self):
        with tempfile.TemporaryDirectory() as root:
            p = Path(root) / "check.csv"
            for data in ("", "Q,A\nQ,A", "Q,", "Q,A,extra"):
                p.write_text("label,answer\n" + data)
                with self.assertRaises(ValueError):
                    indexed(p, ["Q"])
