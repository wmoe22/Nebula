"""Post-comparison check for a unique option sum or product. Leave all votes intact."""
from fractions import Fraction as F

from packet import ROOT, read, save


def check_pairs(choices, answer):
    pairs = [tuple(F(t.strip()) for t in choice.replace("−", "-").split(",")) for choice in choices]
    sums = [x + y for x, y in pairs]
    products = [x * y for x, y in pairs]
    return dict(same_sum=sums.count(sums[answer]), same_product=products.count(products[answer]))


if __name__ == "__main__":
    output = {}
    for row in read(ROOT / "results.json"):
        if row["slot"][0] != "Q":
            continue
        items = read(ROOT / "authors" / (row["author"] + ".json"))
        item, = (q for q in items if q["slot"] == row["slot"])
        result = check_pairs(item["choices"], item["answer"])
        output[row["label"]] = result
        if row["passed"] and 1 in result.values():
            print("Accepted with unique sum or product", row["label"], result)
    save(ROOT / "root-check.json", output)
