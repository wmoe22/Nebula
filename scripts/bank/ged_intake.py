"""Replay the December editorial snapshot into a private, immutable draft bank."""

import argparse
import csv
import json
import sys
from collections import Counter, defaultdict
from fractions import Fraction
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from scripts.bank.ged_bank import DEFAULT, ROOT, read_bank, require, validate

RUN = ROOT / "work/ged-editorial-03"
BANK = ROOT / "work/ged-intake-03"
QUEUE_HASH = "8024ae75f121e0a215e142e51750fe551d35e7d78e0788dbc44e403010857898"
REVIEW_HASH = "999a6ab537b29bee5ec26f00c7587f43e198daf17e8cace2ff88cbfff9edff16"
FOLDERS = dict(math="math", languageArts="lan", science="sci", socialStudies="social")
ROLES = {
    "quality": "GPT-6.2 Sol high",
    "fit": "GPT-6.2 Sol high",
    "style": "GPT-6.3 Astra medium",
}
UNITS = {
    "01M": ["kg/min", "kg per minute", "kilograms per minute"],
    "01H": ["L/min", "liters per minute"],
    "05H": ["repairs", "phone repairs"],
    "08M": ["in", "inches"],
    "09H": ["mL", "milliliters"],
    "11M": ["MB", "megabytes"],
    "14E": ["portfolios"],
    "14H": ["hours", "h"],
    "23E": ["minutes", "min"],
    "48E": ["J", "joules"],
    "48M": ["g/cm³", "g/cm^3", "grams per cubic centimeter"],
    "48H": ["mg/m³", "mg/m^3", "milligrams per cubic meter"],
}


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def index(rows):
    result = {}
    for row in rows:
        i = row["id"]
        require(i not in result, f"{i}: duplicate ID")
        result[i] = row
    return result


def read_tsv(paths):
    result = {}
    for path in paths:
        for i, *fields in csv.reader(
            path.read_text().splitlines(), delimiter="\t", quoting=csv.QUOTE_NONE
        ):
            require(i not in result, f"{path}: duplicate {i}")
            result[i] = fields
    return result


def check_source(row, record, leader):
    data = json.dumps(record, sort_keys=True, ensure_ascii=False).encode()
    require(sha256(data).hexdigest() == row["sha256"], f"{row['id']}: changed source")
    require(
        record["source"] == leader["source"], f"{row['id']}: changed shared passage"
    )


def timing(subject, skill, task, level):
    if skill == "unit-rates":
        bounds = [60, 120]
        path = DEFAULT / "BLUEPRINT.md"
    else:
        path = ROOT / "agent_prompts" / FOLDERS[subject] / (skill + ".md")
        bounds = []
        for line in path.read_text().splitlines():
            cells = [s.strip() for s in line.split("|")]
            if len(cells) > 5 and cells[2] == task and cells[4].isdigit():
                bounds.append(int(cells[4]))
    require(bounds, f"missing time range for {task}")
    low, high = min(bounds), max(bounds)
    return {"E": low, "M": (low + high) // 2, "H": high}[level], str(
        path.relative_to(ROOT)
    )


def convert(row, record, blind):
    i, subject, skill = row["id"], row["subject"], row["skill"]
    kind, key = row["format"], record["key"]
    require(
        kind in ("choice", "short") and key != "Extended response",
        f"{i}: needs reviewed exemplar and rubric",
    )
    require(blind == key, f"{i}: independent answer mismatch")
    solution = {"explanation": record["why"]}
    if kind == "choice":
        solution["answer"] = record["options"]["ABCD".index(key)]
    else:
        require(
            not record["options"] and UNITS.get(i), f"{i}: missing numeric equivalents"
        )
        value = Fraction(key)
        forms = [key]
        if value.denominator != 1:
            forms.append(str(value))
        if key.startswith("0."):
            forms.append(key[1:])
        solution.update(
            answer=key, accepted=forms + [f"{n} {u}" for n in forms for u in UNITS[i]]
        )
    group = "editorial03-" + row["group"].lower()
    seconds, source = timing(subject, skill, row["task"], i[-1])
    draft = dict(
        id=f"ged.{subject.lower()}.editorial03-{i.lower()}",
        subject=subject,
        skill=skill,
        variantGroup=group,
        passageGroup=group,
        passage=record["source"],
        figure=None,
        format=kind,
        expectedSeconds=seconds,
        placement="practice",
        origin="in-house",
        difficulty={"E": "easy", "M": "medium", "H": "hard"}[i[-1]],
        author="editorial03 "
        + (subject if subject in ("math", "languageArts") else "studies")
        + " GPT-6.2 Sol medium",
        status="draft",
        reviewer=None,
        independentAnswer=solution["answer"],
        prompt=record["stem"],
        choices=record["options"],
        solution=solution,
    )
    validate(draft, BANK)
    return draft, source


