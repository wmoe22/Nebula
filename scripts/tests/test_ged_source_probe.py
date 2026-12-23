import unittest

from pathlib import Path
from runpy import run_path

project = run_path(str(Path(__file__).resolve().parents[2] / "improve/question-generation/v3/sa6.py"))["project"]


class SourceProbeTest(unittest.TestCase):
    def setUp(self):
        self.q = dict(id="s", passage="First\nOld date\n\nSecond\nNew date",
                      prompt="Which?", choices=["Early", "Late"], solution={"answer": "Early"})
        self.change = dict(old="Old", new="Revised", answer="Late")

    def test_partial_views_expose_only_assigned_material(self):
        for view, expected in [("none", None), ("labels", "First\n\nSecond"),
                               ("first", "First\nOld date\n\nSecond"),
                               ("second", "First\n\nSecond\nNew date")]:
            item, key = project(self.q, view, {})
            self.assertEqual(item.get("passage"), expected)
            self.assertEqual(key, "Early")

    def test_flip_changes_one_record(self):
        item, key = project(self.q, "change1", {("s", 1): self.change})
        self.assertEqual(key, "Late")
        self.assertEqual(item, dict(prompt="Which?", passage="First\nRevised date\n\nSecond\nNew date"))
        self.assertIn("Old date", self.q["passage"])

    def test_invalid_edits_are_rejected(self):
        for edit in [dict(old="New"), dict(new="Old"), dict(answer="Early"), dict(answer="Absent")]:
            with self.assertRaises(ValueError):
                project(self.q, "change1", {("s", 1): self.change | edit})
