"""Private GED guide index, rotating reference discovery and provenance log."""

import argparse
import csv
import hashlib
import json
import sqlite3
from collections import Counter
import re

if __package__:
    from .ged_examples import CATALOG, LIBRARY, ROOT, TASKS, packet
    from .ged_visual_index import DATA, load
else:
    from ged_examples import CATALOG, LIBRARY, ROOT, TASKS, packet
    from ged_visual_index import DATA, load

OUT = ROOT / "work/ged-guides"
DB = OUT / "references.sqlite3"
RELATED = {
    "03": ("01", "02"),
    "18": ("16", "17"),
    "38": ("37", "30"),
    "54": ("51", "53", "55"),
}
QUOTAS = {"Full test": 4, "Pretest": 4, "Exercises": 6, "Variation": 3, "Visual": 3}


def schema(db):
    db.executescript("""
    CREATE TABLE IF NOT EXISTS refs(
      id TEXT PRIMARY KEY, task TEXT, source TEXT, origin TEXT, grp TEXT,
      signal TEXT, scan TEXT, question TEXT, passage TEXT);
    CREATE INDEX IF NOT EXISTS task_lookup ON refs(task);
    CREATE INDEX IF NOT EXISTS group_lookup ON refs(grp);
    CREATE TABLE IF NOT EXISTS batches(
      batch TEXT, task TEXT, limit_n INTEGER, ids TEXT, PRIMARY KEY(batch,task));
    CREATE TABLE IF NOT EXISTS used(
      batch TEXT, task TEXT, item TEXT, ref TEXT, evidence TEXT,
      PRIMARY KEY(batch,item,ref));
    """)


def candidates():
    hashes = json.loads((DATA / "library.sha256.json").read_text())
    for name, digest in hashes.items():
        if hashlib.sha256((LIBRARY / name).read_bytes()).hexdigest() != digest:
            raise ValueError(
                f"Changed library file {name}. Refresh classifications first."
            )
    rows = load("classified")
    decisions = load("reassessment")
    rows.extend(
        {**r, **decisions[r["id"]]}
        for r in load("review")[0]
        if decisions[r["id"]]["decision"] == "classified"
    )
    visuals = {
        v["id"]: v
        for t in TASKS
        for v in json.loads((DATA / "visual-index" / f"{t}.json").read_text())
    }
    if len(rows) != 2306 or len(visuals) != len(rows):
        raise ValueError("Unexpected inventory. Reconcile coverage and visual index.")
    for r in rows:
        v = visuals[r["id"]]
        if (
            v["task"] != r["task"]
            or r["file"] not in hashes
            or not (ROOT / v["scans"][0]).is_file()
        ):
            raise ValueError(f"Check source alignment for {r['id']}")
        yield (
            r["id"],
            r["task"],
            r["source"],
            "reassessed" if "decision" in r else "initial",
            v["group"] or r["id"].rsplit("|", 1)[0],
            v["signal"],
            v["scans"][0],
            r["question"],
            r["passage"],
        )


def index(db, rows):
    """Replace only the derived index, never prior selections or usage."""
    db.execute("DELETE FROM refs")
    db.executemany("INSERT INTO refs VALUES (?,?,?,?,?,?,?,?,?)", rows)


def build(db):
    index(db, candidates())
    catalog = Counter()
    with CATALOG.open() as f:
        for rec in csv.DictReader(f):
            if rec["status"] == "verified":
                catalog[rec["task"]] += 1
    for t in catalog:
        list(packet(t))
    written = {}
    overview = [
        "# GED reference guides",
        "",
        "Private · preparation book examples · counts include provisional labels.",
        "",
        "Read a guide first. Inspect whole source groups and original pages before using any example. No cue means the image status is unknown.",
        "",
        "| Task | Subject | Initial | Reassessed | Catalog verified | Visual leads |",
        "| --- | --- | ---: | ---: | ---: | ---: |",
    ]
    for task, (subject, family, name) in TASKS.items():
        notes = (OUT / "notes" / f"{task}.md").read_text().strip()
        if not all(
            s in notes
            for s in (
                "## Observed patterns",
                "## Author choices",
                "## Checks and limits",
            )
        ):
            raise ValueError(f"Incomplete review notes for {task}")
        rows = db.execute("SELECT * FROM refs WHERE task=?", (task,)).fetchall()
        sources = Counter(r["source"] for r in rows)
        second = sum(r["origin"] == "reassessed" for r in rows)
        first = len(rows) - second
        visual = sum(r["signal"] == "inspect" for r in rows)
        overview.append(
            f"| [{task} · {name}](guides/{task}.md) | {subject} | {first} | {second} | {catalog[task]} | {visual} |"
        )
        links = " · ".join(
            f"[{t} · {TASKS[t][2]}]({t}.md)" for t in RELATED.get(task, ())
        )
        gap = (
            "**No direct local candidate.** Related material only · " + links
            if not rows
            else "**Thin evidence.** Inspect all candidates."
            if len(rows) < 3
            else ""
        )
        counts = " · ".join(
            f"{s} {sources[s]}"
            for s in ("Full test", "Pretest", "Exercises", "Worked", "Formats")
        )
        written[task] = f"""# {task} · {name}

[All tasks](../README.md) · {subject} / {family}

{first} initial + {second} reassessed candidates · {catalog[task]} catalog-verified examples

{counts}

{visual} direct visual cues. Counts refer to candidate parts, including linked questions. A missing cue cannot exclude an image.

{gap}

{notes}

## Find the evidence

[Full candidate packet](../../ged-editorial-03/refs/{task}-full.txt) · [Scan pointers](../../ged-coverage/visual-index/{task}.json) · [Supplementary guidance](../../ged-editorial-03/SUPPLEMENTS.md) · [Usage instructions](../../../agent_prompts/REFERENCE_GUIDES.md)

Use only checked, eligible material for structural comparison. Create original situations, evidence, wording and choices.
"""
    (OUT / "guides").mkdir(exist_ok=True)
    for task, body in written.items():
        (OUT / "guides" / f"{task}.md").write_text(body)
    (OUT / "README.md").write_text("\n".join(overview) + "\n")
    print(
        f"{len(written)} guides · {db.execute('SELECT COUNT(*) FROM refs').fetchone()[0]} candidates · {sum(catalog.values())} catalog verified"
    )


