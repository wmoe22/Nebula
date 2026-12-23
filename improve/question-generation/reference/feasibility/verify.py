"""Read-only replay after completing both screens. Run from repository root."""

from pathlib import Path
import subprocess
from packets import eligible, indexed, load, w

root = Path(__file__).parent
for manifest in sorted(root.glob("*.sha256")):
    subprocess.run(["sha256sum", "--quiet", "-c", str(manifest)], check=True)


def earlier(first, second):
    assert first.stat().st_mtime_ns < second.stat().st_mtime_ns, (first, second)


for t in "ab":
    ids = load(t + "ids")
    assert len(ids) == len(set(ids)) == 12
    rows = list(eligible(t))
    assert {ids[int(x["id"])] for x, _ in rows} == set(load(t + "include")[t])
    assert all(
        r["label"] in ["clean", "weak" if t == "a" else "bypass"] for _, r in rows
    )
    earlier(w / (t + "r.json"), root / ("freeze-" + t + ".sha256"))
assert set(load("aids")).isdisjoint(load("bids"))
for f in ["direct", "pool"]:
    earlier(root / "freeze-a.sha256", w / (f + ".json"))
    assert indexed(f).keys() == indexed("brief").keys()
earlier(w / "pool.json", w / "rank.json")
earlier(w / "br.json", w / "probes.json")
earlier(w / "probes.json", w / "verified.json")
for x, r in eligible("b"):
    i = x["id"]
    orig = indexed("original")[i]
    edit = indexed("probes")[i]
    prediction = indexed("verified")[i]
    assert orig["stem"] == x["stem"] and sorted(x["choices"]) == sorted(orig["choices"])
    assert edit == dict(orig, stem=x["stem"].replace(r["old"], r["new"]))
    assert prediction["coherent"]
    expected = r["expected"].split(".")[0]
    if expected.isdigit():
        assert edit["choices"][prediction["answer"]] == x["choices"][int(expected)]
    else:
        assert prediction["answer"] is None
    assert orig["choices"][load("bkey")[i]] == x["choices"][r["answer"]]
for side in ["left", "right"]:
    earlier(root / "freeze-b.sha256", w / (side + "solve.json"))
    earlier(w / (side + "solve.json"), root / "originals.sha256")
    earlier(w / "bkey.json", w / (side + "judge.json"))
earlier(root / "originals.sha256", w / "probeanswers.json")
earlier(w / "probeanswers.json", root / "blind-b.sha256")
earlier(root / "blind-b.sha256", w / "bkey.json")
code = load("code")
seen = set()
for p in range(3):
    name = "panel" + str(p)
    earlier(w / "rank.json", w / (name + ".json"))
    earlier(w / (name + "solve.json"), root / "blind-a.sha256")
    earlier(root / "blind-a.sha256", w / (name + "key.json"))
    earlier(w / (name + "key.json"), w / (name + "judge.json"))
    rows = indexed(name)
    assert {code[j][0] for j in rows} == indexed("brief").keys()
    for j, row in rows.items():
        i, arm, k = code[j]
        assert (i, arm) not in seen
        seen.add((i, arm))
        x = indexed("brief")[i]
        assert row["stem"] == x["stem"] and row["skill"] == x["skill"]
        assert row["choices"][k] == x["key"]
        choices = {
            "archive": indexed("aref")[i]["choices"],
            "direct": [x["key"]] + [a["text"] for a in indexed("direct")[i]["options"]],
            "ranked": [x["key"]]
            + [
                indexed("pool")[i]["options"][n]["text"]
                for n in indexed("rank")[i]["indices"]
            ],
        }[arm]
        assert sorted(choices) == sorted(row["choices"])
assert len(seen) == len(code) == 30
print(
    "Verified manifests, reference decisions, edits, version coverage, key mapping and lock order."
)
