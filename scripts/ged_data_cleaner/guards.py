"""Local guards for the private GED scan. No network access is needed here."""

import fcntl
import json
from datetime import datetime, timezone
from pathlib import Path

# Additional unattended invocations under this policy, in this checkout.
# Each reserves the entire timeout, even if the process is interrupted.
MAX_RUNS = 2
TIMEOUT = 1500


def lock(folder):
    handle = (folder / "runner.lock").open("a")
    try:
        fcntl.flock(handle, fcntl.LOCK_EX | fcntl.LOCK_NB)
    except BlockingIOError:
        handle.close()
        raise SystemExit("Cleaner already running in this checkout") from None
    return handle


def check_scope(files):
    approved = json.loads(Path(__file__).with_name("sources.json").read_text())
    if files != approved:
        changed = sorted(
            k for k in set(files) | set(approved) if files.get(k) != approved.get(k)
        )
        raise SystemExit(
            "Upload stopped. Review changed file list or hashes: " + ", ".join(changed)
        )


def reserve(folder, mode, count):
    if not 1 <= count <= 378:
        raise SystemExit("Unexpected number of packets")
    # Exclusive creation avoids a double reservation if another launcher races.
    for n in range(1, MAX_RUNS + 1):
        try:
            with (folder / f"reservation-{n}.json").open("x") as f:
                json.dump(
                    dict(
                        utc=datetime.now(timezone.utc).isoformat(),
                        mode=mode,
                        packets=count,
                        seconds=TIMEOUT,
                    ),
                    f,
                )
            return
        except FileExistsError:
            continue
    raise SystemExit(
        "Local run allowance exhausted. Check billing before revising the limit."
    )
