"""Deterministic masked packets. Each reveal requires two locked blind records."""

import hashlib
import json
import random
import sys

from prepare import ROOT, TASKS

D = ROOT / "blind"
ARMS = "ABCD"
SEED = 261214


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
    paths = [ROOT / "authors" / f"{a}{i}.json" for a in ARMS for i in range(2)]
    lock("originals", paths + sorted((ROOT / "authors").glob("*.plan.json")))
    rng = random.Random(SEED)
    originals = {p.stem: read(p) for p in paths}
    mapping = {}
    labels = list(range(1, 49))
    rng.shuffle(labels)
    offsets = list(range(4)) * 3
    for start in range(0, 12, 4):
        offsets[start : start + 4] = rng.sample(range(4), 4)
    for panel in range(4):
        packet = []
        for j, task in enumerate(TASKS):
            arm = ARMS[(panel + offsets[j]) % 4]
            author = arm + str(j % 2)
            slot = task.split()[0]
            (item,) = (x for x in originals[author] if x["slot"] == slot)
            perm = rng.sample(range(4), 4)
            label = f"G{labels.pop():02}"
            packet.append(
                dict(
                    label=label,
                    stem=item["stem"],
                    choices=[item["choices"][n] for n in perm],
                )
            )
            mapping[label] = dict(
                panel=panel,
                author=author,
                slot=slot,
                perm=perm,
                answer=perm.index(item["answer"]),
                explanation=item["explanation"],
            )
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
                target=targets[v["slot"][0]],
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
