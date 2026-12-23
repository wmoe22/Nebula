"""V4 supplement. Build a private inventory and separate, local PDF views only."""

import csv
import json
import os
import subprocess
from collections import Counter
from pathlib import Path

from .audit import OUT, PDF, digest, write_run
from .crops import cases, checked, layout, store
from .pilot import EXTRA
from .retry import DEST, render
from .report import native, compare
from .math_evidence import division_check

PAIRED = OUT.parent / "v3-reports/a9f2d7a1cdb3314d"
REVIEW = OUT.parent / "v4-review/44ad6cc983009409"
SCOPE = Path(__file__).with_name("held_scope.tsv")
TARGET = OUT.parent / "v4-evidence"
TIGHT = "e81813f59efc8b8ea173149ea72a7499e679731aa3d7a86d9c93b67cce9ee05e"
# Page and vertical bounds in PDF points. Preserve the entire response, including
# image-only fractions and options on the following page.
OPTIONS = {
    "science-row-809": [(36, 93, 201)],
    "social-row-1024": [(39, 655, 730), (40, 60, 102)],
    "social-row-3797": [(158, 321, 392)],
    "tests-row-2712": [(67, 626, 730), (68, 60, 161)],
}
COUNT = {"abcd": 4, "dropdown_abcd": 4, "dropdown_3": 3, "dropdown_4": 4}
EDGE = {
    "math-row-12167": "grid_retained_marker_clipped",
    "math-row-6461": "next_directions_retained",
    "math-row-7939": "previous_expression_removed",
}


def index(rows):
    result = {}
    for row in rows:
        key = row["id"]
        if key in result:
            raise ValueError("Duplicate " + key)
        result[key] = row
    return result


def read(folder, name):
    return index(map(json.loads, checked(folder, name + ".jsonl").splitlines()))


def marker_state(row):
    if row["marker_normalized"]:
        return "terminal_dot"
    if "wrong_number" in row["new_flags"]:
        return "mismatch"
    return "exact"


def marker_view(job):
    p, t, b, _ = job["boxes"][0]
    _, _, words, w, h = layout(job["pdf"], p)
    matches = [
        (x, r, y)
        for x, r, y, s in words
        if t <= y < b and x < w * 0.30 and s == str(job["number"]) + "."
    ]
    if len(matches) != 1:
        raise ValueError(job["id"])
    x, r, y = matches[0]
    left, top = max(0, int(x) - 12), max(0, int(y) - 3)
    right, bottom = min(w, int(r) + 5), min(h, int(y) + 18)
    args = [
        "pdftoppm",
        "-png",
        "-singlefile",
        "-r",
        "432",
        "-f",
        str(p),
        "-l",
        str(p),
        "-x",
        str(left * 6),
        "-y",
        str(top * 6),
        "-W",
        str((right - left) * 6),
        "-H",
        str((bottom - top) * 6),
        str(PDF / job["pdf"]),
    ]
    return [p, left, top, right, bottom], subprocess.check_output(args, timeout=20)


def regressions(pairs):
    div = pairs["math-row-1924"]
    frac = pairs["pretest-row-557"]
    extra = pairs[EXTRA]
    if (
        division_check(div["original_markdown"], 4, div["first"]) != "reversed_operands"
        or "numeric_conflict" not in div["issues"]
        or "3/5" not in frac["first"]["stem"]
        or any("3/5" in frac[k] for k in ("native", "original_markdown"))
        or "fraction_missing_in_both_texts" not in frac["issues"]
        or "known_digit_dispute" not in extra["issues"]
        or any(
            division_check(extra["original_markdown"], 5, extra[k]) != "same_operands"
            for k in ("first", "detail")
        )
    ):
        raise ValueError("Numeric regression")


def verify_file(path, sha):
    if path.is_symlink() or digest(path.read_bytes()) != sha:
        raise ValueError(path)


# Exploratory pixel review on this pilot only. Never supply a missing digit.
READABLE = {
    "language-row-1870",
    "language-row-6768",
    "math-row-7939",
    "science-row-218",
    "science-row-3096",
    "social-row-3797",
    "tests-row-184",
}


def marker_probe(pair):
    """Isolate the effect of the number field without changing the reading."""
    if marker_state(pair) != "mismatch":
        return None
    number = pair["crop"]["number"]
    result, _ = compare(
        dict(pair["first"], number=str(number)),
        number,
        pair["original_markdown"],
        pair["native"],
    )
    return dict(
        visibility="clear" if pair["id"] in READABLE else "partial",
        conditional_text=result,
    )


def requirements(record, pair, scope):
    key = record["id"]
    n = COUNT.get(scope["format"], 0)
    needs = [
        "source_fidelity",
        "boundary",
        "response_" + scope["format"],
        scope["context"],
    ]
    if scope["group_check"] in ("outside", "unlinked", "directions"):
        needs.append("check_group_scope")
    if len(pair["first"]["choices"]) != n:
        needs.append("response_count")
    if pair["crop"]["continuation"]:
        needs.append("verify_continuation")
    if marker_state(pair) == "mismatch":
        needs.append("marker_review" if key in READABLE else "alternate_page_source")
    if "pointer" in scope["context"]:
        needs.append("resolve_page_pointer")
    if key in EDGE:
        needs.append(EDGE[key])
    return needs


