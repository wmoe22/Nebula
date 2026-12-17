"""Check Flutter native libraries and private file exclusions in a release APK or AAB."""

import argparse
from pathlib import Path
from zipfile import ZipFile

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("artifacts", nargs="+", type=Path)
args = parser.parse_args()
errors = []
for path in args.artifacts:
    with ZipFile(path) as archive:
        prefix = "base/" if path.suffix == ".aab" else ""
        names = {name.removeprefix(prefix) for name in archive.namelist()}
        abis = {
            name.split("/")[1]
            for name in names
            if name.startswith("lib/") and name.endswith(".so")
        }
        if "arm64-v8a" not in abis:
            errors.append(f"{path.name} lacks ARM64 support")
        for abi in sorted(abis):
            for library in ("libapp.so", "libflutter.so"):
                if f"lib/{abi}/{library}" not in names:
                    errors.append(f"{path.name} advertises {abi} without {library}")
        for name in sorted(names):
            if name.startswith(
                (
                    "assets/flutter_assets/assets/owner/",
                    "assets/flutter_assets/assets/ged/practice_sets.json",
                )
            ) or name.endswith(
                ("key.properties", ".jks", ".keystore", "keystore.base64")
            ):
                errors.append(f"{path.name} includes {name}")
        print(f"{path.name} architectures: {', '.join(sorted(abis))}")

if errors:
    raise SystemExit("\n".join(errors))
print("Flutter libraries and file exclusions passed.")
