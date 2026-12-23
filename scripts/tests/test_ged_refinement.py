from pathlib import Path
from tempfile import TemporaryDirectory
from unittest import TestCase
from unittest.mock import patch

from scripts.ged_refinement.audit import (
    inspect,
    locate,
    page_index,
    sample,
    SUBJECTS,
    write_run,
)
from scripts.ged_refinement.structure import boundaries, bracket


class RefinementTests(TestCase):
    def test_inline_first_option(self):
        seq, flags = inspect("**2.** Pick one A. alpha\n- B. beta\nC. gamma\nD. delta")
        self.assertEqual(seq, "ABCD")
        self.assertFalse(flags)

    def test_merged_sets(self):
        options = "\nA. one\nB. two\nC. three\nD. four"
        _, flags = inspect("1. Pick" + options + "\n. 2. Select" + options)
        self.assertTrue(
            {"embedded_number", "multiple_abcd_runs", "repeated_label"} <= flags
        )

    def test_alternative_format(self):
        seq, flags = inspect("1. Enter a number.\n```\nA. OCR\n```")
        self.assertEqual(seq, "")
        self.assertEqual(flags, {"no_line_choices"})

    def test_boundary_offsets_and_ocr(self):
        self.assertEqual(
            list(boundaries(["1. X", "```", "2. OCR", "```", ". 2. Y"], 7)),
            [{"number": 1, "line": 7}, {"number": 2, "line": 11}],
        )

    def test_ambiguous_text_is_not_located(self):
        body = "a b c d e f g h"
        self.assertEqual(locate(body, page_index([body, body])), [])
        self.assertEqual(locate(body, page_index(["", body])), [2])

    def test_limits_page_search(self):
        def item(n, page, book="Math"):
            return dict(source=book, lines=[n, n], text_page_candidates=[page])

        self.assertEqual(bracket(item(2, 0), [item(1, 7), item(3, 9)]), [7, 8, 9])
        self.assertEqual(bracket(item(2, 0), [item(1, 7), item(3, 9, "Social")]), [])
        self.assertEqual(bracket(item(2, 0), [item(1, 7), item(3, 30)]), [])

    def test_pilot_is_deterministic_and_grouped(self):
        rows = [
            dict(
                id=f"{s}-{i}",
                subject=s,
                group=f"{s}-{i // 2}",
                risks=[],
                kind="practice",
                labels="ABCD",
                review_lines=[],
            )
            for s in SUBJECTS
            for i in range(52)
        ]
        picks = sample(rows)
        self.assertEqual(picks, sample(rows[::-1]))
        self.assertEqual(len({p["group"] for p in picks}), 100)
        self.assertTrue(all(p["split"] == "development" for p in picks))

    def test_reuse_rejects_tampering(self):
        with (
            TemporaryDirectory() as tmp,
            patch("scripts.ged_refinement.audit.ROOT", Path(tmp)),
            patch("builtins.print"),
        ):
            out = Path(tmp) / "work/private/audit"
            write_run({"input": "data"}, out)
            write_run({"input": "data"}, out)
            next(out.glob("*/input")).write_text("changed")
            with self.assertRaises(ValueError):
                write_run({"input": "data"}, out)
