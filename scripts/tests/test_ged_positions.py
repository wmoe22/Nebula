import copy
import unittest

from scripts.bank.ged_positions import audit


def question(i, status="draft"):
    return dict(id=str(i), status=status, subject="math", placement="practice",
                format="choice", choices=list("wxyz"),
                solution=dict(answer="w", wrongReasons=dict(x="one", y="two", z="three")))


class PositionTest(unittest.TestCase):
    def test_read_only_and_order_independent(self):
        rows = [question(i) for i in range(9)] + [question(i, "approved") for i in range(10, 15)]
        rows.append(dict(question(20), format="select-area"))
        original = copy.deepcopy(rows)
        approved, draft = audit(rows)
        self.assertEqual(rows, original)
        self.assertEqual(audit(reversed(rows)), [approved, draft])
        self.assertFalse(approved["suggestions"])
        self.assertIsNone(draft["displayed"])
        self.assertEqual(draft["total"], 9)
        counts = draft["stored"].copy()
        for move in draft["suggestions"]:
            counts[move["stored"]] -= 1
            counts[move["proposed"]] += 1
        self.assertEqual(sorted(counts.values()), [2, 2, 2, 3])

    def test_displayed_grading_and_feedback(self):
        view = dict(choices=list("xyzw"), key="D", wrongReasons=dict(A="one", B="two", C="three"))
        self.assertEqual(audit([question(1)], {"1": view})[0]["displayed"]["D"], 1)
        for change in [dict(key="A"), dict(choices=list("xxzw")), dict(wrongReasons={})]:
            with self.assertRaises(ValueError):
                audit([question(1)], {"1": dict(view, **change)})
        with self.assertRaises(ValueError):
            audit([question(1)], {})
