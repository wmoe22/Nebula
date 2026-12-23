import sys
import random
import csv
import io
from fractions import Fraction as F
from collections import defaultdict
from intake import B, C, D, OLD, FIELDS, read, save, lock, replay, intake

sys.path.insert(0, str(D.parents[3]))
from scripts.benchmarking.ged_quality import score, WEIGHTS

MODEL = "gpt-6.2-sol"


def txt(name):
    return (D / (name + ".txt")).read_text()


def write(p, s):
    if p.exists():
        assert p.read_text() == s, p
    else:
        with p.open("x") as f:
            f.write(s)


def path(t):
    return B if t == "f" else C


def panels(t):
    return range(4 if t == "f" else 2)


def plan(t):
    root = path(t)
    rng = random.Random(261218 + ord(t))
    jobs = {}
    if t == "f":
        add = [
            "Try solving from the choices or partial evidence. Remove cues that bypass the intended skill while preserving valid alternative methods.",
            "Make every wrong choice follow from a plausible learner error. Check that only one answer satisfies the question.",
        ]
        briefs = txt("briefs").splitlines()
        rotation = []
        for j in range(4):
            r = [0, 1, 2, 3] + [2 * (j % 2), 2 * (j % 2) + 1]
            rng.shuffle(r)
            rotation += r
        for i, a in enumerate("ABCD"):
            for b in range(2):
                name = a + str(b)
                lines = briefs[b::2]
                prompt = (
                    txt("base")
                    + "".join(s + "\n" for n, s in enumerate(add) if i & (1 << n))
                    + txt("submit")
                    + "\n".join(lines)
                    + "\n"
                )
                write(root / "authors" / (name + ".txt"), prompt)
                for line in lines:
                    slot = line.split()[0]
                    jobs[a + slot] = dict(
                        slot=slot,
                        arm=a,
                        context=name,
                        panel=(rotation[briefs.index(line)] + i) % 4,
                        effort="medium",
                        model=MODEL,
                    )
    else:
        old = read(OLD / "results.json")
        copies = replay()
        briefs = {
            s.split()[0]: s
            for s in (D.parent / "impact-04/briefs.txt").read_text().splitlines()
        }
        prev = old if t == "r" else read(C / "r.results.json")
        parents = sorted(k for k, v in copies.items() if not v["editorial"])
        assert len(parents) == 22
        rng.shuffle(parents)
        batches = defaultdict(list)
        for j, k in enumerate(parents):
            for i, a in enumerate("mx"):
                ref = k if t == "r" else a + k
                v = prev[ref]
                if v["passed"] or v.get("absent"):
                    continue
                slot = f"K{j + 1:02}"
                name = t + a + str("mhx".index(old[k]["context"][0]))
                q = {field: v[field] for field in FIELDS}
                q["slot"] = slot
                feedback = [
                    u["evidence"] for u in v["votes"] if not u["passed"]
                ] + v.get("mechanical", [])
                batches[name].append(
                    dict(
                        item=q,
                        target=briefs[old[k]["slot"]].split(" ", 1)[1],
                        feedback=feedback,
                    )
                )
                jobs[a + k] = dict(
                    slot=slot,
                    parent=k,
                    arm=a,
                    context=name,
                    panel=(j + i) % 2,
                    effort=["medium", "xhigh"][i],
                    model=MODEL,
                )
        for name, batch in batches.items():
            write(
                root / "authors" / (name + ".txt"),
                txt("repair")
                + txt("submit")
                + __import__("json").dumps(batch, ensure_ascii=False, indent=1),
            )
    save(root / f"{t}.jobs.json", jobs)
    return jobs


def prepare(t):
    root = path(t)
    jobs = plan(t)
    lock(
        root,
        t + ".originals",
        [f for f in (root / "authors").glob(("?" if t == "f" else t + "?") + "?.json")],
    )
    reports = {}
    for name in sorted({j["context"] for j in jobs.values()}):
        p = root / "authors" / (name + ".json")
        reports[name] = intake(
            p.read_bytes() if p.exists() else b"",
            [j["slot"] for j in jobs.values() if j["context"] == name],
        )
    save(root / f"{t}.validation.json", reports)
    rng = random.Random(501 + ord(t))
    keys = list(jobs)
    rng.shuffle(keys)
    packets = defaultdict(list)
    for n, k in enumerate(keys):
        j = jobs[k]
        q = reports[j["context"]]["valid"].get(j["slot"])
        if not q:
            j.update(absent=True, passed=False)
            continue
        perm = rng.sample(range(4), 4)
        label = f"J{n + 1:03}"
        j.update(q)
        j.update(id=label, perm=perm, key=perm.index(q["answer"]))
        packets[j["panel"]].append(
            dict(id=label, stem=q["stem"], choices=[q["choices"][i] for i in perm])
        )
    save(root / f"{t}.map.json", jobs)
    for p, rows in packets.items():
        rng.shuffle(rows)
        for s in "ab":
            save(root / "blind" / f"{t}{p}{s}.json", rows if s == "a" else rows[::-1])
    lock(
        root,
        t + ".packets",
        [root / f"{t}.map.json", *sorted((root / "blind").glob(t + "??.json"))],
    )
    print(
        t,
        [(k, len(r["raw"]), len(r["valid"]), r["errors"]) for k, r in reports.items()],
    )


