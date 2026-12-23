"""Prepare private boundary review leads, with no automatic splitting or relabeling."""

from collections import Counter, defaultdict
import json
import os
from pathlib import Path
import re

from scripts.ged_chunks.source import documents
from .audit import OUT, PDF, digest, pages, write_run

AUDIT = "8930ebfa891fb624"
START = re.compile(r"^(?:[.·-]\s+)?\**(\d{1,3})\.\**(?:\s|$)")


def boundaries(text, first):
    inside = False
    for i, line in enumerate(text, first):
        if line.startswith("```"):
            inside = not inside
        if not inside and (m := START.match(line)):
            yield dict(line=i, number=int(m[1]))


def bracket(row, others):
    """Only use ordered, narrow intervals within the same PDF for search."""
    start = row["lines"][0]
    anchors = [
        (r["lines"][0], r["text_page_candidates"][0])
        for r in others
        if r["source"] == row["source"] and len(r["text_page_candidates"]) == 1
    ]
    before = max((a for a in anchors if a[0] < start), default=None)
    after = min((a for a in anchors if a[0] > start), default=None)
    if before and after and 0 <= after[1] - before[1] <= 10:
        return list(range(before[1], after[1] + 1))
    return []


def main():
    os.umask(0o077)
    base = OUT / AUDIT
    manifest = (base / "manifest.json").read_bytes()
    if digest(manifest)[:16] != AUDIT:
        raise ValueError("Unexpected audit")
    data = {}
    for name, expected in json.loads(manifest).items():
        raw = (base / name).read_bytes()
        if digest(raw) != expected:
            raise ValueError(name)
        data[name] = raw.decode()

    def records(name):
        return [json.loads(line) for line in data[name + ".jsonl"].splitlines()]

    docs = dict(documents())
    sources = json.loads(data["sources.json"])
    rows = records("questions")
    pilot = {r["id"] for r in records("pilot")}
    cases = []
    markers = defaultdict(dict)
    for book in docs:
        path = PDF / f"GED {book}.pdf"
        if digest(path.read_bytes()) != sources["pdfs"][book]["sha256"]:
            raise ValueError(book)
        for n, page in enumerate(pages(path), 1):
            markers[book][n] = [
                int(k) for k in re.findall(r"^\s*(\d{1,3})\.(?=\s|$)", page, re.M)
            ]
    queue = []
    for r in rows:
        book = r["source"]
        start, end = r["lines"]
        body = docs[book][start - 1 : end]
        if digest("\n".join(body).encode()) != r["body_sha256"]:
            raise ValueError(r["id"])
        hits = list(boundaries(body, start))
        extra = [h for h in hits if h["line"] != start]
        inline = [
            i
            for i, line in enumerate(body, start)
            if re.search(r"\s" + str(r["number"] + 1) + r"\. +", line)
        ]
        if extra or inline or "repeated_label" in r["risks"]:
            queue.append(
                dict(
                    id=r["id"],
                    candidates=extra,
                    inline_lines=inline,
                    labels=r["labels"],
                    risks=r["risks"],
                )
            )
        if r["id"] not in pilot:
            continue
        direct = set(r["text_page_candidates"])
        if r["pdf_page_hint"]:
            direct.add(r["pdf_page_hint"])
        search = sorted(direct) or bracket(r, rows)
        matches = [n for n in search for k in markers[book][n] if k == r["number"]]
        group = r["context"]
        cases.append(
            dict(
                id=r["id"],
                source=book,
                number=r["number"],
                first=start,
                last=end,
                lines=body,
                group=r["group"],
                group_lines=docs[book][group[0] - 1 : group[1]] if group else [],
                group_page_hints=r["group_page_candidates"],
                search_pages=search,
                search_basis="text_or_index" if direct else "neighbors",
                number_matches=matches,
                route="single_marker" if len(matches) == 1 else "locate_first",
                status="pending_review",
            )
        )
    if len(cases) != 100 or len(pilot) != 100:
        raise ValueError("Pilot mismatch")
    gaps = [s for s in records("sections") if s["check_empty"]]
    unassigned = [r for r in records("review") if not r["question"]]
    summary = dict(
        audit=AUDIT,
        pilot_routes=Counter(r["route"] for r in cases),
        unassigned_flags=len(unassigned),
        empty_sections=len(gaps),
        boundary_queue=len(queue),
        script=digest(Path(__file__).read_bytes()),
    )
    output = {
        "pilot.jsonl": cases,
        "boundaries.jsonl": queue,
        "empty-sections.jsonl": gaps,
        "outside-spans.jsonl": unassigned,
    }
    files = {
        name: "".join(
            json.dumps(r, sort_keys=True, ensure_ascii=False) + "\n" for r in items
        )
        for name, items in output.items()
    }
    files["summary.json"] = json.dumps(summary, indent=2, sort_keys=True) + "\n"
    write_run(files, OUT.parent / "v2-structure")
    print(summary)


if __name__ == "__main__":
    main()
