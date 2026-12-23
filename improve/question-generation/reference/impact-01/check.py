"""Local development screen. Never modify frozen drafts or overwrite a decision."""

from fractions import Fraction
from pathlib import Path
from collections import Counter
import hashlib
import random
import json
import re
import os

ROOT = Path(__file__).resolve().parents[4]
RUN = ROOT / "work/ged-reference-impact-01"
ARMS = dict(X="BMP", Y="MPB", Z="PBM")
OPS = "CPE"


def load(name):
    return json.loads((RUN / name).read_text())


def save(name, data):
    raw = json.dumps(data, ensure_ascii=False, indent=2, sort_keys=True) + "\n"
    path = RUN / name
    if path.is_symlink():
        raise ValueError(name)
    if not path.exists():
        with path.open("x") as f:
            f.write(raw)
    if path.read_text() != raw:
        raise ValueError(name)


SLOTS = tuple(op + str(i) for op in OPS for i in (1, 2))
PROTOCOL = "c7cf36eff857820151798b92121dadb96fb4b6819fd2c6c95853f16f957f80ae"
X_HASH = "4c62911542fba6a7fe36ad01ab6d3696f6786d3f0eeb10b255437571b616693a"


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def validate(item):
    if not isinstance(item, dict) or item.get("id") not in SLOTS:
        return False
    choices = item.get("choices")
    params = item.get("check")
    return (
        isinstance(choices, list)
        and len(choices) == 4
        and all(
            isinstance(x, str) and x.strip()
            for x in [item.get("stem"), item.get("explanation"), *choices]
        )
        and type(item.get("key")) is int
        and item["key"] in range(4)
        and isinstance(params, list)
        and len(params) == dict(C=2, P=4, E=3)[item["id"][0]]
    )


def drafts():
    result = {}
    for author in ARMS:
        items = load(author + ".json")
        if not isinstance(items, list) or any(
            not isinstance(r, dict) or r.get("id") not in SLOTS for r in items
        ):
            raise ValueError("Unassigned record " + author)
        counts = Counter(i["id"] for i in items)
        result[author] = {
            i["id"]: i for i in items if validate(i) and counts[i["id"]] == 1
        }
    return result


def blind():
    os.umask(0o077)
    if (
        digest(Path(__file__).with_name("PROTOCOL.md")) != PROTOCOL
        or digest(RUN / "X.json") != X_HASH
    ):
        raise ValueError("Frozen input changed")
    items = drafts()
    save(
        "freeze.json",
        dict(
            protocol=PROTOCOL,
            authors={a: digest(RUN / (a + ".json")) for a in ARMS},
            invalid_or_missing={a: sorted(set(SLOTS) - items[a].keys()) for a in ARMS},
        ),
    )
    rng = random.Random(133117)
    records = []
    for author in ARMS:
        for item in items[author].values():
            order = list(range(4))
            rng.shuffle(order)
            records.append((author, item, order))
    rng.shuffle(records)
    packet = []
    private = {}
    for i, (author, item, order) in enumerate(records, 1):
        label = f"R{i:02d}"
        packet.append(
            dict(
                label=label,
                stem=item["stem"],
                choices=[item["choices"][j] for j in order],
            )
        )
        private[label] = dict(author=author, id=item["id"], order=order)
    save("learner.json", packet)
    save("mapping.json", private)
    return packet, private


def number(value):
    s = str(value).strip().replace("−", "-").replace("⁄", "/")
    m = re.fullmatch(r"(\d+) (\d+/\d+)", s)
    if m:
        return Fraction(m[1]) + Fraction(m[2])
    return Fraction(s)


def score(item, independent):
    op = item["id"][0]
    params = list(map(number, independent))
    options = list(map(number, item["choices"]))
    if op == "C":
        supply, unit = params
        if supply < 0 or unit <= 0:
            raise ValueError("Invalid capacity")
        correct = [v == supply // unit for v in options]
        feature = 0 < unit < 1 and (supply / unit).denominator != 1
    elif op == "P":
        f, t, g, u = params
        if not (0 < f <= t and 0 < g <= u):
            raise ValueError("Invalid counts")
        correct = [v == f * g / (t * u) for v in options]
        feature = (
            len(set(options)) == 4
            and all(
                0 < v < 1 and "/" in str(s) for v, s in zip(options, item["choices"])
            )
            and len({v.denominator for v in options}) > 1
        )
    elif op == "E":
        a, b, c = params
        if not a:
            raise ValueError("Not quadratic")
        correct = [a * v * v + b * v + c == 0 for v in options]
        feature = (
            a > 1
            and b != 0
            and c < 0
            and all(v.denominator == 1 for v in options)
            and any(
                ok and (-b / a - v).denominator != 1 for v, ok in zip(options, correct)
            )
        )
    else:
        raise ValueError(op)
    return dict(
        arithmetic=correct.count(True) == 1
        and correct[item["key"]]
        and len(set(options)) == 4,
        feature=feature,
        matches=[i for i, ok in enumerate(correct) if ok],
        distinct=len(set(options)) == 4,
    )


if __name__ == "__main__":
    blind()
