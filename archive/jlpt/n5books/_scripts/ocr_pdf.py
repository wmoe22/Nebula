#!/usr/bin/env python3
"""Render selected PDF pages and OCR them locally with Tesseract."""

from __future__ import annotations

import argparse
import json
import os
import re
import subprocess
from pathlib import Path


def page_count(pdf_path: Path) -> int:
    result = subprocess.run(
        ["pdfinfo", str(pdf_path)], check=True, capture_output=True, text=True
    )
    match = re.search(r"^Pages:\s+(\d+)\s*$", result.stdout, re.MULTILINE)
    if not match:
        raise RuntimeError(f"Could not read page count from pdfinfo: {pdf_path}")
    return int(match.group(1))


def parse_ranges(spec: str | None, total_pages: int) -> list[tuple[int, int]]:
    if not spec:
        return [(1, total_pages)]

    ranges: list[tuple[int, int]] = []
    for item in spec.split(","):
        bounds = item.strip().split("-", 1)
        start = int(bounds[0])
        end = int(bounds[1]) if len(bounds) == 2 else start
        if start < 1 or end < start or end > total_pages:
            raise ValueError(f"Invalid page range {item!r}; PDF has {total_pages} pages")
        ranges.append((start, end))
    return ranges


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pdf", type=Path)
    parser.add_argument("output_dir", type=Path)
    parser.add_argument("--pages", help="1-based ranges, for example 4-6,121-123")
    parser.add_argument("--dpi", type=int, default=260)
    parser.add_argument("--languages", default="jpn+eng")
    parser.add_argument("--psm", type=int, default=6)
    args = parser.parse_args()

    pdf_path = args.pdf.resolve(strict=True)
    output_dir = args.output_dir.resolve()
    images_dir = output_dir / "images"
    text_dir = output_dir / "text"
    images_dir.mkdir(parents=True, exist_ok=True)
    text_dir.mkdir(parents=True, exist_ok=True)

    total_pages = page_count(pdf_path)
    ranges = parse_ranges(args.pages, total_pages)
    environment = os.environ.copy()
    environment["OMP_THREAD_LIMIT"] = "1"
    records: list[dict[str, object]] = []

    for start, end in ranges:
        prefix = images_dir / "page"
        subprocess.run(
            [
                "pdftoppm",
                "-f",
                str(start),
                "-l",
                str(end),
                "-jpeg",
                "-jpegopt",
                "quality=94",
                "-r",
                str(args.dpi),
                str(pdf_path),
                str(prefix),
            ],
            check=True,
        )

        for page in range(start, end + 1):
            image_path = images_dir / f"page-{page:03d}.jpg"
            if not image_path.is_file():
                raise FileNotFoundError(f"Rendered page image not found: {image_path}")
            text_base = text_dir / f"page-{page:03d}"
            result = subprocess.run(
                [
                    "tesseract",
                    str(image_path),
                    str(text_base),
                    "-l",
                    args.languages,
                    "--psm",
                    str(args.psm),
                ],
                capture_output=True,
                text=True,
                env=environment,
            )
            text_path = text_base.with_suffix(".txt")
            recognized = text_path.read_text(encoding="utf-8") if text_path.exists() else ""
            records.append(
                {
                    "page": page,
                    "image": str(image_path.relative_to(output_dir)),
                    "text": str(text_path.relative_to(output_dir)),
                    "characters": len(recognized),
                    "exit_code": result.returncode,
                    "stderr": result.stderr.strip(),
                }
            )
            print(f"OCR {page}/{total_pages}: {len(recognized)} characters")

    report = {
        "source_pdf": str(pdf_path),
        "source_pages": total_pages,
        "ranges": ranges,
        "dpi": args.dpi,
        "languages": args.languages,
        "page_segmentation_mode": args.psm,
        "omp_thread_limit": 1,
        "pages": records,
    }
    (output_dir / "ocr_report.json").write_text(
        json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
    )


if __name__ == "__main__":
    main()
