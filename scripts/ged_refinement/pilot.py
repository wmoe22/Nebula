"""Launch the frozen pilot once. No answer materials or source directories are sent."""

import json
import os
import secrets
import subprocess
from pathlib import Path
from scripts.ged_data_cleaner.guards import lock
from .audit import digest
from .crops import DEST, store

PIN = "6e373d038fb0c7c6cbd2c2dda98d64b500f817be6672d45c71f6e907c8066153"
EXTRA = "math-row-1924-extra-5"
RESULTS = DEST / "responses"


def inputs():
    if any(
        p.is_symlink()
        for p in (DEST.parent.parent, DEST.parent, DEST, DEST / "crops", RESULTS)
    ):
        raise ValueError("Redirected pilot folder")
    raw = (DEST / "jobs.json").read_bytes()
    if digest(raw) != PIN:
        raise ValueError("Unexpected crop manifest")
    jobs = json.loads(raw)
    jobs[EXTRA] = dict(
        number=5,
        sha256="9c35e4857daeb400ea69bd7bce6da81660e741a04a83a2dfe7c3c08d0e16f7c9",
        pdf="GED Math.pdf",
        boxes=[[72, 568, 792, 612]],
        open_end=True,
    )
    for key, job in jobs.items():
        p = DEST / "crops" / (key + ".jpg")
        if p.is_symlink() or digest(p.read_bytes()) != job["sha256"]:
            raise ValueError(key)
    return jobs


def launch(folder, jobs, pin):
    import modal
    from .remote import app, scan

    os.umask(0o077)
    results = folder / "responses"
    with lock(folder):
        results.mkdir(mode=0o700, exist_ok=True)
        keys = sorted(jobs, key=lambda k: digest(k.encode()))
        pending = []
        for k in keys:
            if (results / (k + ".json")).exists():
                continue
            image = (folder / "crops" / (k + ".jpg")).read_bytes()
            if digest(image) != jobs[k]["sha256"]:
                raise ValueError(k)
            pending.append((k, image))
        if not pending:
            print("Complete")
            return
        if (folder / "reservation.json").exists():
            raise SystemExit(
                "Existing reservation. Inspect the partial run before retrying."
            )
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
            with (folder / "reservation.json").open("x") as f:
                json.dump(
                    dict(
                        timeout=1500,
                        requests=len(pending),
                        manifest=pin,
                        worker=digest(
                            Path(__file__).with_name("remote.py").read_bytes()
                        ),
                    ),
                    f,
                )
            expected = ["test"] + [k for k, _ in pending]
            saved = 0
            for i, (key, data, seconds) in enumerate(
                scan.remote_gen(test, code, pending)
            ):
                if key != expected[i]:
                    raise ValueError("Unexpected result")
                if i:
                    record = dict(
                        key=key, sha256=jobs[key]["sha256"], seconds=seconds, data=data
                    )
                    store(
                        results / (key + ".json"),
                        json.dumps(record, ensure_ascii=False).encode(),
                    )
                    saved += 1
                print("Saved", saved, "of", len(pending), round(seconds, 1), flush=True)
            if saved != len(pending):
                raise SystemExit("Partial pilot. Inspect before another reservation.")


def main():
    launch(DEST, inputs(), PIN)


if __name__ == "__main__":
    main()
