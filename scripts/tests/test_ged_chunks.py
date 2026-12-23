from collections import defaultdict
import unittest
from scripts.ged_chunks.build import (
    get_marks,
    duplicate_checks,
    answer_run,
    format_line,
)
from scripts.ged_chunks.source import sections, packet


class ChunkTests(unittest.TestCase):
    def test_passage_stays_in_practice(self):
        lines = [
            "Intro",
            "CHAPTER 1",
            "Title",
            "Lesson 1: Art",
            "Practice 1",
            "Questions 1 through 2 refer to this text",
            "1. paragraph",
            "1. How?",
            "- A. x",
            "- B. y",
            "2. When?",
            "Title Practice Questions",
        ]
        parts = list(sections("Language", lines))
        self.assertEqual(
            [p["kind"] for p in parts],
            ["formats", "chapter", "lesson", "practice", "cumulative"],
        )
        roles = defaultdict(set, group={6}, question={8, 11})
        self.assertEqual(
            get_marks(lines, parts[3], roles),
            {6: "group", 8: "question", 11: "question"},
        )
        self.assertEqual(
            [i for p in parts for i in range(p["first"], p["last"] + 1)],
            list(range(1, len(lines) + 1)),
        )

    def test_no_model_no_inferred_starts(self):
        lines = ["1. How?", "- A. it", "- B. was"]
        self.assertFalse(
            get_marks(lines, dict(first=1, last=3, kind="practice"), defaultdict(set))
        )
        self.assertEqual(format_line(lines[1], None, False), "- **A.** it")
        self.assertEqual(format_line(lines[1], None, True), lines[1])

    def test_duplicate_with_different_choices(self):
        a = dict(stem="Which of these is supported by the chart?", options=list("1234"))
        b = dict(a, options=list("2345"))
        self.assertEqual(duplicate_checks([a, b])[0][0], "Repeated stem only")
        self.assertEqual(duplicate_checks([a, a])[0][0], "Identical stem and options")
        self.assertFalse(answer_run(["A. 1", "B. 2", "D. 4"], 0, 3))

    def test_unique_packet_key(self):
        p = dict(subject="Language", book="Language", kind="lesson", title="A")
        self.assertNotEqual(
            packet(p, [(1, "Question")])[0], packet(p, [(2, "Question")])[0]
        )

    def test_math_task_heading(self):
        self.assertEqual(
            format_line("- A. **Round as directed.**", None, False, True),
            "#### A. **Round as directed.**",
        )
        self.assertEqual(format_line("A. 3.25", None, False, True), "- **A.** 3.25")
