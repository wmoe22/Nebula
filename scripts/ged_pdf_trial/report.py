"""Reconcile locally. The model never receives the reference texts."""

from collections import Counter, defaultdict
import json
import re
from .loop import DEST, save
from .sample import OUT, digest
from .compare import scoped_markdown, COMMIT


def normalize(text):
    # Retain math operators, spacing between numbers, punctuation and case.
    return " ".join(text.split())


def contained(s, source):
    return (
        bool(s)
        and re.search(r"(?<![\w./+-])" + re.escape(s) + r"(?![\w/+\-]|\.\d)", source)
        is not None
    )


def classify(job, pair, old, markdown):
    n = job["number"]
    if len(pair) != 2 or any(
        not isinstance(r, dict)
        or r.get("unclear") is not False
        or r.get("number") != n
        or not isinstance(r.get("text"), str)
        for r in pair
    ):
        return {"state": "review", "reason": "invalid or uncertain reading"}
    s = normalize(pair[0]["text"])
    if not s or s != normalize(pair[1]["text"]):
        return {"state": "review", "reason": "different or empty readings"}
    native = normalize(re.sub(r"^\s*\d+\.\s*", "", job["native"]))
    match = contained(s, markdown)
    prior = any(normalize(q.get("stem") or "") == s for q in old)
    evidence = dict(
        text=s,
        native_exact=bool(native and native == s),
        markdown_contains=match,
        prior_stem_exact=prior,
    )
    if not n:
        return dict(
            **evidence, state="review", reason="diagram needs visual verification"
        )
    if job["page"] == "Language-94":
        return dict(
            **evidence, state="review", reason="repeated numbers or partial question"
        )
    if native and native != s:
        return dict(**evidence, state="review", reason="native text conflict")
    if not native and not match:
        return dict(**evidence, state="review", reason="no independent text match")
    return dict(
        **evidence,
        state="candidate",
        reason="exact native line" if native else "Markdown substring only",
    )


def main():
    sample = json.loads((OUT / "sample.json").read_text())
    md = scoped_markdown(sample)
    baseline = {
        r["key"]: r for r in json.loads((OUT / "comparison.json").read_text())["pages"]
    }
    jobs = json.loads((DEST / "plan.json").read_text())
    records = []
    totals = Counter()
    groups = defaultdict(Counter)
    rounds = defaultdict(Counter)
    for label, j in jobs.items():
        key = j["page"]
        p = baseline[key]
        if (
            digest(json.dumps(p, sort_keys=True).encode()) != j["baseline"]
            or digest((DEST / (label + ".jpg")).read_bytes()) != j["sha"]
        ):
            raise ValueError(label)
        old = [q for q in p["extraction"]["questions"] if str(q["id"]) == j["number"]]
        lines = md[key]
        scope = normalize(" ".join(row[2] for row in lines))
        history = []
        result = {"state": "review", "reason": "unread"}
        for i, path in enumerate(sorted(DEST.glob(label + ".?.json"))):
            if path.name != f"{label}.{i}.json" or i > 3:
                raise ValueError(label)
            raw = json.loads(path.read_text())
            if raw["sha"] != j["sha"]:
                raise ValueError(label)
            result = classify(j, raw["pair"], old, scope)
            history.append(dict(attempt=i, checkpoint=path.name, **result))
            rounds[i]["attempts"] += 1
            rounds[i]["matched"] += int("text" in result)
            rounds[i]["candidates"] += int(result["state"] == "candidate")
        group = key if j["number"] else "graphics"
        for c in (groups[group], totals):
            c["targets"] += 1
            c["read"] += bool(history)
            c["matched"] += "text" in result
            c["prior_number_present"] += bool(old)
            c["prior_stem_exact"] += result.get("prior_stem_exact", False)
            c["native_exact"] += result.get("native_exact", False)
            c["markdown_contains"] += result.get("markdown_contains", False)
            c[result["state"]] += 1
        records.append(
            dict(
                key=label,
                source=sample[key],
                crop=label + ".jpg",
                region=j,
                markdown_commit=COMMIT,
                markdown_lines=[row[:2] for row in lines],
                prior=old,
                history=history,
                decision=result,
            )
        )
    report = dict(totals=totals, groups=groups, rounds=rounds, records=records)
    save(DEST / "review.json", report)
    save(
        DEST / "candidates.json",
        [r for r in records if r["decision"]["state"] == "candidate"],
    )
    print(json.dumps(dict(totals=totals, rounds=rounds)))


if __name__ == "__main__":
    main()
