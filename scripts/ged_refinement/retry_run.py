"""One V3 reservation, pinned to the 72 held items and 23 detail images."""

import json
from .audit import digest
from .pilot import launch
from .retry import DEST, RESULTS, held

PIN = "a14610e3b2e3d4cd6662b538df75b9a560df9df7a7fae7b19108828fe2051ba8"


def inputs():
    for folder in (DEST.parent.parent, DEST.parent, DEST, DEST / "crops", RESULTS):
        if folder.is_symlink():
            raise ValueError(folder)
    raw = (DEST / "jobs.json").read_bytes()
    if digest(raw) != PIN:
        raise ValueError("V3 scope changed")
    jobs = json.loads(raw)
    prior = held()
    expected = set(prior) | {
        k + "-detail" for k, r in prior.items() if r["subject"] == "Math"
    }
    if set(jobs) != expected:
        raise ValueError("Unexpected retry set")
    for key, job in jobs.items():
        path = DEST / "crops" / (key + ".jpg")
        if path.is_symlink() or digest(path.read_bytes()) != job["sha256"]:
            raise ValueError(key)
    return jobs


if __name__ == "__main__":
    launch(DEST, inputs(), PIN)
