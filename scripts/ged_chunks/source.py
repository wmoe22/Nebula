from pathlib import Path
from hashlib import sha256
import json
import re

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "work/ged-md-cleanup/cleaner"
OUT = ROOT / "work/ged-chunks"
PINS = json.loads(Path(__file__).with_name("sources.json").read_text())
SUBJECTS = ["Language", "Math", "Social", "Science"]
TEST = [
    "Reasoning through Language Arts Practice",
    "Mathematical Reasoning Practice Test",
    "Social Studies Practice Test",
    "Science Practice Test",
]
PRE = [
    "Reasoning through Language Arts Pretest",
    "Mathematical Reasoning Pretest",
    "Social Studies Pretest",
    "Science Pretest",
]


def plain(s):
    return re.sub(r"</?u>|\*", "", s).strip("# ")


def documents():
    for name, pin in PINS.items():
        p = SRC / name
        if p.is_symlink() or sha256(p.read_bytes()).hexdigest() != pin:
            raise ValueError(name)
        yield name[4:-3], p.read_text().splitlines()


def sections(book, lines):
    starts = []
    subject = book
    chapter = 0

    def add(i, kind, title):
        starts.append((i, subject, chapter, kind, title))

    if book in SUBJECTS:
        add(0, "formats", "Question formats and introduction")
        for i, line in enumerate(lines):
            s = plain(line)
            if m := re.fullmatch(r"CHAPTER (\d+)", s):
                chapter = int(m[1])
                offset = 3 if i and lines[i - 1].startswith(chr(96) * 3) else 0
                title = next(
                    plain(v)
                    for v in lines[i + 1 :]
                    if v.strip() and not v.startswith(chr(96) * 3)
                )
                add(i - offset, "chapter", title)
            elif re.match(r"Lesson \d+:", s):
                add(i, "lesson", s)
            elif re.fullmatch(r"Practice [\d.]+", s):
                add(i, "practice", s)
            elif (
                chapter
                and re.fullmatch(r".+ Practice(?: Questions)?", s)
                and len(s) < 90
            ):
                add(i, "cumulative", "Cumulative chapter practice")
    else:
        subject = "Shared"
        add(0, "intro", book + " directions")
        for i, line in enumerate(lines):
            s = plain(line)
            if book == "tests" and s in TEST:
                subject = SUBJECTS[TEST.index(s)]
                add(i, "test", "Practice test")
            if book == "pretest":
                for j, t in enumerate(PRE):
                    if s.startswith(t):
                        subject = SUBJECTS[j]
                        add(i, "pretest", s)
    for j, (i, sub, ch, kind, title) in enumerate(starts):
        end = starts[j + 1][0] if j + 1 < len(starts) else len(lines)
        yield dict(
            book=book,
            subject=sub,
            chapter=ch,
            kind=kind,
            title=title,
            first=i + 1,
            last=end,
        )


def packets():
    for book, lines in documents():
        for part in sections(book, lines):
            if part["kind"] in ("intro", "chapter"):
                continue
            rows = []
            size = 0
            fence = False
            for n in range(part["first"], part["last"] + 1):
                s = lines[n - 1].strip()
                if s.startswith(chr(96) * 3):
                    fence = not fence
                    continue
                if (
                    not s
                    or fence
                    or s.startswith(("|", "[View original page]", "## PDF page"))
                ):
                    continue
                if size > 9000 or len(rows) >= 160:
                    yield packet(part, rows)
                    rows = []
                    size = 0
                rows.append((n, s[:135]))
                size += len(rows[-1][1]) + 6
            if rows:
                yield packet(part, rows)


def packet(part, rows):
    text = f"{part['subject']} / {part['kind']} / {part['title']}\n" + "\n".join(
        f"{j} {v}" for j, (_, v) in enumerate(rows, 1)
    )
    key = sha256(f"{part['book']}/{rows[0][0]}/{text}".encode()).hexdigest()
    return key, part, rows, text
