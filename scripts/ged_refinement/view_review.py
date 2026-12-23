"""Local component review for one pinned 17-view experiment. No source edits."""

import json
import os
from pathlib import Path

from .audit import digest, write_run
from .crops import checked
from .evidence import read, PAIRED
from .followup import EDITION
from .report import tokens
from .view_run import DEST

REPORT = DEST.parent / "v4-view-reports/b9b6033d4fcb4f13"
# Post-lock pixel inspection of these specific images and readings only.
CONTEXT = {
    "science-row-809": "formula_and_prose_present",
    "science-row-877": "blank_grid_present_choices_in_visuals",
    "social-row-1024": "unreadable_year_axis",
    "social-row-3704": "data_present_rank_grid_outside_rows",
    "social-row-3797": "labels_present_timeline_geometry_requires_image",
    "tests-row-2712": "unsupported_sign_reading",
}


def consistent_body(pair, digits):
    # Compare the unmodified question body separately from the fresh reading.
    if pair["issues"] != ["wrong_number"] or digits != str(pair["crop"]["number"]):
        return False
    first = pair["first"]
    body = tokens(" ".join([first["stem"], *first["choices"]]))
    return bool(body) and all(
        tokens(pair[s]) == [digits, ".", *body] for s in ("native", "original_markdown")
    )


def main():
    os.umask(0o077)
    rows = read(EDITION, "inventory")
    pairs = read(PAIRED, "paired")
    views = list(map(json.loads, checked(REPORT, "views.jsonl").splitlines()))
    by_case = {}
    for v in views:
        key = v["id"]
        row = by_case.setdefault(
            key,
            dict(
                id=key,
                prior_issues=rows[key]["issues"],
                components={},
                disposition="held",
                approved=False,
                eligible_for_generation=False,
                eligible_for_benchmark=False,
            ),
        )
        role = v["role"]
        if (
            role in row["components"]
            or v["sha256"] != rows[key]["views"][role]["sha256"]
        ):
            raise ValueError(key)
        result = dict(
            comparison=v["comparison"], response=v["choice_sha256"], image=v["sha256"]
        )
        if role == "context":
            result["pixel_check"] = CONTEXT[key]
        elif role == "options":
            old = pairs[key]["original_read"]["choices"]
            result["same_ordered_tokens"] = list(map(tokens, old)) == list(
                map(tokens, v["data"]["entries"])
            )
        elif role == "marker":
            result["separate_body_match"] = v[
                "comparison"
            ] == "exact" and consistent_body(pairs[key], v["data"]["digits"])
        row["components"][role] = result
    matched = [
        k
        for k, r in by_case.items()
        if r["components"].get("marker", {}).get("separate_body_match")
    ]
    summary = dict(
        report=digest((REPORT / "manifest.json").read_bytes()),
        script=digest(Path(__file__).read_bytes()),
        cases=len(by_case),
        views=len(views),
        body_matches=matched,
        approved=0,
    )
    write_run(
        {
            "summary.json": json.dumps(summary, sort_keys=True, indent=2) + "\n",
            "cases.jsonl": "".join(
                json.dumps(r, sort_keys=True) + "\n" for r in by_case.values()
            ),
        },
        DEST.parent / "v4-component-review",
    )
    print(summary)


if __name__ == "__main__":
    main()
