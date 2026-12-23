import csv
import hashlib
import json
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

from scripts.authoring.ged_examples import TASKS, packet
from scripts.authoring.ged_originality import compare, screen, text

SAMPLE = "At dawn the ferry crew counted 48 empty seats on the upper deck."


class AuthoringTest(unittest.TestCase):
    def setUp(self):
        temp = TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        self.library = self.root / "library"
        self.source = self.library / "Math Questions/Pretest.md"
        self.source.parent.mkdir(parents=True)
        self.source.write_text("## Ferry\n\n**8.** " + SAMPLE)
        self.draft = self.root / "math.md"
        self.bank = self.root / "bank"
        self.bank.mkdir()

    def test_changed_numbers_and_markdown_labels(self):
        self.draft.write_text("### 01. Seating\n" + SAMPLE.replace("48", "90"))
        report = screen(self.draft, self.library, self.bank)
        match = next(x for x in report["leads"] if x["signal"] == "number-normalized")
        self.assertEqual((match["draft_line"], match["source_line"]), (2, 3))
        self.assertEqual(report["status"], "manual_review_required")

    def test_reordered_choice_and_repeated_drafts(self):
        option = "The crew checked the upper deck first."
        self.source.write_text("- **B.** " + option)
        self.draft.write_text(
            f"## Passage\n{SAMPLE}\n### 01. One\n- D. {option}\n### 02. Two\n- C. {option}"
        )
        report = screen(self.draft, self.library, self.bank)
        self.assertEqual(report["text_blocks"]["within_batch"], 3)
        self.assertEqual(
            [x["pool"] for x in report["leads"]],
            ["reference", "reference", "within_batch"],
        )

    def test_phrase_cluster(self):
        before = text(
            "a",
            "Cloud cover reduces solar exposure in valleys where tree cover is also dense today",
        )
        after = text(
            "b",
            "Cloud cover reduces solar exposure in regions where tree cover is also dense today",
        )
        self.assertEqual(next(compare([before], [after]))["signal"], "phrase cluster")

    def test_bank_and_explicit_inventory(self):
        batch = self.bank / "items.json"
        item = {
            "id": "a",
            "status": "approved",
            "prompt": "Find the crossing time.",
            "passageGroup": "ferry",
            "passage": SAMPLE,
        }
        batch.write_text(
            json.dumps(
                [
                    item,
                    dict(item, id="b", prompt="Estimate the cost."),
                    dict(item, id="c", status="draft"),
                ]
            )
        )
        self.draft.write_text(SAMPLE)
        extra = self.root / "unverified.md"
        extra.write_text(SAMPLE)
        report = screen(self.draft, self.library, self.bank)
        self.assertEqual(report["text_blocks"]["bank"], 3)
        self.assertTrue(any(x["pool"] == "bank" for x in report["leads"]))
        self.assertFalse(any("inventory" in x["pool"] for x in report["leads"]))
        report = screen(self.draft, self.library, self.bank, [extra])
        self.assertTrue(any("inventory" in x["pool"] for x in report["leads"]))

    def test_missing_source_or_submission(self):
        self.draft.write_text("")
        with self.assertRaises(ValueError):
            screen(self.draft, self.library, self.bank)
        self.draft.write_text(SAMPLE)
        with self.assertRaises(ValueError):
            screen(self.draft, self.root / "empty", self.bank)

    def test_packet_includes_every_verified_group_once(self):
        self.assertEqual(len(TASKS), 62)
        source2 = self.source.with_name("Practice Test.md")
        source2.write_text("Different material")
        catalog = self.root / "catalog.csv"
        with catalog.open("w") as f:
            w = csv.writer(f)
            w.writerow("task status file question start end pages sha256".split())
            for path, q, status in [
                (self.source, "8", "verified"),
                (self.source, "9", "verified"),
                (source2, "4", "verified"),
                (source2, "5", "held"),
            ]:
                w.writerow(
                    [
                        "01",
                        status,
                        path.relative_to(self.library),
                        q,
                        1,
                        len(path.read_text().splitlines()),
                        "page 1",
                        hashlib.sha256(path.read_bytes()).hexdigest(),
                    ]
                )
        result = "\n".join(packet("01", catalog, self.library))
        self.assertIn("3 verified questions in 2 source groups", result)
        self.assertEqual(result.count(SAMPLE), 1)
        self.assertIn("Different material", result)
        with self.assertRaises(ValueError):
            list(packet("03", catalog, self.library))
        self.source.write_text("Mismatched material")
        with self.assertRaises(ValueError):
            list(packet("01", catalog, self.library))
