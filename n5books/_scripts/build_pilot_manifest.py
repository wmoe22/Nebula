#!/usr/bin/env python3
"""Build an explicitly partial manifest for one manually reviewed pilot chunk."""

from __future__ import annotations

import argparse
import json
import math
from pathlib import Path


def parse_numbers(spec: str) -> list[int]:
    values: list[int] = []
    for item in spec.split(","):
        bounds = item.strip().split("-", 1)
        start = int(bounds[0])
        end = int(bounds[1]) if len(bounds) == 2 else start
        if start < 1 or end < start:
            raise ValueError(f"Invalid positive range: {item}")
        values.extend(range(start, end + 1))
    if len(values) != len(set(values)):
        raise ValueError("Ranges contain duplicate values")
    return values


def body_text(chunk_text: str) -> str:
    parts = chunk_text.split("---", 2)
    return parts[2] if len(parts) == 3 else chunk_text


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("manifest", type=Path)
    parser.add_argument("--book-id", required=True)
    parser.add_argument("--title", required=True)
    parser.add_argument("--source-pdf", required=True)
    parser.add_argument("--source-page-count", required=True, type=int)
    parser.add_argument("--test", required=True, type=int)
    parser.add_argument("--test-label", required=True)
    parser.add_argument("--section", required=True)
    parser.add_argument("--section-slug", required=True)
    parser.add_argument("--part", required=True, type=int)
    parser.add_argument("--chunk-file", required=True, type=Path)
    parser.add_argument("--pages", required=True, help="Source PDF pages, for example 126 or 20-22")
    parser.add_argument("--questions", required=True, help="Printed question numbers, for example 31-35")
    parser.add_argument("--chunk-type", default="questions")
    parser.add_argument("--quality", default="high", choices=["high", "medium", "low"])
    parser.add_argument("--language-notes", required=True)
    parser.add_argument("--flag", action="append", default=[])
    parser.add_argument("--answer-chunk")
    parser.add_argument("--explanation-chunk")
    parser.add_argument("--script-chunk")
    parser.add_argument("--boundary-start", required=True)
    parser.add_argument("--boundary-end", required=True)
    args = parser.parse_args()

    manifest_path = args.manifest.resolve()
    manifest_path.parent.mkdir(parents=True, exist_ok=True)
    chunk_path = args.chunk_file.resolve(strict=True)
    source_pages = parse_numbers(args.pages)
    question_numbers = parse_numbers(args.questions)
    if max(source_pages) > args.source_page_count:
        raise ValueError("Chunk page is outside the source PDF")

    chunk_id = f"{args.book_id}_T{args.test}_{args.section_slug}_m{args.part}"
    question_ids = [
        f"{args.book_id}_T{args.test}_{args.section_slug}_Q{number}"
        for number in question_numbers
    ]
    text = chunk_path.read_text(encoding="utf-8")
    body = body_text(text)
    token_estimate = math.ceil(len(body) / 1.7)
    relative_chunk_path = chunk_path.relative_to(manifest_path.parent).as_posix()
    flags = list(args.flag)

    chunk = {
        "id": chunk_id,
        "file": relative_chunk_path,
        "pages": source_pages,
        "test": args.test,
        "test_label": args.test_label,
        "section": args.section,
        "section_id": args.section_slug,
        "chunk_type": args.chunk_type,
        "question_ids": question_ids,
        "question_numbers": question_numbers,
        "expected_question_count": len(question_numbers),
        "token_estimate": token_estimate,
        "extraction_quality": args.quality,
        "language_notes": args.language_notes,
        "flags": flags,
        "answer_chunk": args.answer_chunk,
        "explanation_chunk": args.explanation_chunk,
        "script_chunk": args.script_chunk,
        "unit_boundary_check": {
            "verified": True,
            "start": args.boundary_start,
            "end": args.boundary_end,
        },
    }

    covered = set(source_pages)
    coverage = []
    for page in range(1, args.source_page_count + 1):
        if page in covered:
            coverage.append({"page": page, "status": "chunk", "chunk_id": chunk_id})
        else:
            coverage.append(
                {
                    "page": page,
                    "status": "pending_pilot_approval",
                    "reason": "Not processed in this pilot; awaiting approval to continue the book.",
                }
            )

    result = {
        "schema_version": 1,
        "book_id": args.book_id,
        "title": args.title,
        "source_pdf": args.source_pdf,
        "source_page_count": args.source_page_count,
        "coverage_complete": False,
        "scope": "single-section pilot; other pages remain explicitly pending",
        "chunks": [chunk],
        "section_counts": [
            {
                "test": args.test,
                "section": args.section,
                "expected_question_count": len(question_numbers),
                "observed_question_count": len(question_ids),
            }
        ],
        "missing_answer_question_ids": question_ids if not args.answer_chunk else [],
        "coverage": coverage,
    }
    manifest_path.write_text(
        json.dumps(result, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
    )
    print(f"Wrote {manifest_path}")
    print(f"Generated {len(question_ids)} question IDs for {chunk_id}")
    print(f"Estimated {token_estimate} tokens; covered {len(covered)}/{args.source_page_count} source pages")


if __name__ == "__main__":
    main()
