"""Recompute keys from the figures and givens transcribed for this run."""
from fractions import Fraction
from pathlib import Path
import json
from statistics import median, mode

run = Path(__file__).resolve().parents[1]
items = json.loads((run / 'bank/batches/submission.json').read_text())


def check(rows, frequencies):
    a, b, c, d = [(28, 16), (8, 32), (24, 28), (20, 28)]
    counts = (26, 18, 31, 24, 28)
    changes = [y - x for x, y in (a, b, c, d)]
    values = [n for n, count in enumerate(frequencies, 1) for _ in range(count)]
    multiples = {n for n in range(1, 13) if n % 3 == 0 or n % 4 == 0}
    odds = Fraction(8 - 2, 18 - 2 - 1), Fraction(11 - 3, 27 - 3 - 4)
    assert odds[0] == odds[1] == Fraction(2, 5)
    assert Fraction(6, 18) != Fraction(8, 27)
    assert changes == [-12, 24, 4, 8]
    expected = [f"{b[0]} seed packets", str(max(counts)-min(counts)),
                f"Maple's count increased by {changes[3]-changes[2]} more packets than Cedar's count did.",
                str(int(median(values))), f"{len(multiples)}/12",
                "The probability of drawing a striped tile is 40% for each box."]
    assert [q["solution"]["answer"] for q in rows] == expected
    print("Median, middle category, mode, median of frequencies:",
          median(values), 3, mode(values), median(frequencies))
    print("Updated odds:", odds, "Old denominators:", Fraction(6,18), Fraction(8,27))


check(items, [1, 2, 4, 5, 6])

fixed = json.loads((run / 'repairs/bank/batches/attempt-1.json').read_text())[0]
revised = items.copy()
revised[3] = fixed
counts = [1, 3, 2, 5, 7]
check(revised, counts)
observations = [n for n, count in enumerate(counts, 1) for _ in range(count)]
assert median(observations) == int(fixed['solution']['answer'])
assert median(observations) not in (median(counts), counts[2], 3,
                                    mode(observations), sum(observations)/len(observations))
assert Fraction(6,18) != Fraction(8,20) and Fraction(6,15) != Fraction(8,27)
