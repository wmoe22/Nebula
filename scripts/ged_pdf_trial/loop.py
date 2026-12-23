"""Bounded crop follow-up on the frozen 40-page pilot."""

import json
import re
import secrets
import subprocess
import sys
import time
from collections import Counter
from .sample import OUT, ROOT, ids, pdf, digest
from .compare import scoped_markdown, layout
from scripts.ged_data_cleaner.guards import lock

DEST = OUT / "followup"
TARGETS = {"Math-87": 16, "Math-94": 14, "Math-424": 10, "Language-94": 6}


def save(path, obj):
    tmp = path.with_name(path.name + "." + secrets.token_hex(5))
    with tmp.open("x") as f:
        json.dump(obj, f, ensure_ascii=False, indent=2)
    tmp.replace(path)


def plan():
    sample = json.loads((OUT / "sample.json").read_text())
    md = scoped_markdown(sample)
    baseline = {
        p["key"]: p for p in json.loads((OUT / "comparison.json").read_text())["pages"]
    }
    pins = json.loads((ROOT / "scripts/ged_data_cleaner/pdfs.json").read_text())
    checked = set()
    jobs = {}
    for key in ids():
        p = baseline[key]
        info = sample[key]
        path = pdf(key)
        page = int(key.split("-")[1])
        if path not in checked:
            if path.is_symlink() or digest(path.read_bytes()) != pins[path.name]:
                raise ValueError(path)
            checked.add(path)
        if info["page"] != page or info["pdf"] != path.name or not md[key]:
            raise ValueError(key)
        if not p["flags"]:
            continue
        rows, boxes, words, w, h = layout(path.name, page)
        regions = []
        if key in TARGETS:
            anchors = sorted(
                (round(y), v[:-1])
                for x, _, y, v in words
                if x < 145 and re.fullmatch(r"\d{1,2}\.", v)
            )[-TARGETS[key] :]
            if len(anchors) != TARGETS[key]:
                raise ValueError(key)
            for i, (y, n) in enumerate(anchors):
                if key in ("Math-87", "Math-94"):
                    x, t, r, b = boxes[i]
                    if not t <= y <= b:
                        raise ValueError(key)
                    box = (102, t, r + 14, b)
                else:
                    end = anchors[i + 1][0] if i + 1 < len(anchors) else y + 19
                    box = (56, y - 2, 550, min(end - 1, y + 118))
                regions.append((n, box))
        for x, t, r, b in boxes:
            if b - t > 90:
                regions.append(("", (x - 4, t - 4, r + 4, b + 4)))
        for i, (number, (x, t, r, b)) in enumerate(regions):
            if not (0 <= x < r <= w and 0 <= t < b <= h):
                raise ValueError(key)
            label = f"{key}-{i:02d}"
            scale = 4 if number else 3
            jpg = subprocess.check_output(
                [
                    "pdftoppm",
                    "-f",
                    str(page),
                    "-l",
                    str(page),
                    "-singlefile",
                    "-jpeg",
                    "-jpegopt",
                    "quality=96",
                    "-r",
                    str(72 * scale),
                    "-x",
                    str(x * scale),
                    "-y",
                    str(t * scale),
                    "-W",
                    str((r - x) * scale),
                    "-H",
                    str((b - t) * scale),
                    str(path),
                ]
            )
            if not jpg.startswith(b"\xff\xd8"):
                raise ValueError(key)
            dest = DEST / (label + ".jpg")
            if dest.exists():
                if dest.read_bytes() != jpg:
                    raise ValueError(label)
            else:
                with dest.open("xb") as f:
                    f.write(jpg)
            native = " ".join(
                v for left, _, top, v in words if x <= left < r and t <= top < b
            )
            jobs[label] = dict(
                page=key,
                number=number,
                box=[x, t, r, b],
                native=native,
                sha=digest(jpg),
                baseline=digest(json.dumps(p, sort_keys=True).encode()),
            )
    if not 46 <= len(jobs) <= 64:
        raise ValueError("unexpected sample")
    manifest = DEST / "plan.json"
    if manifest.exists() and jobs != json.loads(manifest.read_text()):
        raise ValueError("Plan changed")
    save(manifest, jobs)
    return jobs


def reserve():
    for i in range(2):
        try:
            with (DEST / f"reservation-{i}").open("x") as f:
                f.write(str(time.time()))
            return
        except FileExistsError:
            continue
    raise SystemExit("Two local GPU reservations already consumed")


def pending(jobs):
    todo = []
    for label, job in jobs.items():
        for i in range(4):
            f = DEST / f"{label}.{i}.json"
            if not f.exists():
                todo.append((label, i))
                break
            result = json.loads(f.read_text())
            if result["sha"] != job["sha"]:
                raise ValueError(label)
            if result["matched"]:
                break
    return todo


def status():
    if not (DEST / "plan.json").exists():
        print("No follow-up plan yet")
        return
    jobs = json.loads((DEST / "plan.json").read_text())
    state = Counter()
    for label in jobs:
        history = sorted(DEST.glob(label + ".?.json"))
        state[
            "matched"
            if history and json.loads(history[-1].read_text())["matched"]
            else "unresolved"
            if history
            else "unread"
        ] += 1
    print(
        len(jobs),
        "crops",
        dict(state),
        "reservations",
        len(list(DEST.glob("reservation-*"))),
    )
    if (DEST / "done.json").exists():
        print("Stopped:", json.loads((DEST / "done.json").read_text())["reason"])
        if (DEST / "review.json").exists():
            totals = json.loads((DEST / "review.json").read_text())["totals"]
            if totals["read"] == len(jobs):
                print(
                    totals.get("candidate", 0),
                    "transcription candidates,",
                    totals["review"],
                    "held for review",
                )
    elif (DEST / "gpu.json").exists():
        print("Last GPU event", (DEST / "gpu.json").read_text())


def run(jobs):
    if (DEST / "done.json").exists():
        return
    todo = pending(jobs)
    if todo:
        import modal
        from .vision import app, improve, matched

        batch = [
            (key, (DEST / (key + ".jpg")).read_bytes(), jobs[key]["number"], i)
            for key, i in todo
        ]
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
        reserve()
        plateau = False
        with modal.enable_output(), app.run():
            for label, i, pair, elapsed in improve.remote_gen(test, code, batch):
                save(DEST / "gpu.json", dict(label=label, attempt=i, seconds=elapsed))
                if label == "test":
                    continue
                if label == "plateau":
                    plateau = True
                    break
                job = jobs[label]
                save(
                    DEST / f"{label}.{i}.json",
                    dict(
                        pair=pair,
                        matched=matched(pair, job["number"]),
                        seconds=elapsed,
                        sha=job["sha"],
                    ),
                )
                print("Saved", label, i, flush=True)
        if not plateau and pending(jobs):
            raise SystemExit("Time budget reached. Resume with start.")
    save(DEST / "done.json", dict(reason="plateau" if pending(jobs) else "complete"))


def main(mode):
    if any(d.is_symlink() for d in (ROOT / "work", OUT, DEST)):
        raise ValueError("redirected folder")
    DEST.mkdir(exist_ok=True)
    if mode == "status":
        return status()
    with lock(DEST):
        jobs = plan()
        if mode == "run":
            run(jobs)
        status()


if __name__ == "__main__":
    main(sys.argv[1])
