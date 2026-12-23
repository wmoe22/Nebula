"""V3. Regenerate only held images. Never change the V2 evidence."""

from io import BytesIO
import json
import os
import re
import subprocess
from .audit import OUT, PDF, digest
from .crops import cases, checked, layout, store
from .continuations import FOLDER, NEXT
from .pilot import EXTRA, inputs

BASE = OUT.parent / "v2-reports/050b33b9029b2f1c"
DEST = OUT.parent / "v3-pilot"
RESULTS = DEST / "responses"
BREAK = re.compile(
    r"^(?:Answers? and explanations?\b|Questions? \d+ (?:through|refers?|and|are|is)\b|B\. (?:Questions|Directions|Choose)\b)",
    re.I,
)


def held():
    return {
        r["id"]: r
        for r in map(json.loads, checked(BASE, "comparison.jsonl").splitlines())
        if r["comparison"] not in ("three_way", "trailing_material")
    }


def boundary(text, number):
    if not BREAK.search(text):
        return False
    m = re.match(r"Questions? (\d+)", text, re.I)
    return not m or int(m[1]) != number


def adjust(job):
    boxes = []
    for i, (p, top, bottom, width) in enumerate(job["boxes"]):
        rows, images, _, _, _ = layout(job["pdf"], p)
        limit = None
        for y in sorted(rows):
            if not top + 15 < y < bottom:
                continue
            text = " ".join(v[-1] for v in sorted(rows[y]))
            if boundary(text, job["number"]):
                limit = y - 5
                break
        # Include high numerators without taking an earlier line of text.
        above = [v[2] for y in rows if y < top - 4 for v in rows[y] if v[2] <= top]
        above.extend(b for _, _, _, b in images if b <= top + 1)
        start = max(0, top - 18, max(above, default=0))
        boxes.append([p, min(top, start), limit or bottom, width])
        if limit:
            break
    return boxes


def render(name, boxes, detail):
    from PIL import Image, ImageChops, ImageOps

    scale = 4 if detail else 3
    parts = []
    for p, t, b, w in boxes:
        raw = subprocess.check_output(
            [
                "pdftocairo",
                "-png",
                "-singlefile",
                "-r",
                str(scale * 72),
                "-f",
                str(p),
                "-l",
                str(p),
                "-y",
                str(t * scale),
                "-H",
                str((b - t) * scale),
                str(PDF / name),
                "-",
            ],
            timeout=30,
        )
        im = Image.open(BytesIO(raw)).convert("L")
        bbox = ImageChops.invert(im).point(lambda x: 255 if x > 32 else 0).getbbox()
        if bbox:
            parts.append(im.crop(bbox))
    canvas = Image.new(
        "L", (max(im.width for im in parts), sum(im.height + 20 for im in parts)), 255
    )
    y = 0
    for im in parts:
        canvas.paste(im, (0, y))
        y += im.height + 20
    if detail:
        canvas = ImageOps.autocontrast(canvas)
    canvas.thumbnail((1680, 2250) if detail else (1360, 1850), Image.Resampling.LANCZOS)
    canvas = ImageOps.expand(canvas, border=(50, 34), fill=255)
    tmp = BytesIO()
    canvas.convert("RGB").save(tmp, "JPEG", quality=94 if detail else 91, optimize=True)
    return tmp.getvalue()


def prepare():
    os.umask(0o077)
    cases()
    jobs = inputs()
    raw = (FOLDER / "jobs.json").read_bytes()
    if (
        digest(raw)
        != "4109cf82e39266c9c9a9e73185511f7e4fecc36bf4b0f741fae8a0833f250db8"
    ):
        raise ValueError("Unexpected continuation")
    jobs.update(json.loads(raw))
    for path in (DEST.parent.parent, DEST.parent, DEST, DEST / "crops"):
        if path.is_symlink():
            raise ValueError(path)
        path.mkdir(exist_ok=True, mode=0o700)
    manifest = {}
    for key, r in held().items():
        job = jobs[key]
        boxes = adjust(job)
        for detail in [False, True] if r["subject"] == "Math" else [False]:
            tag = key + ("-detail" if detail else "")
            data = render(job["pdf"], boxes, detail)
            if digest(data) == r["crop"]["sha256"]:
                raise ValueError("Duplicate input")
            store(DEST / "crops" / (tag + ".jpg"), data)
            manifest[tag] = dict(
                id=key,
                number=job["number"],
                pdf=job["pdf"],
                boxes=boxes,
                continuation=key in NEXT,
                detail=detail,
                sha256=digest(data),
                size=len(data),
            )
    if (
        EXTRA not in manifest
        or len(manifest) > 101
        or sum(v["size"] for v in manifest.values()) > 15000000
    ):
        raise ValueError("Job limits")
    data = json.dumps(manifest, indent=2, sort_keys=True).encode()
    store(DEST / "jobs.json", data)
    print(len(manifest), sum(v["size"] for v in manifest.values()), digest(data))


if __name__ == "__main__":
    prepare()
