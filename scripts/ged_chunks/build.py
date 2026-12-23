"""Build a private chapter library. Never import material from previous question banks."""

import json
import re
import tempfile
from collections import Counter, defaultdict
from hashlib import sha256
from pathlib import Path
from urllib.parse import quote
from zipfile import ZipFile, ZIP_DEFLATED

from .source import OUT, SRC, PINS, SUBJECTS, documents, sections, packets, plain

FENCE = chr(96) * 3
NUM = re.compile(r"^(?:- )?(?:\*\*)?(\d{1,3})\.(?:\*\*)?(?: +|$)")
OPTION = re.compile(r"^(?:- )?(?:[O○] )?([A-D])\.(?: +|$)")
SHARED = re.compile(r"^Questions? +\d+\b", re.I)
POINTER = re.compile("^(?:The )?Answers? and explanations? .*page", re.I)
ACTIVE = {"practice", "cumulative", "test", "pretest"}
ARCHIVE = "6c79045fbf87d6b1ad9e95cd330087154b17f9f8363b2eee6fb898cd9650ee8c"


def read_proposals():
    roles = defaultdict(lambda: defaultdict(set))
    stats = Counter()
    for key, part, rows, _ in packets():
        path = OUT / "decisions" / (key + ".json")
        data = json.loads(path.read_text())["actions"]
        stats["packets"] += 1
        if not isinstance(data, dict) or set(data) != {
            "group",
            "question",
            "example",
            "review",
        }:
            raise ValueError(key)
        for role, indices in data.items():
            for i in indices:
                if type(i) is not int or not 1 <= i <= len(rows):
                    stats["invalid_ids"] += 1
                    continue
                roles[part["book"]][role].add(rows[i - 1][0])
    return roles, stats


def folder(sub):
    return "Social Studies Questions" if sub == "Social" else sub + " Questions"


def filename(x, titles):
    sub = x["subject"]
    ch = x["chapter"]
    if sub == "Shared":
        return "Test directions.md"
    if ch:
        prefix = f"{ch:02} " if sub in ("Language", "Math") else ""
        return folder(sub) + "/" + prefix + titles[sub, ch] + ".md"
    return (
        folder(sub)
        + "/"
        + {
            "formats": "00 Question Formats",
            "pretest": "Pretest",
            "test": "Practice Test",
        }[x["kind"]]
        + ".md"
    )


def get_marks(lines, part, roles):
    marks = {}
    fenced = False
    active = part["kind"] in ACTIVE
    for i in range(part["first"], part["last"] + 1):
        s = lines[i - 1]
        if s.startswith(FENCE):
            fenced = not fenced
            continue
        if (
            fenced
            or not s
            or s.startswith(("|", "## PDF page", "[View original page]"))
        ):
            continue
        v = plain(s)
        if POINTER.match(v):
            marks[i] = "pointer"
            continue
        if active:
            if (i in roles["group"] and SHARED.match(v)) or (
                i in roles["group"]
                and re.match(
                    r"^(?:Directions|Read |Use |The following |Refer |Excerpt|Based on |For questions |Passage |Text [12])",
                    v,
                    re.I,
                )
            ):
                marks[i] = "group"
            elif NUM.match(s) and i in roles["question"]:
                marks[i] = "question"
        elif i in roles["example"] and not OPTION.match(s) and len(v) > 3:
            marks[i] = "example"
    if fenced:
        raise ValueError(part)
    return marks


def format_line(s, mark, inside, math_practice=False):
    if inside or s.startswith(("|", FENCE)):
        return s
    if s.startswith("[View original page](pages/"):
        return s.replace("](pages/", "](../pages/")
    if s.startswith("#"):
        s = re.sub("^#+ +", "", s)
    if mark == "question":
        m = NUM.match(s)
        s = f"**{m[1]}.** " + s[m.end() :]
    if math_practice and re.match(r"^(?:- )?[A-D]\. \*\*[A-Z]", s):
        return "#### " + s.removeprefix("- ")
    if match := OPTION.match(s):
        s = f"- **{match[1]}.** " + s[match.end() :]
    return s.rstrip()


def identity(text):
    return " ".join(text.split())


