import json
import tempfile
import unittest
from hashlib import sha256
from pathlib import Path

from scripts.bank.ged_bank import read_bank, stage
from scripts.bank.ged_intake import check_source, convert, index, materialize, worklist


class IntakeTest(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.bank = Path(directory.name) / "bank"
        self.row = dict(
            id="01M",
            subject="math",
            skill="unit-rates",
            group="01M",
            task="Calculate a unit rate",
            format="short",
        )
        self.record = dict(
            source="Mass in kilograms.",
            stem="Rate per minute?",
            options=[],
            key="0.5",
            why="Divide one by two.",
            ref="private",
        )
        self.row["sha256"] = sha256(
            json.dumps(self.record, sort_keys=True).encode()
        ).hexdigest()
        self.draft, _ = convert(self.row, self.record, "0.5")

    def test_worklist_preserves_secondary_needs_and_frozen_siblings(self):
        rows = [
            dict(self.row, outcome="draft"),
            dict(
                self.row,
                id="02M",
                outcome="reference",
                format="essay",
                below="clarity",
                coverage="PARTIAL",
            ),
        ]
        self.assertEqual(
            list(worklist(rows)),
            [["math", "01M", "01M", "02M=reference", "02M=clarity", "02M", "02M"]],
        )

    def test_repeat_and_drift(self):
        drafts = [self.draft]
        self.assertEqual(materialize(self.bank, drafts, self.row, False), 0)
        self.assertFalse(self.bank.exists())
        self.assertEqual(materialize(self.bank, drafts, self.row, True), 1)
        self.assertEqual(materialize(self.bank, drafts, self.row, True), 0)
        with self.assertRaisesRegex(ValueError, "reconcile"):
            materialize(self.bank, drafts, dict(self.row, sha256="changed"), True)
        self.assertEqual(read_bank(self.bank), drafts)
        with self.assertRaisesRegex(ValueError, "no approved practice"):
            stage(drafts, self.bank, self.bank / "public")

    def test_duplicate_and_group_conflict(self):
        with self.assertRaisesRegex(ValueError, "duplicate ID"):
            index([self.row, self.row])
        for second in (
            self.draft,
            dict(self.draft, id="ged.math.other", passage="changed"),
            dict(self.draft, id="ged.math.other", placement="reserve"),
        ):
            with self.assertRaises(ValueError):
                materialize(self.bank, [self.draft, second], {}, True)
            self.assertFalse(self.bank.exists())

    def test_verify_evidence(self):
        check_source(self.row, self.record, self.record)
        with self.assertRaisesRegex(ValueError, "changed source"):
            check_source(self.row, dict(self.record, why="different"), self.record)
        with self.assertRaisesRegex(ValueError, "shared passage"):
            check_source(self.row, self.record, dict(source="another source"))
        with self.assertRaisesRegex(ValueError, "independent answer"):
            convert(self.row, self.record, "2")

    def test_units_and_missing_equivalents(self):
        accepted = self.draft["solution"]["accepted"]
        self.assertIn("1/2 kg/min", accepted)
        self.assertNotIn("0.5 kg", accepted)
        with self.assertRaisesRegex(ValueError, "missing numeric equivalents"):
            convert(dict(self.row, id="99M"), self.record, "0.5")

    def test_placeholder_and_exact_choice(self):
        with self.assertRaisesRegex(ValueError, "exemplar"):
            convert(
                dict(self.row, format="essay"),
                dict(self.record, key="Extended response"),
                "A",
            )
        record = dict(self.record, key="B", options=["5", "0.5", "0.05", "50"])
        draft, _ = convert(dict(self.row, format="choice"), record, "B")
        self.assertEqual(draft["solution"]["answer"], "0.5")
        self.assertEqual(draft["independentAnswer"], "0.5")
        self.assertIsNone(draft["reviewer"])
        self.assertNotIn("ref", draft)
