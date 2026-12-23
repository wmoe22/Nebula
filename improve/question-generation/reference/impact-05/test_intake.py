import unittest
import json
from intake import intake, replay


class Test(unittest.TestCase):
    q = dict(
        slot="a",
        stem='Line\n"雪"\\path\tβ',
        choices=list("1234"),
        answer=2,
        explanation="✓",
    )

    def test_encoding(self):
        raw = json.dumps([self.q], ensure_ascii=False).encode()
        for b, n in [(raw, 1), (raw.replace(b"\\n", b"\n"), 0)]:
            r = intake(b, ["a"])
            self.assertEqual(r["valid"]["a"], self.q)
            self.assertEqual(len(r["raw"]), n)
            self.assertEqual(len(r["fixed"]), 1 - n)
        for b in [
            raw[:-1],
            raw.replace(b'"answer":', b'"answer":1,"answer":'),
            b"\xff",
            b"[]",
        ]:
            self.assertEqual(intake(b, ["a"])["missing"], ["a"])

    def test_mixed(self):
        for bad in [
            dict(answer=True),
            dict(answer=4),
            dict(choices=list("1123")),
            dict(stem=1),
            dict(explanation=""),
        ]:
            r = intake(
                json.dumps([self.q, dict(self.q, slot="b", **bad)]).encode(), ["a", "b"]
            )
            self.assertEqual(r["missing"], ["b"])
        self.assertFalse(intake(json.dumps([self.q, self.q]).encode(), ["a"])["valid"])

    def test_archive(self):
        self.assertEqual(len(replay()), 96)


if __name__ == "__main__":
    unittest.main()
