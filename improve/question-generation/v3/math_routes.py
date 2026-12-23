"""Independent arithmetic checks of the V3 Math trials, using exact fractions."""
from fractions import Fraction
from itertools import product
from statistics import mean, median, mode

from confirm import PILOTS, read

FOLDER = PILOTS / "math-data-and-probability/runs/v3-confirm-01"


def median_check(item, labels, frequencies):
    rows = item["passage"].splitlines()[-5:]
    assert [tuple(map(int, row.split("|"))) for row in rows] == list(zip(labels, frequencies))
    data = [x for x, n in zip(labels, frequencies) for _ in range(n)]
    answer = median(data)
    wrong = dict(middle=labels[2], count=frequencies[2], wrong_column=median(frequencies),
                 mode=mode(data), mean=mean(data), midrange=mean([min(data), max(data)]))
    assert answer == float(item["solution"]["answer"]) and answer not in wrong.values()
    print(item["id"], len(data), answer, wrong)


def routes(before, after):
    for state in product(range(4), repeat=2):
        # 0 updated, 1 original total, 2 unchanged group, 3 original favorable count.
        p = [Fraction(old[0] if s in (2, 3) else new[0], old[1] if s in (1, 2) else new[1])
             for old, new, s in zip(before, after, state)]
        print(state, *map(str, p), "gap (pp)", float(100 * (p[0] - p[1])))
        yield state, p


if __name__ == "__main__":
    a, b, c, d = read(FOLDER / "bank/batches/submission.json")
    median_check(a, [3, 7, 11, 18, 26], [8, 6, 2, 4, 5])
    median_check(b, [2, 8, 13, 18, 28], [4, 2, 6, 8, 4])
    for item, old, new in [(c, [(8, 20), (7, 15)], [(12, 30), (9, 18)]),
                           (d, [(17, 36), (9, 16)], [(19, 39), (7, 13)])]:
        print(item["id"])
        values = dict(routes(old, new))
        key = values[0, 0]
        assert all(str(x) in item["solution"]["answer"] for x in key)
        for state in [(1, 0), (0, 1), (1, 1)]:
            assert values[state] != key
        assert (values[2, 0] == key) == (item == c)

    a, b = read(FOLDER / "repairs/bank/batches/submission.json")
    e, f = read(FOLDER / "retry-2/bank/batches/submission.json")
    for item, names, old, changes in [
        (a, ("Pouch A", "Pouch B"), [(11, 28), (20, 48)], [(2, 3), (3, 11)]),
        (b, ("Box L", "Box R"), [(14, 45), (9, 23)], [(2, 4), (-2, -4)]),
        (e, ("Pouch A", "Pouch B"), [(16, 30), (22, 47)], [(2, 5), (7, 12)]),
        (f, ("Box L", "Box R"), [(23, 50), (18, 43)], [(2, 12), (-2, -12)]),
    ]:
        final = item in (e, f)
        print(item["id"], "retry", 2 if final else 1)
        new = [(n + dn, d + dd) for (n, d), (dn, dd) in zip(old, changes)]
        outcomes = {}
        for state, (left, right) in routes(old, new):
            gap = round(abs(left - right) * 100, 1)
            outcomes[state] = f"{names[left < right]} by {float(gap):.1f} percentage points."
        answer = outcomes[0, 0]
        assert answer == item["solution"]["answer"]
        assert list(outcomes.values()).count(answer) == 1
        assert {outcomes[s] for s in product(range(2), repeat=2)} == set(item["choices"])
        for name in names:
            assert sum(c.startswith(name) for c in item["choices"]) == 2
        assert not answer.startswith(names[new[0][0] < new[1][0]])
        print("Verified", answer)

        # Can a solver reconstruct missing favorable counts from the choices?
        for hidden in [(True, False), (False, True), (True, True)]:
            possibilities = []
            for hide, (n, d), (start, total) in zip(hidden, new, old):
                lower = max(0, start + min(0, d - total))
                upper = min(d, start + max(0, d - total))
                possibilities.append(range(lower, upper + 1) if hide else [n])
            possible = set()
            for x, y in product(*possibilities):
                if all(hidden) and names[0] == "Box L" and x + y != sum(n for n, _ in old):
                    continue
                difference = Fraction(x, new[0][1]) - Fraction(y, new[1][1])
                gap = round(abs(difference) * 100, 1)
                possible.add(f"{names[difference < 0]} by {float(gap):.1f} percentage points.")
            live = possible.intersection(item["choices"])
            assert answer in live
            assert (len(live) > 1) == final
            print("Hidden favorable counts", hidden, sorted(live))
