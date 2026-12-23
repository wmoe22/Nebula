from unittest import TestCase
from unittest.mock import patch

from scripts.ged_refinement.crops import bounds
from scripts.ged_refinement.report import compare, source_text, validate, tokens


class VisionPilotTest(TestCase):
    def setUp(self):
        self.reading = dict(
            number="2",
            stem="Which is larger?",
            choices=["A. 2", "B. 1", "C. 3", "D. 5"],
            visual=False,
            incomplete=False,
            adjacent=False,
        )
        self.text = "2. Which is larger? A. 2 B. 1 C. 3 D. 5"

    def test_format_only(self):
        md = source_text(
            ["**2.** Which is larger?", "- A. 2", "- B. 1", "- C. 3", "- D. 5"]
        )
        self.assertEqual(compare(self.reading, 2, md, self.text), ("three_way", []))

    def test_joined_spans(self):
        self.assertEqual(
            compare(self.reading, 2, self.text + " 3. Next question", self.text)[0],
            "trailing_material",
        )

    def test_same_wrong_number_is_held(self):
        self.assertIn("wrong_number", validate(self.reading, 3))

    def test_cannot_ignore_sign_or_decimal(self):
        self.assertNotEqual(tokens("60"), tokens("6.0"))
        self.assertNotEqual(tokens("7 - 2"), tokens("7 + 2"))
        self.assertNotEqual(tokens("1 2"), tokens("12"))

    def test_invalid_replies(self):
        self.assertEqual(validate(None, 2), ["schema"])
        self.assertEqual(validate({**self.reading, "choices": [1]}, 2), ["schema"])
        self.assertEqual(validate({**self.reading, "adjacent": "false"}, 2), ["schema"])
        self.assertEqual(validate({**self.reading, "answer": "A"}, 2), ["schema"])

    def test_flags_block_even_when_text_agrees(self):
        for flag in ["visual", "adjacent", "incomplete"]:
            self.assertEqual(
                compare({**self.reading, flag: True}, 2, self.text, self.text),
                ("review", [flag]),
            )

    def test_repeated_choices_never_repaired_automatically(self):
        repeated = {**self.reading, "choices": ["A. 1", "A. 2", "A. 3", "A. 4"]}
        self.assertEqual(validate(repeated, 2), ["check_format"])

    def test_direction_reference_does_not_start_question(self):
        with patch(
            "scripts.ged_refinement.crops.layout",
            return_value=(
                {},
                [],
                [
                    (30, 60, 20, "and"),
                    (70, 85, 20, "2."),
                    (30, 45, 70, "2."),
                    (30, 45, 100, "3."),
                ],
                600,
                800,
            ),
        ):
            self.assertEqual(bounds("book", 1, 2), ((1, 66, 96, 600), False))

    def test_image_top_included(self):
        with patch(
            "scripts.ged_refinement.crops.layout",
            return_value=(
                {},
                [(80, 10, 140, 60)],
                [(60, 75, 35, "2."), (60, 75, 100, "3.")],
                600,
                800,
            ),
        ):
            self.assertEqual(bounds("book", 1, 2), ((1, 9, 96, 600), False))


class ProposalTest(TestCase):
    def test_remainder_and_group_survive(self):
        from scripts.ged_refinement.proposals import propose

        source = dict(
            first=27,
            last=29,
            lines=["**2.** Find x.", "", "3. Find y."],
            source="math",
            group="passage",
        )
        row = dict(
            id="r",
            comparison="trailing_material",
            flags=[],
            qwen=dict(number="2", stem="Find x.", choices=[]),
            native_pdf="2. Find x.",
            crop={},
            response_sha256="test",
        )
        result = propose(row, source)
        self.assertEqual(result["last"], 27)
        self.assertEqual(result["group"], "passage")
        self.assertEqual(
            result["original_lines"] + result["remainder"], source["lines"]
        )
        self.assertFalse(result["approved"])
        self.assertIsNone(propose({**row, "flags": ["missing_continuation"]}, source))
        self.assertIsNone(propose({**row, "native_pdf": "2. Find z."}, source))

    def test_inline_join_cannot_be_cut_at_arbitrary_token(self):
        from scripts.ged_refinement.proposals import prefix_end

        self.assertIsNone(prefix_end(["1. X 2. Y"], tokens("1. X")))
