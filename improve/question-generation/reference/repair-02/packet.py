"""Deterministic masked packets. Each reveal requires two locked blind records."""

import hashlib
import json
import random
import sys

from prepare import ROOT, OLD
from pathlib import Path

sys.path.append(str(Path(__file__).resolve().parents[1] / "impact-03"))
from checks import digest

D = ROOT / "blind"
ARMS = "BCRT"
SEED = 261215


def read(path):
    return json.loads(path.read_text())


def save(path, value):
    body = json.dumps(value, ensure_ascii=False, indent=2) + "\n"
    if path.exists():
        if path.read_text() != body:
            raise ValueError(f"Changed evidence: {path}")
    else:
        with path.open("x") as stream:
            stream.write(body)


def lock(name, paths):
    save(
        ROOT / (name + ".lock"),
        {str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in paths},
    )


def build():
    paths = [ROOT / "authors" / f"F{i}.json" for i in range(4)]
    lock("originals", paths)
    rng = random.Random(SEED)
    parents = read(ROOT / "parents.json")
    old = read(OLD / "mapping.json")
    expected = {r["label"] for r in read(OLD / "results.json") if not r["passed"]}
    groups = {}
    for p in paths:
        for q in read(p):
            parent = parents[q["slot"]]
            v = old[parent]
            assert v["panel"] == int(p.stem[1])
            groups.setdefault(v["slot"], []).append((p.stem, parent, q))
    assert {t[1] for group in groups.values() for t in group} == expected and len(
        expected
    ) == 30
    mapping = {}
    packets = [[] for _ in range(4)]
    labels = rng.sample(range(1, 31), 30)
    for task, group in sorted(groups.items()):
        rng.shuffle(group)
        order = rng.sample(range(4), 4)
        order.sort(key=lambda p: len(packets[p]))
        for panel, (author, parent, q) in zip(order, group):
            v = old[parent]
            source = next(
                t
                for t in read(OLD / "blind" / f"{v['panel']}a.json")
                if t["label"] == parent
            )
            perm = rng.sample(range(4), 4)
            label = f"J{labels.pop():02}"
            packets[panel].append(
                dict(
                    label=label, stem=q["stem"], choices=[q["choices"][i] for i in perm]
                )
            )
            mapping[label] = dict(
                panel=panel,
                author=author,
                parent=parent,
                task=task,
                slot=q["slot"],
                arm=v["author"][0],
                perm=perm,
                answer=perm.index(q["answer"]),
                explanation=q["explanation"],
                parent_hash=digest(source["stem"]),
            )
    for panel, packet in enumerate(packets):
        rng.shuffle(packet)
        save(D / f"{panel}a.json", packet)
        save(D / f"{panel}b.json", packet[::-1])
    save(ROOT / "mapping.json", mapping)
    lock("packets", [ROOT / "mapping.json", *sorted(D.glob("?[ab].json"))])


def records(panel, side, stage):
    path = D / f"{panel}{side}.{stage}.json"
    rows = read(path)
    by_id = {r["label"]: r for r in rows}
    if len(rows) != len(by_id) or set(by_id) != {
        r["label"] for r in read(D / f"{panel}{side}.json")
    }:
        raise ValueError(path)
    return by_id


def reveal(panel):
    build()
    for side in "ab":
        records(panel, side, "solve")
    lock(f"solutions{panel}", [D / f"{panel}{s}.solve.json" for s in "ab"])
    mapping = read(ROOT / "mapping.json")
    targets = dict(C="complete output count", P="joint probability", Q="both roots")
    save(
        D / f"{panel}.key.json",
        [
            dict(
                label=k,
                answer=v["answer"],
                explanation=v["explanation"],
                target=targets[v["task"][0]],
            )
            for k, v in sorted(mapping.items())
            if v["panel"] == panel
        ],
    )


if __name__ == "__main__":
    if len(sys.argv) == 1:
        build()
    else:
        reveal(int(sys.argv[1]))
