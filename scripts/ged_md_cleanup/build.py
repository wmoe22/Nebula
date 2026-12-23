"""Apply only bounded formatting operations. Model responses never supply text."""

import json
import re
import subprocess
from collections import Counter, defaultdict
from urllib.parse import quote
from .input import OUT, SRC, PINS, packets, sources, sha

CLEAN = OUT / "clean"
START = "<!-- Start of picture text -->"
END = "<!-- End of picture text -->"
PICTURE = "**Picture text (unverified OCR)**"
FENCE = chr(96) * 3
CHOICE = re.compile(r"^(?:(?:-|O|○) +)?([A-D])\. +")
LABEL = re.compile(r"(?<!\S)([A-D])\. +")
GAP = re.compile(r"\S {4,}\S")


def load_actions():
    actions = defaultdict(lambda: defaultdict(set))
    counts = Counter()
    for key, name, page, rows, _ in packets():
        result = json.loads((OUT / "decisions" / f"{key}.json").read_text())["actions"]
        counts["packets"] += 1
        if (
            not isinstance(result, dict)
            or set(result) != {"join", "split", "flag"}
            or not all(isinstance(v, list) for v in result.values())
        ):
            counts["invalid"] += 1
            actions[name, page]["flag"].add(rows[0][0])
            continue
        for op, values in result.items():
            for i in values:
                if type(i) is not int or not 1 <= i <= len(rows):
                    counts["out_of_range"] += 1
                    continue
                if op == "join" and i == 1:
                    continue
                actions[name, page][op].add(rows[i - 1][0])
    return actions, counts


def safe_join(a, b):
    if (
        not a
        or not b
        or any(
            s.startswith(("#", "|", "<", "!", ">", FENCE))
            or "<br>" in s
            or GAP.search(s)
            or "|" in s
            for s in (a, b)
        )
    ):
        return False
    if len(a) > 1300 or len(b) > 450 or len(a.split()) < 3:
        return False
    if re.match(r"^(?:[-*+] |\d+[.)]|[A-Za-z][.)] |\([A-Za-z0-9]+\)|[O○] )", b):
        return False
    return bool(re.search(r"[a-zA-Z,]$", a) and re.match(r"[a-z]", b))


def split_options(line, suggested):
    if "|" in line or "<br>" in line:
        return [line]
    matches = list(LABEL.finditer(line))
    labels = "".join(m[1] for m in matches)
    if len(labels) < 2 or labels not in "ABCD":
        return [line]
    stem = []
    if not CHOICE.match(line):
        prefix = line[: matches[0].start()].strip()
        if not labels.startswith("A") or not prefix.endswith("?"):
            return [line]
        stem = [prefix]
    elif (
        not suggested
        and labels != "ABCD"
        and not re.match(r"^(?:- +)?[A-D]\. +[0-9$]", line)
    ):
        return [line]
    starts = (
        [matches[0].start() if stem else 0]
        + [m.start() for m in matches[1:]]
        + [len(line)]
    )
    parts = [line[a:b].strip() for a, b in zip(starts, starts[1:])]
    if not all(CHOICE.match(part) for part in parts):
        return [line]
    return stem + parts


def canonical(text):
    # Ignore only the presentation tokens intentionally changed by this exporter.
    text = text.replace("<br>", "\n")
    for item in (PICTURE, START, END, FENCE + "text", FENCE):
        text = text.replace(item, "")
    text = re.sub(r"(?m)^\s*(?:-|O|○) +(?=[A-D]\.(?: +|$))", "", text)
    return re.sub(r"\s+", "", text)


def literal_choices(text):
    # Keep the letter inside the item body, outside alphabetic list syntax.
    output = []
    fenced = False
    labels = []
    for line in text.split("\n"):
        if line.startswith(FENCE):
            fenced = not fenced
        match = None if fenced else re.match(r"^- ([A-Da-d]\.)(?= |$)", line)
        if match:
            labels.append(match[1].upper())
            if len(labels) >= 4 and len(set(labels[-4:])) == 1:
                raise ValueError("Repeated answer labels require source review")
            line = "- **" + match[1] + "**" + line[match.end() :]
        elif line.strip():
            labels = []
        output.append(line)
    return "\n".join(output)


