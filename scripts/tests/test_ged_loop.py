import unittest
from unittest.mock import patch
from pathlib import Path
from tempfile import TemporaryDirectory
from scripts.ged_pdf_trial import loop


class Loop(unittest.TestCase):
    def setUp(self):
        tmp = TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        patcher = patch.object(loop, "DEST", self.root)
        patcher.start()
        self.addCleanup(patcher.stop)

    def test_budget(self):
        loop.reserve()
        loop.reserve()
        with self.assertRaises(SystemExit):
            loop.reserve()

    def test_resume(self):
        jobs = {"a": {"sha": "digest"}}
        self.assertEqual(loop.pending(jobs), [("a", 0)])
        for n in range(4):
            loop.save(self.root / f"a.{n}.json", dict(matched=False, sha="digest"))
        self.assertEqual(loop.pending(jobs), [])
        loop.run(jobs)
        self.assertFalse(list(self.root.glob("reservation-*")))

    def test_stop_match(self):
        loop.save(self.root / "a.0.json", dict(matched=True, sha="digest"))
        self.assertEqual(loop.pending({"a": {"sha": "digest"}}), [])
        with self.assertRaises(ValueError):
            loop.pending({"a": {"sha": "changed"}})


class Evidence(unittest.TestCase):
    def classify(
        self, text, *, native="2. 3/4", md="", page="Math-424", other=None, n="2"
    ):
        from scripts.ged_pdf_trial.report import classify

        pair = [dict(text=v, unclear=False, number=n) for v in (text, other or text)]
        return classify(dict(number=n, page=page, native=native), pair, [], md)

    def test_native_conflict_wins_over_markdown(self):
        self.assertEqual(self.classify("3/4")["state"], "candidate")
        self.assertEqual(self.classify("3/5", md="3/5")["state"], "review")

    def test_disagreement(self):
        self.assertEqual(self.classify("3/4", other="3/3")["state"], "review")

    def test_no_partial_math_match(self):
        for md in ("13/4", "3/40", "3/4+2", "3/4.0"):
            self.assertEqual(
                self.classify("3/4", native="2.", md=md)["state"], "review"
            )

    def test_ambiguous_layout(self):
        self.assertEqual(self.classify("3/4", page="Language-94")["state"], "review")
        self.assertEqual(self.classify("3/4", n="")["state"], "review")
