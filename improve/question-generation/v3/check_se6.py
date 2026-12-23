"""Verify the second Science confirmation using the saved learner packets."""
from subprocess import run

from check import ROOT, RUN, check_round, read

FOLDER = RUN.with_name("v3-confirm-02")


def verify(folder):
    bank = check_round(folder)
    review = folder / "review"
    packet = review / "round-1"
    mapping = read(packet / "private-map.json")
    for item in bank.values():
        assert (item["difficulty"], item["expectedSeconds"]) == ("hard", 120)
        assert item["placement"] == "practice" and item["status"] == "draft"
        assert item["format"] == "choice" and item["skill"] == "scientific-evidence"
    # Each row records the forced choice, or the full reader's locked answer.
    for name, letters in read(review / "responses.json").items():
        path = packet if name in ("editor", "reader") else review
        questions = read(path / f"{name}.json")
        assert sorted(q["label"] for q in questions) == sorted(mapping) == sorted(letters)
        matches = []
        for q in questions:
            label = q["label"]
            item = bank[mapping[label]]
            assert sorted(q["choices"]) == sorted(item["choices"])
            if name == "design":
                data = item["prompt"].split("\n\n", 1)[1]
                assert q["prompt"] == "[Study description withheld]\n\n" + data
                assert set(q) == {"format", "prompt", "choices", "label"}
            letter = letters[label]
            assert letter in list("ABCD")
            answer = q["choices"]["ABCD".index(letter)]
            if answer == item["solution"]["answer"]:
                matches.append(label)
        if path == packet:
            assert len(matches) == len(bank)
        print(name, "matched", sorted(matches))
    return bank


if __name__ == "__main__":
    run(["sha256sum", "--check", FOLDER / "verification/frozen.sha256"], cwd=ROOT, check=True)
    originals = verify(FOLDER)
    assert set(originals) == {"ged.science.v3-confirm-02.se6a", "ged.science.v3-confirm-02.se6b"}
    revisions = verify(FOLDER / "repairs")
    assert revisions.keys() == originals.keys()
    final = read(FOLDER / "candidates/batches/practice.json")
    assert final == [dict(q, difficulty="medium") for q in revisions.values()]
    assert len({item["variantGroup"] for item in final}) == 2
    print("Two isolated candidates match the reviewed revisions except for difficulty.")
