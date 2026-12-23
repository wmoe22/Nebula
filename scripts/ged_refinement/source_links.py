"""Local V4 source-link proposals. Preserve every frozen disposition."""

import json
import os
import re
import subprocess
import xml.etree.ElementTree as ET
from collections import Counter
from functools import lru_cache
from pathlib import Path

from .audit import OUT, PDF, digest, write_run
from .crops import cases, store
from .evidence import REVIEW, TARGET, read, verify_file
from .followup import EDITION
from .report import native
from .retry import render
from .structure import AUDIT

BOOK = PDF.parent / "Original/GED Test Prep 20222023 By Caren Van Slyke-pdfread.net.pdf"
BOOK_HASH = "7936aad418f9ad0b7a96b9fa4d7f0e50ecf0d7d5520de635a20d13123fd6e80b"
DEST = TARGET.parent / "v4-links"
OFFSET = {"Language": 134, "Math": 436, "Social": 924, "Science": 1085, "tests": 1230}
# Printed references are from a different pagination. Keep the lesson span
# separate from any claim that a printed page maps to one PDF page.
POINTERS = {
    "language-row-4058": (
        140,
        302,
        "Relate Sentences and Paragraphs",
        [(169, 118, 375)],
        "chart",
    ),
    "science-row-2994": (
        560,
        1214,
        "Motion and Forces",
        [(129, 683, 731), (130, 60, 730), (131, 60, 518)],
        "lesson",
    ),
    "social-row-1521": (
        444,
        983,
        "Emerging World Power",
        [(59, 215, 730), (60, 60, 730), (61, 60, 146)],
        "lesson",
    ),
    "social-row-3572": (
        486,
        1070,
        "Humans and the Environment",
        [(146, 507, 730), (147, 60, 730), (148, 60, 414)],
        "lesson",
    ),
    **{
        k: (
            593,
            1264,
            "Mathematical Reasoning Practice Test",
            [(34, 390, 475), (35, 60, 665)],
            "formula_sheet",
        )
        for k in ("tests-row-1393", "tests-row-2068")
    },
}
HEADINGS = {
    "math-row-4939": (173, 306),
    "math-row-7017": (242, 493),
    "math-row-12004": (412, 508),
    "math-row-12167": (417, 340),
    "science-row-877": (36, 414),
    "social-row-1521": (61, 199),
    "pretest-row-557": (28, 265),
    "tests-row-3412": (82, 587),
    "tests-row-3793": (91, 221),
}


def scope(text):
    m = re.match(
        r"^(?:B\. )?Questions? (\d+)(?: (through|and) (\d+))? (?:refer|are based|is based)\b",
        text.replace("refers ", "refer "),
    )
    if not m:
        raise ValueError("Unknown heading")
    start = int(m[1])
    if not m[2]:
        return [start]
    end = int(m[3])
    if not start < end <= 200:
        raise ValueError("Bad range")
    return list(range(start, end + 1)) if m[2] == "through" else [start, end]


def snippet(pdf, p, t, b):
    return " ".join(native(dict(pdf=pdf, boxes=[[p, t, b, 612]])).split())


def group_link(key, row, prior, questions):
    pdf = row["crop"]["pdf"]
    n = row["crop"]["number"]
    if key in HEADINGS:
        p, y = HEADINGS[key]
        heading = snippet(pdf, p, y - 4, y + 20)
        old = re.sub(r"</?u>|[#*]", "", prior["group_context"][0]).strip()
        numbers = scope(heading)
        if scope(old) != numbers or n in numbers:
            raise ValueError(key)
        return dict(
            action="exclude_inherited_stimulus",
            page=p,
            heading=heading,
            printed_scope=numbers,
            previous_group=row["group"],
        )
    if row["group"] is not None:
        raise ValueError(key)
    if key == "language-row-6768":
        heading = snippet(pdf, 282, 145, 174)
        numbers = scope(heading)
        if numbers != [7, 8, 9]:
            raise ValueError(key)
    elif key in ("language-row-4775", "language-row-4809"):
        heading = snippet(pdf, 201, 70, 150)
        if (
            "thesis statement" not in heading
            or "outline and an idea map" not in heading
        ):
            raise ValueError(key)
        numbers = [
            1,
            2,
            3,
            4,
        ]  # Include the reflection on the two plans for leakage review.
    else:
        raise ValueError(key)
    peers = [
        q
        for q in questions.values()
        if q["source"] == row["source"]
        and q["section"] == questions[key]["section"]
        and q["number"] in numbers
    ]
    if sorted(q["number"] for q in peers) != numbers or n not in numbers:
        raise ValueError(key)
    return dict(
        action="link_for_split_review",
        heading=heading,
        context=row["views"]["context"]["sha256"],
        members=sorted(q["id"] for q in peers),
    )


def page_bytes(path, page, tool):
    args = ["-f", str(page), "-l", str(page)]
    return subprocess.check_output([*tool, *args, str(path), "-"], timeout=25)


def check_page(source, page):
    full = OFFSET[source] + page
    if not 1 <= full < 1337:
        raise ValueError("Outside question books")
    tool = ["pdftotext", "-layout"]
    data = page_bytes(BOOK, full, tool)
    if not data.strip() or data != page_bytes(PDF / f"GED {source}.pdf", page, tool):
        raise ValueError((source, page))
    return full


