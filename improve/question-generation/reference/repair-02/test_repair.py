"""Lineage, masking and denominator checks against the private sibling edition."""

import unittest
from packet import D, ROOT, OLD, read, build


class RepairStudy(unittest.TestCase):
    def test_assignment(self):
        build()
        m = read(ROOT / "mapping.json")
        old = read(OLD / "results.json")
        self.assertEqual(len(m), 30)
        self.assertEqual(
            {q["parent"] for q in m.values()},
            {q["label"] for q in old if not q["passed"]},
        )
        for p in range(4):
            packet = read(D / f"{p}a.json")
            self.assertEqual(packet, read(D / f"{p}b.json")[::-1])
            self.assertEqual(len(packet), len({m[q["label"]]["task"] for q in packet}))
            for q in packet:
                self.assertEqual(set(q), {"label", "stem", "choices"})
                v = m[q["label"]]
                (item,) = (
                    x
                    for x in read(ROOT / "authors" / (v["author"] + ".json"))
                    if x["slot"] == v["slot"]
                )
                self.assertEqual(
                    q["choices"][v["answer"]], item["choices"][item["answer"]]
                )


if __name__ == "__main__":
    unittest.main()
