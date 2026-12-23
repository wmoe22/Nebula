import json
from pathlib import Path
import sys
import tempfile
import unittest

# Support direct execution through the original CLI path.
if not __package__:
    sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from scripts.bank.ged_bank import SKILLS, read_bank, stage


class OriginalCatalogTest(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        self.bank = self.root / "input"
        (self.bank / "batches").mkdir(parents=True)
        self.path = self.bank / "batches/fixture.json"
        self.output = self.root / "out"
        self.rows = [
            dict(id=f"ged.{sub.lower()}.{placement}", subject=sub, skill=next(iter(skills)),
                 variantGroup=placement, difficulty="medium", format="choice", expectedSeconds=90,
                 placement=placement, origin="in-house", author="a", reviewer="b", status="approved",
                 independentAnswer="x", prompt=f"{sub}-{placement}", choices=["x", "y"],
                 solution=dict(answer="x", explanation="fixture"))
            for sub, skills in SKILLS.items() for placement in ("practice", "diagnostic")
        ]

    def read(self):
        self.path.write_text(json.dumps(self.rows))
        return read_bank(self.bank)

    def test_staged_catalog_uses_reviewed_original_rows_only(self):
        draft = dict(self.rows[0], id="ged.math.draft", status="draft", prompt="do-not-ship")
        self.rows.append(draft)
        stage(self.read(), self.bank, self.output)
        text = (self.output / "practice_sets.json").read_text()
        self.assertNotIn("do-not-ship", text)
        self.assertEqual(sum(len(s["questions"]) for s in json.loads(text)), 8)

    def test_wrong_reasons_follow_choice_text(self):
        self.rows[0]["solution"]["wrongReasons"] = {"y": "Wrong unit."}
        stage(self.read(), self.bank, self.output)
        self.assertIn("Wrong unit.", (self.output / "practice_sets.json").read_text())
        self.rows[0]["choices"].append("z")
        with self.assertRaisesRegex(ValueError, "every incorrect choice"):
            self.read()

    def test_stage_preserves_only_supplied_observations(self):
        del self.rows[0]["difficulty"]
        self.rows[1]["difficulty"] = None
        self.rows[2]["difficulty"] = ""
        self.rows[3]["difficulty"] = "hard"
        stage(self.read(), self.bank, self.output)
        sets = json.loads((self.output / "practice_sets.json").read_text())
        by_id = {q["id"]: q for s in sets for q in s["questions"]}
        for row in self.rows[:3]:
            self.assertNotIn("difficulty", by_id[row["id"]])
        self.assertEqual(by_id[self.rows[3]["id"]]["difficulty"], "hard")

    def test_provenance_review_and_keys(self):
        for changes in (dict(origin="prototype"), dict(reviewer="A"), dict(independentAnswer="y"),
                        dict(figure={"file": "absent.png", "description": "fixture"}, passageGroup="figure")):
            with self.subTest(changes):
                original = self.rows[0]
                self.rows[0] = dict(original, **changes)
                with self.assertRaises(ValueError):
                    self.read()
                self.rows[0] = original

    def test_families_cannot_leak_from_reserve_into_practice(self):
        self.rows.append(dict(self.rows[0], id="ged.math.reserve", placement="reserve"))
        with self.assertRaisesRegex(ValueError, "family split"):
            self.read()

    def test_missing_subject_keeps_previous_output(self):
        stage(self.read(), self.bank, self.output)
        target = self.output / "practice_sets.json"
        original = target.read_bytes()
        with self.assertRaisesRegex(ValueError, "no approved diagnostic"):
            stage(self.read()[:-1], self.bank, self.output)
        self.assertEqual(target.read_bytes(), original)
