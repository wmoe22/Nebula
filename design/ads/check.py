"""Check the six ad exports and their matching copy in a campaign ZIP."""
import csv
from io import StringIO
from pathlib import Path
from struct import unpack
from zipfile import ZipFile

with ZipFile(Path(__file__).with_name("nebula-ads.zip")) as pack:
    assert pack.testzip() is None
    rows = list(csv.DictReader(StringIO(pack.read("copy.csv").decode("utf-8-sig"))))
    assert [r["ID"] for r in rows] == ["A1", "A2", "B1", "B2", "C1", "C2"]
    assert {r["File"] for r in rows} == {p for p in pack.namelist() if p.endswith(".png")}
    for i, row in enumerate(rows):
        data = pack.read(row["File"])
        assert data.startswith(b"\x89PNG\r\n\x1a\n")
        assert unpack(">II", data[16:24]) == (1080, 1350)
        assert row["File"].startswith(row["ID"])
        assert all(row.values())
        if i % 2:
            assert data != pack.read(rows[i-1]["File"])
            for key in ("Primary text", "Headline", "CTA", "Destination"):
                assert row[key] == rows[i-1][key]
        print(row["ID"], row["File"], "OK")
