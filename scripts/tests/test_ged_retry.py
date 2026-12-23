from unittest import TestCase
from scripts.ged_refinement.check_edges import tighten
from scripts.ged_refinement.math_evidence import notation, positioned, dual
from scripts.ged_refinement.retry import boundary
from scripts.ged_refinement.retry_report import geometry, assess
from scripts.ged_refinement.pilot import EXTRA


def result(stem="7^3"):
    return dict(
        number="2",
        stem=stem,
        choices=[],
        adjacent=False,
        incomplete=False,
        visual=False,
    )


class EvidenceTest(TestCase):
    def test_superscript_alignment(self):
        self.assertEqual(notation("3 _x_<sup>2</sup> − 6"), notation("3x² - 6"))
        self.assertNotEqual(notation("3x2"), notation("3x²"))
        self.assertNotEqual(notation("34"), notation("3^4"))
        self.assertNotEqual(notation("10^-4"), notation("10^4"))

    def test_raised_glyph_requires_unique_predecessor(self):
        spans = {30: [(40, 65, 44, "2. 7")], 27: [(65, 70, 37, "3")]}
        pdf, marks = positioned(spans, 0, 100)
        self.assertTrue(geometry(dict(number=2), result(), "2. 7³", pdf, marks))
        self.assertFalse(geometry(dict(number=2), result(), "2. 73", pdf, marks))
        spans[30].append((42, 64, 44, "4"))
        self.assertEqual(positioned(spans, 0, 100)[1], [])

    def test_no_exponent_when_digit_is_on_same_line(self):
        self.assertEqual(
            positioned({40: [(1, 20, 54, "x"), (20, 25, 50, "2")]}, 0, 100)[1], []
        )

    def test_unreadable_digits_stay_held(self):
        self.assertEqual(
            dual(result("28.8 ÷ 8"), result("8.8 ÷ 8")), "numeric_conflict"
        )
        self.assertEqual(dual(result("x−8"), result("x+8")), "numeric_conflict")
        self.assertEqual(dual(result("x^3"), result("x³")), "same_body")

    def test_dual_agreement_cannot_override_known_dispute(self):
        prior = dict(id=EXTRA, subject="Math", markdown="2. 7^3", qwen=result())
        _, _, issues, _ = assess(prior, dict(number=2), "2. 7^3", result(), result())
        self.assertIn("known_digit_dispute", issues)

    def test_wrong_start_and_second_read_are_both_held(self):
        prior = dict(id="x", subject="Math", markdown="2. 7^3", qwen=result())
        _, _, issues, _ = assess(
            prior, dict(number=2), "1. Other 2. 7^3", result(), result("7^2")
        )
        self.assertIn("check_start", issues)
        self.assertIn("numeric_conflict", issues)

    def test_trim_cues(self):
        self.assertTrue(boundary("Answers and explanations begin on page 70.", 1))
        self.assertTrue(boundary("Questions 3 through 5 refer to this chart.", 2))
        self.assertFalse(boundary("Question 2 refers to this chart.", 2))
        self.assertFalse(boundary("B. Check the date.", 2))

    def test_tightening_preserves_continuation(self):
        old = dict(boxes=[[1, 70, 800, 600]])
        wide = dict(boxes=[[1, 52, 800, 600], [2, 0, 124, 600]])
        result = tighten(wide, old)
        self.assertEqual(result["boxes"], [[1, 70, 800, 600], [2, 0, 124, 600]])
        self.assertEqual(wide["boxes"][0][1], 52)


class ReviewEditionTest(TestCase):
    def test_stages_and_extra_are_separate(self):
        from scripts.ged_refinement.edition import combine

        first = dict(
            id="q",
            subject="Science",
            source="Science",
            first=1,
            last=3,
            group="g",
            lines=["2. hello", "", "3. next"],
            group_lines=["Passage"],
        )
        original = dict(
            id="q",
            subject="Science",
            comparison="trailing_material",
            qwen=result("hello"),
            native_pdf="2. hello",
            prior=[],
            flags=[],
            crop={},
            response_sha256="p",
        )
        baseline = {"q": original, EXTRA: dict(comparison="review")}
        rows = combine(baseline, {EXTRA: {}}, {"q": first})
        self.assertEqual(len(rows), 1)
        self.assertEqual(rows[0]["proposal"]["remainder"], ["", "3. next"])
        self.assertEqual(rows[0]["group_context"], ["Passage"])
        self.assertFalse(rows[0]["eligible_for_benchmark"])
        with self.assertRaises(ValueError):
            combine(baseline, {"q": {}, EXTRA: {}}, {"q": first})

    def test_held_item_cannot_become_a_proposal_from_matching_body(self):
        from scripts.ged_refinement.edition import combine

        src = dict(
            source="Math", first=1, last=1, group=None, lines=["2. 7^3"], group_lines=[]
        )
        baseline = {"m": dict(subject="Math", comparison="review", prior=[])}
        retry = {
            "m": dict(
                stage="held",
                first=result(),
                issues=["wrong_number"],
                native="2. 7^3",
                crop={},
                response_hashes=["x"],
            )
        }
        row = combine(baseline, retry, {"m": src})[0]
        self.assertEqual(row["disposition"], "held")
        self.assertIsNone(row["proposal"])


class MarkerTest(TestCase):
    def test_terminal_dot_requires_matching_digits_and_both_sources(self):
        from scripts.ged_refinement.retry_report import marker

        data = dict(result(), number="2.")
        self.assertEqual(marker(data, 2, "2. x", "2. x")["number"], "2")
        self.assertIs(marker(data, 12, "12. x", "12. x"), data)
        self.assertIs(marker(data, 2, "12. x", "2. x"), data)
        self.assertIs(marker(data, 2, "2. x", "12. x"), data)
        self.assertEqual(data["number"], "2.")


class DivisionTest(TestCase):
    def test_reversed_and_missing_digits(self):
        from scripts.ged_refinement.math_evidence import division_check

        md = "4. 6)3.12 5. 8)28.8"
        self.assertEqual(division_check(md, 4, result("6 ÷ 3.12")), "reversed_operands")
        self.assertEqual(division_check(md, 5, result("8.8 ÷ 8")), "changed_operands")
        self.assertEqual(division_check(md, 5, result("28.8 ÷ 8")), "same_operands")
        self.assertIsNone(division_check(md, 9, result()))
