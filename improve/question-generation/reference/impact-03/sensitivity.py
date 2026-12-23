"""Post hoc coefficient-integrality check, independent of frozen scores."""

from packet import ROOT, read
from checks import number

for line in (ROOT / "inputs.txt").read_text().splitlines():
    name, *data = line.split()
    for row, raw in zip(read(ROOT / "authors" / (name + ".json")), data, strict=True):
        if row["slot"][0] != "Q":
            continue
        a, b, c = map(int, raw.split(","))
        pairs = [tuple(number(s) for s in pair.split(",")) for pair in row["choices"]]
        sums = sum(-a * (x + y) == b and (a * x * y).denominator == 1 for x, y in pairs)
        products = sum(
            a * x * y == c and (a * (x + y)).denominator == 1 for x, y in pairs
        )
        if 1 in (sums, products):
            print(name + row["slot"], sums, products)
