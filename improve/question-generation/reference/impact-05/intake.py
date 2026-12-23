"""Validate untouched author bytes and serialize only well-defined objects."""

from pathlib import Path
import json
import hashlib
import csv
import re

D = Path(__file__).resolve().parent
B = Path("work/ged-impact-05")
C = Path("work/ged-repair-05")
OLD = Path("work/ged-reference-impact-04")
FIELDS = "slot stem choices answer explanation".split()


def sha(b):
    return hashlib.sha256(b).hexdigest()


def save(p, value):
    data = (json.dumps(value, ensure_ascii=False, indent=2) + "\n").encode()
    if p.exists():
        assert p.read_bytes() == data, p
    else:
        with p.open("xb") as f:
            f.write(data)


def read(p):
    return json.loads(p.read_bytes())


def unique(pairs):
    if len(dict(pairs)) != len(pairs):
        raise ValueError("duplicate key")
    return dict(pairs)


def lock(root, name, paths):
    save(root / (name + ".lock"), {str(p): sha(p.read_bytes()) for p in sorted(paths)})


def validate(q):
    if type(q) is not dict or set(q) != set(FIELDS):
        raise ValueError("fields")
    if type(q["answer"]) is not int or q["answer"] not in range(4):
        raise ValueError("key")
    opts = q["choices"]
    if type(opts) is not list or len(opts) != 4:
        raise ValueError("options")
    for t in [q["slot"], q["stem"], q["explanation"], *opts]:
        if type(t) is not str or not t.strip():
            raise ValueError("text")
        t.encode()
        if re.search(r"[\x00-\x08\x0b\x0c\x0e-\x1f]", t):
            raise ValueError("control")
    if len({" ".join(t.casefold().split()) for t in opts}) != 4:
        raise ValueError("duplicate choice")
    assert json.loads(json.dumps(q, ensure_ascii=False)) == q


def intake(raw, expected):
    out = dict(sha256=sha(raw), errors=[], fixed=[], valid={}, raw=[], missing=[])
    entries = {}
    try:
        text = raw.decode()
        # Establish array boundaries without accepting partial documents.
        parsed = json.loads(text, strict=False)
        if type(parsed) is not list:
            raise ValueError("array")
        pos = text.index("[") + 1
        for n in range(len(parsed)):
            while text[pos] in " \n\t\r,":
                pos += 1
            _, end = json.JSONDecoder(strict=False).raw_decode(text, pos)
            part = text[pos:end]
            pos = end
            try:
                q = json.loads(part, strict=False, object_pairs_hook=unique)
                slot = q.get("slot") if type(q) is dict else None
                if slot not in expected:
                    raise ValueError("unexpected slot")
                entries.setdefault(slot, []).append((q, part))
            except ValueError as e:
                out["errors"].append([n, str(e)])
        if out["errors"]:
            raise ValueError("ambiguous batch membership")
        for slot, rows in entries.items():
            try:
                if len(rows) != 1:
                    raise ValueError("duplicate ID")
                q, part = rows[0]
                validate(q)
                try:
                    json.loads(part, object_pairs_hook=unique)
                except json.JSONDecodeError as e:
                    out["errors"].append([slot, str(e)])
                    out["fixed"].append(
                        dict(
                            slot=slot,
                            before=sha(part.encode()),
                            after=sha(json.dumps(q, ensure_ascii=False).encode()),
                        )
                    )
                else:
                    out["raw"].append(slot)
                out["valid"][slot] = q
            except ValueError as e:
                out["errors"].append([slot, str(e)])
    except (ValueError, IndexError) as e:
        out["errors"].append(["batch", str(e)])
    out["missing"] = sorted(set(expected) - out["valid"].keys())
    return out


def replay():
    old = read(OLD / "results.json")
    decisions = {
        r["id"]: r
        for r in csv.DictReader(
            (D.parent / "impact-04/decisions.csv").read_text().splitlines()
        )
    }
    assert len(old) == len(decisions) == 96
    out = {}
    for f in sorted((OLD / "authors").glob("*.json")):
        selected = {k: v for k, v in old.items() if v["context"] == f.stem}
        report = intake(f.read_bytes(), [v["slot"] for v in selected.values()])
        assert len(report["valid"]) == 8
        for k, v in selected.items():
            q = report["valid"][v["slot"]]
            assert q == {t: v[t] for t in FIELDS}
            packet = read(OLD / "blind" / f"{v['panel']}a.json")
            learner = next(x for x in packet if x["id"] == k)
            assert learner["stem"] == q["stem"] and learner["choices"] == [
                q["choices"][j] for j in v["perm"]
            ]
            assert v["perm"][v["key"]] == q["answer"]
            a = decisions[k]
            raw = v["slot"] in report["raw"]
            editorial = all(t["passed"] for t in v["votes"])
            assert raw == ("format" not in a["automatic"]) and editorial == (
                a["pass_a"] == a["pass_b"] == "1"
            )
            assert (raw and editorial) == v["passed"] == bool(int(a["pass"]))
            out[k] = dict(
                item=q,
                raw=raw,
                editorial=editorial,
                original=v["passed"],
                source=f.stem,
            )
        save(C / (f.stem + ".validation.json"), report)
    assert [
        sum(v[t] for v in out.values()) for t in ["raw", "editorial", "original"]
    ] == [87, 74, 68]
    save(C / "copies.json", out)
    return out


if __name__ == "__main__":
    replay()
