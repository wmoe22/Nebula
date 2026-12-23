"""One explicit paid invocation of the V4 follow-up. Default to local preflight."""

import argparse
import json
import os
from pathlib import Path
import secrets
import subprocess

from . import view_worker
from .audit import digest
from .crops import checked, store
from .followup import EDITION, TARGET, read

PLAN = TARGET.parent / "v4-followup/79f054ca00cde342"
DEST = TARGET.parent / "v4-views"


def inputs():
    plan = json.loads(checked(PLAN, "plan.json"))
    if plan["inventory"] != digest((EDITION / "manifest.json").read_bytes()):
        raise ValueError("Parent")
    rows = read(EDITION, "inventory")
    jobs = []
    for job in plan["jobs"]:
        row = rows[job["id"]]
        view = row["views"][job["role"]]
        path = TARGET / job["file"]
        if (
            path.is_symlink()
            or path.parent.is_symlink()
            or row["disposition"] != "held"
        ):
            raise ValueError("View path")
        data = path.read_bytes()
        if not (
            digest(data) == view["sha256"] == job["sha256"] and len(data) == job["size"]
        ):
            raise ValueError("Image")
        jobs.append((job["role"], data))
    if len(jobs) != 17 or sum(len(d) for _, d in jobs) != 2166082:
        raise ValueError("Scope")
    return plan["jobs"], jobs


def register():
    import modal
    from scripts.ged_pdf_trial import vision

    app = modal.App("nebula-ged-v4-views", include_source=False)
    image = vision.image.add_local_file(
        Path(vision.__file__), "/root/scripts/ged_pdf_trial/vision.py"
    ).add_local_file(
        Path(view_worker.__file__), "/root/scripts/ged_refinement/view_worker.py"
    )
    scan = app.function(
        image=image,
        gpu="A100-80GB",
        cpu=4,
        memory=49152,
        timeout=900,
        startup_timeout=180,
        max_containers=1,
        scaledown_window=2,
    )(view_worker.scan)
    return app, scan


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--submit-once", action="store_true")
    args = parser.parse_args()
    os.umask(0o077)
    metadata, jobs = inputs()
    for role, data in jobs:
        view_worker.payload(role, data)
    print("Verified", len(jobs), "isolated requests")
    if not args.submit_once:
        return
    import modal

    app, scan = register()
    for d in (DEST.parent.parent, DEST.parent, DEST, DEST / "responses"):
        if d.is_symlink():
            raise ValueError(d)
        d.mkdir(exist_ok=True, mode=0o700)
    if any((DEST / "responses").iterdir()):
        raise SystemExit("Existing responses")
    code = str(100000 + secrets.randbelow(900000))
    test = subprocess.check_output(
        [
            "convert",
            "-size",
            "640x300",
            "xc:white",
            "-font",
            "DejaVu-Sans-Bold",
            "-pointsize",
            "100",
            "-gravity",
            "center",
            "-annotate",
            "+0+0",
            code,
            "jpeg:-",
        ]
    )
    with modal.enable_output(), app.run():
        with (DEST / "reservation.json").open("x") as f:
            json.dump(
                dict(
                    plan=digest(checked(PLAN, "plan.json")),
                    timeout=900,
                    requests=len(jobs),
                    worker=digest(Path(view_worker.__file__).read_bytes()),
                    launcher=digest(Path(__file__).read_bytes()),
                ),
                f,
            )
        saved = 0
        for seq, (i, choice, seconds) in enumerate(scan.remote_gen(test, code, jobs)):
            if i != seq - 1 or i >= len(jobs):
                raise ValueError("Order")
            record = dict(index=i, seconds=seconds, choice=choice)
            if i >= 0:
                record.update(metadata[i])
                saved += 1
            store(
                DEST / "responses" / f"{seq:02}.json",
                json.dumps(record, sort_keys=True).encode(),
            )
            print("Checkpoint", saved, "of", len(jobs), round(seconds, 1), flush=True)
        if saved != len(jobs):
            raise SystemExit("Partial run. Preserve the reservation.")


if __name__ == "__main__":
    main()
