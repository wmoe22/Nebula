"""Exercise the private runner without installing Modal or sending any requests."""

import json
import runpy
import time
import unittest
from unittest.mock import MagicMock, patch


class QwenLoopTest(unittest.TestCase):
    def setUp(self):
        with patch.dict("sys.modules", modal=MagicMock()):
            self.loop = runpy.run_module("scripts.authoring.ged_qwen_loop")
        self.job = dict(
            subject="math",
            tasks=[dict(label="rates", examples=["Example"] * 10)] * 3,
            low=1,
            high=10,
            brief="Compare rates.",
        )
        self.draft = dict(
            passage="Sample passage",
            items=[
                dict(
                    prompt="Which rate?",
                    choices=["red", "blue", "yellow", "green"],
                    correct="A",
                    reasons=["one", "two", "three", "four"],
                    method="Divide",
                    tip="Keep units",
                )
            ]
            * 3,
        )

    def test_defects_trigger_repair_then_fresh_checks(self):
        m = self.loop
        events = []

        def reply(text, schema, seed, limit, temp):
            first = seed < 10
            if schema is m["PATTERNS"]:
                self.assertEqual(text.count("Example"), 30)
                result = dict(
                    items=[
                        dict(
                            operation="calculate rate",
                            evidence="units",
                            misconceptions="inverse",
                            avoid="shortcuts",
                        )
                    ]
                    * 3
                )
            elif schema is m["DRAFT"]:
                self.assertIn("calculate rate", text)
                if not first:
                    for issue in (
                        "NONE",
                        "MULTIPLE",
                        "shortcut: giveaway",
                        "Reason C: wrong unit",
                    ):
                        self.assertIn(issue, text)
                result = self.draft
            elif schema is m["SOLVE"]:
                packet = json.loads(text.splitlines()[-1])
                answers = []
                for i, q in enumerate(packet["items"]):
                    self.assertEqual(set(q), {"prompt", "choices"})
                    answer = "ABCD"[q["choices"].index("red")]
                    if first and i < 2:
                        answer = ["NONE", "MULTIPLE"][i]
                    answers.append(dict(answer=answer, evidence="calculation"))
                result = dict(items=answers)
            elif schema is m["CRITIQUE"]:
                result = dict(
                    items=[dict(m["THRESHOLDS"], correct=True, original=True, issue="")]
                    * 3
                )
            elif schema is m["LEARNER"]:
                self.assertNotIn('"correct"', text)
                self.assertNotIn('"reasons"', text)
                result = dict(
                    items=[
                        dict(
                            shortcut="giveaway" if first and i == 2 else "",
                            weakChoice="",
                            wording="",
                        )
                        for i in range(3)
                    ]
                )
            else:
                self.assertIs(schema, m["TEACHER"])
                self.assertIn('"reasons"', text)
                result = dict(
                    items=[
                        dict(
                            reasons=[
                                "",
                                "",
                                "wrong unit" if first and i == 2 else "",
                                "",
                            ],
                            method="",
                            tip="",
                        )
                        for i in range(3)
                    ]
                )
            return dict(finish="stop", raw=json.dumps(result))

        with patch.dict(m["run_group"].__globals__, query=reply):
            m["run_group"](
                self.job, 0, time.monotonic(), lambda *event: events.append(event)
            )
        self.assertEqual([role for _, role, _ in events].count("patterns"), 1)
        self.assertEqual([role for _, role, _ in events].count("review"), 1)
        self.assertNotIn("solution", events[-2][2]["items"][0])
        self.assertEqual(events[-1][2]["items"][0]["status"], "draft")
        gates = [data["passed"] for _, role, data in events if role == "gate"]
        self.assertEqual(gates, [[False] * 3, [True] * 3])
        self.assertEqual(sum(role.startswith("solve") for _, role, _ in events), 6)

    def test_held_siblings_excluded(self):
        blind, rows = self.loop["review_packets"](
            self.job, self.draft, [["error"], [], ["error"]]
        )
        self.assertEqual(len(blind), 1)
        self.assertEqual(len(rows), 1)
        self.assertEqual(rows[0]["solution"]["answer"], "red")
        self.assertNotIn("correct", blind[0])

    def test_truncated_audits_hold_the_group(self):
        for role in ("LEARNER", "TEACHER"):
            flags = self.loop["audit_flags"](
                dict(finish="length", raw="{"), self.loop[role]
            )
            self.assertEqual(len(flags), 3)
            self.assertTrue(all(flags))
