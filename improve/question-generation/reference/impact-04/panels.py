"""Lock immutable stages and release neutral keys only after complete solves."""

import json
import csv
import hashlib
import sys
from setup import I, W, V, read, save, mask


def lock(root, name, files):
    save(
        root / (name + ".lock"),
        {str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in sorted(files)},
    )


def originals(path):
    text = path.read_text()
    rows = json.loads(text, strict=False)
    pos = text.index("[") + 1
    for q in rows:
        while text[pos] in " \n\r\t,":
            pos += 1
        _, end = json.JSONDecoder(strict=False).raw_decode(text, pos)
        try:
            json.loads(text[pos:end])
        except json.JSONDecodeError:
            q["format_invalid"] = True
        pos = end
    return rows


def build():
    files = list((W / "authors").glob("*.json"))
    lock(W, "originals", files)
    rows = []
    invalid = []
    for v in csv.DictReader((I / "assignments.csv").open()):
        if v["slot"] == "*":
            continue
        try:
            src = originals(W / "authors" / (v["context"] + ".json"))
            (q,) = [r for r in src if r["slot"] == v["slot"]]
            assert (
                len(q["choices"]) == 4
                and type(q["answer"]) is int
                and q["answer"] in range(4)
            )
            assert all(
                isinstance(s, str) and s.strip()
                for s in [q["stem"], q["explanation"], *q["choices"]]
            )
        except (OSError, ValueError, KeyError, TypeError, AssertionError):
            invalid.append(v)
            continue
        rows.append(dict(q, **{**v, "panel": int(v["panel"])}))
    assert len(rows) + len(invalid) == 96
    save(W / "invalid.json", invalid)
    mask(W, rows, 261216, "ab")
    lock(
        W,
        "packets",
        [W / "map.json", W / "invalid.json", *(W / "blind").glob("??.json")],
    )
    print(len(rows), "readable slots, unreadable assignments", invalid)


def records(root, code, stage):
    b = root / "blind"
    rows = read(b / f"{code}.{stage}.json")
    out = {r["id"]: r for r in rows}
    assert len(out) == len(rows) and set(out) == {
        q["id"] for q in read(b / f"{code}.json")
    }
    assert all(r["evidence"].strip() for r in rows)
    return out


def reveal(root, p):
    sides = "ab" if root == W else "abcd"
    for s in sides:
        records(root, f"{p}{s}", "solve")
    lock(root, f"solves{p}", [root / "blind" / f"{p}{s}.solve.json" for s in sides])
    save(
        root / "blind" / f"{p}.key.json",
        [
            dict(id=k, answer=r["key"], explanation=r["explanation"])
            for k, r in read(root / "map.json").items()
            if r["panel"] == p
        ],
    )


if __name__ == "__main__":
    if sys.argv[1] == "build":
        build()
    else:
        for p in sys.argv[2:]:
            reveal(W if sys.argv[1] == "i" else V, int(p))
