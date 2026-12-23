"""Build shuffled probes or check saved V3 Math, Reading and Social Studies evidence."""
import csv
import json
import random
import sys
from pathlib import Path
from subprocess import run

ROOT = Path(__file__).resolve().parents[3]
PILOTS = ROOT / "questionbank/ged_original/pilots"
FAMILIES = {"math-data-and-probability": ("dp4", "dp6"),
            "lan-reading-evidence": ("re5", "re6"),
            "social-source-analysis": ("sa4", "sa6")}


def read(path):
    return json.loads(path.read_text())


def project(q, mode):
    out = q.copy()
    if mode == "none":
        out.pop("passage")
    elif mode == "labels":
        out["passage"] = "\n\n".join(s.splitlines()[0] for s in q["passage"].split("\n\n"))
    elif mode in ("first", "second"):
        first, second = q["passage"].split("\n\n")
        out["passage"] = first if mode == "first" else second
    out["choices"] = sorted(q["choices"])
    return out


def packets(folder, create=False):
    review = folder / "review"
    packet = review / "round-1"
    mapping = read(packet / "private-map.json")
    bank = {q["id"]: q for q in read(folder / "bank/batches/submission.json")}
    learner = read(packet / "learner/questions.json")
    assert sorted(mapping.values()) == sorted(bank)
    assert sorted(q["label"] for q in learner) == sorted(mapping)
    for q in learner:
        item = bank[mapping[q["label"]]]
        assert q == dict(label=q["label"], **{k: item[k] for k in
                         ("passage", "prompt", "format", "choices") if item.get(k) is not None})
        hard = item["id"].endswith(("6a", "6b"))
        assert (item["difficulty"], item["expectedSeconds"]) == (
            ("hard", 120) if hard else ("medium", 90))
        assert item["status"] == "draft" and item["placement"] == "practice"
        assert item["format"] == ("short" if ".dp4" in item["id"] else "choice")
    subject = next(iter(bank.values()))["subject"]
    modes = ["full"]
    if subject != "math":
        modes += ["none", "first", "second"]
    if subject == "socialStudies":
        modes.append("labels")
    rng = random.SystemRandom()
    for mode in modes:
        expected = {q["label"]: project(q, mode) for q in learner
                    if mode not in ("first", "second") or mapping[q["label"]].endswith(("6a", "6b"))}
        if not expected:
            continue
        path = review / (mode + ".json")
        if create:
            data = list(expected.values())
            rng.shuffle(data)
            for q in data:
                rng.shuffle(q["choices"])
            with path.open("x") as stream:
                json.dump(data, stream, ensure_ascii=False, indent=2)
                stream.write("\n")
        else:
            data = read(path)
            assert sorted(q["label"] for q in data) == sorted(expected)
            for q in data:
                assert dict(q, choices=sorted(q["choices"])) == expected[q["label"]]
            assert (review / (mode + ".md")).stat().st_size > 0
            if mode != "full":
                guesses = read(review / "guesses.json")[mode]
                assert sorted(guesses) == sorted(expected)
                hits = []
                for q in data:
                    key = mapping[q["label"]]
                    guess = q["choices"]["ABCD".index(guesses[q["label"]])]
                    if guess == bank[key]["solution"]["answer"]:
                        hits.append(key.split(".")[-1])
                print(subject, folder.name, mode, "guesses matching key", sorted(hits))
    if not create:
        with (review / "ratings.csv").open() as stream:
            rows = list(csv.DictReader(stream))
        assert sorted(row["item_id"] for row in rows) == sorted(bank)
        answers = read(review / "answers.json")
        assert sorted(answers) == sorted(mapping)
        for q in read(review / "full.json"):
            label = q["label"]
            key = bank[mapping[label]]["solution"]["answer"]
            response = answers[label]
            if q["choices"]:
                response = q["choices"]["ABCD".index(response)]
            assert response == key, (folder, label, response, key)
    return bank


def verified_round(folder):
    run(["sha256sum", "--check", "--quiet", folder / "verification/frozen.sha256"],
        cwd=ROOT, check=True)
    bank = packets(folder)
    with (folder / "review/ratings.csv").open() as stream:
        approved = {row["item_id"] for row in csv.DictReader(stream)
                    if row["first_pass"] == "pass" and row["critical"] == "none"}
    return bank, approved


if __name__ == "__main__":
    if len(sys.argv) > 1:
        packets(Path(sys.argv[1]), create=True)
    else:
        for family, slots in FAMILIES.items():
            folder = PILOTS / family / "runs/v3-confirm-01"
            originals, approved = verified_round(folder)
            assert [key.split(".")[-1] for key in originals] == [s+t for s in slots for t in "ab"]
            selected = originals.copy()
            for retry in ("repairs", "retry-2"):
                if (folder / retry).exists():
                    changes, accepted = verified_round(folder / retry)
                    assert not approved.intersection(changes)
                    approved.update(accepted)
                    assert changes.keys() <= originals.keys()
                    selected.update(changes)
            candidates = read(folder / "candidates/batches/practice.json")
            assert sorted(q["id"] for q in candidates) == sorted(approved)
            assert len({q["variantGroup"] for q in candidates}) == len(candidates)
            for q in candidates:
                slot = q["id"].split(".")[-1]
                level = "easy" if slot in {"dp4a", "sa6a"} else "medium"
                assert q == dict(selected[q["id"]], difficulty=level)
            for version in (folder, folder / "repairs", folder / "retry-2", folder / "candidates"):
                if version.exists():
                    logs = version if version.name == "candidates" else version / "verification"
                    assert "All tests passed!" in (logs / "widget.txt").read_text()
            print(family, len(originals), "originals verified,", len(candidates), "candidates")
