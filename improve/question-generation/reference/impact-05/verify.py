"""Evidence replay. Run only from the original workspace after completion."""

from collections import Counter
from intake import C, read, replay
from study import path, panels, plan, prepare, grade, audit, MODEL
from report import audits, overlap


def verify():
    copies = replay()
    assert len([v for v in copies.values() if not v["raw"] and not v["editorial"]]) == 3
    for i in range(3):
        assert (C / f"authors/rm{i}.txt").read_bytes() == (
            C / f"authors/rx{i}.txt"
        ).read_bytes()
    for t in "frs":
        root = path(t)
        jobs = plan(t)
        prepare(t)
        grade(t)
        data = read(root / f"{t}.results.json")
        assert set(jobs) == set(data)
        assert all(
            j["model"] == MODEL
            and j["effort"] == ("xhigh" if j["arm"] == "x" else "medium")
            for j in jobs.values()
        )
        if t == "f":
            assert (
                len(jobs) == 96
                and len({(v["slot"], v["arm"]) for v in jobs.values()}) == 96
            )
            assert set(Counter(j["context"] for j in jobs.values()).values()) == {12}
        if t == "r":
            assert set(jobs) == {
                a + k for a in "mx" for k, v in copies.items() if not v["editorial"]
            }
        if t == "s":
            prev = read(C / "r.results.json")
            assert set(jobs) == {
                k for k, v in prev.items() if not v["passed"] and not v.get("absent")
            }
        for p in panels(t):
            group = [v for v in data.values() if v["panel"] == p]
            assert len({v.get("parent", v["slot"]) for v in group}) == len(group)
            if t == "f":
                assert Counter(v["arm"] for v in group) == dict.fromkeys("ABCD", 6)
                assert Counter(v["slot"][0] for v in group) == dict.fromkeys("MSLH", 6)
            subset = {v["id"]: v for v in group if not v.get("absent")}
            if not subset:
                continue
            packet = root / "blind" / f"{t}{p}a.json"
            assert read(packet) == read(root / "blind" / f"{t}{p}b.json")[::-1]
            assert len(read(packet)) == len(subset)
            for q in read(packet):
                v = subset[q["id"]]
                assert set(q) == {"id", "stem", "choices"} and q["stem"] == v["stem"]
                assert q["choices"] == [v["choices"][i] for i in v["perm"]]
                assert v["perm"][v["key"]] == v["answer"]
                assert len(v["votes"]) == 2 and v["passed"] == (
                    all(r["passed"] for r in v["votes"]) and not v["mechanical"]
                )
            for side in "ab":
                files = [
                    root / f"{t}.originals.lock",
                    root / f"{t}.packets.lock",
                    root / "blind" / f"{t}{p}{side}.solve.json",
                    root / f"{t}{p}solve.lock",
                    root / "blind" / f"{t}{p}.key.json",
                    root / "blind" / f"{t}{p}{side}.judge.json",
                ]
                times = [f.stat().st_mtime_ns for f in files]
                assert times == sorted(times), files
        print(t, "panel, key and timing checks passed")
    for t in "ofc":
        audit(t)
        ids = set(read(path(t) / f"{t}.audit-map.json").values())
        if t == "o":
            assert ids == {k for k, v in copies.items() if v["editorial"]}
        else:
            stages = "f" if t == "f" else "rs"
            accepted = [
                k
                for r in stages
                for k, v in read(path(t) / f"{r}.results.json").items()
                if v["passed"]
            ]
            assert len(accepted) == len(ids) and ids == set(accepted)
    audits()
    overlap()


if __name__ == "__main__":
    verify()
