"""Package the private 230-item owner review as a single offline HTML file."""

import base64
import json
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
OWNER = ROOT / "work/ged-review-mobile/assets/owner"


def data_uri(path, mime):
    return f"data:{mime};base64," + base64.b64encode(path.read_bytes()).decode()


def build():
    deck = json.loads((OWNER / "deck.json").read_text())
    raw = (ROOT / "work/ged-coverage/classified-data.js").read_text()
    rows = json.loads(raw.removeprefix("const classified=").removesuffix(";"))
    selected = [c for c in deck["cards"] if c["source"] in {"Full test", "Pretest"}]
    by_id = {r["id"]: r for r in rows}
    cards = []
    for c in selected:
        r = by_id[c["id"]]
        if any(
            c[k] != r[k]
            for k in (
                "file",
                "line",
                "part",
                "task",
                "source",
                "subject",
                "page",
                "book",
            )
        ):
            raise ValueError("Deck and rendered references disagree")
        cards.append(r)
    if len({c["id"] for c in cards}) != 230 or Counter(r["source"] for r in cards) != {
        "Full test": 125,
        "Pretest": 105,
    }:
        raise ValueError("Unexpected test inventory")
    scans = {
        book: [
            data_uri(OWNER / f"pages/{book}-{i}.jpg", "image/jpeg")
            for i in range(1, deck["limits"][book] + 1)
        ]
        for book in ("tests", "pretest")
    }
    if not all(1 <= c["page"] <= len(scans[c["book"]]) for c in cards):
        raise ValueError("Page missing")
    html = (HERE / "review.html").read_text()
    for name, value in {
        "BRAND": (ROOT / "web/app/brand.css").read_text(),
        "FONT": data_uri(ROOT / "web/app/fonts/Geist-Variable.woff2", "font/woff2"),
        "MARK": data_uri(ROOT / "web/public/nebula-mark.svg", "image/svg+xml"),
        "APP": (HERE / "review.js").read_text(),
        "DECK": json.dumps(
            {
                "cards": cards,
                "revision": deck["revision"],
                "tasks": deck["tasks"],
                "scans": scans,
            },
            ensure_ascii=False,
        ).replace("<", r"\u003c"),
    }.items():
        html = html.replace("{{" + name + "}}", value)
    path = ROOT / "work/ged-review-230.html"
    path.write_text(html)
    path.chmod(0o600)
    print(path, Counter(r["subject"] for r in cards))


if __name__ == "__main__":
    build()
