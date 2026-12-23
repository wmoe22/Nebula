"""Synthetic checks for the reference-impact screen."""

from pathlib import Path
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch
import importlib.util
import json
import os
import sys
import contextlib
import io

spec = importlib.util.spec_from_file_location(
    "impact_check", Path(__file__).with_name("check.py")
)
check = importlib.util.module_from_spec(spec)
spec.loader.exec_module(check)


def item(slot="C1", choices=None, key=1):
    return dict(
        id=slot,
        stem="Fixture",
        choices=choices or ["1", "2", "3", "4"],
        key=key,
        check=[100, 1],
        explanation="Test",
    )


class ImpactTests(unittest.TestCase):
    def test_exact_and_independent(self):
        self.assertTrue(check.score(item(), ["1 2/5", "3/5"])["arithmetic"])
        self.assertFalse(check.score(item(), [100, 1])["arithmetic"])
        self.assertFalse(check.score(item(), ["1.2", 0.6])["feature"])

    def test_equivalent_options(self):
        r = check.score(item("P1", ["1/6", "2/12", "2/3", "3/4"]), [1, 2, 1, 3])
        self.assertFalse(r["arithmetic"])
        self.assertFalse(r["feature"])
        self.assertEqual(r["matches"], [0, 1])

    def test_equation(self):
        r = check.score(item("E1", ["−2", "0", "1", "3"], 0), [2, 3, -2])
        self.assertTrue(r["arithmetic"] and r["feature"])
        r = check.score(item("E1", ["−2", "0", "1", "3"], 0), [1, 1, -2])
        self.assertFalse(r["arithmetic"])

    def test_packet_roundtrip_and_locks(self):
        old = os.umask(0o077)
        self.addCleanup(os.umask, old)
        with TemporaryDirectory() as tmp, patch.object(check, "RUN", Path(tmp)):
            for author in check.ARMS:
                check.save(author + ".json", [item(), item("C2", key=-1)])
            with patch.object(check, "X_HASH", check.digest(Path(tmp) / "X.json")):
                packet, mapping = check.blind()
                self.assertEqual((packet, mapping), check.blind())
                self.assertEqual(len(packet), 3)
                for row in packet:
                    self.assertEqual(set(row), {"label", "stem", "choices"})
                    order = mapping[row["label"]]["order"]
                    self.assertEqual(row["choices"][order.index(1)], "2")
                self.assertEqual(
                    len(check.load("freeze.json")["invalid_or_missing"]["X"]), 5
                )
                (Path(tmp) / "Y.json").write_text(json.dumps([item()]))
                with self.assertRaises(ValueError):
                    check.blind()

    def test_reveal_and_all_assigned_slots(self):
        review_spec = importlib.util.spec_from_file_location(
            "impact_review", Path(__file__).with_name("review.py")
        )
        review = importlib.util.module_from_spec(review_spec)
        with patch.dict(sys.modules, {"check": check}):
            review_spec.loader.exec_module(review)
        old = os.umask(0o077)
        self.addCleanup(os.umask, old)
        with TemporaryDirectory() as tmp, patch.object(check, "RUN", Path(tmp)):
            for author in check.ARMS:
                check.save(author + ".json", [item()])
            with patch.object(check, "X_HASH", check.digest(Path(tmp) / "X.json")):
                _, mapping = check.blind()
                with self.assertRaises(FileNotFoundError):
                    review.reveal()
                self.assertFalse((Path(tmp) / "reveal.json").exists())
                check.save(
                    "blind.json",
                    [
                        dict(
                            label=k,
                            answer=m["order"].index(1),
                            difficulty="medium",
                            reason="calculation",
                            shortcut="none",
                            ambiguity="none",
                            inputs=[2, 1],
                        )
                        for k, m in mapping.items()
                    ],
                )
                review.reveal()
                check.save(
                    "editorial.json",
                    [
                        dict(
                            label=k,
                            ambiguous=False,
                            bypass=False,
                            off_task=False,
                            unsound=False,
                            weak=True,
                            reason="fixture",
                        )
                        for k in mapping
                    ],
                )
                with contextlib.redirect_stdout(io.StringIO()):
                    rows = review.results()
                self.assertEqual(len(rows), 18)
                self.assertEqual(sum(r["practice"] for r in rows), 3)
                for arm in "BMP":
                    self.assertEqual(check.load("summary.json")[arm][""]["practice"], 1)
                (Path(tmp) / "blind.json").write_text("[]")
                with self.assertRaises(ValueError):
                    review.results()


if __name__ == "__main__":
    unittest.main()
