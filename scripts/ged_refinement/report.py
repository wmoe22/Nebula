"""Compare three representations without promoting a question."""

from collections import Counter
import json
from pathlib import Path
import re
import subprocess
import unicodedata

from .audit import OUT, PDF, digest, write_run
from .crops import cases, checked
from .pilot import inputs, RESULTS, EXTRA, DEST
from .structure import AUDIT
from .continuations import NEXT, FOLDER

LABEL = re.compile(r"^([A-D])\.\s+\S")
FLAGS = ("visual", "adjacent", "incomplete")


def validate(data, number):
    if not isinstance(data, dict) or set(data) != {"number", "stem", "choices", *FLAGS}:
        return ["schema"]
    if (
        not isinstance(data["stem"], str)
        or not isinstance(data["choices"], list)
        or not all(isinstance(c, str) for c in data["choices"])
        or any(type(data[k]) is not bool for k in FLAGS)
    ):
        return ["schema"]
    flags = [k for k in FLAGS if data[k]]
    if data["number"] != str(number):
        flags.append("wrong_number")
    if not data["stem"].strip():
        flags.append("empty_stem")
    choices = data["choices"]
    if choices and ([c[0] if LABEL.match(c) else "?" for c in choices] != list("ABCD")):
        flags.append("check_format")
    if any("�" in s for s in [data["stem"], *choices]):
        flags.append("damaged_text")
    return flags


def tokens(s):
    # Retain numbers, math signs, blanks, decimal points and word boundaries.
    txt = unicodedata.normalize("NFC", s).translate(str.maketrans("’‘“”", "''\"\""))
    return re.findall(r"[a-zA-Z]+|[0-9]+|[^\s]", txt)


def source_text(lines):
    out = []
    for s in lines:
        s = re.sub(r"^#+\s+", "", s)
        s = re.sub(r"^[-] (?=(?:[O○] )?\**[A-D]\.)", "", s)
        s = s.replace("**", "")
        out.append(s)
    return "\n".join(out)


def native(job):
    lines = []
    for p, y, end, w in job["boxes"]:
        lines.append(
            subprocess.check_output(
                [
                    "pdftotext",
                    "-layout",
                    "-f",
                    str(p),
                    "-l",
                    str(p),
                    "-r",
                    "72",
                    "-x",
                    "0",
                    "-y",
                    str(y),
                    "-W",
                    str(w),
                    "-H",
                    str(end - y),
                    str(PDF / job["pdf"]),
                    "-",
                ],
                timeout=15,
            )
            .decode()
            .strip()
        )
    return "\n".join(lines)


def compare(data, number, markdown, pdf):
    flags = validate(data, number)
    if "schema" in flags:
        return "invalid", flags
    q = tokens(" ".join([f"{number}.", data["stem"], *data["choices"]]))
    md = tokens(markdown)
    raw = tokens(pdf)
    if q == md == raw:
        label = "three_way"
    elif q == raw and md[: len(q)] == q:
        label = "trailing_material"
    elif q == raw:
        label = "vision_pdf_only"
    elif q == md:
        label = "vision_markdown_only"
    else:
        label = "disagree"
    if flags:
        return "review", flags
    return label, flags


def records():
    jobs = inputs()
    source = {r["id"]: r for r in cases()}
    baseline = {
        r["id"]: r
        for r in map(json.loads, checked(OUT / AUDIT, "questions.jsonl").splitlines())
    }
    for key, job in jobs.items():
        file = RESULTS / (key + ".json")
        if not file.is_file():
            raise ValueError(f"Pending {key}")
        response = json.loads(file.read_text())
        if response["key"] != key or response["sha256"] != job["sha256"]:
            raise ValueError(key)
        origin = "math-row-1924" if key == EXTRA else key
        r = source[origin]
        md = source_text(r["lines"])
        pdf = native(job)
        data = response["data"]
        status, flags = compare(data, job["number"], md, pdf)
        if key in NEXT:
            status = "review"
            flags.append("missing_continuation")
        yield dict(
            id=key,
            parent=origin,
            group=r["group"],
            subject=baseline[origin]["subject"],
            prior=baseline[origin]["risks"],
            source_lines=[r["first"], r["last"]],
            crop=job,
            markdown=md,
            native_pdf=pdf,
            qwen=data,
            comparison=status,
            flags=flags,
            approved=False,
            response_sha256=digest(file.read_bytes()),
        )


def main():
    rows = list(records())
    primary = [r for r in rows if r["id"] != EXTRA]
    summary = dict(
        pilot=len(primary),
        extra=len(rows) - len(primary),
        approved=0,
        comparison=Counter(r["comparison"] for r in primary),
        flags=Counter(f for r in primary for f in r["flags"]),
        by_subject={
            s: dict(Counter(r["comparison"] for r in primary if r["subject"] == s))
            for s in sorted({r["subject"] for r in primary})
        },
        script=digest(Path(__file__).read_bytes()),
        reservation=json.loads((DEST / "reservation.json").read_text()),
        elapsed=max(
            json.loads(p.read_text())["seconds"] for p in RESULTS.glob("*.json")
        ),
    )
    review = [
        "# Pilot review",
        "",
        "Private transcription evidence. Every case needs context and answer verification.",
        "",
    ]
    for row in sorted(
        rows, key=lambda r: (r["comparison"] == "three_way", r["comparison"], r["id"])
    ):
        key = row["id"]
        review.extend(
            [
                f"## {key} · {row['comparison']}",
                "",
                "Review flags · " + (", ".join(row["flags"]) or "none reported"),
                "",
                "Prior signals · " + (", ".join(row["prior"]) or "none recorded"),
                "",
                f"[Question image](../../v2-pilot/crops/{key}.jpg) · {row['crop']['pdf']} · pages "
                + ", ".join(str(b[0]) for b in row["crop"]["boxes"]),
                "",
            ]
        )
        if row["group"]:
            review.extend(["Shared group · " + row["group"], ""])
        if key in NEXT:
            if not (FOLDER / (key + ".jpg")).is_file():
                raise ValueError("Run the continuations module first")
            review.extend(
                [f"[Expanded evidence](../../v2-pilot/continuations/{key}.jpg)", ""]
            )
        for label, txt in [
            ("Qwen", json.dumps(row["qwen"], ensure_ascii=False, indent=2)),
            ("Markdown", row["markdown"]),
            ("PDF text", row["native_pdf"]),
        ]:
            review.extend([label, "", *["    " + s for s in txt.splitlines()], ""])
    write_run(
        {
            "comparison.jsonl": "".join(
                json.dumps(r, ensure_ascii=False, sort_keys=True) + "\n" for r in rows
            ),
            "summary.json": json.dumps(summary, sort_keys=True, indent=2) + "\n",
            "REVIEW.md": "\n".join(review),
        },
        OUT.parent / "v2-reports",
    )
    print(summary)


if __name__ == "__main__":
    main()
