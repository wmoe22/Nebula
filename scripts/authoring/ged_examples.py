"""Assemble every indexed, verified example for one task on private stdout."""

import argparse
import csv
import hashlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
LIBRARY = ROOT / "keep/library"
CATALOG = ROOT / "work/ged-examples/catalog.csv"
TASKS = {
    key: (subject, family, task)
    for key, subject, family, task in (
        line.split(" | ")
        for line in (ROOT / "agent_prompts/tasks.txt").read_text().splitlines()
    )
}
FOLDERS = {
    "math": "Math",
    "languageArts": "Language",
    "science": "Science",
    "socialStudies": "Social Studies",
}


def packet(task, catalog=CATALOG, library=LIBRARY):
    subject, family, name = TASKS[task]
    groups = {}
    seen = set()
    with catalog.open(newline="") as file:
        for row in csv.DictReader(file):
            if row["task"] not in TASKS or row["status"] not in (
                "verified",
                "held",
                "duplicate",
            ):
                raise ValueError(f"Unknown task or status in {row['question']}")
            if row["task"] != task or row["status"] != "verified":
                continue
            source = (library / row["file"]).resolve()
            if (
                source.parent != (library / (FOLDERS[subject] + " Questions")).resolve()
                or source.suffix != ".md"
                or not source.is_relative_to(library.resolve())
            ):
                raise ValueError(f"Expected a {subject} library source")
            start, end = int(row["start"]), int(row["end"])
            lines = source.read_text().splitlines()
            if (
                not (1 <= start <= end <= len(lines))
                or not row["pages"]
                or not row["question"]
            ):
                raise ValueError(f"Incomplete evidence for {source}")
            excerpt = "\n".join(lines[start - 1 : end])
            if hashlib.sha256(excerpt.encode()).hexdigest() != row["sha256"]:
                raise ValueError(
                    f"Recheck the source range in {source} at line {start}"
                )
            identity = (source, row["question"])
            if identity in seen:
                raise ValueError(f"Repeated question {identity}")
            seen.add(identity)
            group = (row["file"], start, end, row["pages"], excerpt)
            groups.setdefault(group, []).append(row["question"])
    if not seen:
        raise ValueError(
            f"No verified examples indexed for {task}. Coverage is unknown."
        )
    yield f"# {task} · {subject} / {family} / {name}"
    yield f"Partial catalog · {len(seen)} verified questions in {len(groups)} source groups."
    for (filename, start, end, pages, excerpt), questions in groups.items():
        yield f"## {filename} · {start}–{end} · {', '.join(questions)}"
        yield f"Check original pages in {pages}. Source remains private."
        yield excerpt


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "task", help="Two-digit ID from agent_prompts/tasks.txt", choices=TASKS
    )
    parser.add_argument("--catalog", type=Path, default=CATALOG)
    args = parser.parse_args()
    print("\n\n".join(packet(args.task, args.catalog)))
