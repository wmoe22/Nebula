"""Independent exact checks for first attempts and the follow-up study."""

from fractions import Fraction as F
import re
import hashlib


def digest(s):
    text = re.sub(r"[^\w+*/=-]", "", s.casefold().replace("−", "-"))
    return hashlib.sha256(text.encode()).hexdigest()


def number(s):
    s = s.replace("−", "-").strip()
    if re.fullmatch(r"\d+ \d+/\d+", s):
        return sum(map(F, s.split()))
    return F(s)


def verify(kind, raw, choices, answer):
    data = list(map(F, raw.split(",")))
    evidence = {}
    if kind == "Q":
        a, b, c = data
        options = [tuple(sorted(number(t) for t in s.split(","))) for s in choices]
        sums = [x + y == -b / a for x, y in options]
        products = [x * y == c / a for x, y in options]
        valid = [s and p for s, p in zip(sums, products)]
        evidence["relations"] = [sum(sums), sum(products)]
    else:
        options = [number(s) for s in choices]
        if kind == "P":
            f, n, g, m = map(int, data)
            assert 0 < f < n and 0 < g < m
            target = F(f * g, n * m)
            evidence["bounds"] = [
                sum(0 <= x < bound for x in options) for bound in (F(f, n), F(g, m))
            ]
            grids = [
                {F(i * g, n * m) for i in range(1, n)},
                {F(f * j, n * m) for j in range(1, m)},
            ]
            evidence["counts"] = [len(grid.intersection(options)) for grid in grids]
        else:
            total, unit = data
            target = total // unit
            evidence["partial"] = bool(total % unit)
        valid = [x == target for x in options]
    flags = []
    if len(set(options)) != 4:
        flags.append("invalid-scoring")
    if not valid[answer] or sum(valid) != 1:
        flags.append("wrong-key")
    if 1 in evidence.get("bounds", []):
        flags.append("bypass")
    evidence["strict"] = 1 in evidence.get("counts", []) or 1 in evidence.get(
        "relations", []
    )
    return flags, evidence
