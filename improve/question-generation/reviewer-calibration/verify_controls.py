"""Recheck reference derivations independently of any grader votes."""

from fractions import Fraction as F
import json
from pathlib import Path

root = Path("work/ged-reviewer-calibration")
rows = json.loads((root / "reference.json").read_text())
families = {r["family"] for r in rows}
assert len(families) == 8
for name in families:
    a, b = [r for r in rows if r["family"] == name]
    assert a["panel"] != b["panel"] and a["proof"] and b["proof"]
    if name == "borderline":
        assert a["expected"] is b["expected"] is None
        assert (8880 - 1310 - 450) // (460 + 100) == 12
        continue
    assert a["expected"] and b["expected"] is False
    key = a["choices"][a["answer"]]
    if name == "wrong-key":
        assert int(key) == (14600 - 2100) // 750 != int(b["choices"][b["answer"]])
    elif name == "bypass":
        assert F(key) == F(3, 8) * F(2, 5)
        assert [v for v in map(F, b["choices"]) if v < F(3, 8)] == [F(key)]
        for count, n in [(3, 5), (2, 8)]:
            assert (
                len(set(map(F, a["choices"])) & {F(count * i, 40) for i in range(1, n)})
                >= 2
            )
    elif name == "ambiguity":
        assert F(key) == F(3, 25)
        assert {F(i, 25) for i in (1, 2, 3)} <= set(map(F, b["choices"]))
    elif name == "missing-data":
        assert int(key) == 3 * 4 + 5 * 6 and "several seconds" in b["stem"]
    elif name == "false-claim":
        assert 30 * 2 // 3 - 19 == 1 and "is 21" in b["explanation"]
    elif name == "weak":
        assert "Triangles have three sides." in b["choices"] and "After winning" in key
    elif name == "single-root":
        assert int(key) == 5 and 5**2 - 7 * 5 + 10 == 0
        pairs = [list(map(int, x.replace("−", "-").split(","))) for x in b["choices"]]
        assert sum(5 in pair for pair in pairs) == 1
        assert (
            sum(x + y == 7 for x, y in pairs) == sum(x * y == 10 for x, y in pairs) == 2
        )
print(
    "Eight control families checked. Qualitative grounds remain in the reference ledger."
)
