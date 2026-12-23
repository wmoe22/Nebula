"""Inventory provisional GED boundaries without modifying sources or inferring keys."""

from collections import Counter, defaultdict
from hashlib import sha256
import json
import os
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory

from scripts.ged_chunks.build import ACTIVE, NUM, read_proposals
from scripts.ged_chunks.source import ROOT, SUBJECTS, documents
from scripts.ged_chunks.verify import verify

LIB = ROOT / "keep/library"
PDF = ROOT / "keep/chunks of original in pdf"
OUT = ROOT / "work/ged-refinement/v1-audit"
CHOICE = re.compile(r"^(?:- )?(?:[O○] )?\**([A-Da-d])\.\**(?:\s|$)")
VISUAL = re.compile(
    r"picture text|!\[|\b(?:diagram|chart|graph|illustration|map|figure|table)\b|^\s*\|",
    re.I | re.M,
)
MATH = re.compile(r"\d\s*[/÷×=^±√]|[²³½¼¾]|\$\$|\\(?:frac|sqrt)")
REVIEW = re.compile(r"^- \[ \] \[(\w+) L(\d+)\]\([^)]+\) · (.+)$", re.M)


def digest(data):
    return sha256(data).hexdigest()


def pages(path):
    text = subprocess.check_output(["pdftotext", "-layout", str(path), "-"]).decode()
    return text.removesuffix("\f").split("\f")


def words(text):
    return re.findall(r"[^\W_]+", text.casefold())


def windows(text):
    tokens = words(text)
    return [tuple(tokens[i : i + 6]) for i in range(len(tokens) - 5)]


def page_index(book_pages):
    index = defaultdict(set)
    for n, page in enumerate(book_pages, 1):
        for w in windows(page):
            index[w].add(n)
    return index


def locate(body, index):
    votes = Counter()
    for w in set(windows(body)):
        if len(index.get(w, ())) == 1:
            votes.update(index[w])
    return sorted(n for n, v in votes.items() if v >= 2)


def inspect(body):
    lines = body.splitlines()
    stem = NUM.sub("", lines[0]).strip()
    if " A. " in stem:
        stem, a = stem.split(" A. ", 1)
        lines.insert(1, "A. " + a)
    labels = []
    risks = set()
    if not stem:
        risks.add("empty_first_line")
    inside = False
    for line in lines[1:]:
        if line.startswith("```"):
            inside = not inside
        if inside:
            continue
        match = CHOICE.match(line)
        if match:
            labels.append(match[1])
            if not line[match.end() :].strip():
                risks.add("empty_choice_line")
        if NUM.match(line) or re.match(r"^\. +\d{1,3}\. ", line):
            risks.add("embedded_number")
    sequence = "".join(labels)
    if not labels:
        risks.add("no_line_choices")
    elif sequence != "ABCD":
        risks.add("check_choice_sequence")
    if len(set(sequence.upper())) != len(sequence):
        risks.add("repeated_label")
    if re.fullmatch(r"(?:ABCD){2,}", sequence):
        risks.add("multiple_abcd_runs")
    if MATH.search(body):
        risks.add("math_notation")
    return sequence, risks


def inventory(sections, docs, flags, indices):
    rows = []
    sections_out = []
    for s in sections:
        book = s["book"]
        lines = docs[book]
        events = s["events"]
        groups = {e["id"]: e for e in events if e["role"] == "group"}
        questions = [e for e in events if e["role"] == "question"]
        pointers = [e["line"] for e in events if e["role"] == "pointer"]
        sections_out.append(
            dict(
                path=s["path"],
                book=book,
                first=s["first"],
                last=s["last"],
                kind=s["kind"],
                title=s["title"],
                starts=len(questions),
                pointers=pointers,
                check_empty=s["kind"] in ACTIVE and not questions,
            )
        )
        prev = None
        for e in questions:
            start, end = e["line"], e["last"]
            body = "\n".join(lines[start - 1 : end])
            seq, risks = inspect(body)
            num = int(e["number"])
            if prev is not None and num != prev + 1:
                risks.add("number_jump" if num > prev else "number_restart")
            group = groups.get(e.get("group"))
            context = ""
            if group:
                context = "\n".join(lines[group["line"] - 1 : group["last"]])
            if VISUAL.search(context + "\n" + body):
                risks.add("visual_cue")
            if (
                re.search(r"\b(?:passage|paragraph|author|excerpt)\b", body, re.I)
                and not group
            ):
                risks.add("check_context")
            prior = [i for i in range(start, end + 1) if (book, i) in flags]
            if prior:
                risks.add("prior_flag")
            if e.get("repeat_checks"):
                risks.add("repeat_stem")
            matches = locate(body, indices[book])
            if not matches and not e["page"]:
                risks.add("page_unknown")
            if len(matches) > 1 or (matches and e["page"] and e["page"] not in matches):
                risks.add("check_pages")
            rows.append(
                dict(
                    id=e["id"],
                    subject=s["subject"],
                    source=book,
                    path=s["path"],
                    kind=s["kind"],
                    section=s["first"],
                    lines=[start, end],
                    output_line=e["output_line"],
                    number=num,
                    previous=prev,
                    group=e.get("group"),
                    context=[group["line"], group["last"]] if group else None,
                    labels=seq,
                    body_sha256=digest(body.encode()),
                    pdf_page_hint=e["page"],
                    text_page_candidates=matches,
                    group_page_candidates=locate(context, indices[book])
                    if context
                    else [],
                    review_lines=prior,
                    repeat_checks=e.get("repeat_checks", []),
                    risks=sorted(risks),
                    status="unverified",
                )
            )
            prev = num
    return rows, sections_out


