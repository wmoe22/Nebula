"""Fail on missing source intervals, broken Markdown links, or untraceable model boundaries."""

from collections import defaultdict
from urllib.parse import unquote
import re
import json
from zipfile import ZipFile
from .source import OUT, PINS, documents
from .build import FENCE, read_proposals


def payload(lines):
    # Exclude only structural headings and the generated group markers.
    words = []
    for line in lines:
        if re.match(
            r'^<a id=".+"></a>$|^#### (Source group|Worked example) [0-9]+$', line
        ):
            continue
        line = re.sub("^#+ +", "", line.replace("](../pages/", "](pages/"))
        line = re.sub(r"^(?:- )?[O○] (?=[A-D]\.(?: |$))", "", line)
        line = re.sub(r"^(?:- )?(?=\**(?:[A-D]|[0-9]+)\.)", "", line)
        words.append(re.sub(r"[#*\s]", "", line))
    return "".join(words)


def verify(dest, roles):
    index = json.loads((dest / "index.json").read_text())
    if index["sources"] != PINS:
        raise ValueError("source mismatch")
    sections = defaultdict(list)
    files = {str(p.relative_to(dest)): p.read_text() for p in dest.rglob("*.md")}
    for s in index["sections"]:
        sections[s["book"]].append(s)
        text = files[s["path"]]
        lines = text.splitlines()
        if (
            s["anchor"]
            and lines[s["output_start"] - 1] != f'<a id="{s["anchor"]}"></a>'
        ):
            raise ValueError(s["path"])
        for event in s["events"]:
            if not s["first"] <= event["line"] <= s["last"]:
                raise ValueError(event)
            if (
                event["role"] != "pointer"
                and event["line"] not in roles[s["book"]][event["role"]]
            ):
                raise ValueError(event)
            if event["role"] == "question" and not lines[
                event["output_line"] - 1
            ].startswith("**" + event["number"] + ".**"):
                raise ValueError(event)
            if event.get("group") and f'id="{event["group"]}"' not in text:
                raise ValueError(event)
    for book, lines in documents():
        order = [i for s in sections[book] for i in range(s["first"], s["last"] + 1)]
        if order != list(range(1, len(lines) + 1)):
            raise ValueError(book)
        for section in sections[book]:
            kind = section["kind"]
            if kind == "chapter":
                continue
            raw = lines[section["first"] - 1 : section["last"]]
            if kind in ("practice", "cumulative", "pretest", "lesson"):
                raw = raw[1:]
                if kind == "cumulative" and raw[1].strip("# *") == "Questions":
                    raw = raw[2:]
                if kind == "pretest" and section["subject"] == "Science":
                    raw = raw[2:]
            body = files[section["path"]].splitlines()[
                section["output_start"] + 5 : section["output_end"]
            ]
            if payload(raw) != payload(body):
                raise ValueError((book, section["first"], "source text mismatch"))
    for name, text in files.items():
        if sum(line.startswith(FENCE) for line in text.splitlines()) % 2:
            raise ValueError(name)
        for target in re.findall(r"\]\(([^)]+)\)", text):
            if target.startswith(("https:", "http:")):
                continue
            rel, _, anchor = target.partition("#")
            path = (dest / name).parent / unquote(rel)
            if not path.is_file() or not path.resolve().is_relative_to(dest.resolve()):
                raise ValueError((name, target))
            if anchor and f'id="{anchor}"' not in path.read_text():
                raise ValueError(target)
    print("Verified source coverage, links, model decisions and output offsets")


if __name__ == "__main__":
    verify(OUT / "library", read_proposals()[0])
    with ZipFile(OUT / "GED-chapters.zip") as z:
        if z.testzip() or any(
            z.read(n) != (OUT / "library" / n).read_bytes() for n in z.namelist()
        ):
            raise ValueError("archive mismatch")
