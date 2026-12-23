"""Check the archived Science confirmation from any working directory."""
import csv
import json
from pathlib import Path
from subprocess import run

ROOT = Path(__file__).resolve().parents[3]
RUN = ROOT / "questionbank/ged_original/pilots/sci-scientific-evidence/runs/v3-confirm-01"


def read(path):
    return json.loads(path.read_text())


def check_round(folder):
    review = folder / "review"
    packet = review / "round-1"
    mapping = read(packet / "private-map.json")
    items = read(folder / "bank/batches/submission.json")
    bank = {q["id"]: q for q in items}
    assert len(items) == len(mapping) == len(bank)
    assert set(mapping.values()) == set(bank)
    with (review / "ratings.csv").open() as stream:
        rows = list(csv.DictReader(stream))
    assert sorted(r["item_id"] for r in rows) == sorted(bank)
    for path in [packet / "learner/questions.json", *packet.glob("*.json")]:
        if path.name == "private-map.json":
            continue
        questions = read(path)
        assert sorted(q["label"] for q in questions) == sorted(mapping)
        for q in questions:
            original = bank[mapping[q["label"]]]
            expected = {"label": q["label"], "choices": sorted(original["choices"])}
            for key in ("format", "passage", "prompt"):
                if original.get(key) is not None:
                    expected[key] = original[key]
            assert dict(q, choices=sorted(q["choices"])) == expected, path
    for mode in ("first", "second", "neither"):
        masked = read(review / f"{mode}.json")
        targets = [label for label, key in mapping.items()
                   if ".se6" in key or (".se5" in key and mode == "neither")]
        assert sorted(q["label"] for q in masked) == sorted(targets)
        for q in masked:
            item = bank[mapping[q["label"]]]
            parts = item["prompt"].split("\n\n")
            if mode != "first":
                parts[1] = "[withheld]"
            if mode != "second" and ".se6" in item["id"]:
                parts[2] = "[withheld]"
            assert q["prompt"] == "\n\n".join(parts)
            assert sorted(q["choices"]) == sorted(item["choices"])
            assert set(q) == {"label", "prompt", "format", "choices"}
    print(folder.name, len(bank), "items matched to full packets and ratings")
    return bank


if __name__ == "__main__":
    run(["sha256sum", "--check", RUN / "verification/frozen.sha256"], cwd=ROOT, check=True)
    originals = check_round(RUN)
    assert [k.rsplit(".", 1)[1] for k in originals] == [
        "se4a", "se4b", "se5a", "se5b", "se6a", "se6b"
    ]
    for key, item in originals.items():
        target = ("hard", 120) if ".se6" in key else ("medium", 90)
        assert (item["difficulty"], item["expectedSeconds"]) == target
        assert item["format"] == "choice" and item["skill"] == "scientific-evidence"
        assert item["placement"] == "practice" and item["status"] == "draft"
    repaired = check_round(RUN / "repairs")
    clarified = check_round(RUN / "retry-2")
    assert set(repaired) == {k for k in originals if k.endswith(("se5b", "se6a", "se6b"))}
    assert list(clarified) == [k for k in originals if k.endswith("se5b")]
    # Transcribed from the locked full solves. Letters are packet-specific.
    for folder, bank, names in [
        (RUN, originals, {"reader": "CDCABC", "editor": "BBBCBC"}),
        (RUN / "repairs", repaired, {"check": "CAB"}),
        (RUN / "retry-2", clarified, {"last": "A"}),
    ]:
        packet = folder / "review/round-1"
        mapping = read(packet / "private-map.json")
        for name, letters in names.items():
            questions = sorted(read(packet / f"{name}.json"), key=lambda q: q["label"])
            for question, letter in zip(questions, letters, strict=True):
                key = mapping[question["label"]]
                answer = question["choices"]["ABCD".index(letter)]
                assert answer == bank[key]["solution"]["answer"], (name, key)
    selected = originals | repaired | clarified
    final = read(RUN / "practice-review/batches/practice.json")
    assert len(final) == len({q["variantGroup"] for q in final}) == 6
    assert [q["id"] for q in final] == list(originals)
    for q in final:
        key = q["id"]
        level = "medium" if ".se6" in key else "easy"
        assert q == dict(selected[key], difficulty=level)
    print("Full answers verified by text. Six practice drafts differ only in difficulty.")
    candidates = read(RUN / "candidates/batches/practice.json")
    assert candidates == [q for q in final if not q["id"].endswith("se5b")]
    print("Five candidates. SE5B remains separate.")
