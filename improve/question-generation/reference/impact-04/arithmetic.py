"""Exact arithmetic from separate coordinator transcriptions."""

import ast
import operator
import re
from fractions import Fraction as F
from setup import W, save

OPS = {
    ast.Add: operator.add,
    ast.Sub: operator.sub,
    ast.Mult: operator.mul,
    ast.Div: operator.truediv,
    ast.FloorDiv: operator.floordiv,
}


def compute(x):
    if isinstance(x, ast.Call) and isinstance(x.func, ast.Name) and x.func.id == "abs":
        return abs(compute(x.args[0]))
    if isinstance(x, ast.Constant) and type(x.value) is int:
        return F(x.value)
    if isinstance(x, ast.UnaryOp) and isinstance(x.op, ast.USub):
        return -compute(x.operand)
    return OPS[type(x.op)](compute(x.left), compute(x.right))


def checks(data):
    flags = {}
    log = {}
    by_slot = {(v["context"], v["slot"]): k for k, v in data.items()}
    for line in (W / "quantities.txt").read_text().splitlines():
        name, slot, raw = line.split(maxsplit=2)
        k = by_slot[name, slot]
        assert k not in log
        v = data[k]
        options = [s.replace("−", "-").replace(",", "") for s in v["choices"]]
        key = options[v["answer"]]
        issues = []
        if slot == "M2":
            f, n, g, m = map(int, raw.split(","))
            goal = F(f * g, n * m)
            values = [F(s) for s in options]
            bounds = [sum(0 <= x < b for x in values) for b in [F(f, n), F(g, m)]]
            counts = [
                len(set(values) & {F(i * a, n * m) for i in range(1, b)})
                for a, b in [(g, n), (f, m)]
            ]
            if 1 in counts + bounds:
                issues.append("bypass")
            if len(set(values)) != 4:
                issues.append("invalid-scoring")
            actual = F(key)
            log[k] = dict(counts=counts, bounds=bounds)
        elif slot == "S6":
            goal, actual = raw.lower(), key.lower()
        else:
            goal = compute(ast.parse(raw, mode="eval").body)
            actual = F(re.search(r"-?\d+(?:/\d+|\.\d+)?", key)[0])
            if mixed := re.match(r"(\d+) (\d+/\d+)", key):
                actual = F(mixed[1]) + F(mixed[2])
        if goal != actual:
            issues.append("wrong-key")
        if issues:
            flags[k] = issues
        log.setdefault(k, {}).update(expected=str(goal), actual=str(actual))
    save(W / "checks.json", log)
    print(len(log), "checked", flags)
    return flags
