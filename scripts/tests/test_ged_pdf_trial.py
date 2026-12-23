import unittest
from scripts.ged_pdf_trial.compare import compare, windows
from scripts.ged_pdf_trial.sample import SAMPLE, ids


class Trial(unittest.TestCase):
    def setUp(self):
        self.text = "What is the value of 3/7?"
        self.a = dict(
            questions=[
                dict(
                    id="1",
                    stem=self.text,
                    choices={"A": "3", "B": "7"},
                    answer=None,
                    explanation=None,
                )
            ],
            visuals=[],
            passages=[],
            continuation="",
            unclear=[],
        )
        self.b = dict(
            starts=["1"],
            choices={"1": ["A", "B"]},
            visuals=[],
            math=["3/7"],
            unclear=[],
        )
        self.results = [dict(data=d, finish="stop") for d in (self.a, self.b)]

    def test_quota(self):
        self.assertEqual(
            {s: len(v) for s, v in SAMPLE.items()},
            dict(Math=15, Science=10, Social=10, Language=5),
        )
        self.assertEqual(len(set(ids())), 40)

    def test_omissions(self):
        counts, flags = compare(self.results, self.text, "What is the value of ?")
        self.assertEqual(flags, ["markdown stem mismatch"])
        self.assertEqual(counts["math_match"], 1)
        self.assertEqual(counts["native_vision"], len(windows(self.text)))
        self.assertLess(counts["native_md"], counts["native_vision"])

    def test_dissent(self):
        self.b.update(starts=["2"], choices={"2": ["A"]}, math=["7/3"])
        self.assertEqual(
            set(compare(self.results, self.text, self.text)[1]),
            {"question starts", "choice labels", "math"},
        )

    def test_truncation(self):
        self.results[1]["finish"] = "length"
        self.assertEqual(compare(self.results, "", "")[1], ["incomplete response"])

    def test_no_inferred_answer(self):
        self.a["questions"][0]["answer"] = "A"
        self.assertIn(
            "check printed solution", compare(self.results, self.text, self.text)[1]
        )

    def test_missing_fields_are_flagged_even_if_starts_match(self):
        del self.a["visuals"]
        counts, flags = compare(self.results, "1. " + self.text, self.text)
        self.assertIn("transcription fields", flags)
        self.assertEqual(counts["basic_shape"], 0)
        self.assertEqual(counts["transcript_number_hits"], 1)
        self.assertNotIn("visuals", self.a)

    def test_restarted_numbering_is_separate(self):
        counts, flags = compare(self.results, "3. example\n1. item\n2. item", "")
        self.assertEqual(counts["numbered_pages"], 0)
        self.assertEqual(counts["restart_lines"], 2)
        self.assertIn("check restarted sequence", flags)
