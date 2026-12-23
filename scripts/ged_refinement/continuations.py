"""Preserve supplemental evidence for short continuations missed by six-token matching."""

import json
import os
from .crops import DEST, bounds, cases, render, store
from .audit import digest
from .pilot import inputs

# Manually checked following pages. On Math 420 the answer pointer begins at y=347.
NEXT = {
    "language-row-4058": 171,
    "math-row-10453": 357,
    "math-row-12167": 420,
    "tests-row-3793": 94,
}
FOLDER = DEST / "continuations"


def main():
    os.umask(0o077)
    jobs = inputs()
    cases()
    if FOLDER.is_symlink():
        raise ValueError("Unexpected redirect")
    FOLDER.mkdir(mode=0o700, exist_ok=True)
    followup = {}
    for key, page in NEXT.items():
        job = jobs[key]
        if job["boxes"][-1][0] + 1 != page or not job["open_end"]:
            raise ValueError(key)
        box, open_end = bounds(job["pdf"], page, job["number"], True)
        if key == "math-row-12167":
            box = (420, 0, 344, 612)
        elif open_end:
            raise ValueError(key)
        boxes = [*job["boxes"], box]
        jpg = render(job["pdf"], boxes)
        store(FOLDER / (key + ".jpg"), jpg)
        followup[key] = dict(
            parent=job["sha256"],
            sha256=digest(jpg),
            boxes=boxes,
            pdf=job["pdf"],
            number=job["number"],
        )
    store(FOLDER / "jobs.json", json.dumps(followup, indent=2, sort_keys=True).encode())
    print(len(followup), "continuations ready for review")


if __name__ == "__main__":
    main()