def variation(row):
    # Worked and nonstandard response formats may reveal operations missed by MCQs.
    return row["source"] in ("Worked", "Formats") or bool(
        re.search(
            r"\b(?:select all|drag|drop.down|click|shade|plot|write your answer|fill in|mark the|extended response)\b",
            row["question"],
            re.I,
        )
    )


def select(rows, counts, limit):
    """Prefer unused records, then spread a selection across source groups."""
    chosen = []
    seen = set()
    pages = Counter()
    files = Counter()

    def pick(bucket, unique=True):
        eligible = []
        for r in rows:
            if r["id"] in chosen or (unique and r["grp"] in seen):
                continue
            if bucket and not (
                r["source"] == bucket
                or (bucket == "Visual" and r["signal"] == "inspect")
                or (bucket == "Variation" and variation(r))
            ):
                continue
            eligible.append(r)
        if not eligible:
            return False
        best = min(
            eligible, key=lambda r: (pages[r["scan"]], files[r["id"].split("|")[0]])
        )
        chosen.append(best["id"])
        seen.add(best["grp"])
        pages[best["scan"]] += 1
        files[best["id"].split("|")[0]] += 1
        return True

    rows = sorted(rows, key=lambda r: (counts[r["id"]], r["id"]))
    if not rows:
        return []
    # Exhaust a least-seen tier before repeating examples from a scarce category.
    all_rows = rows
    for count in sorted({counts[r["id"]] for r in all_rows}):
        rows = [r for r in all_rows if counts[r["id"]] == count]
        for n in range(max(QUOTAS.values())):
            for bucket, quota in QUOTAS.items():
                if len(chosen) >= limit:
                    return chosen
                if n < quota:
                    pick(bucket)
        for unique in (True, False):
            while len(chosen) < limit and pick(None, unique):
                pass
    return chosen


def reserve(db, task, batch, limit):
    if not batch.strip() or limit < 1:
        raise ValueError("Use a named batch and a positive limit")
    previous = db.execute(
        "SELECT limit_n,ids FROM batches WHERE batch=? AND task=?", (batch, task)
    ).fetchone()
    if previous:
        if previous[0] != limit:
            raise ValueError("Batch already has a different limit")
        return json.loads(previous[1])
    counts = Counter()
    for r in db.execute("SELECT ids FROM batches WHERE task=?", (task,)):
        counts.update(json.loads(r[0]))
    ids = select(db.execute("SELECT * FROM refs WHERE task=?", (task,)), counts, limit)
    db.execute(
        "INSERT INTO batches VALUES (?,?,?,?)", (batch, task, limit, json.dumps(ids))
    )
    return ids


def lookup(db, task, rid):
    row = db.execute("SELECT * FROM refs WHERE task=? AND id=?", (task, rid)).fetchone()
    if row is None:
        raise ValueError(f"Unknown or stale reference for {task}: {rid}")
    return row


def verified(task, rid, question, catalog=CATALOG, library=LIBRARY):
    """Check group hash and explicit question identity, even for fused lines."""
    filename, line, _ = rid.rsplit("|", 2)
    list(packet(task, catalog, library))
    with catalog.open(newline="") as f:
        for row in csv.DictReader(f):
            if (
                row["task"] == task
                and row["file"] == filename
                and row["question"] == question
                and row["status"] == "verified"
                and int(row["start"]) <= int(line) <= int(row["end"])
            ):
                return row["sha256"]
    raise ValueError(
        "Reference must match a verified catalog entry for this task and source range"
    )


