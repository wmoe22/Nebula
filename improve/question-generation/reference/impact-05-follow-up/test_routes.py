"""Run with python3 -B test_routes.py. Inputs are manually coded propositions."""

from decimal import Decimal
from itertools import permutations
import unittest


def isolates(rows, key):
    """Each row is (full-key, compatible with retained facts, ...)."""
    survivors = [correct for correct, *facts in rows if all(facts)]
    return survivors == [key] and len(survivors) == 1


def collision(start_end, options, directional):
    (a, b), (c, d) = [map(Decimal, pair) for pair in start_end]
    x, y = b - a, d - c
    values = {x - y, abs(x) - abs(y)}
    return not directional and len(values) == 2 and values <= set(map(Decimal, options))


class Routes(unittest.TestCase):
    def check_rows(self, rows, expected):
        for order in permutations(rows):
            self.assertEqual(isolates(order, True), expected)

    def test_design(self):
        # Varies target, guarantees matching other factors
        self.check_rows([(1, 1, 1), (0, 1, 0), (0, 0, 0), (0, 1, 0)], True)
        self.check_rows([(1, 1, 1), (0, 1, 0), (0, 1, 1), (0, 0, 0)], False)

    def test_vote(self):
        # Quorum claim valid, denominator valid or unspecified
        self.check_rows([(0, 0, 1), (0, 1, 0), (1, 1, 1), (0, 0, 1)], True)
        self.check_rows([(0, 0, 1), (0, 1, 0), (1, 1, 1), (0, 1, 1)], False)
        self.check_rows([(0, 1, 1), (0, 1, 0), (1, 0, 1), (0, 0, 1)], False)

    def test_direction(self):
        pairs = [("4.6", "7.3"), ("5.8", "5.1")]
        for options in permutations(["2", "2.2", "3.4", "2.7"]):
            self.assertTrue(collision(pairs, options, False))
            self.assertFalse(collision(pairs, options, True))
        self.assertFalse(collision(pairs, ["3.4", "2.2", "2.7", "1"], False))
        self.assertFalse(
            collision(
                [("5.1", "7.8"), ("4.7", "5.6")], ["2.7", "3.6", "2.2", "1.8"], False
            )
        )


if __name__ == "__main__":
    unittest.main()
