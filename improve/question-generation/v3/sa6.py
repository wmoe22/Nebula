"""Create or audit blind source-analysis calibration packets."""
import argparse
import csv
import json
import random
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
RUN = ROOT / "questionbank/ged_original/pilots/social-source-analysis/runs/v3-hard-01"
VIEWS = ("full", "repeat", "none", "labels", "first", "second", "change1", "change2")


def read(path):
    return json.loads(path.read_text())


def require(ok, detail):
    if not ok:
        raise ValueError(detail)


def project(q, view, probes):
    records = [part.split("\n") for part in q["passage"].split("\n\n")]
    heads, bodies = zip(*records, strict=True)
    require(len(heads) == 2 and all(heads + bodies), q["id"])
    answer = q["solution"]["answer"]
    if view.startswith("change"):
        i = int(view[-1]) - 1
        p = probes[q["id"], i + 1]
        require(p["old"] and bodies[i].count(p["old"]) == 1 and p["new"] != p["old"], p)
        bodies = list(bodies)
        bodies[i] = bodies[i].replace(p["old"], p["new"])
        require(p["answer"] in q["choices"] and p["answer"] != answer, p)
        answer = p["answer"]
    shown = {"none": (), "labels": (), "first": (0,), "second": (1,)}.get(view, (0, 1))
    result = {"prompt": q["prompt"]}
    if view != "none":
        result["passage"] = "\n\n".join(
            h + ("\n" + bodies[i] if i in shown else "") for i, h in enumerate(heads))
    return result, answer


def trial(run, build=False):
    review = run / "review"
    questions = {q["id"]: q for q in read(run / "bank/batches/submission.json")}
    changes = read(run / "probes.json")
    probes = {(p["id"], p["record"]): p for p in changes}
    count = 1 if run.name == "retry-2" else 2
    require(len(questions) == count and len(changes) == len(probes) == 2 * count, "Invalid probe count")
    rng = random.SystemRandom()
    if build:
        review.mkdir(exist_ok=True)
        require(not (review / "mapping.json").exists(), "Mapping exists")
        require(not any((review / (v+".json")).exists() for v in VIEWS), "Already frozen")
    mapping = {} if build else read(review / "mapping.json")
    baseline, results = {}, []
    for view in VIEWS:
        path = review / (view + ".json")
        if build:
            ids = list(questions)
            if view == "repeat":
                ids = list(mapping["full"].values())[::-1]
            else:
                rng.shuffle(ids)
            mapping[view] = dict(zip(("Q1", "Q2")[:count], ids, strict=True))
        ids = mapping[view]
        require(sorted(ids.values()) == sorted(questions), view)
        packet = {} if build else read(path)
        if not build:
            require(set(packet) == set(ids), view)
            with (review / (view + ".csv")).open(newline="") as stream:
                rows = list(csv.DictReader(stream))
            require(sorted(r["label"] for r in rows) == sorted(ids), view)
        for label, key in ids.items():
            q = questions[key]
            item, answer = project(q, view, probes)
            choices = q["choices"][:]
            if view.startswith("change"):
                choices = baseline[key]
            elif build and count == 1:
                previous = run.parent / "retry-1/review"
                previous_ids = read(previous / "mapping.json")[view]
                old_label = next(k for k, value in previous_ids.items() if value == key)
                choices = read(previous / path.name)[old_label]["choices"]
            elif build:
                rng.shuffle(choices)
            else:
                choices = packet[label]["choices"]
            require(sorted(choices) == sorted(q["choices"]), label)
            if view == "full":
                baseline[key] = choices
            item["choices"] = choices
            if build:
                packet[label] = item
            else:
                require(packet[label] == item, (view, label))
            expected = "ABCD"[choices.index(answer)]
            if not build:
                row = next(r for r in rows if r["label"] == label)
                require(None not in row and row["answer"] in list("ABCD") and row["reason"].strip(), row)
                if view in ("none", "labels", "first", "second"):
                    require(row["confidence"] in ("decisive", "lean", "guess"), row)
                else:
                    require(row["difficulty"] in ("easy", "medium", "hard"), row)
                results.append((view, key.split(".")[-1], label, expected, row["answer"],
                                row["answer"] == expected, row.get("difficulty") or row.get("confidence")))
        if build:
            with path.open("x") as f:
                json.dump(packet, f, indent=2, ensure_ascii=False)
                f.write("\n")
    if build:
        with (review / "mapping.json").open("x") as f:
            json.dump(mapping, f, indent=2)
            f.write("\n")
    else:
        writer = csv.writer(sys.stdout, lineterminator="\n")
        writer.writerow(("view", "slot", "label", "expected", "selected", "matched", "rating"))
        writer.writerows(results)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("build", "check"), nargs="?", default="check")
    parser.add_argument("--retry", type=int, choices=(1, 2))
    args = parser.parse_args()
    target = RUN / "repairs" / f"retry-{args.retry}" if args.retry else RUN
    trial(target, args.action == "build")
