"""Score the locked V4 readings locally. A component match never clears a hold."""

from collections import Counter
import json
import os
from pathlib import Path

from .audit import digest, write_run
from .crops import checked
from .evidence import PAIRED, read, verify_file
from .report import tokens
from .view_run import DEST, PLAN, inputs
from .view_worker import parse, usable

CRITERIA = "8254d902fab2723753f0c18d8c11964e2590bf975dc7ff158c223de90e69ae0f"


def compare(role, data, pair):
    if data is None:
        return "invalid"
    if not usable(role, data):
        return "uncertain_or_empty"
    if role == "marker":
        return "exact" if data["digits"] == str(pair["crop"]["number"]) else "conflict"
    if role == "options":
        old = pair["original_read"]["choices"]
        if list(map(tokens, old)) == list(map(tokens, data["entries"])):
            return "ordered_match"
        return "conflict"
    return "inspect_pixels"


def locked():
    reservation = json.loads((DEST / "reservation.json").read_bytes())
    verify_file(DEST / "criteria.json", CRITERIA)
    if (
        reservation["plan"] != digest(checked(PLAN, "plan.json"))
        or reservation["requests"] != 17
    ):
        raise ValueError("Reservation")
    for k in ("worker", "launcher"):
        verify_file(
            Path(__file__).with_name(
                "view_" + ("run" if k == "launcher" else k) + ".py"
            ),
            reservation[k],
        )
    jobs, _ = inputs()
    pairs = read(PAIRED, "paired")
    rows = []
    hashes = []
    last = 0
    for seq, job in enumerate([None, *jobs]):
        path = DEST / "responses" / f"{seq:02}.json"
        if path.is_symlink() or not path.is_file():
            raise ValueError(f"Missing or redirected checkpoint {seq}")
        raw = path.read_bytes()
        hashes.append(digest(raw))
        record = json.loads(raw)
        if record["index"] != seq - 1 or not last <= record["seconds"] <= 900:
            raise ValueError("Checkpoint")
        last = record["seconds"]
        if not seq:
            if record["choice"] is not None:
                raise ValueError("Control")
            control = last
            continue
        if any(record[k] != v for k, v in job.items()):
            raise ValueError("View mismatch")
        data = parse(job["role"], record["choice"])
        pair = pairs[job["id"]]
        rows.append(
            dict(
                **job,
                choice_sha256=hashes[-1],
                data=data,
                comparison=compare(job["role"], data, pair),
                prior_issues=pair["issues"],
                disposition="held",
                approved=False,
            )
        )
    return rows, dict(
        reservation=digest((DEST / "reservation.json").read_bytes()),
        control_seconds=control,
        elapsed=last,
        criteria=CRITERIA,
        checkpoints=hashes,
        script=digest(Path(__file__).read_bytes()),
    )


def main():
    os.umask(0o077)
    rows, parents = locked()
    counts = {
        role: Counter(r["comparison"] for r in rows if r["role"] == role)
        for role in ("marker", "options", "context")
    }
    summary = dict(
        counts=counts, cases=len({r["id"] for r in rows}), approved=0, parents=parents
    )
    write_run(
        {
            "summary.json": json.dumps(summary, sort_keys=True, indent=2) + "\n",
            "views.jsonl": "".join(
                json.dumps(r, sort_keys=True, ensure_ascii=False) + "\n" for r in rows
            ),
        },
        DEST.parent / "v4-view-reports",
    )
    print(counts, parents["control_seconds"], parents["elapsed"])


if __name__ == "__main__":
    main()
