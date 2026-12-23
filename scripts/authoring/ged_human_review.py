"""Prepare isolated review packets for the latest V1 candidates, preserving originals."""
import sys
import argparse
import csv
import hashlib
import json
from pathlib import Path
from shutil import copyfile
from tempfile import TemporaryDirectory

# Support direct execution through the original CLI path.
if not __package__:
    sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from scripts.authoring.ged_blind_packet import build
from scripts.benchmarking.ged_quality import BASE, V1, verify

REPLACEMENTS = {
    "ged.math.number-operations.bike-tune-up-member-price": "ged.math.signed-score-net-change-no5",
}


def candidates():
    verify()
    with (V1 / "ratings.csv").open() as stream:
        for row in csv.DictReader(stream):
            run = (BASE / row["source"]).parent
            repair = row["first_pass"] == "repair"
            source = run / ("repairs/bank/batches/attempt-1.json" if repair else "bank/batches/submission.json")
            key = REPLACEMENTS.get(row["item_id"], row["item_id"])
            item, = [q for q in json.loads(source.read_text()) if q["id"] == key]
            if item["skill"] != row["skill"] or item["subject"] != row["subject"]:
                raise ValueError(f"Wrong replacement for {key}")
            digest = hashlib.sha256(json.dumps(item, sort_keys=True).encode())
            if item.get("figure"):
                digest.update((source.parents[1] / "media" / item["figure"]["file"]).read_bytes())
            yield row, source, item, digest.hexdigest()


def prepare(output):
    output.mkdir(exist_ok=False)
    groups = {}
    with TemporaryDirectory() as temp:
        for row, source, item, digest in candidates():
            group = source.relative_to(BASE).parts[3]
            bank = Path(temp) / group
            (bank / "batches").mkdir(parents=True, exist_ok=True)
            if item.get("figure"):
                media = bank / "media"
                media.mkdir(exist_ok=True)
                name = item["figure"]["file"]
                copyfile(source.parents[1] / "media" / name, media / name)
            groups.setdefault(group, []).append((row, source, item, digest))
        with (output / "private-review.csv").open("x") as stream:
            writer = csv.writer(stream)
            writer.writerow("family label original_id item_id source revision_sha256 reviewer date independent_response decision reason".split())
            for group, rows in groups.items():
                bank = Path(temp) / group
                (bank / "batches/items.json").write_text(json.dumps([r[2] for r in rows]))
                build(bank, output / group)
                mapping = json.loads((output / group / "private-map.json").read_text())
                labels = {key: label for label, key in mapping.items()}
                for row, source, item, digest in rows:
                    writer.writerow([group, labels[item["id"]], row["item_id"], item["id"],
                                     source.relative_to(BASE), digest] + [""] * 5)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    prepare(parser.parse_args().output)
