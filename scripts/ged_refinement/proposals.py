"""Build reversible boundary suggestions only from exact matching source prefixes."""

import json
from pathlib import Path
from collections import Counter

from .audit import OUT, write_run, digest
from .crops import cases
from .report import records, tokens, source_text


def prefix_end(lines, expected):
    """Return an exclusive line offset. Never split a word, sentence or choice."""
    if not expected:
        return None
    seen = []
    for i, line in enumerate(lines, 1):
        seen.extend(tokens(source_text([line])))
        if seen == expected:
            return i
        if seen != expected[: len(seen)]:
            return None
    return None


def propose(row, source):
    if row["comparison"] not in ("three_way", "trailing_material") or row["flags"]:
        return None
    data = row["qwen"]
    expected = tokens(" ".join([data["number"] + ".", data["stem"], *data["choices"]]))
    if expected != tokens(row["native_pdf"]):
        return None
    lines = source["lines"]
    stop = prefix_end(lines, expected)
    if not stop:
        return None
    remaining = lines[stop:]
    if not any(s.strip() for s in remaining):
        stop = len(lines)
        remaining = []
    if lines[:stop] + remaining != lines:
        raise ValueError("Coverage")
    return dict(
        id=row["id"],
        decision="split_candidate" if remaining else "unchanged",
        first=source["first"],
        last=source["first"] + stop - 1,
        source_last=source["last"],
        group=source["group"],
        source=source["source"],
        original_lines=lines[:stop],
        remainder=remaining,
        stem=data["stem"],
        choices=data["choices"],
        pdf=row["crop"],
        response_sha256=row["response_sha256"],
        approved=False,
    )


def main():
    sources = {r["id"]: r for r in cases()}
    proposals = []
    held = []
    for row in records():
        candidate = (
            propose(row, sources[row["parent"]]) if row["id"] == row["parent"] else None
        )
        if candidate:
            proposals.append(candidate)
        else:
            held.append(
                dict(
                    id=row["id"],
                    comparison=row["comparison"],
                    flags=row["flags"],
                    approved=False,
                )
            )
    if len(proposals) + len(held) != 101:
        raise ValueError("Incomplete pilot")
    summary = dict(
        decisions=Counter(p["decision"] for p in proposals),
        held_including_extra=len(held),
        approved=0,
        script=digest(Path(__file__).read_bytes()),
    )

    def stream(items):
        return "".join(
            json.dumps(r, ensure_ascii=False, sort_keys=True) + "\n" for r in items
        )

    write_run(
        {
            "proposals.jsonl": stream(proposals),
            "held.jsonl": stream(held),
            "summary.json": json.dumps(summary, sort_keys=True, indent=2) + "\n",
        },
        OUT.parent / "v2-proposals",
    )
    print(summary)


if __name__ == "__main__":
    main()