def answer_run(lines, i, end):
    # Compare only immediately attached, ordered, complete choices. Never rely on stem alone.
    out = []
    for s in lines[i:end]:
        if not s.strip():
            continue
        m = OPTION.match(s)
        if not m or m[1] != "ABCD"[len(out)] or not s[m.end() :].strip():
            return []
        out.append(identity(s[m.end() :]))
        if len(out) == 4:
            return out
    return []


def duplicate_checks(items):
    # Exact text and near repeats are review leads. Reused prompts can depend on different passages.
    exact = defaultdict(list)
    by_stem = defaultdict(list)
    grams = defaultdict(list)
    matches = []
    for j, q in enumerate(items):
        s = q["stem"]
        if len(s) < 24 or len(set(s)) < 6:
            continue
        by_stem[s].append(j)
        if not q["options"]:
            continue
        full = (s, *q["options"])
        exact[full].append(j)
        tokens = " ".join(full).split()
        windows = set(zip(*(tokens[k:] for k in range(4))))
        if len(windows) < 10:
            continue
        hits = Counter()
        for g in windows:
            hits.update(grams[g])
            grams[g].append((j, len(windows)))
        for (other, size), common in hits.items():
            score = common / (size + len(windows) - common)
            if score >= 0.8 and full != (
                items[other]["stem"],
                *items[other]["options"],
            ):
                matches.append(("Similar wording and options", [other, j]))
    matches.extend(
        ("Identical stem and options", v) for v in exact.values() if len(v) > 1
    )
    for v in by_stem.values():
        if len(v) > 1 and (
            not items[v[0]]["options"]
            or len({tuple(items[i]["options"]) for i in v}) > 1
        ):
            matches.append(("Repeated stem only", v))
    return matches


def add_pages(dest):
    archive = SRC / "GED-clean.zip"
    if sha256(archive.read_bytes()).hexdigest() != ARCHIVE:
        raise ValueError(archive)
    with ZipFile(archive) as z:
        for name, h in PINS.items():
            if sha256(z.read(name)).hexdigest() != h:
                raise ValueError(name)
        (dest / "pages").mkdir()
        for n in range(1, 107):
            p = f"pages/tests-{n:03}.jpg"
            (dest / p).write_bytes(z.read(p))


def save(dest, rel, body):
    p = dest / rel
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(body.strip() + "\n")