def sample(rows):
    result = []
    for subject in SUBJECTS:
        pool = sorted(
            (r for r in rows if r["subject"] == subject),
            key=lambda r: digest(r["id"].encode()),
        )
        used = set()
        for reason, limit in [
            ("test", 3),
            ("pretest", 2),
            ("visual_cue", 4),
            ("check_choice_sequence", 2),
            ("math_notation", 3),
            ("shared", 3),
            ("prior_flag", 3),
            ("ordinary", 5),
            ("fill", 25),
        ]:
            taken = 0
            for r in pool:
                if taken == limit or len(used) == 25:
                    break
                group = r["group"] or r["id"]
                if group in used:
                    continue
                if (
                    reason in r["risks"]
                    or reason in (r["kind"], "fill")
                    or (reason == "shared" and r["group"])
                    or (
                        reason == "ordinary"
                        and r["labels"] == "ABCD"
                        and not r["review_lines"]
                    )
                ):
                    used.add(group)
                    result.append(
                        dict(
                            id=r["id"],
                            subject=subject,
                            stratum=reason,
                            group=r["group"],
                            split="development",
                        )
                    )
                    taken += 1
        if len(used) != 25:
            raise ValueError(subject)
    return result


def write_run(files, out=OUT):
    for folder in (ROOT / "work", out.parent, out):
        if folder.is_symlink():
            raise ValueError(folder)
        folder.mkdir(mode=0o700, exist_ok=True)
    hashes = {name: digest(data.encode()) for name, data in files.items()}
    manifest = json.dumps(hashes, sort_keys=True, indent=2) + "\n"
    target = out / digest(manifest.encode())[:16]
    files["manifest.json"] = manifest
    if not target.exists():
        with TemporaryDirectory(dir=out) as tmp:
            staged = Path(tmp) / "edition"
            staged.mkdir(mode=0o700)
            for name, data in files.items():
                (staged / name).write_text(data)
            staged.rename(target)
    if target.is_symlink() or any(
        (target / name).is_symlink() or (target / name).read_bytes() != data.encode()
        for name, data in files.items()
    ):
        raise ValueError("Existing audit changed")
    print(target)


def main():
    os.umask(0o077)
    verify(LIB, read_proposals()[0])
    x = json.loads((LIB / "index.json").read_text())
    docs = dict(documents())
    flags = {
        (book, int(i)): re.split(r", (?=[A-Z])", reason)
        for book, i, reason in REVIEW.findall((LIB / "REVIEW.md").read_text())
    }
    if len(flags) != x["counts"]["review_locations"]:
        raise ValueError("Unparsed review flags")
    indices = {}
    pdfs = {}
    for book in [*docs, "Answer Explanations"]:
        path = PDF / f"GED {book}.pdf"
        content = pages(path)
        pdfs[book] = dict(pages=len(content), sha256=digest(path.read_bytes()))
        if book in docs:
            indices[book] = page_index(content)
    rows, sections = inventory(x["sections"], docs, flags, indices)
    if len(rows) != len({r["id"] for r in rows}) or len(rows) != x["counts"]["starts"]:
        raise ValueError("Question inventory mismatch")
    owners = {(r["source"], i): r["id"] for r in rows for i in r["review_lines"]}
    pilot = sample(rows)
    selected = {r["id"] for r in pilot}

    def metrics(records):
        return dict(
            starts=len(records),
            labels_abcd=sum(r["labels"] == "ABCD" for r in records),
            shared=sum(bool(r["group"]) for r in records),
            risks=Counter(f for r in records for f in r["risks"]),
        )

    summary = dict(
        index=x["counts"],
        total=metrics(rows),
        subjects={s: metrics([r for r in rows if r["subject"] == s]) for s in SUBJECTS},
        chapters=Counter(r["path"] for r in rows),
        flags_outside_questions=len(flags) - len(owners),
        review=Counter(f for values in flags.values() for f in values),
        pilot=metrics([r for r in rows if r["id"] in selected]),
        unlinked_answers=len(rows),
    )

    def dump(value):
        return json.dumps(value, sort_keys=True, indent=2) + "\n"

    def stream(records):
        return "".join(json.dumps(r, sort_keys=True) + "\n" for r in records)

    sources = dict(
        markdown=x["sources"],
        pdfs=pdfs,
        library={
            str(p.relative_to(LIB)): digest(p.read_bytes())
            for p in LIB.rglob("*")
            if p.is_file()
        },
        audit_sha256=digest(Path(__file__).read_bytes()),
    )
    write_run(
        {
            "sources.json": dump(sources),
            "summary.json": dump(summary),
            "questions.jsonl": stream(rows),
            "sections.jsonl": stream(sections),
            "review.jsonl": stream(
                dict(source=b, line=i, reasons=v, question=owners.get((b, i)))
                for (b, i), v in flags.items()
            ),
            "pilot.jsonl": stream(pilot),
        }
    )
    print(summary["total"], summary["pilot"])


if __name__ == "__main__":
    main()
