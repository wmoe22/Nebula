import json
import random
import sys
from pathlib import Path

w = Path("work/ged-feasibility")
rng = random.Random(8327)


def load(name):
    return json.loads((w / (name + ".json")).read_text())


def save(name, obj):
    with (w / (name + ".json")).open("x") as f:
        json.dump(obj, f, indent=2)


def indexed(name):
    rows = load(name)
    table = {x["id"]: x for x in rows}
    assert len(table) == len(rows)
    return table


def eligible(t):
    refs = indexed(t + "r")
    for row, k in zip(load(t + "ref"), load(t + "ids"), strict=True):
        src = load(
            "../"
            + (
                "ged-reference-impact-04/map"
                if k.startswith("U")
                else "ged-impact-05/f.map"
            )
        )[k]
        i = row["id"]
        assert src["stem"] == row["stem"] and src["choices"] == row["choices"]
        assert src["answer"] == refs[i]["answer"]
        if k in load(t + "include")[t]:
            yield row, refs[i]


def setup():
    a = []
    for x, r in eligible("a"):
        a.append(
            dict(
                id=x["id"],
                skill=x["skill"],
                stem=x["stem"],
                key=x["choices"][r["answer"]],
            )
        )
    rng.shuffle(a)
    save("brief", a)


def diagnostic():
    original = []
    probes = []
    for x, r in eligible("b"):
        assert x["stem"].count(r["old"]) == 1
        rng.shuffle(x["choices"])
        original.append(x)
        probes.append(dict(x, stem=x["stem"].replace(r["old"], r["new"])))
    rng.shuffle(original)
    rng.shuffle(probes)
    save("original", original)
    save("probes", probes)


def panels():
    direct, pool, rank = map(indexed, ["direct", "pool", "rank"])
    out = [[] for _ in range(3)]
    code = {}
    rows = list(eligible("a"))
    rng.shuffle(rows)
    arms = ["archive", "direct", "ranked"]
    rng.shuffle(arms)
    for n, (x, r) in enumerate(rows):
        i = x["id"]
        assert len(direct[i]["options"]) == 3 and len(pool[i]["options"]) == 10
        assert len(set(rank[i]["indices"])) == 3 and all(
            0 <= j < 10 for j in rank[i]["indices"]
        )
        for p in range(3):
            arm = arms[(p + n) % 3]
            key = x["choices"][r["answer"]]
            choices = x["choices"][:]
            if arm != "archive":
                opts = (
                    direct[i]["options"]
                    if arm == "direct"
                    else [pool[i]["options"][j] for j in rank[i]["indices"]]
                )
                choices = [key] + [o["text"] for o in opts]
            rng.shuffle(choices)
            label = str(rng.randrange(100000, 999999))
            assert label not in code
            code[label] = [i, arm, choices.index(key)]
            out[p].append(dict(x, id=label, choices=choices))
    save("code", code)
    for p, items in enumerate(out):
        rng.shuffle(items)
        save("panel" + str(p), items)


def keys(t):
    if t == "a":
        for p in range(3):
            name = "panel" + str(p)
            keys = {x["id"]: load("code")[x["id"]][2] for x in load(name)}
            assert indexed(name + "solve").keys() == keys.keys()
            save(name + "key", keys)
    else:
        orig = indexed("original")
        keys = {
            x["id"]: orig[x["id"]]["choices"].index(x["choices"][r["answer"]])
            for x, r in eligible("b")
        }
        for f in ["leftsolve", "rightsolve", "probeanswers"]:
            assert indexed(f).keys() == keys.keys()
        save("bkey", keys)


if __name__ == "__main__":
    {
        "diagnostic": diagnostic,
        "setup": setup,
        "panels": panels,
        "a": lambda: keys("a"),
        "b": lambda: keys("b"),
    }[sys.argv[1]]()
