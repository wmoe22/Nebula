"""Freeze an offline review queue. No reservation or remote calls."""

import json
import os
from pathlib import Path

from .audit import digest, write_run
from .evidence import COUNT, OPTIONS, PAIRED, READABLE, TARGET, read, verify_file
from .report import native, tokens

EDITION = TARGET / "aca7db70218d461a"
GRIDS = {"science-row-877", "social-row-3704"}
MAX_BYTES = 4_000_000


def option_check(row, old, text):
    expected = COUNT[row["format"]]
    if not expected or len(old) != expected or row["choice_counts"] != [expected, 0]:
        raise ValueError("Unexpected option history")
    # Keep option boundaries. A joined string can hide an option shifted to its neighbor.
    lines = [s.strip() for s in text.splitlines() if s.strip()]
    if row["format"] == "abcd":
        options = []
        for line in lines:
            if line[:2] in ("A.", "B.", "C.", "D."):
                options.append(line)
            elif options:
                options[-1] += " " + line
            else:
                return False
        if [s[:2] for s in options] != ["A.", "B.", "C.", "D."]:
            return False
    else:
        options = lines
    return list(map(tokens, options)) == list(map(tokens, old))


def main():
    os.umask(0o077)
    rows = read(EDITION, "inventory")
    pairs = read(PAIRED, "paired")
    jobs = []
    checks = []
    for key, row in rows.items():
        for role, view in row["views"].items():
            verify_file(TARGET / view["file"], view["sha256"])
            if role == "options":
                old = pairs[key]["original_read"]["choices"]
                text = native(dict(pdf=row["crop"]["pdf"], boxes=view["boxes"]))
                checks.append(
                    dict(
                        id=key,
                        prior_options=old,
                        native=text,
                        ordered_match=option_check(row, old, text),
                        image=view["sha256"],
                        disposition="held",
                        approved=False,
                    )
                )
            if (
                (role == "marker" and key in READABLE)
                or (role == "options" and key in OPTIONS)
                or (role == "context" and (key in OPTIONS or key in GRIDS))
            ):
                if (
                    row["disposition"] != "held"
                    or view["sha256"] == row["crop"]["sha256"]
                ):
                    raise ValueError(key)
                jobs.append(
                    dict(
                        id=key,
                        role=role,
                        **{k: view[k] for k in ("file", "size", "sha256")},
                    )
                )
    size = sum(j["size"] for j in jobs)
    if len(jobs) != 17 or len({j["sha256"] for j in jobs}) != 17 or size > MAX_BYTES:
        raise ValueError("Follow-up scope")
    plan = dict(
        inventory=digest((EDITION / "manifest.json").read_bytes()),
        script=digest(Path(__file__).read_bytes()),
        jobs=jobs,
        total_bytes=size,
        max_bytes=MAX_BYTES,
        max_functions=1,
        max_seconds=900,
        gpu="A100-80GB",
        controls=1,
        automatic_retries=0,
        launch_enabled=False,
    )
    write_run(
        {
            "plan.json": json.dumps(plan, sort_keys=True, indent=2) + "\n",
            "options.jsonl": "".join(
                json.dumps(r, sort_keys=True) + "\n" for r in checks
            ),
        },
        TARGET.parent / "v4-followup",
    )
    print(
        len(jobs),
        "views",
        len({j["id"] for j in jobs}),
        "cases",
        size,
        "bytes",
        sum(r["ordered_match"] for r in checks),
        "ordered option matches",
    )


if __name__ == "__main__":
    main()