def plan(run=RUN):
    queue = run / "handoff-queues.csv"
    require(digest(queue) == QUEUE_HASH, "queue changed, reconcile before intake")
    rows = index(csv.DictReader(queue.read_text().splitlines()))
    tasks = (ROOT / "agent_prompts/tasks.txt").read_text().splitlines()
    for row in rows.values():
        task = " | ".join([row["id"][:2], row["subject"], row["skill"], row["task"]])
        require(task in tasks, f"task map changed for {row['id']}")
    review = run / "review"
    files = sorted(
        [
            *review.glob("*.tsv"),
            *review.glob("recheck-*.json"),
            review / "changes.json",
            review / "frozen.sha256",
        ]
    )
    fingerprint = "".join(f.name + digest(f) for f in files)
    require(
        sha256(fingerprint.encode()).hexdigest() == REVIEW_HASH,
        "review evidence changed",
    )
    for line in (review / "frozen.sha256").read_text().splitlines():
        expected, name = line.split()
        require(digest(run / name) == expected, f"{name}: frozen input changed")

    def records(folder):
        return index(
            r for f in (run / folder).glob("*.json") for r in json.loads(f.read_text())
        )

    first, final = records("first"), records("final")
    require(first.keys() == final.keys() == rows.keys(), "snapshot coverage changed")
    changes = json.loads((review / "changes.json").read_text())
    initial, revised = {}, {}
    for role in [*ROLES, "blind"]:
        paths = (
            [review / f"blind-{s}.tsv" for s in FOLDERS]
            if role == "blind"
            else [review / f"{role}.tsv"]
        )
        initial[role] = read_tsv(paths)
        revised[role] = read_tsv([review / f"{role}-recheck.tsv"])
    affected = {rows[i]["group"] for i in changes if set(changes[i]) - {"ref"}}
    rechecks = {i for i, row in rows.items() if row["group"] in affected}
    for name in ("learner", "solutions"):
        packet = index(json.loads((review / f"recheck-{name}.json").read_text()))
        require(packet.keys() == rechecks, "incomplete recheck packet")
        for i, fields in packet.items():
            require(
                all(final[i][k] == v for k, v in fields.items()), f"{i}: stale recheck"
            )

    drafts, ledger = [], []
    for i, row in sorted(rows.items()):
        record = final[i]
        check_source(row, record, final[row["group"]])
        require(
            i in rechecks
            or all(first[i][k] == v for k, v in record.items() if k != "ref"),
            f"{i}: missing recheck",
        )
        evidence = revised if i in rechecks else initial
        entry = dict(
            row,
            changes=changes.get(i, {}),
            rechecked=i in rechecks,
            original={k: v[i] for k, v in initial.items()},
            outcome=row["queue"],
        )
        if i in rechecks:
            entry["revision"] = {k: v[i] for k, v in revised.items()}
        if row["queue"] == "candidate":
            if row["format"] == "essay":
                entry.update(
                    outcome="essay",
                    reason="Missing independently reviewed exemplar and rubric",
                )
            else:
                draft, timing_source = convert(row, record, evidence["blind"][i][0])
                entry.update(
                    outcome="draft",
                    bankId=draft["id"],
                    timingEstimateFrom=timing_source,
                )
                drafts.append(draft)
        ledger.append(entry)
    return drafts, dict(
        queueHash=QUEUE_HASH, reviewHash=REVIEW_HASH, reviewers=ROLES, records=ledger
    )


def materialize(bank, drafts, ledger, write):
    files = {"skills.json": (DEFAULT / "skills.json").read_bytes()}
    for name, data in [("batches/editorial03.json", drafts), ("intake.json", ledger)]:
        files[name] = (json.dumps(data, indent=2, ensure_ascii=False) + "\n").encode()
    if bank.exists():
        for name, data in files.items():
            require(
                (bank / name).read_bytes() == data, f"{name}: reconcile existing intake"
            )
        require(read_bank(bank) == drafts, "unexpected additional records")
        return 0
    with TemporaryDirectory(dir=bank.parent) as tmp:
        scratch = Path(tmp) / "bank"
        (scratch / "batches").mkdir(parents=True)
        for name, data in files.items():
            (scratch / name).write_bytes(data)
        require(read_bank(scratch) == drafts, "round trip failed")
        if write:
            scratch.rename(bank)
    return len(drafts) if write else 0


def worklist(records):
    """One row per affected passage, including frozen siblings and secondary holds."""
    groups = defaultdict(list)
    for r in records:
        groups[r["group"]].append(r)
    for group, siblings in sorted(groups.items()):
        held = [r for r in siblings if r["outcome"] != "draft"]
        if not held:
            continue
        yield [
            siblings[0]["subject"],
            group,
            " ".join(r["id"] for r in siblings if r["outcome"] == "draft"),
            " ".join(f"{r['id']}={r['outcome']}" for r in held),
            " ".join(f"{r['id']}={r['below']}" for r in held if r["below"]),
            " ".join(r["id"] for r in held if r["coverage"] != "DIRECT"),
            " ".join(r["id"] for r in held if r["format"] == "essay"),
        ]


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument(
        "--worklist", action="store_true", help="print grouped holds as CSV"
    )
    mode.add_argument(
        "--write", action="store_true", help="create the private scratch bank once"
    )
    args = parser.parse_args()
    drafts, ledger = plan()
    if args.worklist:
        materialize(BANK, drafts, ledger, False)
        writer = csv.writer(sys.stdout, lineterminator="\n")
        writer.writerow(
            [
                "subject",
                "group",
                "frozen_drafts",
                "holds",
                "below_target",
                "partial",
                "needs_exemplar",
            ]
        )
        writer.writerows(worklist(ledger["records"]))
        sys.exit(0)
    for outcome in ("draft", "essay", "repair", "reference", "artwork"):
        ids = [r["id"] for r in ledger["records"] if r["outcome"] == outcome]
        print(outcome, len(ids), *ids)
    for subject in FOLDERS:
        print(
            subject,
            dict(
                Counter(
                    r["outcome"] for r in ledger["records"] if r["subject"] == subject
                )
            ),
        )
    print("created", materialize(BANK, drafts, ledger, args.write))
