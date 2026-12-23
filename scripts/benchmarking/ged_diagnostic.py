"""Summarize the original 24 diagnostic slots. This command cannot authorize a run."""
import csv
import json
import sys
from pathlib import Path

if not __package__:
    sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from scripts.benchmarking.ged_quality import evaluate

GROUPS = {
    "languageArts": ["R2-1 R2-2 R2-3 R2-4 R2-5 R2-6"],
    "math": ["M03", "M12", "M17", "M25", "M33", "M38"],
    "science": ["S01-1 S01-2 S01-3", "S08", "S14", "S15"],
    "socialStudies": ["SS08", "SS10-1 SS10-2", "SS13-1 SS13-2", "SS16"],
}
VERDICTS = {"PASS", "REPAIR", "REJECT", "HOLD"}


def summary(path):
    actions = {key: action for key, _, action in evaluate(path)}
    with path.open(newline="", encoding="utf-8-sig") as stream:
        rows = list(csv.DictReader(stream))
    slots = {slot: subject for subject, groups in GROUPS.items()
             for group in groups for slot in group.split()}
    seen, cleared, agreement, critical, pending = set(), set(), [], [], []

    def linked(row, field):
        name = row[field].strip()
        target = path.parent / name
        return bool(name and target.is_file() and target.stat().st_size > 0)

    for row in rows:
        slot = row["slot"]
        if (slot in seen or slot not in slots or slots[slot] != row["subject"]
                or row["revision"] != "1"):
            raise ValueError(f"Expected a unique original diagnostic slot: {slot}")
        seen.add(slot)
        a, b = row["review_a"], row["review_b"]
        audit = row["audit_result"]
        if not {a, b} <= VERDICTS | {""} or audit not in {"", "PASS", "REPAIR", "CRITICAL", "HOLD"}:
            raise ValueError(f"Invalid review or audit verdict for {slot}")
        if audit == "CRITICAL":
            critical.append(slot)
        refs = ["blind_ref", "second_ref", "editor_ref", "audit_ref"]
        def distinct_links(fields):
            targets = [path.parent / row[k].strip() for k in fields]
            return (all(linked(row, k) for k in fields) and
                    len({(p.stat().st_dev, p.stat().st_ino) for p in targets}) == len(fields))

        pair = distinct_links(refs[:2])
        if pair and a == b and a in {"PASS", "REPAIR", "REJECT"}:
            agreement.append(slot)
        if actions[row["item_id"]] != "PASS" or a != "PASS" or b != "PASS":
            continue
        if audit == "PASS" and distinct_links([*refs, "brief_ref"]):
            cleared.add(slot)
        else:
            pending.append(slot)

    # Keep individual editorial outcomes separate from complete-set acceptance.
    decisions = {r["slot"]: r["set_result"] for r in rows}
    accepted = set()
    for groups in GROUPS.values():
        for group in groups:
            members = set(group.split())
            if members <= cleared and (len(members) == 1 or
                                       all(decisions[s] == "PASS" for s in members)):
                accepted.update(members)
    return dict(denominator=len(slots), missing=sorted(slots.keys() - seen),
                first_pass=len(accepted), agreement=len(agreement), critical_audits=critical,
                audit_or_evidence_pending=pending, not_accepted=sorted(slots.keys() - accepted),
                by_subject={s: sum(slots[k] == s for k in accepted) for s in GROUPS})


if __name__ == "__main__":
    print(json.dumps(summary(Path(sys.argv[1])), indent=2))
