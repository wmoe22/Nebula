"""Report quadratic relatives, allowing scale and sign reflection."""

from collections import defaultdict
from fractions import Fraction as F
from pathlib import Path

from packet import ROOT, read

families = defaultdict(list)


def add(label, triple):
    a, b, c = map(F, triple)
    families[abs(b / a), c / a].append((label, str(b / a)))


for label, row in zip(
    ("R07", "R09", "R10", "R12", "R16", "R17", "source416"),
    [
        (3, -11, 6),
        (2, 3, -35),
        (3, -10, -8),
        (2, -11, 12),
        (3, 7, -6),
        (2, 1, -15),
        (1, -5, -24),
    ],
):
    add(label, row)
for line in (
    Path("work/ged-reference-impact-02/stem-inputs.txt").read_text().splitlines()
):
    author, *rows = line.split()
    for i, row in enumerate(rows[-2:]):
        add("02-" + author + "Q" + str(2 * i + int(author[1]) + 1), row.split(",")[:3])
for line in (ROOT / "inputs.txt").read_text().splitlines():
    author, *rows = line.split()
    for item, row in zip(
        read(ROOT / "authors" / (author + ".json")), rows, strict=True
    ):
        if item["slot"][0] == "Q":
            add("03-" + author + item["slot"], row.rstrip("*").split(","))
for group in families.values():
    if len(group) > 1 and any(x.startswith("03-") for x, _ in group):
        print(group)
