import unittest

from scripts.authoring.mobile_review.labeled import confirmed


class OwnerLabelsTest(unittest.TestCase):
    def setUp(self):
        self.deck = {
            "revision": "sample",
            "cards": [
                dict(
                    id=i,
                    task="01",
                    subject="Math",
                    question="Stem",
                    passage="",
                    book="Math",
                    page=1,
                )
                for i in range(5)
            ],
            "tasks": {"01": {"subject": "Math"}, "02": {"subject": "Math"}},
        }
        self.export = {
            "version": 1,
            "revision": "sample",
            "entries": [
                dict(
                    id=i,
                    suggested="01",
                    choice=choice,
                    confirmedTask=choice,
                    done=True,
                    issue=i == 4,
                    verdict=verdict,
                )
                for i, (choice, verdict) in enumerate(
                    [
                        ("01", "accepted"),
                        ("02", "corrected"),
                        ("wrong", "wrong"),
                        ("unsure", "unsure"),
                        ("01", "accepted"),
                    ]
                )
            ],
        }

    def test_only_confirmed_labels_with_no_issue(self):
        output = list(confirmed(self.deck, self.export))
        self.assertEqual([r["task"] for r in output], ["01", "02"])
        self.assertNotIn("suggested", output[0])

    def test_rejects_cross_deck_and_repeated_ids(self):
        with self.assertRaises(ValueError):
            list(confirmed(self.deck, dict(self.export, revision="other")))
        self.export["entries"].append(self.export["entries"][0])
        with self.assertRaises(ValueError):
            list(confirmed(self.deck, self.export))