def assemble(dest, roles, stats):
    titles = {}
    docs = defaultdict(list)
    index = []
    issues = defaultdict(set)
    items = []
    groups = Counter()
    for book, lines in documents():
        proposals = roles[book]
        prev = 0
        lesson = None
        page = None
        for x in sections(book, lines):
            a, b = x["first"], x["last"]
            if a != prev + 1 or a > b:
                raise ValueError(x)
            prev = b
            kind = x["kind"]
            groups[kind] += 1
            if kind == "chapter":
                titles[book, x["chapter"]] = x["title"]
                lesson = None
            if kind == "lesson":
                lesson = x["title"]
            if kind == "cumulative":
                lesson = None
            rel = filename(x, titles)
            doc = docs[rel]
            if not doc:
                title = titles.get((book, x["chapter"]), Path(rel).stem)
                doc.extend(
                    [
                        "# " + title,
                        "",
                        f"Chapter {x['chapter']} · Private source reference."
                        if x["chapter"]
                        else "Private source reference.",
                        "",
                    ]
                )
            if kind == "chapter":
                index.append(
                    dict(
                        **x,
                        path=rel,
                        anchor=None,
                        events=[],
                        output_start=1,
                        output_end=3,
                    )
                )
                continue
            name = x["title"]
            if kind == "intro":
                name = (
                    "Pretest directions"
                    if book == "pretest"
                    else "Practice test directions"
                )
            if kind == "pretest" and name == "Science Pretest":
                name = plain(lines[a + 1])
            if kind == "pretest" and name == "Mathematical Reasoning Pretest":
                name = "Part II · Formula sheet and algebraic reasoning"
            level = "###" if kind == "practice" else "##"
            if kind == "test":
                name = "Practice questions"
            if kind == "formats":
                name = "Test overview and examples"
            anchor = f"{book.lower()}-{a}"
            doc.extend(
                [
                    f'<a id="{anchor}"></a>',
                    "",
                    f"{level} {name}",
                    "",
                    f"*Source — GED {book}.md, lines {a}–{b}.*",
                    "",
                ]
            )
            entry = dict(**x, path=rel, anchor=anchor, lesson=lesson, events=[])
            entry["title"] = name
            index.append(entry)
            marks = get_marks(lines, x, proposals)
            inside = False
            group = None
            group_count = 0
            example_count = 0
            seen_numbers = set()
            entry["output_start"] = len(doc) - 5
            skip = set()
            if kind in ("lesson", "practice", "cumulative", "pretest"):
                skip.add(a)
            if kind == "cumulative" and plain(lines[a + 1]) == "Questions":
                skip.add(a + 2)
            if kind == "pretest" and x["title"] == "Science Pretest":
                skip.add(a + 2)
            for i in range(a, b + 1):
                s = lines[i - 1]
                if i in skip:
                    continue
                if s.startswith(FENCE):
                    inside = not inside
                if not inside and s.startswith("## PDF page "):
                    page = int(s.split()[-1])
                if not inside and s.startswith("[View original page]"):
                    stats["page_links"] += 1
                mark = marks.get(i)
                if i in proposals["review"]:
                    issues[book, i, rel].add("Qwen flagged layout or context")
                if (
                    kind in ACTIVE
                    and not inside
                    and NUM.match(s)
                    and mark != "question"
                ):
                    issues[book, i, rel].add("Check numbered line")
                if (
                    kind in ACTIVE
                    and not inside
                    and SHARED.match(plain(s))
                    and mark != "group"
                ):
                    issues[book, i, rel].add("Check shared stimulus boundary")
                if mark:
                    pos = f"{book.lower()}-row-{i}"
                    if mark == "group":
                        group_count += 1
                        group = pos
                        stats["groups"] += 1
                        doc.extend(
                            [
                                "",
                                f'<a id="{pos}"></a>',
                                "",
                                f"#### Source group {group_count}",
                                "",
                            ]
                        )
                    if mark == "example":
                        example_count += 1
                        stats["examples"] += 1
                        doc.extend(["", f"#### Worked example {example_count}", ""])
                    event = dict(
                        role=mark,
                        line=i,
                        output_line=len(doc) + 1,
                        model=i in proposals[mark],
                        page=page,
                    )
                    entry["events"].append(event)
                    if mark == "question":
                        m = NUM.match(s)
                        num = m[1]
                        if num in seen_numbers:
                            issues[book, i, rel].add("Number restarts within section")
                        seen_numbers.add(num)
                        event.update(number=num, group=group)
                        stem = identity(s[m.end() :])
                        options = answer_run(lines, i, b)
                        items.append(
                            dict(
                                book=book,
                                line=i,
                                path=rel,
                                stem=stem,
                                options=options,
                                section=anchor,
                            )
                        )
                        stats[
                            "qwen_starts" if event["model"] else "fallback_starts"
                        ] += 1
                        if not stem:
                            issues[book, i, rel].add("Empty stem")
                        if re.search(r" [A-D]\. ", stem):
                            issues[book, i, rel].add("Choice inside stem")
                    if mark == "pointer":
                        stats["answer_references"] += 1
                formatted = format_line(
                    s, mark, inside, book == "Math" and kind == "practice"
                )
                if kind == "intro" and s.startswith("[View original page]"):
                    formatted = s
                if mark == "question" and i < b:
                    # Only detach A when the next nonblank row is explicitly B.
                    following = next(
                        (t for t in lines[i : min(i + 3, b)] if t.strip()), ""
                    )
                    if (
                        re.match(r"^(?:- )?B\. ", following)
                        and formatted.count(" A. ") == 1
                    ):
                        lead, choice = formatted.split(" A. ")
                        if lead.endswith("?"):
                            doc.extend([lead, ""])
                            formatted = "- **A.** " + choice
                            issues[book, i, rel].discard("Choice inside stem")
                            if not issues[book, i, rel]:
                                del issues[book, i, rel]
                            items[-1]["stem"] = identity(lead.split(" ", 1)[1])
                            rest = answer_run(
                                ["A. " + choice] + lines[i:b], 0, b - i + 1
                            )
                            items[-1]["options"] = rest
                doc.append(formatted)
            entry["output_end"] = len(doc)
            while not doc[entry["output_end"] - 1].strip():
                entry["output_end"] -= 1
            events = entry["events"]
            for j, e in enumerate(events):
                e["id"] = f"{book.lower()}-row-{e['line']}"
                e["last"] = events[j + 1]["line"] - 1 if j + 1 < len(events) else b
                if e["role"] == "group":
                    e["group_last"] = next(
                        (
                            v["line"] - 1
                            for v in events[j + 1 :]
                            if v["role"] in ("group", "pointer")
                        ),
                        b,
                    )
                    if not any(v.get("group") == e["id"] for v in events[j + 1 :]):
                        issues[book, e["line"], rel].add(
                            "Group has no recognized questions"
                        )
            if kind == "practice" and not lesson:
                raise ValueError(x)
            if kind in ACTIVE and not any(
                e["role"] == "question" for e in entry["events"]
            ):
                issues[book, a, rel].add(
                    "No recognized question start, check task format"
                )
            doc.append("")
        if prev != len(lines):
            raise ValueError(book)
    if len(titles) != 25 or groups["cumulative"] != 25 or stats["page_links"] != 106:
        raise ValueError(groups)
    for path, body in docs.items():
        save(dest, path, "\n".join(body))
    duplicates = duplicate_checks(items)
    events_by_source = {(e["book"], v["line"]): v for e in index for v in e["events"]}
    for reason, ids in duplicates:
        for j in ids:
            item = items[j]
            event = events_by_source[item["book"], item["line"]]
            event.setdefault("repeat_checks", []).append(
                dict(
                    reason=reason,
                    compare=[
                        f"{items[k]['book'].lower()}-row-{items[k]['line']}"
                        for k in ids
                        if k != j
                    ],
                )
            )
    for (book, i, _), reasons in issues.items():
        if (book, i) in events_by_source:
            events_by_source[book, i]["review"] = sorted(reasons)
    stats.update(
        {
            "sections": len(index),
            "starts": len(items),
            "files": len(docs),
            "review_locations": len(issues),
            "repeat_groups": len(duplicates),
        }
    )
    review = [
        "# Check before using as a question bank",
        "",
        "## Possible duplicates",
        "",
        "Each location is a source line. Check shared stimuli and visuals before treating similar questions as duplicates.",
        "",
    ]
    for reason, ids in duplicates:
        links = [
            f"[{items[j]['book']} L{items[j]['line']}]({quote(items[j]['path'])}#{items[j]['section']})"
            for j in ids
        ]
        review.append(f"- [ ] {reason} · " + ", ".join(links))
    review.extend(["", "## Boundaries and source quality", ""])
    for (book, i, path), reasons in sorted(issues.items()):
        review.append(
            f"- [ ] [{book} L{i}]({quote(path)}) · " + ", ".join(sorted(reasons))
        )
    save(dest, "REVIEW.md", "\n".join(review))
    save(
        dest,
        "index.json",
        json.dumps(
            dict(sources=PINS, counts=stats, sections=index),
            indent=2,
            ensure_ascii=False,
        ),
    )
    readme = [
        "# GED private source library",
        "",
        "The chapter files contain each source section once. Use the line ranges in index.json to retrieve lesson context together with practice sets. Question starts are provisional. Original answer-page pointers are preserved. The six inputs do not include the separate answer book.",
        "",
        "[Check duplicates and boundaries](REVIEW.md) · [Shared test directions](Test%20directions.md)",
        "",
    ]
    for sub in SUBJECTS:
        readme.extend(["## " + folder(sub), ""])
        for path in docs:
            if path.startswith(folder(sub) + "/"):
                readme.append(f"- [{Path(path).stem}]({quote(path)})")
        readme.append("")
    save(dest, "README.md", "\n".join(readme))
    print(dict(stats), dict(groups))


def main():
    roles, stats = read_proposals()
    with tempfile.TemporaryDirectory(dir=OUT) as tmp:
        dest = Path(tmp) / "library"
        dest.mkdir()
        assemble(dest, roles, stats)
        add_pages(dest)
        archive = Path(tmp) / "GED-chapters.zip"
        with ZipFile(archive, "w", ZIP_DEFLATED) as z:
            for p in sorted(dest.rglob("*")):
                if p.is_file():
                    z.write(p, p.relative_to(dest))
        with ZipFile(archive) as z:
            if z.testzip():
                raise ValueError("Bad archive")
        if (OUT / "library").exists() or (OUT / archive.name).exists():
            raise FileExistsError("Preserve existing edition")
        dest.rename(OUT / "library")
        archive.rename(OUT / archive.name)


if __name__ == "__main__":
    main()
