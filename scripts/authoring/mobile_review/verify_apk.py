"""Check the staged application actually contains the private deck and its page set."""

import json
from pathlib import Path
from zipfile import ZipFile

work = Path(__file__).resolve().parents[3] / "work"
stage = work / "ged-review-mobile"
apk = stage / "build/app/outputs/flutter-apk/app-release.apk"
asset_prefix = "assets/flutter_assets/assets/owner/"
with ZipFile(apk) as archive:
    assert archive.testzip() is None
    data = archive.read(asset_prefix + "deck.json")
    assert data == (stage / "assets/owner/deck.json").read_bytes()
    deck = json.loads(data)
    assert len(deck["cards"]) == 2018
    assert len(deck["tasks"]) == 62
    assert sum(deck["limits"].values()) == 1300
    for book, count in deck["limits"].items():
        for n in range(1, count + 1):
            page = f"pages/{book}-{n}.jpg"
            assert (
                archive.read(asset_prefix + page)
                == (stage / "assets/owner" / page).read_bytes()
            )
    dart = archive.read("lib/arm64-v8a/libapp.so")
    for token in [b"nebula/owner_review", b"assets/owner/deck.json", b"Classify"]:
        assert token in dart, token
    print("Verified private deck, 1,300 page images and owner app entry points.")
