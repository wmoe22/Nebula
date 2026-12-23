import json
import random
from pathlib import Path

w = Path("work/ged-feasibility")
r = Path(__file__).parent
rng = random.Random(318)
for t, ids in [
    ("a", "BH2 BH6 BM6 AS6 U005 U057 U027 U021 U055 AM3 AM5 U003"),
    ("b", "U002 U041 U009 U092 U006 AH4 U056 U023 U017 U064 U007 AS2"),
]:
    rows = []
    ids = ids.split()
    rng.shuffle(ids)
    for i, k in enumerate(ids):
        old = k.startswith("U")
        x = json.load(
            open(
                "work/"
                + ("ged-reference-impact-04/map" if old else "ged-impact-05/f.map")
                + ".json"
            )
        )[k]
        brief = next(
            line.strip()
            for line in (
                r.parent / ("impact-04" if old else "impact-05") / "briefs.txt"
            )
            .read_text()
            .splitlines()
            if line.startswith(x["slot"] + " ")
        )
        rows.append(
            dict(id=str(i), skill=brief[3:], stem=x["stem"], choices=x["choices"])
        )
    for name, data in [("ref", rows), ("ids", ids)]:
        with open(w / (t + name + ".json"), "x") as f:
            json.dump(data, f, indent=2)
