#!/usr/bin/env python3
"""Append one reviewed chunk to a book manifest and generate its IDs."""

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
        raise ValueError("Range contains duplicate values")
    return values


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("manifest", type=Path)
    parser.add_argument("--test", required=True, type=int)
    parser.add_argument("--test-label", required=True)
    parser.add_argument("--section", required=True)
    parser.add_argument("--section-slug", required=True)
    parser.add_argument("--part", required=True)
    parser.add_argument("--chunk-file", required=True, type=Path)
    parser.add_argument("--pages", required=True)
    parser.add_argument("--questions", default="none")
    parser.add_argument("--question-map", type=Path, help="JSON list of printed exercise references")
    parser.add_argument("--update-existing", action="store_true", help="Attach generated question references to an existing chunk")
    parser.add_argument(
        "--chunk-type",
        choices=["questions", "answers", "explanations", "listening_script", "instructions"],
        default="questions",
    )
    parser.add_argument("--quality", choices=["high", "medium", "low"], default="medium")
    parser.add_argument("--unit-type", choices=["reading_passage", "reading_data_question"])
    parser.add_argument("--language-notes", required=True)
    parser.add_argument("--flag", action="append", default=[])
    parser.add_argument("--boundary-start", required=True)
    parser.add_argument("--boundary-end", required=True)
    args = parser.parse_args()

    manifest_path = args.manifest.resolve(strict=True)
    chunk_path = args.chunk_file.resolve(strict=True)
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    book_id = manifest["book_id"]
    chunk_id = f"{book_id}_T{args.test}_{args.section_slug}_m{args.part}"
    pages = parse_numbers(args.pages)
    numbers = [] if args.questions.lower() == "none" else parse_numbers(args.questions)
    if numbers and numbers != list(range(numbers[0], numbers[-1] + 1)):
        raise ValueError("Question numbers must form one continuous range")
    question_refs = []
    if args.question_map:
        question_refs = json.loads(args.question_map.read_text(encoding="utf-8"))
        for ref in question_refs:
            if not all(key in ref for key in ("section_id", "number", "printed_number", "activity", "pages")):
                raise ValueError("Each question map entry needs section_id, number, printed_number, activity, and pages")
            ref["question_id"] = f"{book_id}_T{args.test}_{ref['section_id']}_Q{ref['number']}"
        question_ids = [ref["question_id"] for ref in question_refs]
        if len(question_ids) != len(set(question_ids)):
            raise ValueError("Question map contains duplicate IDs")
    else:
        question_ids = [
            f"{book_id}_T{args.test}_{args.section_slug}_Q{number}" for number in numbers
        ]

    text = chunk_path.read_text(encoding="utf-8")
    body = text.split("---", 2)[2] if text.count("---") >= 2 else text
    token_estimate = math.ceil(len(body) / 1.7)
    rel_path = chunk_path.relative_to(manifest_path.parent).as_posix()
    chunk = {
        "id": chunk_id,
        "file": rel_path,
        "pages": pages,
        "test": args.test,
        "test_label": args.test_label,
        "section": args.section,
        "section_id": args.section_slug,
        "chunk_type": args.chunk_type,
        "question_ids": question_ids,
        "question_numbers": numbers if not question_refs else [],
        "expected_question_count": len(question_ids),
        "token_estimate": token_estimate,
        "extraction_quality": args.quality,
        "language_notes": args.language_notes,
        "flags": args.flag,
        "answer_chunk": None,
        "explanation_chunk": None,
        "script_chunk": None,
        "unit_boundary_check": {
            "verified": True,
            "start": args.boundary_start,
            "end": args.boundary_end,
        },
    }
    if args.unit_type:
        chunk["unit_type"] = args.unit_type
    if args.unit_type == "reading_passage":
        chunk["passage_complete"] = True
        chunk["passage_question_ids"] = question_ids
    if question_refs:
        chunk["question_refs"] = question_refs

    existing_index = next((i for i, item in enumerate(manifest.get("chunks", [])) if item["id"] == chunk_id), None)
    if existing_index is not None and not args.update_existing:
        raise ValueError(f"Chunk ID already exists: {chunk_id}")
    coverage = {entry["page"]: entry for entry in manifest.get("coverage", [])}
    for page in pages:
        if page > manifest["source_page_count"] or page not in coverage:
            raise ValueError(f"Page {page} is outside or absent from coverage")
        if coverage[page].get("status") == "chunk" and coverage[page].get("chunk_id") != chunk_id:
            raise ValueError(f"Page {page} is already assigned to {coverage[page].get('chunk_id')}")
        coverage[page] = {"page": page, "status": "chunk", "chunk_id": chunk_id}
    for page, entry in coverage.items():
        if entry.get("status") in {"pending_pilot_approval", "pending_processing"}:
            coverage[page] = {"page": page, "status": "pending_processing", "reason": "Not processed yet."}

    if existing_index is None:
        manifest.setdefault("chunks", []).append(chunk)
    else:
        manifest["chunks"][existing_index] = chunk
    manifest["coverage"] = [coverage[page] for page in sorted(coverage)]
    manifest["coverage_complete"] = all(
        entry.get("status") in {"chunk", "skipped"} for entry in manifest["coverage"]
    )
    manifest["scope"] = "complete book" if manifest["coverage_complete"] else "book processing in progress"
    if question_refs:
        grouped: dict[str, list[dict]] = {}
        for ref in question_refs:
            grouped.setdefault(ref["section_id"], []).append(ref)
        for section_id, refs in grouped.items():
            manifest.setdefault("section_counts", []).append(
                {
                    "test": args.test,
                    "section": refs[0]["activity"],
                    "section_id": section_id,
                    "expected_question_count": len(refs),
                    "observed_question_count": len(refs),
                }
            )
        header_ids = "question_ids:\n" + "".join(f"  - {question_id}\n" for question_id in question_ids)
        text = text.replace("question_ids: []", header_ids.rstrip("\n"), 1)
        chunk_path.write_text(text, encoding="utf-8")
    elif numbers:
        manifest.setdefault("section_counts", []).append(
            {
                "test": args.test,
                "section": args.section,
                "expected_question_count": len(numbers),
                "observed_question_count": len(numbers),
            }
        )
    manifest.setdefault("missing_answer_question_ids", []).extend(question_ids)
    manifest["missing_answer_question_ids"] = sorted(set(manifest["missing_answer_question_ids"]))
    manifest_path.write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"Registered {chunk_id}: {len(question_ids)} questions, {token_estimate} estimated tokens, {len(pages)} pages")


if __name__ == "__main__":
    main()
