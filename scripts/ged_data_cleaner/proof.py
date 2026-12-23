"""Find a unique printed row, verify its word positions, then reproduce its pixels."""

from collections import defaultdict
from functools import lru_cache
from pathlib import Path
import re
import subprocess
import tempfile
import xml.etree.ElementTree as ET

from .references import SAVED, normalize, pages
from .runner import digest

GAP = re.compile(r"(?<=\S) {3,}(?=\S)")


@lru_cache(maxsize=256)
def layout(name, page):
    src = str(SAVED / name)
    args = ["-f", str(page), "-l", str(page)]
    with tempfile.TemporaryDirectory() as tmp:
        out = Path(tmp) / "page.xml"
        subprocess.run(
            ["pdftohtml", "-xml", "-hidden", "-zoom", "1", *args, src, str(out)],
            check=True,
            capture_output=True,
            timeout=25,
        )
        doc = ET.parse(out).find("page")
    rows = defaultdict(list)
    images = []
    for el in doc:
        if el.tag not in ("image", "text"):
            continue
        x, y, w, h = [int(el.get(k)) for k in ("left", "top", "width", "height")]
        if el.tag == "image":
            images.append((x, y, x + w, y + h))
        elif text := normalize("".join(el.itertext())):
            rows[y].append((x, x + w, y + h, text))
    raw = subprocess.check_output(
        ["pdftotext", "-bbox-layout", *args, src, "-"], timeout=25
    )
    words = [
        (float(w.get("xMin")), float(w.get("xMax")), float(w.get("yMin")), w.text or "")
        for w in ET.fromstring(raw).findall(".//{*}word")
    ]
    return rows, images, words, int(doc.get("width")), int(doc.get("height"))


def matching_box(text, rows, images, words, width, height):
    gaps = list(GAP.finditer(text))
    if not gaps or len(normalize(text)) < 16:
        return None
    # 1. Reconstruct the full row using the print layout.
    matches = []
    for y, spans in rows.items():
        spans = sorted(spans)
        if " ".join(t for _, _, _, t in spans) != normalize(text):
            continue
        # 2. An independent Poppler word listing must reproduce it and place
        # exactly one source image in every interior space that we want to restore.
        row = sorted((x, r, t) for x, r, top, t in words if abs(top - y) < 2)
        if [w[2] for w in row] != normalize(text).split():
            continue
        selected = []
        for gap in gaps:
            i = len(text[: gap.start()].split())
            if not 0 < i < len(row):
                break
            left, right = row[i - 1][1], row[i][0]
            candidates = [
                box
                for box in images
                if box[1] <= y + 7 <= box[3]
                and abs(box[0] - left) <= 10
                and abs(box[2] - right) <= 10
                and box[2] - box[0] >= 4
                and box[3] - box[1] <= 64
            ]
            if len(candidates) != 1:
                break
            selected.extend(candidates)
        if len(set(selected)) != len(gaps):
            continue
        top = min(y, min(i[1] for i in selected))
        bottom = max(max(s[2] for s in spans), max(i[3] for i in selected))
        x0, x1 = spans[0][0], spans[-1][1]
        if any(top + 1 < other < bottom - 1 and other != y for other in rows):
            continue
        if not (0 <= x0 < x1 <= width and 0 <= top < bottom <= height):
            continue
        matches.append(
            (
                max(0, x0 - 3),
                max(0, top - 2),
                min(width, x1 + 3),
                min(height, bottom + 2),
            )
        )
    return matches[0] if len(matches) == 1 else None


def render(name, page, box):
    x, y, r, b = box
    cmd = [
        "pdftoppm",
        "-singlefile",
        "-f",
        str(page),
        "-l",
        str(page),
        "-r",
        "216",
        "-png",
        "-x",
        str(3 * x),
        "-y",
        str(3 * y),
        "-W",
        str(3 * (r - x)),
        "-H",
        str(3 * (b - y)),
        str(SAVED / name),
    ]
    png = subprocess.check_output(cmd, timeout=30)
    if png[:8] != b"\x89PNG\r\n\x1a\n" or len(png) < 500:
        raise ValueError("Bad row render")
    return png


def row_proof(text, ref):
    if ref["status"] != "text_found":
        return None
    page = ref["matches"][0]
    box = matching_box(text, *layout(ref["pdf"], page))
    if box is None:
        return None
    png = render(ref["pdf"], page, box)
    return dict(page=page, box=box, asset=digest(png) + ".png"), png


def split_proof(text, ref):
    # Whitespace-only paragraph breaks between explicit example labels.
    if ref["status"] in ("uncited", "unavailable", "insufficient_text") or not re.match(
        r"^(Correct|Incorrect|Parallel|Not parallel|Dangling modifier): ", text
    ):
        return None
    parts = re.split(
        " (?=(?:Correct|Incorrect|Parallel|Not parallel|Dangling modifier): )", text
    )
    if len(parts) < 2 or any(len(part) < 20 for part in parts):
        return None
    # A missing blank line at a page boundary cannot match a single text layer.
    # Require an exact end-to-start match on adjacent pages and a second reading
    # from the word boxes, including every character of both fragments.
    if len(parts) == 2 and ref["status"] == "not_located":
        doc = pages(ref["pdf"])[1]
        pairs = [
            i
            for i in range(ref["first"], ref["last"])
            if doc[i - 1].endswith(parts[0]) and doc[i].startswith(parts[1])
        ]
        if len(pairs) == 1:
            a = pairs[0]
            left = " ".join(w[3] for w in layout(ref["pdf"], a)[2])
            right = " ".join(w[3] for w in layout(ref["pdf"], a + 1)[2])
            if left.endswith(parts[0]) and right.startswith(parts[1]):
                return parts
    for page in ref.get("matches", []):
        rows, _, words, _, _ = layout(ref["pdf"], page)
        ordered = [" ".join(t for *_, t in sorted(rows[y])) for y in sorted(rows)]
        tokens = " ".join(w[3] for w in words)
        if all(
            any(line.startswith(part[:18]) for line in ordered) and part in tokens
            for part in parts
        ):
            return parts
    return None