def collect(t, p, stage):
    root = path(t)
    files = []
    out = defaultdict(list)
    for s in "ab":
        base = root / "blind" / f"{t}{p}{s}"
        packet = read(base.with_suffix(".json"))
        f = base.with_suffix("." + stage + ".json")
        files.append(f)
        rows = read(f)
        assert sorted(r["id"] for r in rows) == sorted(q["id"] for q in packet)
        for r in rows:
            assert r["evidence"].strip()
            out[r["id"]].append(r)
    lock(root, t + str(p) + stage, files)
    return out


def reveal(t, p):
    root = path(t)
    solves = collect(t, p, "solve")
    keys = [
        dict(id=v["id"], answer=v["key"], explanation=v["explanation"])
        for v in read(root / f"{t}.map.json").values()
        if v["panel"] == p and not v.get("absent")
    ]
    assert set(solves) == {v["id"] for v in keys}
    save(root / "blind" / f"{t}{p}.key.json", keys)
    return solves


def grid(v, counts):
    f, n, g, m = counts
    values = [F(s.strip().replace(" ", "")) for s in v["choices"]]
    if len(set(values)) != 4:
        return ["invalid-scoring"]
    if values[v["answer"]] != F(f * g, n * m):
        return ["wrong-key"]
    for a, b in [(g, n), (f, m)]:
        if len(set(values) & {F(a * i, n * m) for i in range(1, b)}) < 2:
            return ["bypass"]
    return []


def grade(t):
    root = path(t)
    data = read(root / f"{t}.map.json")
    hist = read(OLD / "results.json")
    prob = {
        k
        for k, v in data.items()
        if not v.get("absent")
        and (v["slot"] if t == "f" else hist[v["parent"]]["slot"]) == "M2"
    }
    counts = read(root / f"{t}.counts.json") if prob else {}
    assert set(counts) == prob
    for p in panels(t):
        subset = {
            k: v for k, v in data.items() if v["panel"] == p and not v.get("absent")
        }
        if not subset:
            continue
        solves = reveal(t, p)
        ratings = collect(t, p, "judge")
        for k, v in subset.items():
            votes = []
            for r, s in zip(ratings[v["id"]], solves[v["id"]], strict=True):
                assert type(r["weak"]) is type(r["usable"]) is bool
                assert all(type(x) is int for x in r["marks"])
                fields = dict(zip(WEIGHTS, map(str, r["marks"]), strict=True))
                total, action = score(
                    dict(
                        fields,
                        first_pass="new",
                        critical=r["critical"],
                        evidence=r["evidence"],
                    )
                )
                ok = s["answer"] == v["key"]
                votes.append(
                    dict(
                        r,
                        correct=ok,
                        total=total,
                        passed=ok
                        and r["usable"]
                        and not r["weak"]
                        and action.startswith("human"),
                    )
                )
            flags = grid(v, counts[k]) if k in counts else []
            v.update(
                votes=votes,
                mechanical=flags,
                passed=all(u["passed"] for u in votes) and not flags,
                split=votes[0]["passed"] != votes[1]["passed"],
                weak=any(u["weak"] for u in votes),
                criticals=sorted(
                    ({u["critical"] for u in votes} | set(flags)) - {"none"}
                ),
            )
    save(root / f"{t}.results.json", data)
    b = io.StringIO()
    w = csv.writer(b, lineterminator="\n")
    w.writerow(
        "assignment,id,panel,context,passed,flags,weak,split,reader_a,reader_b,marks_a,marks_b".split(
            ","
        )
    )
    for k, v in sorted(data.items()):
        votes = v.get("votes", [])
        w.writerow(
            [
                k,
                v.get("id", ""),
                v["panel"],
                v["context"],
                int(v["passed"]),
                " ".join(v.get("criticals", ["missing"])),
                v.get("weak"),
                v.get("split"),
                *[int(r["passed"]) for r in votes],
                *[" ".join(map(str, r["marks"])) for r in votes],
            ]
        )
    write(D / f"{t}.csv", b.getvalue())
    print(t, len(data), sum(v["passed"] for v in data.values()))


def audit(t):
    # Each packet has at most one member of a matched family.
    root = path(t)
    if t == "f":
        data = {k: v for k, v in read(B / "f.results.json").items() if v["passed"]}
        groups = {k: v["panel"] for k, v in data.items()}
    elif t == "o":
        data = {
            k: v["item"] for k, v in read(C / "copies.json").items() if v["editorial"]
        }
        groups = {k: "mhx".index(read(C / "copies.json")[k]["source"][0]) for k in data}
    else:
        data = {
            k: v
            for stage in "rs"
            for k, v in read(C / f"{stage}.results.json").items()
            if v["passed"]
        }
        groups = {
            k: 3 * "mx".index(k[0])
            + "mhx".index(read(C / "copies.json")[k[1:]]["source"][0])
            for k in data
        }
    keys = sorted(data)
    random.Random(112 + ord(t)).shuffle(keys)
    links = {}
    batches = defaultdict(list)
    for n, k in enumerate(keys):
        label = f"V{n + 1:03}"
        links[label] = k
        batches[groups[k]].append(dict(id=label, **{f: data[k][f] for f in FIELDS[1:]}))
    save(root / f"{t}.audit-map.json", links)
    for p, rows in batches.items():
        save(root / "audit" / f"{t}{p}.json", rows)
    print(t, {p: len(r) for p, r in batches.items()})


if __name__ == "__main__":
    op, t, *args = sys.argv[1:]
    if op == "key":
        for p in args:
            reveal(t, int(p))
    else:
        {"plan": plan, "prepare": prepare, "grade": grade, "audit": audit}[op](t)
