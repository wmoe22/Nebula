"""Report separate measured artifacts, never convert bytes to dollars."""

import json
from packet import ROOT, ARMS, read

A = ROOT / "authors"
for arm in ARMS:
    totals = [0] * 4
    for i in range(2):
        base = A / f"{arm}{i}"
        result, prompt, plan = [
            base.with_suffix(s) for s in (".json", ".txt", ".plan.json")
        ]
        rows = read(result)
        assert len(rows) == 6
        if arm in "CD":
            assert plan.stat().st_mtime < result.stat().st_mtime
            assert {q["slot"] for q in read(plan)} == {q["slot"] for q in rows}
        notes = 0
        if arm in "BD":
            for q in rows:
                assert set(q["errors"]) == set(q["choices"]) - {
                    q["choices"][q["answer"]]
                }
                notes += len(
                    json.dumps(
                        q["errors"], ensure_ascii=False, separators=(",", ":")
                    ).encode()
                )
        sizes = [
            prompt.stat().st_size,
            result.stat().st_size,
            plan.stat().st_size if plan.exists() else 0,
            notes,
        ]
        totals = [a + b for a, b in zip(totals, sizes)]
        print(
            base.name,
            *sizes,
            "plan lead",
            round(result.stat().st_mtime - plan.stat().st_mtime, 1)
            if plan.exists()
            else "-",
        )
    print(arm, totals)
