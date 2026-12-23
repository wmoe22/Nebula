"""Prepare the pinned development pilot without keys or paid requests."""

import json
import os
import re
import subprocess
from io import BytesIO


from scripts.ged_data_cleaner.proof import layout
from scripts.ged_data_cleaner.references import SAVED
from .audit import digest, OUT, PDF
from .structure import AUDIT

STRUCTURE = "9244c9f1e7c0af00"
DEST = OUT.parent / "v2-pilot"
LOCATED = {"language-row-2089": 93, "math-row-1924": 72, "math-row-10292": 351}


def checked(folder, name):
    raw = (folder / "manifest.json").read_bytes()
    value = (folder / name).read_bytes()
    if digest(raw)[:16] != folder.name or digest(value) != json.loads(raw)[name]:
        raise ValueError(name)
    return value


def cases():
    if SAVED.resolve() != PDF.resolve():
        raise ValueError("PDF alias changed")
    sources = json.loads(checked(OUT / AUDIT, "sources.json"))["pdfs"]
    data = checked(OUT.parent / "v2-structure" / STRUCTURE, "pilot.jsonl")
    rows = [json.loads(line) for line in data.splitlines()]
    for book in {r["source"] for r in rows}:
        pdf = PDF / f"GED {book}.pdf"
        if (
            book == "Answer Explanations"
            or pdf.is_symlink()
            or digest(pdf.read_bytes()) != sources[book]["sha256"]
        ):
            raise ValueError(book)
    return rows


def markers(name, page):
    _, images, words, w, h = layout(name, page)
    starts = []
    for x, _, y, t in words:
        if x > w * 0.30 or not re.fullmatch(r"\d{1,3}\.", t):
            continue
        if any(x0 < x - 1 and abs(y0 - y) < 3 for x0, _, y0, _ in words):
            continue
        top = int(y) - 4
        for left, a, right, b in images:
            if a <= y + 5 <= b and b - a < h * 0.4 and x <= left < x + 65:
                top = min(top, a - 1)
        starts.append((int(t[:-1]), top))
    return starts, w, h


def bounds(name, page, number, continuation=False):
    starts, w, h = markers(name, page)
    positions = [y for n, y in starts if n == number]
    if not continuation and len(positions) != 1:
        raise ValueError((name, page, number, positions, starts))
    top = 0 if continuation else max(0, positions[0])
    end = min((y for n, y in starts if n == number + 1 and y > top + 10), default=h)
    return (page, top, end, w), end == h


def render(name, boxes):
    from PIL import Image

    images = []
    for page, top, end, w in boxes:
        raw = subprocess.check_output(
            [
                "pdftoppm",
                "-f",
                str(page),
                "-l",
                str(page),
                "-singlefile",
                "-r",
                "144",
                "-y",
                str(2 * top),
                "-H",
                str(2 * (end - top)),
                "-png",
                str(PDF / name),
            ],
            timeout=20,
        )
        images.append(Image.open(BytesIO(raw)).convert("RGB"))
    joined = Image.new(
        "RGB",
        (max(im.width for im in images), sum(im.height for im in images)),
        "white",
    )
    offset = 0
    for im in images:
        joined.paste(im, (0, offset))
        offset += im.height
    out = BytesIO()
    joined.save(out, format="JPEG", quality=93)
    return out.getvalue()


def store(path, data):
    if path.is_symlink():
        raise ValueError(path)
    if not path.exists():
        with path.open("xb") as f:
            f.write(data)
    if path.read_bytes() != data:
        raise ValueError(f"Changed evidence {path}")


def prepare():
    os.umask(0o077)
    rows = cases()
    for directory in [OUT.parent.parent, OUT.parent, DEST, DEST / "crops"]:
        if directory.is_symlink():
            raise ValueError(directory)
        directory.mkdir(exist_ok=True, mode=0o700)
    jobs = {}
    for row in rows:
        key = row["id"]
        name = f"GED {row['source']}.pdf"
        page = LOCATED[key] if key in LOCATED else row["number_matches"][0]
        number = row["number"]
        box, open_end = bounds(name, page, number)
        boxes = [box]
        if (
            open_end
            and page + 1 in row["search_pages"]
            and row["search_basis"] == "text_or_index"
        ):
            second, open_end = bounds(name, page + 1, number, True)
            boxes.append(second)
        jpg = render(name, boxes)
        store(DEST / "crops" / (key + ".jpg"), jpg)
        jobs[key] = dict(
            pdf=name, number=number, boxes=boxes, sha256=digest(jpg), open_end=open_end
        )
    extra, _ = bounds("GED Math.pdf", 72, 5)
    store(DEST / "crops" / "math-row-1924-extra-5.jpg", render("GED Math.pdf", [extra]))
    store(DEST / "jobs.json", json.dumps(jobs, indent=2, sort_keys=True).encode())
    print(len(jobs), "pilot crops", digest((DEST / "jobs.json").read_bytes()))


if __name__ == "__main__":
    prepare()
