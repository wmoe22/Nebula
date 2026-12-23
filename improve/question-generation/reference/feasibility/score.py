"""Replay locked panel outcomes. Only aggregate results leave private storage."""

from collections import Counter
from packets import indexed, load, eligible
import sys


def review(name, keys):
    solves = indexed(name + "solve")
    ratings = indexed(name + "judge")
    assert solves.keys() == ratings.keys() == keys.keys()
    for i, row in ratings.items():
        assert type(row["weak"]) is bool and row["reason"] and row["critical"]
        yield i, solves[i]["answer"] == keys[i], row


def score_a():
    code = load("code")
    results = {x["id"]: {} for x, _ in eligible("a")}
    issues = Counter()
    for p in range(3):
        name = "panel" + str(p)
        for j, correct, row in review(name, load(name + "key")):
            i, arm, key = code[j]
            assert arm not in results[i] and key == load(name + "key")[j]
            if not correct:
                issues[arm, "miss"] += 1
            if row["weak"]:
                issues[arm, "weak"] += 1
            if row["critical"] != "none":
                issues[arm, row["critical"]] += 1
            results[i][arm] = correct and not row["weak"] and row["critical"] == "none"
    print(
        "archive/direct/ranked",
        Counter(
            (
                r["label"],
                "".join(
                    str(int(results[x["id"]][arm]))
                    for arm in ["archive", "direct", "ranked"]
                ),
            )
            for x, r in eligible("a")
        ),
    )
    print(issues)


def score_b():
    results = {}
    for name in ["left", "right"]:
        solves = indexed(name + "solve")
        ratings = indexed(name + "judge")
        assert solves.keys() == ratings.keys() == load("bkey").keys()
        print(
            name,
            "solve misses",
            sum(solves[i]["answer"] != k for i, k in load("bkey").items()),
        )
        assert all(type(x["bypass"]) is bool and x["reason"] for x in ratings.values())
        results[name] = ratings
    print(
        "ordinary/aided",
        Counter(
            (
                r["label"],
                *(int(results[n][x["id"]]["bypass"]) for n in ["left", "right"]),
            )
            for x, r in eligible("b")
        ),
    )


if __name__ == "__main__":
    for t in sys.argv[1:]:
        {"a": score_a, "b": score_b}[t]()
