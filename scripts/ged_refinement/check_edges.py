"""Prepare local replacements when wider crop margins pull in the preceding question."""

import os
import json
from .retry_run import inputs
from .retry import held, render, DEST
from .report import native
from .crops import store, cases
from .audit import digest


def tighten(job, prior):
    boxes = [list(b) for b in job["boxes"]]
    first = boxes[0]
    p, t, _, _ = prior["boxes"][0]
    if first[0] != p or first[1] >= t:
        raise ValueError("No recoverable top margin")
    first[1] = t
    return dict(job, boxes=boxes)


def main():
    os.umask(0o077)
    jobs = inputs()
    cases()
    folder = DEST / "tighter"
    if folder.is_symlink():
        raise ValueError(folder)
    folder.mkdir(mode=0o700, exist_ok=True)
    replacements = {}
    for key, row in held().items():
        job = jobs[key]
        number = str(job["number"]) + "."
        if native(job).startswith(number):
            continue
        new = tighten(job, row["crop"])
        if not native(new).startswith(number):
            raise ValueError("Unresolved marker " + key)
        img = render(new["pdf"], new["boxes"], False)
        store(folder / (key + ".jpg"), img)
        replacements[key] = dict(
            boxes=new["boxes"],
            pdf=new["pdf"],
            sha256=digest(img),
            parent=job["sha256"],
            review="pending",
        )
    store(
        folder / "manifest.json",
        json.dumps(replacements, sort_keys=True, indent=2).encode(),
    )
    print("Prepared", list(replacements))


if __name__ == "__main__":
    main()
