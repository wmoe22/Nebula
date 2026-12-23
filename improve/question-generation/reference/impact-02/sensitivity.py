"""Post hoc diagnostics only. Never modify primary outcomes."""
from fractions import Fraction as F

from packet import ROOT, TASKS, read, save


def diagnostics():
    lookup = {(v["author"], v["slot"]): k for k, v in read(ROOT / "mapping.json").items()}
    prior = (1, -5, -24)  # page 416, Q18, rearranged
    out = {}
    for line in (ROOT / "stem-inputs.txt").read_text().splitlines():
        author, *rows = line.split()
        items = {q["slot"]: q for q in read(ROOT / "authors" / (author + ".json"))}
        for task, row in zip(TASKS[int(author[1])::2], rows, strict=True):
            slot = task[:2]
            key = lookup[author, slot]
            if slot.startswith("Q"):
                a, b, c, _ = map(F, row.split(","))
                if (a, abs(b), c) == (prior[0], abs(prior[1]), prior[2]):
                    out[key] = {"overlap": "same" if b == prior[1] else "sign reflection"}
            if slot.startswith("P"):
                f, n, g, m = map(int, row.split(","))
                opts = set(map(F, items[slot]["choices"]))
                grids = [{F(i*g, n*m) for i in range(1, n)}, {F(f*i, n*m) for i in range(1, m)}]
                assert F(f*g, n*m) in opts
                out[key] = {"grid_counts": [len(opts & grid) for grid in grids]}
    save(ROOT / "sensitivity.json", out)
    return out


if __name__ == "__main__":
    print(diagnostics())
