import json
import tempfile
import unittest
from pathlib import Path

from scripts.authoring.ged_blind_packet import build


class BlindPacketTest(unittest.TestCase):
    def test_only_learner_fields_and_neutral_figure_names(self):
        with tempfile.TemporaryDirectory() as root:
            bank = Path(root) / "bank"
            (bank / "batches").mkdir(parents=True)
            (bank / "media").mkdir()
            item = dict(id="ged.math.secret", subject="math", skill="unit-rates",
                        variantGroup="secret", passageGroup="secret", difficulty="hard",
                        format="choice", expectedSeconds=90, placement="practice", origin="in-house",
                        author="secret", status="draft", prompt="Choose.", choices=["x", "y"],
                        figure=dict(file="secret.png", description="Data", notes="secret"),
                        solution=dict(answer="x", explanation="secret"))
            (bank / "batches/test.json").write_text(json.dumps([item]))
            (bank / "media/secret.png").write_bytes(b"\x89PNG\r\n\x1a\n")
            out = Path(root) / "review"
            build(bank, out)
            questions = json.loads((out / "learner/questions.json").read_text())
            self.assertEqual(questions, [dict(label="Q001", prompt="Choose.", format="choice",
                                              choices=["x", "y"], figure=dict(file="Q001.png", description="Data"))])
            self.assertTrue((out / "learner/Q001.png").exists())
            self.assertEqual(json.loads((out / "private-map.json").read_text()), {"Q001": "ged.math.secret"})
            with self.assertRaises(FileExistsError):
                build(bank, out)


    def test_production_screen_precedes_packet_creation(self):
        with tempfile.TemporaryDirectory() as root:
            bank = Path(root)
            (bank / "batches").mkdir()
            path = bank / "batches/test.json"
            out = bank / "review"
            solution = dict(answer="10", explanation="Multiply two by five.",
                            wrongReasons={"7": "Addition", "3": "Difference", "25": "Square"})
            item = dict(id="ged.math.first", subject="math", skill="unit-rates",
                        variantGroup="rates", format="choice", expectedSeconds=60,
                        placement="practice", origin="in-house", author="a", status="draft",
                        prompt="Five pairs contain how many objects?",
                        choices=["10", "7", "3", "25"], solution=solution)
            for changes, message in [
                (dict(prompt="Correct answer: 10"), "exposed answer"),
                (dict(prompt="Fill [TODO]"), "unfinished"),
                (dict(solution=dict(solution, explanation="10")), "repeats answer"),
                (dict(solution=dict(answer="10", explanation="Two times five")), "feedback"),
                (dict(choices=["10", "7"], solution=dict(solution, wrongReasons={"7": "Sum"})),
                 "four multiple-choice"),
                (dict(choices=["10", "7", "3", "1\u200b0"],
                      solution=dict(solution, wrongReasons={"7": "Sum", "3": "Difference",
                                                            "1\u200b0": "Other"})), "repeated options"),
            ]:
                path.write_text(json.dumps([dict(item, **changes)]))
                with self.assertRaisesRegex(ValueError, message):
                    build(bank, out, production=True)
                self.assertFalse(out.exists())
            other = dict(item, id="ged.math.second", choices=item["choices"][::-1])
            path.write_text(json.dumps([item, other]))
            with self.assertRaisesRegex(ValueError, "repeated question"):
                build(bank, out, production=True)
            path.write_text(json.dumps([item]))
            build(bank, out, production=True)
            packet = (out / "learner/questions.json").read_text()
            self.assertNotIn("wrongReasons", packet)
            self.assertNotIn("Multiply", packet)

    def test_complete_group_keeps_author_order_and_neutral_ids(self):
        with tempfile.TemporaryDirectory() as root:
            bank = Path(root)
            (bank / "batches").mkdir()
            base = dict(subject="languageArts", skill="reading-evidence", variantGroup="private",
                        format="choice", expectedSeconds=60, placement="practice", origin="in-house",
                        author="hidden", status="draft", choices=list("abcd"),
                        solution=dict(answer="a", explanation="fixture", wrongReasons=dict.fromkeys("bcd","reason")))
            items = [dict(base, id=f"ged.languagearts.secret-{i}", prompt=str(i),
                          passageGroup="private", passage="shared") for i in [6, 4, 2, 5, 1, 3]]
            items.insert(2, dict(base, id="ged.languagearts.other", prompt="other"))
            (bank / "batches/test.json").write_text(json.dumps(items))
            build(bank, bank / "out", production=True)
            raw = (bank / "out/learner/questions.json").read_text()
            questions = json.loads(raw)
            siblings = [q for q in questions if "passageGroup" in q]
            self.assertIn(siblings, (questions[:6], questions[1:]))
            self.assertEqual([q["sequence"] for q in siblings], list(range(1, 7)))
            self.assertEqual([q["prompt"] for q in siblings], list("642513"))
            self.assertEqual(len({q["passageGroup"] for q in siblings}), 1)
            for private in ("private", "secret", "hidden", "solution", "wrongReasons"):
                self.assertNotIn(private, raw)
