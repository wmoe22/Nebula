"""Frozen PDF viewer pages. Keep source material and model output private."""

from pathlib import Path
import hashlib
import json
import subprocess
import time

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / "work/ged-pdf-40"
SAMPLE = {
    "Math": [85, 86, 87, 88, 89, 93, 94, 95, 96, 177, 178, 179, 424, 425, 426],
    "Science": [27, 28, 29, 31, 32, 33, 46, 47, 91, 92],
    "Social": [28, 29, 32, 33, 36, 37, 38, 39, 40, 41],
    "Language": [92, 93, 94, 115, 116],
}


def ids():
    for subject, pages in SAMPLE.items():
        for page in pages:
            yield f"{subject}-{page}"


def pdf(key):
    return ROOT / "saved" / f"GED {key.split('-')[0]}.pdf"


def digest(data):
    return hashlib.sha256(data).hexdigest()


def prepare():
    out = OUT / "pages"
    out.mkdir(parents=True, exist_ok=True)
    hashes = json.loads((ROOT / "scripts/ged_data_cleaner/pdfs.json").read_text())
    for subject in SAMPLE:
        p = pdf(subject)
        if p.is_symlink() or digest(p.read_bytes()) != hashes[p.name]:
            raise ValueError(p)
    manifest = {}
    for key in ids():
        start = time.monotonic()
        page = key.split("-")[1]
        args = ["-f", page, "-l", page]
        jpg = subprocess.check_output(
            [
                "pdftoppm",
                *args,
                "-singlefile",
                "-scale-to",
                "1550",
                "-jpeg",
                "-jpegopt",
                "quality=94",
                str(pdf(key)),
            ]
        )
        raw = subprocess.check_output(
            ["pdftotext", *args, "-layout", str(pdf(key)), "-"]
        )
        for ext, data in (("jpg", jpg), ("txt", raw)):
            dest = out / (key + "." + ext)
            if dest.exists() and dest.read_bytes() != data:
                raise ValueError("Page changed")
            if not dest.exists():
                dest.write_bytes(data)
        manifest[key] = dict(
            pdf=pdf(key).name,
            page=int(page),
            pdf_hash=hashes[pdf(key).name],
            render=digest(jpg),
            native=digest(raw),
            seconds=time.monotonic() - start,
        )
    (OUT / "sample.json").write_text(json.dumps(manifest, indent=2))


if __name__ == "__main__":
    prepare()
