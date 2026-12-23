"""Freeze input bytes and keep the OCR page boundaries intact."""

from pathlib import Path
import hashlib
import json
import subprocess

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "questionbank/MDs"
OUT = ROOT / "work/ged-md-cleanup"
PINS = json.loads(Path(__file__).with_name("sources.json").read_text())


def sha(b):
    return hashlib.sha256(b).hexdigest()


def sources():
    if SRC.is_symlink() or OUT.is_symlink() or OUT.parent.is_symlink():
        raise ValueError("redirected path")
    for name, pin in PINS.items():
        path = SRC / name
        if path.is_symlink() or sha(path.read_bytes()) != pin:
            raise ValueError(name)
        if path.suffix == ".pdf":
            text = subprocess.check_output(
                ["pdftotext", "-layout", str(path), "-"]
            ).decode()
            pages = text.split("\f")
            if pages.pop() or len(pages) != 106:
                raise ValueError("PDF boundaries")
            for p, s in enumerate(pages, 1):
                yield name, p, s.splitlines()
        else:
            yield name, 0, path.read_text().splitlines()


def packets():
    for name, page, lines in sources():
        rows = []
        size = 0
        for n, line in enumerate(lines, 1):
            if not line.strip():
                continue
            if size + len(line) > 9200 or len(rows) >= 148:
                yield packet(name, page, rows)
                rows = []
                size = 0
            rows.append((n, line.strip()))
            size += len(line) + 8
        if rows:
            yield packet(name, page, rows)


def packet(name, page, rows):
    data = "\n".join(f"{i} {line}" for i, (_, line) in enumerate(rows, 1))
    return sha(f"{name}/{page}/{rows[0][0]}/{data}".encode()), name, page, rows, data
