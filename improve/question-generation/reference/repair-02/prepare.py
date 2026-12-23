import json
import random
from pathlib import Path

ROOT = Path("work/ged-reference-repair-02")
OLD = Path("work/ged-reference-impact-02")


def read(p):
    return json.loads(p.read_text())


if __name__ == "__main__":
    rng = random.Random(261215)
    parents = {}
    mapping = read(OLD/"mapping.json")
    rows = read(OLD/"results.json")
    for panel in range(4):
        brief = []
        for q in read(OLD/"blind"/f"{panel}a.json"):
            label = q["label"]
            r, = (r for r in rows if r["label"] == label)
            if r["passed"]:
                continue
            v = mapping[label]
            token = "X"+str(rng.randrange(10000,99999))
            assert token not in parents
            parents[token] = label
            brief.append(dict(slot=token,stem=q["stem"],choices=q["choices"],answer=v["answer"],
                              explanation=v["explanation"],defects=[x["evidence"] for x in r["readers"] if not x["passed"]]))
        rng.shuffle(brief)
        with (ROOT/"authors"/f"F{panel}.txt").open("x") as f:
            f.write("""Give each assigned GED Math item one targeted repair for its recorded defects. Retain its context, skill and text-only four-choice format. Basic calculator allowed. Make only necessary changes, including to numbers where needed. Verify one key, three distinct plausible wrong routes, no trivial shortcut and a sound explanation. No difficulty target. Keep plain numeric choices (integer count, exact probability fraction, or comma-separated root pair). Preserve slot IDs. Write the adjacent .json once as an array in order, objects with slot, stem, choices (four strings), answer (zero-based index), explanation, change (brief private note). No second attempt.\n""")
            f.write(json.dumps(brief,ensure_ascii=False,indent=2))
    assert len(parents)==30
    with (ROOT/"parents.json").open("x") as f:
        json.dump(parents,f,indent=2)
