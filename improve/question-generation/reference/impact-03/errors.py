"""Replay independently transcribed mistaken paths. Plausibility belongs to blind readers."""

from fractions import Fraction as F
from math import ceil
from checks import number
from packet import ROOT, read


def pair(x, y):
    return tuple(sorted((x, y)))


def options(values):
    return {pair(*map(number, v.split(","))) if "," in v else number(v) for v in values}


expected = {
    "B0": [
        {1490 // 170 + 840 // 170, round(2330 / 170), 2330 // 200},
        {round(12500 / 750), 14600 // 750, 11600 // 750},
        {F(4, 9) * F(3, 9), F(4, 9) * F(2, 10), F(5, 9) * F(3, 10)},
        {F(6, 14) * F(2, 3), F(6, 15) ** 2, F(9, 14) * F(6, 15)},
        {pair(F(15, 4) / 3, 3), pair(2 - F(1, 4), 2 + F(1, 4)), pair(1, 4 - 1)},
        {
            pair(F(1, 15) - F(6, 5), F(6, 5)),
            pair(F(1 - 41, 15), F(1 + 41, 15)),
            pair(F(-7, 5), F(4, 3)),
        },
    ],
    "B1": [
        {round(1580 / 94), 1360 // 94, 1760 // 94},
        {173 // 13, 133 // 13, round(153 / 13)},
        {F(4, 10) * F(7, 12), F(1, 2) ** 2, F(5, 10) * F(5, 12)},
        {F(6, 10) * F(11, 20), F(6, 10) ** 2, F(5, 10) * F(10, 20)},
        {
            pair(F(-13 - 5, 6), F(-13 + 5, 6)),
            pair(-2, F(-1, 2)),
            pair(F(-13, 6) + 1, -1),
        },
        {pair(3, F(2, 3) - 3), pair(F(2 + 10, 3), F(2 - 10, 3)), pair(5, F(-8, 3) / 5)},
    ],
    "D0": [
        {243 // 12 + 23 // 12, (81 * 328 + 2300) // 1200, ceil(266 / 12)},
        {75000 // 12500, 39000 // 12500, round(57000 / 12500)},
        {F(4, 11) * F(g, 13) for g in [6, 8]} | {F(3, 11) * F(5, 13)},
        {F(6 * 5, 221), F(8 * 7, 221), F(6 * 6, 221)},
        {pair(2, 3), pair(F(11 - 5, 2), F(11 + 5, 2)), pair(1, F(11, 2) - 1)},
        {pair(F(-3, 4), F(10, 3)), pair(F(-2, 3), F(3, 5)), pair(F(-7, 6), F(8, 6))},
    ],
    "D1": [
        {
            8880 // 560 - ceil(1310 / 560) - ceil(450 / 560),
            8430 // 560,
            round(7120 / 560),
        },
        {round(169 / 19), 147 // 19, 191 // 19},
        {F(3, 8) * F(5, 9), F(4, 10) ** 2, F(2, 8) * F(4, 9)},
        {F(3, 8) * F(5, 12), F(4, 10) * F(7, 12), F(3, 10) * F(5, 12)},
        {
            pair(F(-7, 4), F(-10, 4)),
            pair(F(-3, 2), F(-5, 2)),
            pair(F(-17 + 7, 4), F(-17 - 7, 4)),
        },
        {pair(5, F(-21, 4) / 5), pair(3, -1 - F(1, 4)), pair(4, F(5, 4) - 4)},
    ],
}
if __name__ == "__main__":
    for author, cases in expected.items():
        for q, case in zip(
            read(ROOT / "authors" / (author + ".json")), cases, strict=True
        ):
            wrong = set(q["choices"]) - {q["choices"][q["answer"]]}
            assert set(q["errors"]) == wrong and options(wrong) == case, (
                author,
                q["slot"],
            )
    print("72 wrong answers reproduced")
