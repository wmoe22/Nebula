"""Run from repository root with private evidence present."""

import csv
from collections import Counter
from setup import I, C, W, V, read
from panels import build, records, reveal, lock


def verify():
    build()
    for n in range(4):
        assert len({(W / "authors" / f"{a}{n}.txt").read_bytes() for a in "mhx"}) == 1
    for root, folder, panels, sides in [(W, I, 6, "ab"), (V, C, 2, "abcd")]:
        assignments = list(csv.DictReader((folder / "assignments.csv").open()))
        assert all(v["model"] == "gpt-6.2-sol" for v in assignments)
        assert {
            v["context"]
            for v in assignments
            if v["slot"] == "*" and v["effort"] == "high"
        } == {f"{p}{s}" for p in range(panels) for s in sides}
        m = read(root / "map.json")
        assert len(m) == (96 if root == W else 16)
        if root == W:
            assert Counter(v["effort"] for v in m.values()) == dict(
                medium=32, high=32, xhigh=32
            )
            assert len({(v["slot"], v["effort"]) for v in m.values()}) == 96
        else:
            assert Counter(v["expected"] for v in m.values()) == {
                True: 7,
                False: 7,
                None: 2,
            }
        for p in range(panels):
            rows = [v for v in m.values() if v["panel"] == p]
            assert len({v["slot" if root == W else "family"] for v in rows}) == len(
                rows
            )
            if root == W:
                assert Counter(v["slot"][0] for v in rows) == dict(M=4, S=4, L=4, H=4)
                assert sorted(Counter(v["effort"] for v in rows).values()) == [5, 5, 6]
            reveal(root, p)
            b = root / "blind"
            prev = []
            for s in sides:
                packet = read(b / f"{p}{s}.json")
                assert len(packet) == len(rows)
                for q in packet:
                    assert set(q) == {"id", "stem", "choices"}
                    v = m[q["id"]]
                    assert v["panel"] == p and v["stem"] == q["stem"]
                    assert q["choices"] == [v["choices"][i] for i in v["perm"]]
                    assert v["perm"][v["key"]] == v["answer"]
                if s in "bd":
                    assert packet == prev[::-1]
                prev = packet
                for stage in ("solve", "judge"):
                    records(root, f"{p}{s}", stage)
                assert (
                    (b / f"{p}{s}.solve.json").stat().st_mtime_ns
                    <= (root / f"solves{p}.lock").stat().st_mtime_ns
                    <= (b / f"{p}.key.json").stat().st_mtime_ns
                    <= (b / f"{p}{s}.judge.json").stat().st_mtime_ns
                )
            lock(root, f"ratings{p}", [b / f"{p}{s}.judge.json" for s in sides])
        print(root, "verified")


if __name__ == "__main__":
    verify()
