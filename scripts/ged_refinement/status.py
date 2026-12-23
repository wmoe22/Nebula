"""Summarize local checkpoints without contacting Modal or exposing source text."""

import argparse
import json
from collections import Counter

from . import pilot, retry_run
from .report import validate


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--retry", action="store_true")
    retry = parser.parse_args().retry
    run = retry_run if retry else pilot
    jobs = run.inputs()
    label = (
        "72 held crops and 23 Math detail views"
        if retry
        else "100 pilot cases and one extra exercise"
    )
    report = "retry_report" if retry else "report"
    tally = Counter()
    times = []
    for key, job in jobs.items():
        path = run.RESULTS / (key + ".json")
        if not path.is_file():
            continue
        record = json.loads(path.read_text())
        if record["key"] != key or record["sha256"] != job["sha256"]:
            raise ValueError(key)
        times.append(record["seconds"])
        issues = validate(record["data"], job["number"])
        tally.update(issues or ["no_model_flags"])
    print(f"{len(times)}/{len(jobs)} saved ({label})")
    if times:
        print("Worker seconds at last checkpoint", round(max(times), 1), dict(tally))
    if len(times) == len(jobs):
        print(
            f"Complete. Run python3 -m scripts.ged_refinement.{report} for local comparison."
        )
    elif (run.DEST / "reservation.json").exists():
        print("Launch reserved. Local checkpoints alone do not prove a running worker.")


if __name__ == "__main__":
    main()