def record(db, task, batch, item, rid, evidence):
    lookup(db, task, rid)
    if not item.strip() or not evidence.strip() or not batch.strip():
        raise ValueError("Item, batch and check notes are required")
    previous = db.execute(
        "SELECT task,evidence FROM used WHERE batch=? AND item=? AND ref=?",
        (batch, item, rid),
    ).fetchone()
    if previous and tuple(previous) != (task, evidence):
        raise ValueError("Conflicting usage entry. Preserve previous evidence.")
    db.execute(
        "INSERT OR IGNORE INTO used VALUES (?,?,?,?,?)",
        (batch, task, item, rid, evidence),
    )


def inspect_groups(db, task, ids, *, compact=False):
    print(
        "Candidate extractions only. Verify the full question and any visuals against the original pages."
    )
    visited = set()
    for rid in ids:
        row = lookup(db, task, rid)
        if row["grp"] in visited:
            continue
        visited.add(row["grp"])
        print(f"\n## Indexed group {row['grp']} · confirm boundaries on the scan")
        shown = {""}
        group = db.execute(
            """SELECT * FROM refs WHERE grp=? ORDER BY
            CAST(substr(id,instr(id,'|')+1) AS INTEGER),id""",
            (row["grp"],),
        ).fetchall()
        if compact and len(group) > 8:
            print(
                f"Broad group ({len(group)} indexed parts). Showing selected parts only. Use inspect to check the full group."
            )
            group = [r for r in group if r["id"] in ids]
        for r in group:
            print(
                "Selected" if r["id"] in ids else "Context only",
                r["task"],
                r["id"],
                r["scan"],
            )
            if r["passage"] not in shown:
                print(r["passage"])
            shown.add(r["passage"])
            print(r["question"])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    cmd = parser.add_subparsers(dest="cmd", required=True)
    cmd.add_parser("build")
    cmd.add_parser("report")
    for verb in ("pick", "inspect", "use"):
        sub = cmd.add_parser(verb)
        sub.add_argument("task", choices=TASKS)
        if verb != "inspect":
            sub.add_argument("batch")
        if verb == "pick":
            sub.add_argument("--limit", type=int, default=20)
            sub.add_argument(
                "--extract",
                action="store_true",
                help="Print candidate groups for source inspection",
            )
            sub.add_argument(
                "--preview",
                action="store_true",
                help="Show the next selection without saving it",
            )
        else:
            sub.add_argument("reference")
        if verb == "use":
            sub.add_argument("item")
            sub.add_argument("catalog_question")
            sub.add_argument("evidence")
    args = parser.parse_args()
    if args.cmd != "build" and not DB.exists():
        parser.error("Run build first")
    with sqlite3.connect(DB) as db:
        db.row_factory = sqlite3.Row
        schema(db)
        if args.cmd == "build":
            build(db)
        elif args.cmd == "pick":
            db.execute("BEGIN IMMEDIATE")
            ids = reserve(db, args.task, args.batch, args.limit)
            print((OUT / "guides" / f"{args.task}.md").read_text())
            print((ROOT / "agent_prompts/QUESTION_DESIGN.md").read_text())
            print("## Discovery shortlist · verify before use")
            print(f"Task {args.task} · {len(ids)} pointers · batch {args.batch}")
            for rid in ids:
                r = lookup(db, args.task, rid)
                print(
                    f"- {rid} · {r['origin']} · {r['source']} · {r['signal']} · {r['scan']}"
                )
            if args.extract:
                inspect_groups(db, args.task, ids, compact=True)
            if args.preview:
                db.rollback()
        elif args.cmd == "inspect":
            inspect_groups(db, args.task, [args.reference])
        elif args.cmd == "use":
            digest = verified(args.task, args.reference, args.catalog_question)
            if not args.evidence.strip():
                parser.error("Describe which pattern the draft uses")
            notes = json.dumps(
                dict(
                    question=args.catalog_question, sha256=digest, pattern=args.evidence
                ),
                ensure_ascii=False,
            )
            record(db, args.task, args.batch, args.item, args.reference, notes)
        else:
            for row in db.execute(
                "SELECT batch,task,item,ref,evidence FROM used ORDER BY batch,task,item,ref"
            ):
                print(json.dumps(dict(row), ensure_ascii=False))
            selected = {
                rid
                for row in db.execute("SELECT ids FROM batches")
                for rid in json.loads(row[0])
            }
            print(
                "Distinct shortlisted",
                len(selected),
                "· distinct reported used",
                db.execute("SELECT COUNT(DISTINCT ref) FROM used").fetchone()[0],
            )


if __name__ == "__main__":
    main()