def glyph(tree, x, y):
    hits = [
        a
        for a in tree.findall(".//{*}use")
        if abs(float(a.get("x", "-100")) - x) < 0.1
        and abs(float(a.get("y", "-100")) - y) < 0.1
    ]
    if len(hits) != 1:
        raise ValueError("Ambiguous glyph")
    node = hits[0]
    ref = node.attrib["{http://www.w3.org/1999/xlink}href"]
    paths = tree.findall(f".//*[@id='{ref[1:]}']/{{*}}path")
    if len(paths) != 1 or not paths[0].get("d"):
        raise ValueError("Missing outline")
    parents = {child: parent for parent in tree.iter() for child in parent}
    clipped = False
    while node is not None:
        if "transform" in node.attrib:
            raise ValueError("Transformed glyph")
        clipped |= "clip-path" in node.attrib
        node = parents.get(node)
    return digest(paths[0].get("d").encode()), clipped


def svg(page):
    return ET.fromstring(page_bytes(BOOK, page, ["pdftocairo", "-svg"]))


def marker(row, controls):
    page, x, t, _, b = row["views"]["marker"]["rect"]
    full = check_page(row["source"], page)
    tree = svg(full)
    # Locate by the saved marker region, without conditioning on digit identity.
    hits = [
        (float(a.get("x")), float(a.get("y")))
        for a in tree.findall(".//{*}use")
        if x + 11 <= float(a.get("x", -1)) <= x + 13 and t < float(a.get("y", -1)) < b
    ]
    if len(hits) != 1:
        raise ValueError(row["id"])
    a, y = hits[0]
    sha, clip = glyph(tree, a, y)
    digit = controls.get(sha)
    return dict(
        book_page=full,
        origin=[a, y],
        outline=sha,
        clip_path=clip,
        control_digit=digit,
        agrees=digit == str(row["crop"]["number"])[0],
    )


@lru_cache(None)
def reference(source, printed):
    _, start, title, regions, kind = next(
        v for v in POINTERS.values() if v[0] == printed
    )
    outline = subprocess.check_output(
        ["pdftohtml", "-xml", "-i", "-stdout", "-f", "1", "-l", "12", str(BOOK)],
        timeout=25,
    ).decode()
    if not re.search(f'<item page="{start}">[^<]*' + re.escape(title), outline):
        raise ValueError(title)
    pages = [check_page(source, p) for p, _, _ in regions]
    boxes = [[p, t, b, 612] for p, t, b in regions]
    data = render(f"GED {source}.pdf", boxes, True)
    sha = digest(data)
    store(DEST / "images" / (sha + ".jpg"), data)
    return dict(
        printed=printed,
        book_pages=pages,
        boxes=boxes,
        outline_start=start,
        candidate=kind,
        sha256=sha,
        exact_pagination_verified=False,
    )


def main():
    os.umask(0o077)
    cases()
    verify_file(BOOK, BOOK_HASH)
    rows = read(EDITION, "inventory")
    held = read(REVIEW, "held")
    questions = read(OUT / AUDIT, "questions")
    if (
        set(rows) != set(held)
        or set(HEADINGS)
        != {k for k, r in rows.items() if r["group_check"] == "outside"}
        or set(POINTERS)
        != {k for k, r in rows.items() if "resolve_page_pointer" in r["required"]}
    ):
        raise ValueError("Scope changed")
    for d in (TARGET.parent.parent, TARGET.parent, DEST, DEST / "images"):
        if d.is_symlink():
            raise ValueError(d)
        d.mkdir(mode=0o700, exist_ok=True)
    tree = svg(check_page("Math", 273))
    controls = {}
    for digit, y in [("1", 618.75), ("2", 636)]:
        sha, clip = glyph(tree, 93.75, y)
        if clip or sha in controls:
            raise ValueError("Control")
        controls[sha] = digit
    records = []
    for key, row in rows.items():
        evidence = {}
        if row["group_check"] in ("outside", "unlinked"):
            evidence["group"] = group_link(key, row, held[key], questions)
        if key in POINTERS:
            printed = POINTERS[key][0]
            boxes = row["views"].get("context", row["crop"])["boxes"]
            text = native(dict(pdf=row["crop"]["pdf"], boxes=boxes))
            if not re.search(rf"page\s+{printed}\b", text):
                raise ValueError(key)
            evidence["pointer"] = reference(row["source"], printed)
        if row["marker_probe"] and row["marker_probe"]["visibility"] == "partial":
            evidence["marker"] = marker(row, controls)
        if evidence:
            records.append(
                dict(id=key, disposition="held", approved=False, evidence=evidence)
            )
    counts = Counter(k for r in records for k in r["evidence"])
    if counts != dict(group=12, pointer=6, marker=10):
        raise ValueError(counts)
    summary = dict(
        counts=counts,
        unique=len(records),
        controls=controls,
        book=BOOK_HASH,
        matches=sum(
            r["evidence"].get("marker", {}).get("agrees", False) for r in records
        ),
        parents=[
            digest((d / "manifest.json").read_bytes())
            for d in (EDITION, REVIEW, OUT / AUDIT)
        ],
        script=digest(Path(__file__).read_bytes()),
        approved=0,
    )
    write_run(
        {
            "links.jsonl": "".join(
                json.dumps(r, sort_keys=True) + "\n" for r in records
            ),
            "summary.json": json.dumps(summary, sort_keys=True, indent=2) + "\n",
        },
        DEST,
    )
    print(summary)


if __name__ == "__main__":
    main()
