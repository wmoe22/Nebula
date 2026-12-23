"""Compare Qwen's four pilot packets with manually located question stems."""

from .runner import BANK, OUT, chunks, digest, identify, validate, save
import json
from .local import stem_candidates

# Only actual stems count here. Some files have standalone labels above the stem.
EXPECTED = {
    "Language": (
        "75dac165ecc5e4f18c180f6743a602b55ed81959012e651706d27010d2796190",
        [33, 40, 47, 54, 61],
    ),
    "Math": (
        "d0e66734c1cf1005a65a53a1dc9cd3f001cf52b08014a1a8d136981e09c5a9a3",
        [26, 36, 47, 63, 83, 95, 114, 132, 143, 160, 189, 201],
    ),
    "Science": (
        "0961ca9c746227aea72a7b3fb0402d4cac77fa2e16ed6624f16e371abbd71fe1",
        [27, 41, 65, 79, 99, 113],
    ),
    "Social Studies": (
        "0c836817516b23416f30f3d49d3ec31655114c7fc6b80f0fec616b49fe8503ff",
        [19, 32, 45, 54],
    ),
}


def main():
    results = {}
    for subject, (sha, stems) in EXPECTED.items():
        path = BANK / (subject + " Questions") / "Pretest.md"
        raw = path.read_bytes()
        if digest(raw) != sha:
            raise ValueError(f"Recheck locations for {subject} before comparing")
        lines = raw.decode().splitlines(True)
        a, b = next(chunks(lines))
        _, meta, _, checkpoint = identify((path, sha, lines, a, b), pilot=True)
        if not checkpoint.exists():
            raise SystemExit(f"No pilot response for {subject}")
        data = json.loads(checkpoint.read_text())
        if data["meta"] != meta or "events" not in data:
            raise SystemExit(f"Invalid pilot response for {subject}")
        events = validate(json.dumps({"events": data["events"]}), lines, a, b)
        found = {e["line"] for e in events if e["kind"] == "question_start"}
        expected = set(stems)
        results[subject] = dict(
            local_matches=len(set(stem_candidates(lines[:b])) & expected),
            local_extra=sorted(set(stem_candidates(lines[:b])) - expected),
            matches=len(found & expected),
            expected=len(expected),
            missed=sorted(expected - found),
            extra=sorted(found - expected),
        )
        print(subject, results[subject])
    save(OUT / "pilot-comparison.json", results)


if __name__ == "__main__":
    main()
