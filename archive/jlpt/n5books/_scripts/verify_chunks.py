#!/usr/bin/env python3
"""Check chunk manifests, page coverage, item boundaries, answers, and sizes."""

from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path


QUESTION_LINE = re.compile(r"^\*\*(\d+)\*\*")
OPTION_LINE = re.compile(r"^\s*([1-4A-D])(?=$|\s|　|[.、])")
QUESTION_ID = re.compile(r"_Q(\d+)$")


def read_header(text: str) -> tuple[str, list[str]]:
    parts = text.split("---", 2)
    if len(parts) < 3:
        return "", []
    header = parts[1]
    chunk_id_match = re.search(r"^chunk_id:\s*(\S+)\s*$", header, re.MULTILINE)
    question_ids: list[str] = []
    in_question_ids = False
    for line in header.splitlines():
        if line.startswith("question_ids:"):
            in_question_ids = True
            continue
        if in_question_ids and line.startswith("  - "):
            question_ids.append(line[4:].strip())
        elif in_question_ids and line and not line.startswith(" "):
            in_question_ids = False
    return chunk_id_match.group(1) if chunk_id_match else "", question_ids


def fail(message: str, failures: list[str]) -> None:
    failures.append(message)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("manifest", type=Path)
    args = parser.parse_args()

    manifest_path = args.manifest.resolve(strict=True)
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    failures: list[str] = []
    warnings: list[str] = []
    chunks = manifest.get("chunks", [])
    chunks_by_id = {chunk.get("id"): chunk for chunk in chunks}

    if len(chunks_by_id) != len(chunks):
        fail("Chunk IDs are duplicated", failures)

    page_count = manifest.get("source_page_count")
    coverage = manifest.get("coverage", [])
    by_page: dict[int, list[dict]] = {}
    for entry in coverage:
        by_page.setdefault(entry.get("page"), []).append(entry)
    if set(by_page) != set(range(1, page_count + 1)):
        fail("Coverage does not enumerate every source PDF page exactly once", failures)
    for page in range(1, page_count + 1):
        entries = by_page.get(page, [])
        if len(entries) != 1:
            fail(f"Page {page} has {len(entries)} coverage entries", failures)
            continue
        entry = entries[0]
        status = entry.get("status")
        if status == "chunk":
            if entry.get("chunk_id") not in chunks_by_id:
                fail(f"Page {page} points to an unknown chunk", failures)
        elif status == "skipped":
            if not entry.get("reason"):
                fail(f"Skipped page {page} has no reason", failures)
        elif status in {"pending_pilot_approval", "pending_processing"}:
            if manifest.get("coverage_complete"):
                fail(f"Completed manifest has pending page {page}", failures)
            if not entry.get("reason"):
                fail(f"Pending page {page} has no reason", failures)
        else:
            fail(f"Page {page} has unsupported coverage status {status!r}", failures)

    page_owners: dict[int, str] = {}
    question_owner: dict[str, str] = {}
    missing_answers: set[str] = set()
    token_exceptions: list[str] = []

    for chunk in chunks:
        chunk_id = chunk.get("id", "<missing id>")
        file_path = manifest_path.parent / chunk.get("file", "")
        if not file_path.is_file():
            fail(f"{chunk_id}: chunk file missing: {file_path}", failures)
            continue

        for page in chunk.get("pages", []):
            if page in page_owners:
                fail(f"Page {page} occurs in chunks {page_owners[page]} and {chunk_id}", failures)
            page_owners[page] = chunk_id
            entries = by_page.get(page, [])
            if len(entries) == 1 and (entries[0].get("status") != "chunk" or entries[0].get("chunk_id") != chunk_id):
                fail(f"{chunk_id}: page {page} disagrees with coverage table", failures)

        text = file_path.read_text(encoding="utf-8")
        header_id, header_question_ids = read_header(text)
        if header_id != chunk_id:
            fail(f"{chunk_id}: chunk header ID is {header_id!r}", failures)
        if header_question_ids != chunk.get("question_ids", []):
            fail(f"{chunk_id}: manifest and chunk header question IDs differ", failures)

        question_ids = chunk.get("question_ids", [])
        question_refs = chunk.get("question_refs", [])
        refs_by_id = {ref.get("question_id"): ref for ref in question_refs}
        if question_refs and set(refs_by_id) != set(question_ids):
            fail(f"{chunk_id}: question_refs do not cover exactly the declared question IDs", failures)
        numbers = []
        for question_id in question_ids:
            match = QUESTION_ID.search(question_id)
            if not match:
                fail(f"{chunk_id}: malformed question ID {question_id}", failures)
                continue
            number = int(match.group(1))
            numbers.append(number)
            if question_id in question_owner:
                fail(f"{question_id} occurs in chunks {question_owner[question_id]} and {chunk_id}", failures)
            question_owner[question_id] = chunk_id
            question_section = refs_by_id.get(question_id, {}).get("section_id", chunk["section_id"])
            expected_prefix = f"{manifest['book_id']}_T{chunk['test']}_{question_section}_Q"
            if not question_id.startswith(expected_prefix):
                fail(f"{chunk_id}: {question_id} does not match generated ID prefix", failures)
        if question_refs:
            for ref in question_refs:
                question_id = ref.get("question_id")
                expected_id = f"{manifest['book_id']}_T{chunk['test']}_{ref.get('section_id')}_Q{ref.get('number')}"
                if question_id != expected_id:
                    fail(f"{chunk_id}: question reference has malformed ID {question_id}", failures)

        if not question_refs and numbers != chunk.get("question_numbers", []):
            fail(f"{chunk_id}: question ID numbers do not match question_numbers", failures)
        if not question_refs and numbers and numbers != list(range(numbers[0], numbers[-1] + 1)):
            fail(f"{chunk_id}: question numbers are not continuous: {numbers}", failures)
        if len(question_ids) != chunk.get("expected_question_count"):
            fail(f"{chunk_id}: question count differs from the section heading", failures)

        body = text.split("---", 2)[2] if text.count("---") >= 2 else text
        markers = [(index, int(match.group(1))) for index, line in enumerate(body.splitlines()) if (match := QUESTION_LINE.match(line))]
        if question_refs and chunk.get("chunk_type") == "questions":
            ref_numbers = [int(ref["number"]) for ref in question_refs]
            if [number for _, number in markers] != ref_numbers:
                fail(f"{chunk_id}: printed question markers do not match question_refs", failures)
        elif not question_refs and [number for _, number in markers] != numbers:
            fail(f"{chunk_id}: printed question markers do not match the manifest IDs", failures)
        lines = body.splitlines()
        option_check_markers = markers if not question_refs else (
            markers if chunk.get("chunk_type") == "questions" else []
        )
        for marker_index, (line_index, number) in enumerate(option_check_markers):
            end = markers[marker_index + 1][0] if marker_index + 1 < len(markers) else len(lines)
            labels = [
                option_match.group(1)
                for line in lines[line_index + 1 : end]
                if (option_match := OPTION_LINE.match(line))
            ]
            expected_labels = None
            if question_refs and chunk.get("chunk_type") == "questions":
                expected_labels = question_refs[marker_index].get("option_labels")
            valid_sets = (["1", "2", "3"], ["1", "2", "3", "4"], ["A", "B", "C"], ["A", "B", "C", "D"])
            if expected_labels is not None:
                if labels != expected_labels:
                    fail(f"{chunk_id}: question {number} has incomplete/ordered options {labels}; expected {expected_labels}", failures)
            elif labels not in valid_sets:
                fail(f"{chunk_id}: question {number} has incomplete/ordered options {labels}", failures)

        boundary = chunk.get("unit_boundary_check", {})
        if not boundary.get("verified") or not boundary.get("start") or not boundary.get("end"):
            fail(f"{chunk_id}: unit boundary check is missing", failures)
        if chunk.get("unit_type") == "reading_passage":
            if not chunk.get("passage_complete"):
                fail(f"{chunk_id}: passage chunk is not marked complete", failures)
            if chunk.get("passage_question_ids") != question_ids:
                fail(f"{chunk_id}: passage and question IDs differ", failures)

        answer_chunk = chunk.get("answer_chunk")
        if answer_chunk is None:
            missing_answers.update(question_ids)
        elif answer_chunk not in chunks_by_id:
            fail(f"{chunk_id}: answer chunk {answer_chunk} does not exist", failures)
        else:
            answer_ids = set(chunks_by_id[answer_chunk].get("question_ids", []))
            for question_id in question_ids:
                if question_id not in answer_ids:
                    fail(f"{chunk_id}: answer chunk {answer_chunk} does not map {question_id}", failures)

        for link_field in ("explanation_chunk", "script_chunk"):
            linked_id = chunk.get(link_field)
            if linked_id is not None and linked_id not in chunks_by_id:
                fail(f"{chunk_id}: {link_field} {linked_id} does not exist", failures)

        token_estimate = chunk.get("token_estimate", 0)
        if token_estimate < 1500 or token_estimate > 5000:
            token_exceptions.append(f"{chunk_id}: {token_estimate} tokens")

    for section in manifest.get("section_counts", []):
        expected = section.get("expected_question_count")
        observed = section.get("observed_question_count")
        if expected != observed:
            fail(f"{section.get('section')}: expected {expected} questions, manifest has {observed}", failures)

    declared_missing = set(manifest.get("missing_answer_question_ids", []))
    if missing_answers != declared_missing:
        fail("missing_answer_question_ids does not match question chunks without answer links", failures)

    pending_count = sum(1 for entry in coverage if entry.get("status") in {"pending_pilot_approval", "pending_processing"})
    print(f"Book: {manifest.get('book_id')}; chunks: {len(chunks)}; pages: {page_count}")
    print(f"Coverage: {len(page_owners)} pages chunked, {pending_count} pending, {sum(1 for entry in coverage if entry.get('status') == 'skipped')} skipped")
    print(f"Questions without answer mappings: {', '.join(sorted(missing_answers)) or 'none'}")
    print(f"Chunk-size exceptions: {', '.join(token_exceptions) or 'none'}")
    print(f"Passage chunks checked: {sum(1 for chunk in chunks if chunk.get('unit_type') == 'reading_passage')}")
    for warning in warnings:
        print(f"WARNING: {warning}")
    for failure in failures:
        print(f"FAIL: {failure}")
    if failures:
        return 1
    print(f"PASS: structural checks clean for declared scope: {manifest.get('scope', 'unspecified')}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
