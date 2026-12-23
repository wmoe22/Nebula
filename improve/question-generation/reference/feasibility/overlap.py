"""Post-score comparison of unordered option sets. No changes to votes."""

from collections import Counter
from itertools import combinations
from packets import indexed, load

versions = {}
for p in range(3):
    name = "panel" + str(p)
    for j, x in indexed(name).items():
        i, arm, key = load("code")[j]
        row = indexed(name + "judge")[j]
        passed = (
            indexed(name + "solve")[j]["answer"] == key
            and not row["weak"]
            and row["critical"] == "none"
        )
        versions.setdefault(i, {})[arm] = (sorted(x["choices"]), passed)
for a, b in combinations(["archive", "direct", "ranked"], 2):
    print(
        a,
        b,
        Counter((v[a][0] == v[b][0], v[a][1] == v[b][1]) for v in versions.values()),
    )
