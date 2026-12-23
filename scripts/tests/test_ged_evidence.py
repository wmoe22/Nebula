from unittest import TestCase
from scripts.ged_refinement.evidence import (
    index,
    marker_probe,
    marker_state,
    regressions,
)
from scripts.ged_refinement.followup import option_check
from scripts.ged_refinement.pilot import EXTRA


class EvidenceTests(TestCase):
    def test_duplicate_join(self):
        with self.assertRaises(ValueError):
            index([dict(id="a"), dict(id="a")])

    def test_dot_is_not_unresolved(self):
        self.assertEqual(
            marker_state(dict(marker_normalized=True, new_flags=["wrong_number"])),
            "terminal_dot",
        )

    def test_number_probe_preserves_raw_conflict_and_other_flags(self):
        first = dict(
            number="2",
            choices=[],
            stem="Example",
            visual=False,
            incomplete=True,
            adjacent=False,
        )
        row = dict(
            id="unknown",
            first=first,
            crop=dict(number=12),
            marker_normalized=False,
            new_flags=["wrong_number", "incomplete"],
            native="12. Example",
            original_markdown="12. Example",
        )
        self.assertEqual(
            marker_probe(row), dict(visibility="partial", conditional_text="review")
        )
        self.assertEqual(first["number"], "2")

    def test_image_only_fraction(self):
        row = dict(format="abcd", choice_counts=[4, 0])
        prior = ["A. 1/2", "B. b", "C. c", "D. d"]
        self.assertFalse(option_check(row, prior, "A.\nB. b\nC. c\nD. d"))
        self.assertTrue(option_check(row, prior, "A.\n1/2\nB. b\nC. c\nD. d"))
        self.assertFalse(option_check(row, prior, "A. 1/2\nC. c\nB. b\nD. d"))

    def test_dropdown_boundaries(self):
        row = dict(format="dropdown_3", choice_counts=[3, 0])
        old = ["a b", "c", "d"]
        self.assertTrue(option_check(row, old, "a b\nc\nd"))
        self.assertFalse(option_check(row, old, "a\nb c\nd"))
        with self.assertRaises(ValueError):
            option_check(row, old[:2], "a b\nc")

    def test_numeric_holds_must_survive(self):
        div = dict(
            original_markdown="4. 6)3.12",
            first=dict(stem="6 ÷ 3.12"),
            issues=["numeric_conflict"],
        )
        frac = dict(
            first=dict(stem="3/5"),
            issues=["fraction_missing_in_both_texts"],
            native="",
            original_markdown="",
        )
        extra = dict(
            original_markdown="5. 8)28.8",
            first=dict(stem="28.8 ÷ 8"),
            detail=dict(stem="28.8 ÷ 8"),
            issues=["known_digit_dispute"],
        )
        pairs = {"math-row-1924": div, "pretest-row-557": frac, EXTRA: extra}
        regressions(pairs)
        for record in (div, frac, extra):
            with self.assertRaises(ValueError):
                regressions(
                    {
                        k: dict(v, issues=[]) if v is record else v
                        for k, v in pairs.items()
                    }
                )