def prepare():
    os.umask(0o077)
    sources = index(cases())
    pairs = read(PAIRED, "paired")
    held = read(REVIEW, "held")
    frozen = read(REVIEW, "candidates")
    with SCOPE.open() as f:
        scope = index(csv.DictReader(f, delimiter="\t"))
    if (
        len(held) != 57
        or len(frozen) != 43
        or held.keys() & frozen.keys()
        or held.keys() | frozen.keys() != sources.keys()
        or held.keys() != scope.keys()
        or set(held)
        != {k for k, v in pairs.items() if v["stage"] == "held" and k != EXTRA}
        or checked(REVIEW, "paired.sha256").decode().strip()
        != digest(json.dumps(pairs, sort_keys=True).encode())
    ):
        raise ValueError("Scope or parent mismatch")
    regressions(pairs)
    tighter = DEST / "tighter"
    verify_file(tighter / "manifest.json", TIGHT)
    replacements = json.loads((tighter / "manifest.json").read_bytes())
    if set(replacements) != set(EDGE) or set(OPTIONS) != {
        k for k, v in pairs.items() if "lost_choices" in v["issues"]
    }:
        raise ValueError("Regression scope")
    for d in (TARGET.parent.parent, TARGET.parent, TARGET, TARGET / "images"):
        if d.is_symlink():
            raise ValueError(d)
        d.mkdir(exist_ok=True, mode=0o700)

    def save(data, ext, **meta):
        sha = digest(data)
        file = "images/" + sha + "." + ext
        store(TARGET / file, data)
        return dict(file=file, sha256=sha, size=len(data), **meta)

    rows = []
    for key, r in held.items():
        pair = pairs[key]
        job = pair["crop"]
        profile = scope[key]
        if (
            job["pdf"] != f"GED {sources[key]['source']}.pdf"
            or job["number"] != sources[key]["number"]
            or pair["group"] != r["group"]
            or pair["original_source_lines"] != [r["first"], r["last"]]
        ):
            raise ValueError(key)
        verify_file(DEST / "crops" / (key + ".jpg"), job["sha256"])
        views = {}
        state = marker_state(pair)
        if state == "mismatch":
            rect, data = marker_view(job)
            views["marker"] = save(data, "png", rect=rect)
        if key in EDGE:
            new = replacements[key]
            path = tighter / (key + ".jpg")
            verify_file(path, new["sha256"])
            if (
                new["parent"] != job["sha256"]
                or new["pdf"] != job["pdf"]
                or not native(new).startswith(str(job["number"]) + ".")
            ):
                raise ValueError(key)
            views["tighter"] = save(path.read_bytes(), "jpg", boxes=new["boxes"])
        regions = profile["regions"]
        context = (
            []
            if regions == "-"
            else [tuple(map(int, s.split(":"))) for s in regions.split()]
        )
        for role, spans in [("context", context), ("options", OPTIONS.get(key, []))]:
            if spans:
                boxes = [[p, t, b, 612] for p, t, b in spans]
                views[role] = save(render(job["pdf"], boxes, True), "jpg", boxes=boxes)
        rows.append(
            dict(
                id=key,
                subject=r["subject"],
                source=r["source"],
                first=r["first"],
                last=r["last"],
                group=r["group"],
                group_check=profile["group_check"],
                format=profile["format"],
                context=profile["context"],
                original_risks=r["original_risks"],
                issues=pair["issues"],
                marker=state,
                marker_probe=marker_probe(pair),
                raw_number=pair["first"]["number"],
                comparison=pair["corrected_marker_check"],
                choice_counts=[
                    len(pair[k]["choices"]) for k in ("original_read", "first")
                ],
                required=requirements(r, pair, profile),
                crop=job,
                views=views,
                approved=False,
                eligible_for_generation=False,
                eligible_for_benchmark=False,
                disposition="held",
            )
        )
    return rows, pairs


def main():
    rows, pairs = prepare()
    summary = dict(
        held=len(rows),
        frozen=43,
        approved=0,
        extra_excluded=EXTRA,
        primary_markers=Counter(
            marker_state(v) for k, v in pairs.items() if k != EXTRA
        ),
        marker_probes=Counter(
            p["visibility"] + "_" + p["conditional_text"]
            for r in rows
            if (p := r["marker_probe"])
        ),
        no_issues=sum(not r["issues"] for r in rows),
        issues=Counter(i for r in rows for i in r["issues"]),
        required=Counter(i for r in rows for i in r["required"]),
        views=Counter(i for r in rows for i in r["views"]),
        **{
            k: Counter(r[k] for r in rows)
            for k in ("marker", "format", "group_check", "subject")
        },
    )
    parents = {
        str(d.relative_to(OUT.parent)): digest((d / "manifest.json").read_bytes())
        for d in (PAIRED, REVIEW)
    }
    parents.update(
        tighter=TIGHT,
        scope=digest(SCOPE.read_bytes()),
        script=digest(Path(__file__).read_bytes()),
    )
    files = {
        k + ".json": json.dumps(v, sort_keys=True, indent=2) + "\n"
        for k, v in [("parents", parents), ("summary", summary)]
    }
    files["inventory.jsonl"] = "".join(
        json.dumps(r, sort_keys=True) + "\n" for r in rows
    )
    write_run(files, TARGET)
    print(summary)


if __name__ == "__main__":
    main()
