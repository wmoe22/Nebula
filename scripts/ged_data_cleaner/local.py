"""Conservative formatting suggestions. Never accept text from a model."""

import re

PROSE = re.compile(r"[A-Za-z][A-Za-z, ’'“”()—-]{18,}[.!?]")
HEADING = re.compile(
    r"(#{1,6})(Practice Questions|Worked Examples|Answer Explanations|Pretest)"
)


def suggestions(lines):
    """Return zero-based line deltas. Preserve line endings and protected blocks."""
    fence = None
    changes = {}
    for i, line in enumerate(lines):
        body = line.rstrip("\r\n")
        ending = line[len(body) :]
        if fence:
            if re.fullmatch(
                re.escape(fence[0]) + "{%d,}" % len(fence) + r"[ \t]*", body.lstrip()
            ):
                fence = None
            continue
        match = re.match(r"^\s*([~]{3,}|\x60{3,})", body)
        if match:
            fence = match[1]
            continue
        if body.startswith((" ", "\t", ">", "|", "-", "*", "+")):
            continue
        if body.endswith(" ") and PROSE.fullmatch(body[:-1]):
            changes[i] = body[:-1] + ending
        elif heading := HEADING.fullmatch(body):
            changes[i] = heading[1] + " " + heading[2] + ending
        elif (
            not body
            and i >= 2
            and not lines[i - 1].strip()
            and PROSE.fullmatch(lines[i - 2].rstrip("\r\n"))
        ):
            j = i
            while j < len(lines) and not lines[j].strip():
                j += 1
            if j == len(lines) or PROSE.fullmatch(lines[j].rstrip("\r\n")):
                for k in range(i, j):
                    if lines[k] in ("\n", "\r\n"):
                        changes[k] = ""
    if not fence:
        for k in reversed(range(1, len(lines))):
            if lines[k] not in ("\n", "\r\n") or lines[k - 1].strip():
                break
            changes[k] = ""
    return changes


def verify(lines, changes):
    allowed = suggestions(lines)
    if any(i not in allowed or allowed[i] != value for i, value in changes.items()):
        raise ValueError("Unapproved edit")
    cleaned = [changes.get(i, line) for i, line in enumerate(lines)]
    if "".join("".join(lines).split()) != "".join("".join(cleaned).split()):
        raise ValueError("Content changed")
    return [line for line in cleaned if line]


def stem_candidates(lines):
    """Find explicitly numbered starts and skip standalone headings and citations."""
    for i, line in enumerate(lines):
        if re.match(r"^\*\*\d+\.\*\*\s+\S", line):
            yield i + 1
        elif re.match(r"^#### Question \d+\b", line):
            for j in range(i + 1, min(i + 7, len(lines))):
                if not lines[j].strip() or lines[j].startswith("*Source"):
                    continue
                if not lines[j].startswith(("#", ">", "|", "- ", "~~~")):
                    yield j + 1
                break
        elif match := re.match(r"^\*\*Question (\d+)\*\* · GED ", line):
            for j in range(i + 1, min(i + 6, len(lines))):
                if re.match(r"^\s*" + match[1] + r"\.\s+\S", lines[j]):
                    yield j + 1
                    break


def evidence(lines, event):
    """Return a checkable local reason to prioritize an AI lead, never a correction."""
    n, kind = event["line"], event["kind"]
    text = lines[n - 1].strip()
    if text.startswith(("> Visual needed", "*Source", "Source:", "~~~", "```")):
        return None
    if kind == "ocr" and re.search(r"\ufffd|[A-Z]{3,}[a-z][A-Z]{2,}", text):
        return "unusual character or capitalization"
    if kind == "duplicate" and len(text) >= 30:
        for i in range(max(0, n - 5), min(n + 4, len(lines))):
            if i + 1 != n and text == lines[i].strip():
                return f"same text on L{i + 1}"
    if kind == "missing_text" and re.search(r"[a-z] {3,}[a-z]", text):
        if not any(
            s.startswith("> Visual needed") for s in lines[max(n - 6, 0) : n + 5]
        ):
            return "wide space between words"
    if kind == "broken_layout" and re.search(r"[!?][A-Z][a-z]|\S#{2,} ", text):
        return "joined punctuation or heading"
    if kind == "choice_sequence":
        labels = []
        for line in lines[max(n - 4, 0) : n + 4]:
            if match := re.match(r"^\s*(?:- )?(?:\*\*)?([A-D])[.)]", line):
                labels.append(match[1])
        if any(y != "A" and ord(y) != ord(x) + 1 for x, y in zip(labels, labels[1:])):
            return "nearby option sequence " + " ".join(labels)
    return None