def clean(lines, actions, page=0):
    stats = Counter()
    edits = []
    flags = defaultdict(set)
    blocks = []
    picture = False
    for i, raw in enumerate(lines, 1):
        s = raw.strip()
        if not s:
            continue
        if i in actions.get("flag", set()):
            flags[i].add("Qwen flagged possible OCR or missing information")
        if s == START:
            picture = True
            blocks.append([i, PICTURE + "\n\n" + FENCE + "text", "picture"])
            stats["picture_blocks"] += 1
            continue
        if picture:
            blocks[-1][1] += "\n" + s.removesuffix(END).replace("<br>", "\n").rstrip()
            if s.endswith(END):
                blocks[-1][1] += "\n" + FENCE
                picture = False
            continue
        if re.fullmatch(r"(?:(?:-|O|○) +)?[A-D]\.", s):
            flags[i].add("Empty choice label")
        if re.fullmatch(r"(?:\*\*)?\d{1,3}\.(?:\*\*)?", s):
            flags[i].add("Isolated question number")
        if s.startswith("|"):
            blocks.append([i, s, "table"])
            continue
        if page and s in {"O", "o", "○"}:
            flags[i].add("Check isolated OCR marker")
        if (
            page
            and GAP.search(s)
            and not CHOICE.match(s)
            and not re.match(r"^\d+\. +[A-Za-z]", s)
        ):
            blocks.append([i, raw.rstrip(), "layout"])
            continue
        if (
            i in actions.get("join", set())
            and blocks
            and blocks[-1][2] == "prose"
            and i - blocks[-1][0] <= 2
            and safe_join(blocks[-1][1], s)
        ):
            blocks[-1][1] += " " + s
            blocks[-1][0] = i
            stats["joined"] += 1
            edits.append((i, "join"))
            continue
        suggested = i in actions.get("split", set())
        parts = split_options(s, suggested)
        if len(parts) > 1:
            stats["split_lines"] += 1
            edits.append((i, "split" if suggested else "literal labels"))
        elif suggested or len(LABEL.findall(s)) > 1:
            flags[i].add("Check possible fused choices")
        for part in parts:
            blocks.append([i, part, "prose"])
    if picture:
        raise ValueError("Unclosed picture block")
    text = []
    previous = None
    for pos, (i, s, kind) in enumerate(blocks):
        if kind == "prose" and (match := CHOICE.match(s)):
            # Require a neighboring option in sequence to avoid section headings.
            sibling = False
            for d in (-1, 1):
                if 0 <= pos + d < len(blocks):
                    neighbor = CHOICE.match(blocks[pos + d][1])
                    if neighbor and ord(neighbor[1]) == ord(match[1]) + d:
                        sibling = True
            if sibling:
                kind = "option"
                s = "- " + s[match.start(1) :]
                stats["choice_rows"] += 1
        if previous == "layout" and kind != "layout":
            text.append(FENCE)
        if text and (kind != previous or kind not in ("table", "layout", "option")):
            text.append("")
        if kind == "layout" and previous != "layout":
            text.append(FENCE + "text")
        text.append(s)
        previous = kind
    if previous == "layout":
        text.append(FENCE)
    result = "\n".join(text).strip() + "\n"
    if canonical(result) != canonical("\n".join(lines)):
        raise ValueError("Content changed")
    return literal_choices(result), stats, edits, flags


def main():
    actions, summary = load_actions()
    docs = defaultdict(list)
    metrics = defaultdict(Counter)
    review = [
        "# GED cleanup review",
        "",
        "Each entry uses the original source line or OCR page and line. Check against the source before correcting wording or mathematics. Picture text is labeled in the cleaned files.",
        "",
    ]
    priority = []
    audit = []
    for name, page, lines in sources():
        body, stats, edits, flags = clean(lines, actions[name, page], page)
        if page:
            image = CLEAN / "pages" / f"tests-{page:03}.jpg"
            if not image.exists():
                image.parent.mkdir(exist_ok=True, parents=True)
                image.write_bytes(
                    subprocess.check_output(
                        [
                            "pdftoppm",
                            "-singlefile",
                            "-f",
                            str(page),
                            "-l",
                            str(page),
                            "-jpeg",
                            "-jpegopt",
                            "quality=88",
                            "-scale-to",
                            "1600",
                            str(SRC / name),
                        ]
                    )
                )
            if not image.read_bytes().startswith(b"\xff\xd8"):
                raise ValueError(image)
            body = (
                f"## PDF page {page}\n\n[View original page](pages/{image.name})\n\n"
                + body
            )
        docs[name].append(body)
        metrics[name].update(stats)
        metrics[name]["flagged_lines"] += len(flags)
        if flags:
            link = (
                f"clean/pages/tests-{page:03}.jpg"
                if page
                else "../../questionbank/MDs/" + quote(name)
            )
            review.extend(
                [f"## [{name}{' page ' + str(page) if page else ''}]({link})", ""]
            )
        for i, reasons in sorted(flags.items()):
            pointer = link if page else f"{link}#L{i}"
            urgent = bool({"Empty choice label", "Isolated question number"} & reasons)
            target = priority if urgent else review
            if urgent:
                previous = next(
                    (line.strip() for line in reversed(lines[: i - 1]) if line.strip()),
                    "",
                )
                snippet = previous[-160:] + "  →  " + lines[i - 1].strip()
            else:
                snippet = lines[i - 1].strip()
            target.extend(
                [
                    f"- [ ] [{name} {('p. ' + str(page) + ' ') if page else ''}line {i}]({pointer}) · {', '.join(sorted(reasons))}",
                    "",
                    "      " + snippet,
                    "",
                ]
            )
        audit.append(
            dict(
                source=name,
                page=page,
                edits=edits,
                flags={k: sorted(v) for k, v in flags.items()},
            )
        )
    CLEAN.mkdir(exist_ok=True)
    hashes = {}
    for name, sections in docs.items():
        dest = CLEAN / name.replace(".pdf", ".md")
        data = ("\n".join(sections)).encode()
        if dest.exists() and dest.read_bytes() != data:
            raise ValueError("Preserving previously edited " + dest.name)
        if not dest.exists():
            dest.write_bytes(data)
        hashes[dest.name] = sha(data)
    review[4:4] = [
        "## First check empty choices and isolated numbers",
        "",
        *priority,
        "## Other flags",
        "",
    ]
    if not (OUT / "REVIEW.md").exists():
        (OUT / "REVIEW.md").write_text("\n".join(review))
    summary = dict(scan=summary, files=metrics, sources=PINS, outputs=hashes)
    (OUT / "audit.json").write_text(json.dumps(audit, indent=2))
    (OUT / "summary.json").write_text(json.dumps(summary, indent=2))
    print(summary["scan"], dict(metrics))


if __name__ == "__main__":
    main()
