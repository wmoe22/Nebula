"""Post-review diagnostic only. A single correct root can isolate a choice."""

from packet import D, ROOT, read
from checks import number


def audit():
    mapping = read(ROOT / "mapping.json")
    rows = {r["label"]: r for r in read(ROOT / "results.json")}
    for panel in range(4):
        for item in read(D / f"{panel}a.json"):
            row = rows[item["label"]]
            if not row["slot"].startswith("Q"):
                continue
            pairs = [{number(n) for n in pair.split(",")} for pair in item["choices"]]
            roots = pairs[mapping[item["label"]]["answer"]]
            counts = sorted(sum(root in pair for pair in pairs) for root in roots)
            print(row["parent"], counts, "pass" if row["passed"] else "fail")


if __name__ == "__main__":
    audit()
