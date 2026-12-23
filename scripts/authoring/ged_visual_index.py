"""Attach visual leads and local page scans to each classified reference candidate."""

from collections import Counter, defaultdict
from pathlib import Path
import csv
import json
import re

ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / "work/ged-coverage"
LIBRARY = ROOT / "keep/library"
SIGNALS = {
    "picture/OCR": r"!\[|<img\b|picture text|image omitted|\[visual",
    "table": r"<table\b|^\s*\|.*\||\btables?\b",
    "graph/chart": r"\b(?:graphs?|charts?|histograms?|plots?|scatterplots?|axes|x-axis|y-axis|number line)\b",
    "diagram": r"\b(?:figures?|diagrams?|drawings?|illustrations?|shown below|pictured|models? shown)\b",
    "document/image": r"\b(?:maps?|photographs?|photos?|pictures?|cartoons?|posters?|images?)\b",
}


def cues(text):
    return [
        key for key, pattern in SIGNALS.items() if re.search(pattern, text, re.I | re.M)
    ]


def load(name):
    raw = (DATA / f"{name}-data.js").read_text()
    return json.loads(raw.split("=", 1)[1].rstrip(";\n"))


def groups():
    result = {}
    for section in json.loads((LIBRARY / "index.json").read_text())["sections"]:
        starts = {
            a["id"]: a["output_line"] for a in section["events"] if a["role"] == "group"
        }
        first = {}
        for a in section["events"]:
            group = a.get("group")
            if group in starts:
                result[section["path"], a["output_line"]] = (
                    starts[group],
                    first.setdefault(group, a["output_line"]),
                )
    return result


def build(dest):
    decisions = load("reassessment")
    rows = load("classified")
    other = load("review")[0]
    rows.extend(
        {**r, **decisions[r["id"]]}
        for r in other
        if decisions[r["id"]]["decision"] == "classified"
    )
    assert len({r["id"] for r in rows}) == len(rows) == 2306
    shared = groups()
    files = {r["file"]: (LIBRARY / r["file"]).read_text().splitlines() for r in rows}
    bytask = defaultdict(list)
    for r in rows:
        src = r["file"]
        n = int(r["line"])
        a, b = shared.get((src, n), (n, n))
        raw = files[src]
        local = cues(raw[n - 1] + "\n" + r["question"])
        common = cues("\n".join(raw[a - 1 : b - 1]) + "\n" + r["passage"])
        nearby = cues("\n".join(raw[max(0, n - 14) : n + 12]))
        page = int(r["page"])
        book = r["book"]
        scans = []
        for k in (page, page - 1, page + 1, page - 2, page + 2):
            scan = DATA / f"review-pages/{book}-{k}.jpg"
            if scan.exists():
                scans.append(str(scan.relative_to(ROOT)))
        if not scans or not scans[0].endswith(f"/{book}-{page}.jpg"):
            raise ValueError(r["id"])
        bytask[r["task"]].append(
            dict(
                id=r["id"],
                task=r["task"],
                group=f"{src}:{a}" if a < b else "",
                question=local,
                shared=common,
                nearby=nearby,
                signal="inspect"
                if local or common
                else "nearby"
                if nearby
                else "unknown",
                pdf=f"keep/chunks of original in pdf/GED {book}.pdf",
                page=page,
                location="reassessed" if r.get("decision") else "estimate",
                scans=scans,
            )
        )
    dest.mkdir(exist_ok=True, parents=True)
    with (dest / "summary.csv").open("w") as out:
        w = csv.writer(out)
        w.writerow(["task", "inspect", "nearby", "unknown"])
        for i in range(1, 63):
            task = f"{i:02}"
            data = bytask[task]
            counts = Counter(r["signal"] for r in data)
            w.writerow([task, *[counts[k] for k in ("inspect", "nearby", "unknown")]])
            (dest / f"{task}.json").write_text(
                json.dumps(data, ensure_ascii=False, indent=1)
            )
    print(Counter(r["signal"] for data in bytask.values() for r in data))


if __name__ == "__main__":
    build(DATA / "visual-index")
