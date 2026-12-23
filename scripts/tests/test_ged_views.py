from contextlib import nullcontext
import json
import time
from unittest import TestCase
from unittest.mock import Mock
from xml.etree import ElementTree as ET

from scripts.ged_refinement.source_links import glyph, scope
from scripts.ged_refinement.view_worker import payload, parse, run


class ViewTests(TestCase):
    def test_scope(self):
        self.assertEqual(scope("Question 1 refers to a graph"), [1])
        self.assertEqual(scope("Questions 1 and 3 refer to a graph"), [1, 3])
        self.assertEqual(
            scope("B. Questions 7 through 9 refer to this text"), [7, 8, 9]
        )
        with self.assertRaises(ValueError):
            scope("Questions 4 through 2 refer to this text")

    def test_ambiguous_outline(self):
        root = ET.fromstring(
            '<svg xmlns:xlink="http://www.w3.org/1999/xlink"><g id="a"><path d="M1 2"/></g><g clip-path="url(#p)"><use x="1" y="2" xlink:href="#a"/></g></svg>'
        )
        self.assertTrue(glyph(root, 1, 2)[1])
        root.append(root[-1])
        with self.assertRaises(ValueError):
            glyph(root, 1, 2)

    def setUp(self):
        self.jobs = [
            (role, b"\xff\xd8\xff")
            for role, n in [("marker", 7), ("context", 6), ("options", 4)]
            for _ in range(n)
        ]
        self.vision = Mock()
        self.vision.server_session.return_value = nullcontext(time.monotonic())
        self.vision.crop_read.return_value = {"code": "123456"}

    def test_failed_control(self):
        with self.assertRaises(ValueError):
            list(run(self.vision, b"", "654321", self.jobs))
        self.vision.request.assert_not_called()

    def test_stop_on_three_failures(self):
        self.vision.request.return_value = dict(choices=[dict(finish_reason="length")])
        self.assertEqual(
            [i for i, _, _ in run(self.vision, b"", "123456", self.jobs)], [-1, 0, 1, 2]
        )

    def test_schema(self):
        for obj in [
            dict(digits="2.", uncertain=False),
            dict(digits="2", uncertain=0),
            dict(digits="2", uncertain=False, key=""),
        ]:
            self.assertIsNone(
                parse(
                    "marker",
                    dict(finish_reason="stop", message=dict(content=json.dumps(obj))),
                )
            )
        self.assertIn(
            "image/png",
            payload("marker", b"\x89PNG\r\n\x1a\n")["messages"][0]["content"][0][
                "image_url"
            ]["url"],
        )

    def test_all_roles(self):
        def response(path, request, timeout):
            role = request["response_format"]["json_schema"]["name"]
            obj = dict(
                marker=dict(digits="1"),
                context=dict(
                    heading="", body="", visuals=[], labels=[], rows=[["a", ""]]
                ),
                options=dict(entries=["Unlabeled"]),
            )[role]
            return dict(
                choices=[
                    dict(
                        finish_reason="stop",
                        message=dict(content=json.dumps(dict(obj, uncertain=False))),
                    )
                ]
            )

        self.vision.request.side_effect = response
        self.assertEqual(len(list(run(self.vision, b"", "123456", self.jobs))), 18)


class ViewComparisonTests(TestCase):
    def test_uncertain_exact_digit_stays_held(self):
        from scripts.ged_refinement.view_report import compare

        pair = dict(crop=dict(number=2))
        self.assertEqual(
            compare("marker", dict(digits="2", uncertain=True), pair),
            "uncertain_or_empty",
        )
        self.assertEqual(
            compare("marker", dict(digits="02", uncertain=False), pair), "conflict"
        )

    def test_preserve_order_labels_and_fraction(self):
        from scripts.ged_refinement.view_report import compare

        entries = ["1/2", "3", "4"]
        pair = dict(original_read=dict(choices=entries))
        for changed in (
            entries[::-1],
            entries[1:],
            ["A. 1/2", "3", "4"],
            ["12", "3", "4"],
        ):
            self.assertEqual(
                compare("options", dict(entries=changed, uncertain=False), pair),
                "conflict",
            )
        self.assertEqual(
            compare("options", dict(entries=entries, uncertain=False), pair),
            "ordered_match",
        )


class BodyTests(TestCase):
    def test_marker_does_not_clear_another_issue_or_missing_choice(self):
        from scripts.ged_refinement.view_review import consistent_body

        pair = dict(
            issues=["wrong_number"],
            crop=dict(number=2),
            first=dict(stem="X", choices=["A. y"]),
            native="2. X A. y",
            original_markdown="2. X A. y",
        )
        self.assertTrue(consistent_body(pair, "2"))
        self.assertFalse(consistent_body(pair, "1"))
        self.assertFalse(
            consistent_body(dict(pair, issues=["wrong_number", "incomplete"]), "2")
        )
        self.assertFalse(consistent_body(dict(pair, native="2. X"), "2"))
