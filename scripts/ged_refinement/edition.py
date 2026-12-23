"""Assemble a private review edition, with exactly one disposition per pilot start."""

import json
import os
from collections import Counter
from .audit import OUT, write_run, digest
from .crops import cases, checked
from .pilot import EXTRA
from .retry import BASE
from .retry_report import generate, MATCHES
from .proposals import propose


def combine(original, retry, sources):
    rows = []
    if set(retry) != {k for k, r in original.items() if r["comparison"] not in MATCHES}:
        raise ValueError("Retry scope")
    if set(sources) != set(original) - {EXTRA}:
        raise ValueError("Pilot sources")
    for key, src in sources.items():
        before = original[key]
        current = retry.get(key)
        stage = current["stage"] if current else before["comparison"]
        record = before
        if current:
            record = dict(
                id=key,
                comparison=stage,
                qwen=dict(current["first"], number=str(current["crop"]["number"]))
                if current.get("marker_normalized")
                else current["first"],
                flags=current["issues"],
                native_pdf=current["native"],
                crop=current["crop"],
                response_sha256=current["response_hashes"][0],
            )
        proposal = propose(record, src)
        if (
            stage == "positioned_exponent"
            and not record["flags"]
            and current["geometry_match"]
        ):
            proposal = dict(
                id=key,
                decision="exponent_candidate",
                first=src["first"],
                last=src["last"],
                source_last=src["last"],
                group=src["group"],
                source=src["source"],
                original_lines=src["lines"],
                remainder=[],
                stem=record["qwen"]["stem"],
                choices=record["qwen"]["choices"],
                pdf=record["crop"],
                response_sha256=record["response_sha256"],
                approved=False,
            )
        if (
            proposal
            and proposal["original_lines"] + proposal["remainder"] != src["lines"]
        ):
            raise ValueError(key)
        rows.append(
            dict(
                id=key,
                subject=before["subject"],
                source=src["source"],
                first=src["first"],
                last=src["last"],
                group=src["group"],
                original_risks=before["prior"],
                stage=stage,
                evidence="retry" if current else "original",
                disposition=proposal["decision"] if proposal else "held",
                proposal=proposal,
                group_context=src["group_lines"],
                approved=False,
                eligible_for_generation=False,
                eligible_for_benchmark=False,
            )
        )
    return rows


def main():
    os.umask(0o077)
    original = {
        r["id"]: r
        for r in map(json.loads, checked(BASE, "comparison.jsonl").splitlines())
    }
    retry = {r["id"]: r for r in generate()}
    sources = {r["id"]: r for r in cases()}
    rows = combine(original, retry, sources)
    if len(rows) != 100 or set(Counter(r["subject"] for r in rows).values()) != {25}:
        raise ValueError("Subject coverage")
    summary = dict(
        total=len(rows),
        decisions=Counter(r["disposition"] for r in rows),
        by_subject={
            s: Counter(r["disposition"] for r in rows if r["subject"] == s)
            for s in sorted({r["subject"] for r in rows})
        },
        approved=0,
        extra_excluded=EXTRA,
    )
    files = {"summary.json": json.dumps(summary, sort_keys=True, indent=2) + "\n"}
    for name, records in [
        ("pilot", rows),
        ("candidates", [r for r in rows if r["proposal"]]),
        ("held", [r for r in rows if not r["proposal"]]),
    ]:
        files[name + ".jsonl"] = "".join(
            json.dumps(r, ensure_ascii=False, sort_keys=True) + "\n" for r in records
        )
    files["paired.sha256"] = digest(json.dumps(retry, sort_keys=True).encode()) + "\n"
    write_run(files, OUT.parent / "v4-review")
    print(summary)


if __name__ == "__main__":
    main()
