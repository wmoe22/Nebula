"""Recompute the exact key, check cues and detect one-event solutions."""
import hashlib
import re
from collections import Counter
from fractions import Fraction as F
from pathlib import Path

from packet import ROOT, TASKS, build, lock, read, save


def normalized(stem):
    return re.sub(r"[^\w+*/=-]", "", stem.casefold().replace("−", "-"))


def check(kind, values, choices):
    options = [x.replace("−", "-").strip() for x in choices]
    extra = {}
    if kind == "Q":
        a, b, c, rhs = values
        options = [tuple(sorted(F(x.strip()) for x in pair.split(","))) for pair in options]
        valid = [len(x) == 2 and sum(x) == -b/a and x[0]*x[1] == c/a for x in options]
        features = [a == 1 and bool(rhs), c/a < 0 and any(
            ok and all(v.denominator == 1 for v in x) for x, ok in zip(options, valid))]
    else:
        options = list(map(F, options))
        if kind == "C":
            total, unit, count = values
            target = total // unit
            features = [total.denominator == unit.denominator == 1 and bool(total % unit), count > 0]
        else:
            f, n, g, m = values
            p, q = f/n, g/m
            assert 0 < p < 1 and 0 < q < 1
            target = p*q
            features = [min(f, g) == 1 and max(f, g) > 1, n == m]
            extra["survivors"] = [sum(0 <= v < bound for v in options) for bound in (p, q)]
        valid = [x == target for x in options]
    return dict(correct=[i for i, ok in enumerate(valid) if ok], distinct=len(set(options)) == 4,
                features=features, **extra)


def audit():
    build()
    mapping = read(ROOT / "mapping.json")
    path = ROOT / "stem-inputs.txt"
    lock("inputs", [path])
    values = {}
    for line in path.read_text().splitlines():
        name, *rows = line.split()
        for task, row in zip(TASKS[int(name[1])::2], rows, strict=True):
            values[name, task[:2]] = list(map(F, row.split(",")))
    inventory = ROOT / "prior-stems.json"
    if not inventory.exists():
        prior = [normalized(q["prompt"]) for p in Path("questionbank/ged_original").rglob("batches/*.json")
                 for q in read(p)]
        prior += [normalized(q["stem"]) for q in read(Path("work/ged-reference-impact-01/learner.json"))]
        save(inventory, sorted(hashlib.sha256(stem.encode()).hexdigest() for stem in prior))
    old = read(inventory)
    print("Prior stems", len(old), "unique", len(set(old)))
    items = {q["label"]: q for panel in range(4) for q in read(ROOT / "blind" / f"{panel}a.json")}
    counts = Counter(normalized(q["stem"]) for q in items.values())
    output = {}
    for label, q in items.items():
        v = mapping[label]
        stem = normalized(q["stem"])
        result = check(v["slot"][0], values[v["author"], v["slot"]], q["choices"])
        flags = []
        if result["correct"] != [v["answer"]]:
            flags.append("wrong-key")
        if not result["distinct"]:
            flags.append("invalid-scoring")
        if 1 in result.get("survivors", []):
            flags.append("bypass")
        if counts[stem] > 1 or hashlib.sha256(stem.encode()).hexdigest() in old:
            flags.append("copy")
        output[label] = dict(**result, flags=flags)
    save(ROOT / "audit.json", output)
    return output


if __name__ == "__main__":
    print({k: v["flags"] for k, v in audit().items() if v["flags"]})
