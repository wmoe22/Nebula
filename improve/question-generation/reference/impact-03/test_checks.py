import unittest
from pathlib import Path
import json
from checks import verify


class Controls(unittest.TestCase):
    def test_replay_prior_failures(self):
        old = Path("work/ged-reference-impact-02")
        values = {}
        for line in (old / "stem-inputs.txt").read_text().splitlines():
            author, *rows = line.split()
            items = json.loads((old / "authors" / (author + ".json")).read_text())
            for q, raw in zip(items, rows, strict=True):
                kind = q["slot"][0]
                if kind != "P":
                    raw = raw.rsplit(",", 1)[0]
                values[author, q["slot"]] = verify(kind, raw, q["choices"], q["answer"])
        mapping = json.loads((old / "mapping.json").read_text())
        by_id = {k: values[v["author"], v["slot"]] for k, v in mapping.items()}
        self.assertEqual(
            {k for k, (errors, _) in by_id.items() if errors}, {"N38", "N40"}
        )
        self.assertEqual(
            sum(e["strict"] for _, e in values.values() if "relations" in e), 14
        )
        self.assertEqual(
            sum(e["strict"] for _, e in values.values() if "counts" in e), 6
        )
        self.assertTrue(by_id["N36"][1]["strict"])
        self.assertFalse(by_id["N18"][1]["strict"])

    def test_wrong_and_repeated_pair(self):
        flags, _ = verify("Q", "1,-1,-6", ["3,-2", "-2,3", "1,2", "1,-1"], 2)
        self.assertEqual(flags, ["invalid-scoring", "wrong-key"])

    def test_capacity(self):
        self.assertEqual(verify("C", "1.9,0.3", ["6", "7", "8", "9"], 0)[0], [])


if __name__ == "__main__":
    unittest.main()
