#!/usr/bin/env python3
"""Index inline GED figure placeholders and verify their source pages."""

from collections import Counter
from pathlib import Path
import argparse
import re
import subprocess
from urllib.parse import quote


ROOT = Path(__file__).resolve().parents[2]
BANK = ROOT / "questionbank"
CHECKLIST = BANK / "Missing GED Visuals.md"
SUBJECTS = ("Language", "Math", "Science", "Social Studies")
MARKER = re.compile(r"^> Visual needed — ([^,]+\.pdf), PDF pages? (\d+)(?:[–-](\d+))?, (.+)$")
HEADING = re.compile(r"^(#{1,6}) (.+)$")
FENCE = re.compile(r"^\s*(`{3,}|~{3,})(.*)$")
LINE_LABEL = re.compile(r"\[marker, line \d+\]")


def pdf_length(name, cache):
    if name not in cache:
        path = ROOT / "saved" / name
        info = subprocess.check_output(["pdfinfo", str(path)], text=True)
        cache[name] = int(re.search(r"^Pages:\s+(\d+)", info, re.MULTILINE)[1])
    return cache[name]


def slug(heading):
    return re.sub(r"[^\w -]", "", heading.lower()).replace(" ", "-")


def markers(path):
    """Return each marker and its closest Markdown heading."""
    fence = None
    anchor = ""
    headings = Counter()
    for number, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        if fenced := FENCE.fullmatch(line):
            delimiter, rest = fenced.groups()
            if fence is None:
                fence = delimiter
            elif delimiter.startswith(fence) and not rest.strip():
                fence = None
            continue
        if fence is not None:
            continue
        if heading := HEADING.fullmatch(line):
            base = slug(heading[2])
            count = headings[base]
            headings[base] += 1
            anchor = f"{base}-{count}" if count else base
        if line.startswith("> Visual needed"):
            match = MARKER.fullmatch(line)
            if not match:
                raise ValueError(f"{path}:{number} has an invalid visual marker: {line}")
            yield number, anchor, match.groups()
    if fence is not None:
        raise ValueError(f"{path} has an unclosed code fence")


def build():
    lines = [
        "# Missing GED visuals",
        "",
        "Use the PDF viewer page numbers below. Each reference link opens the relevant heading. "
        "The line number locates the inline marker within the Markdown file.",
    ]
    lengths, counts = {}, Counter()
    for subject in SUBJECTS:
        directory = BANK / f"{subject} Questions"
        if not (directory / "Pretest.md").is_file():
            raise ValueError(f"{directory} is missing Pretest.md")
        lines.extend(["", f"## {subject}"])
        for path in sorted(directory.glob("*.md")):
            entries = []
            for number, anchor, (source, start, end, detail) in markers(path):
                if not 1 <= int(start) <= int(end or start) <= pdf_length(source, lengths):
                    raise ValueError(f"{path}:{number} has an invalid page in {source}")
                page = f"pages {start}–{end}" if end else f"page {start}"
                source_link = f"../saved/{quote(source)}#page={start}"
                reference = quote(path.relative_to(BANK).as_posix(), safe="/")
                if anchor:
                    reference += "#" + quote(anchor)
                entries.append(
                    f"- [ ] {detail} · [{source}, PDF {page}]({source_link}) · [marker, line {number}]({reference})"
                )
                counts[subject] += 1
            if entries:
                lines.extend(["", f"### {path.stem}", "", *entries])
    return "\n".join(lines) + "\n", counts


def preserve_checked(content, previous):
    def identity(line):
        return LINE_LABEL.sub("[marker]", line[6:])

    checked = Counter(identity(line) for line in previous.splitlines() if line.startswith("- [x] "))
    lines = []
    for line in content.splitlines():
        if line.startswith("- [ ] ") and checked[identity(line)]:
            checked[identity(line)] -= 1
            line = "- [x] " + line[6:]
        lines.append(line)
    return "\n".join(lines) + "\n"


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="Verify the current index without writing it.")
    args = parser.parse_args()
    content, counts = build()
    previous = CHECKLIST.read_text(encoding="utf-8") if CHECKLIST.exists() else ""
    content = preserve_checked(content, previous)
    if args.check:
        if content != previous:
            raise SystemExit("Missing GED Visuals.md needs to be regenerated.")
    else:
        CHECKLIST.write_text(content, encoding="utf-8")
    for subject, count in counts.items():
        print(f"{subject}: {count} visual markers")
    print(f"Total: {sum(counts.values())}")
