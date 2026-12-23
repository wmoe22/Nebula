"""Compare paired V2/V3 evidence and keep separate V4 superscript checks."""

import json
import os
from collections import Counter
from pathlib import Path
from .audit import digest, OUT, write_run
from .math_evidence import division_check, body, dual, notation, read
from .pilot import EXTRA
from .report import compare, native, validate, tokens
from .retry import DEST, RESULTS, held
from .retry_run import inputs, PIN

MATCHES = {"three_way", "trailing_material"}


def response(key, job):
    path = RESULTS / (key + ".json")
    if path.is_symlink():
        raise ValueError(key)
    value = json.loads(path.read_bytes())
    if value["key"] != key or value["sha256"] != job["sha256"]:
        raise ValueError(key)
    return value


def assess(prior, job, pdf, first, second=None):
    number = job["number"]
    md = prior["markdown"]
    comparison, flags = compare(first, number, md, pdf)
    issues = list(flags)
    if not pdf.startswith(str(number) + "."):
        issues.append("check_start")
    if (
        "schema" not in flags
        and not first["choices"]
        and prior["qwen"]
        and prior["qwen"].get("choices")
    ):
        issues.append("lost_choices")
    agreement = None
    if prior["subject"] == "Math":
        for prefix, data in [("", first), ("detail_", second)]:
            division = division_check(md, number, data)
            if division and division != "same_operands":
                issues.append(prefix + division)
        other = validate(second, number)
        issues.extend("detail_" + f for f in other)
        agreement = "invalid" if "schema" in flags + other else dual(first, second)
        if agreement != "same_body":
            issues.append(agreement)
    # Identical crops are not independent evidence. The V2 conflict never
    # disappears from the record even if the new model output changes.
    if prior["id"] == EXTRA:
        issues.append("known_digit_dispute")
    if prior["id"] == "pretest-row-557":
        issues.append("fraction_missing_in_both_texts")
    return comparison, flags, issues, agreement


def geometry(job, data, md, proof, raised):
    if not raised or validate(data, job["number"]):
        return False
    model = notation(data["number"] + ". " + body(data))
    return model == notation(md) == notation(proof) and model.count("^") == len(raised)


def marker(data, number, md, pdf):
    """Accept just a terminal dot when the printed source and PDF agree."""
    printed = f"{number}."
    if (
        isinstance(data, dict)
        and data.get("number") == printed
        and all(text.split()[:1] == [printed] for text in (md, pdf))
    ):
        return dict(data, number=str(number))
    return data


def generate():
    jobs = inputs()
    reservation = json.loads((DEST / "reservation.json").read_bytes())
    if reservation["manifest"] != PIN:
        raise ValueError("Mismatched reservation")
    rows = []
    for key, r in held().items():
        job = jobs[key]
        value = response(key, job)
        detail = key + "-detail"
        other = response(detail, jobs[detail]) if detail in jobs else None
        pdf = native(job)
        first = value["data"]
        second = other["data"] if other else None
        comp, flags = compare(first, job["number"], r["markdown"], pdf)
        a = marker(first, job["number"], r["markdown"], pdf)
        b = marker(second, job["number"], r["markdown"], pdf)
        cleaned, _, issues, agreement = assess(r, job, pdf, a, b)
        proof, raised = read(job) if other else ("", [])
        aligned = geometry(job, a, r["markdown"], proof, raised)
        stage = "held"
        if not issues and cleaned in MATCHES:
            stage = cleaned
        elif not issues and aligned:
            stage = "positioned_exponent"
        previous = set(r["flags"])
        current = set(flags)
        # Count changed bodies even when a guard keeps both versions on hold.
        previous_data = r["qwen"]
        old = compare(previous_data, job["number"], r["markdown"], r["native_pdf"])[0]
        changed = (
            "schema" in flags
            or not previous_data
            or tokens(body(previous_data)) != tokens(body(first))
        )
        rows.append(
            dict(
                id=key,
                subject=r["subject"],
                prior_comparison=r["comparison"],
                v2_text_check=old,
                v3_text_check=comp,
                marker_normalized=first != a,
                detail_marker_normalized=second != b,
                corrected_marker_check=cleaned,
                old_flags=sorted(previous),
                new_flags=sorted(current),
                introduced=sorted(current - previous),
                cleared=sorted(previous - current),
                issues=issues,
                dual=agreement,
                body_changed=changed,
                stage=stage,
                approved=False,
                original_source_lines=r["source_lines"],
                group=r["group"],
                original_markdown=r["markdown"],
                original_read=previous_data,
                crop=job,
                native=pdf,
                first=first,
                detail=second,
                positioned=proof,
                exponents=raised,
                geometry_match=aligned,
                response_hashes=[
                    digest((RESULTS / (tag + ".json")).read_bytes())
                    for tag in ([key, detail] if other else [key])
                ],
            )
        )
    return rows


def summary(rows):
    main = [r for r in rows if r["id"] != EXTRA]

    def tally(items):
        return Counter(r["stage"] for r in items)

    return dict(
        retried=len(main),
        decisions=tally(main),
        punctuation_only_markers=sum(r["marker_normalized"] for r in main),
        raw_comparison=Counter(r["v3_text_check"] for r in main),
        introduced=Counter(i for r in main for i in r["introduced"]),
        cleared=Counter(i for r in main for i in r["cleared"]),
        changed_bodies=sum(r["body_changed"] for r in main),
        math_checks_including_extra=Counter(r["dual"] for r in rows if r["dual"]),
        subjects={
            s: tally(r for r in main if r["subject"] == s)
            for s in sorted({r["subject"] for r in main})
        },
        approved=0,
        elapsed=max(
            json.loads(p.read_bytes())["seconds"] for p in RESULTS.glob("*.json")
        ),
        script=digest(Path(__file__).read_bytes()),
        manifest=PIN,
    )


def main():
    os.umask(0o077)
    rows = generate()
    stats = summary(rows)
    review = [
        "# Repeated boundary checks",
        "",
        "All proposals require review. The comparison covers transcription only.",
        "",
    ]
    for row in sorted(rows, key=lambda r: (r["stage"], r["id"])):
        key = row["id"]
        links = f"[First crop](../../v2-pilot/crops/{key}.jpg) · [New crop](../../v3-pilot/crops/{key}.jpg)"
        if row["dual"]:
            links += f" · [Detail](../../v3-pilot/crops/{key}-detail.jpg)"
        review.extend(
            [
                f"## {key} · {row['stage']}",
                "",
                links,
                "",
                "Checks · " + ", ".join([row["v3_text_check"], *row["issues"]]),
                "",
            ]
        )
        for field in (
            "original_markdown",
            "original_read",
            "first",
            "detail",
            "native",
            "positioned",
        ):
            text = row[field]
            if text:
                if isinstance(text, dict):
                    text = json.dumps(text, indent=2, ensure_ascii=False)
                review.extend(
                    [field, "", *["    " + line for line in text.splitlines()], ""]
                )
    files = {
        "summary.json": json.dumps(stats, indent=2, sort_keys=True) + "\n",
        "REVIEW.md": "\n".join(review),
    }
    for name, items in (
        ("paired", rows),
        ("proposals", [r for r in rows if r["stage"] != "held"]),
        ("held", [r for r in rows if r["stage"] == "held"]),
    ):
        files[name + ".jsonl"] = "".join(
            json.dumps(r, sort_keys=True, ensure_ascii=False) + "\n" for r in items
        )
    write_run(files, OUT.parent / "v3-reports")
    print(stats)


if __name__ == "__main__":
    main()
