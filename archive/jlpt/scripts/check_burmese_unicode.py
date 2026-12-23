#!/usr/bin/env python3
"""Check Burmese text in extracts, curriculum data, and logs for Unicode safety."""
from __future__ import annotations

import importlib.metadata
import math
import os
import re
import sys
import unicodedata
from pathlib import Path

extra_path = os.environ.get("MYANMARTOOLS_PATH")
if extra_path:
    sys.path.insert(0, extra_path)
try:
    from myanmartools import ZawgyiDetector
except ImportError as exc:
    raise SystemExit("Missing myanmartools. Install myanmartools==1.2.1 or set MYANMARTOOLS_PATH.") from exc

root = Path(__file__).resolve().parents[1]
scan_roots = (root / "extracts", root / "curriculum", root / "logs")
myanmar_char = re.compile(r"[\u1000-\u109f\ua9e0-\ua9ff\uaa60-\uaa7f]")
myanmar_span = re.compile(r"[\u1000-\u109f\ua9e0-\ua9ff\uaa60-\uaa7f\s၊။၊၊။၊၊၊၊]+")
allowed = lambda char: char.isspace() or char in "၊။၊၊၊၊၊၊" or 0x1000 <= ord(char) <= 0x109F or 0xA9E0 <= ord(char) <= 0xA9FF or 0xAA60 <= ord(char) <= 0xAA7F

detector = ZawgyiDetector()
try:
    detector_version = importlib.metadata.version("myanmartools")
except importlib.metadata.PackageNotFoundError:
    detector_version = "unknown"
reports = []
failures = []
for scan_root in scan_roots:
    if not scan_root.exists():
        continue
    for path in sorted(item for item in scan_root.rglob("*") if item.is_file()):
        rel = path.relative_to(root).as_posix()
        try:
            text = path.read_bytes().decode("utf-8", errors="strict")
        except UnicodeDecodeError:
            reports.append((rel, "invalid_utf8", 0, []))
            failures.append(rel + ": invalid UTF-8")
            continue
        segments = [part for part in myanmar_span.findall(text) if myanmar_char.search(part)]
        if not segments:
            reports.append((rel, "no_burmese", 0, []))
            continue
        scores = [float(detector.get_zawgyi_probability(segment)) for segment in segments]
        score_labels = ["zawgyi" if score >= 0.5 else "unicode" if score <= 0.1 else "uncertain" for score in scores]
        has_invalid_chars = any(not allowed(char) for segment in segments for char in segment)
        has_non_nfc = any(unicodedata.normalize("NFC", segment) != segment for segment in segments)
        has_zawgyi = "zawgyi" in score_labels
        has_uncertain = "uncertain" in score_labels
        has_unicode = "unicode" in score_labels
        if has_invalid_chars or has_non_nfc:
            status = "invalid_unicode_order"
            failures.append(rel + ": Myanmar codepoint or normalization check failed")
        elif has_zawgyi and has_unicode:
            status = "mixed"
            failures.append(rel + ": mixed Unicode and likely Zawgyi segments")
        elif has_zawgyi:
            status = "zawgyi"
            failures.append(rel + ": likely Zawgyi segment")
        elif has_uncertain:
            status = "uncertain"
            failures.append(rel + ": detector score is inconclusive")
        else:
            status = "unicode"
        char_count = len(myanmar_char.findall(text))
        reports.append((rel, status, char_count, scores))

status_counts = {}
for _, status, _, _ in reports:
    status_counts[status] = status_counts.get(status, 0) + 1
verdict = "PASS" if not failures else "FAIL"
section_lines = [
    "<!-- BEGIN BURMESE UNICODE CHECK -->",
    "## Burmese Unicode check",
    "",
    f"Detector: myanmartools {detector_version}.",
    f"Files scanned: {len(reports)}. Verdict: {verdict}.",
    "",
    "| File | Status | Burmese characters | Detector scores |",
    "| --- | --- | ---: | --- |",
]
for rel, status, count, scores in reports:
    score_text = ", ".join(f"{score:.3f}" if math.isfinite(score) else "non-finite" for score in scores) or "none"
    section_lines.append(f"| `{rel}` | {status} | {count} | {score_text} |")
if failures:
    section_lines.extend(["", "Failures:"])
    section_lines.extend(f"- {item}" for item in failures)
else:
    section_lines.extend(["", "All Burmese text is valid UTF-8, within the supported Myanmar Unicode ranges, NFC-stable, and has no detector score classified as likely Zawgyi."])
section_lines.append("<!-- END BURMESE UNICODE CHECK -->")
section = "\n".join(section_lines)
report_path = root / "logs" / "qa_report.md"
report_path.parent.mkdir(parents=True, exist_ok=True)
existing = report_path.read_text(encoding="utf-8") if report_path.exists() else "# QA report\n"
start_marker = "<!-- BEGIN BURMESE UNICODE CHECK -->"
end_marker = "<!-- END BURMESE UNICODE CHECK -->"
if start_marker in existing and end_marker in existing:
    before, rest = existing.split(start_marker, 1)
    _, after = rest.split(end_marker, 1)
    updated = before.rstrip() + "\n\n" + section + after
else:
    updated = existing.rstrip() + "\n\n" + section + "\n"
report_path.write_text(updated, encoding="utf-8")
print(f"{verdict}: {len(reports)} files; detector myanmartools {detector_version}; report logs/qa_report.md")
for rel, status, count, scores in reports:
    print(f"{rel}\t{status}\tburmese_chars={count}\tsegments={len(scores)}")
if failures:
    raise SystemExit(1)
