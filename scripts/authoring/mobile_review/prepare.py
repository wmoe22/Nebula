"""Stage the private Android build under work/ without changing learner assets."""

import csv
import hashlib
import html
import json
import re
import shutil
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
SOURCE = ROOT / "work/ged-coverage"
STAGE = ROOT / "work/ged-review-mobile"
APP = ROOT / "mobile"


def plain(s):
    for tag, chars in [("sup", "⁰¹²³⁴⁵⁶⁷⁸⁹⁺⁻"), ("sub", "₀₁₂₃₄₅₆₇₈₉₊₋")]:
        table = str.maketrans("0123456789+-", chars)
        s = re.sub(f"<{tag}>(.*?)</{tag}>", lambda m: m[1].translate(table), s)
    s = re.sub(r"</(?:p|li|h[1-6]|tr|pre)>", "\n", s)
    s = re.sub(r"</t[dh]>", "   ", s)
    return html.unescape(re.sub("<[^>]*>", "", s)).strip()


def prepare_assets(dest):
    rows = json.loads((SOURCE / "classified-data.js").read_text().split("=", 1)[1][:-1])
    descriptions = dict(
        re.findall(r'"?(\d\d)"?:\s*"([^"]+)"', (SOURCE / "skill-guide.js").read_text())
    )
    with (SOURCE / "counts.csv").open() as f:
        tasks = {
            r["task"]: {
                "name": r["operation"],
                "subject": r["subject"],
                "guide": descriptions[r["task"]],
            }
            for r in csv.DictReader(f)
        }
    if (
        len(tasks) != 62
        or len(rows) != 2018
        or len({r["id"] for r in rows}) != len(rows)
    ):
        raise ValueError("Unexpected task or reference inventory")
    pages = dest / "pages"
    pages.mkdir(exist_ok=True, parents=True)
    limits = {}
    for book in sorted({r["book"] for r in rows}):
        pdf = ROOT / f"keep/chunks of original in pdf/GED {book}.pdf"
        info = subprocess.check_output(["pdfinfo", str(pdf)], text=True)
        count = int(re.search(r"Pages:\s+(\d+)", info)[1])
        limits[book] = count
        for n in range(1, count + 1):
            name = f"{book}-{n}.jpg"
            target = pages / name
            preview = SOURCE / "review-pages" / name
            if preview.exists():
                shutil.copyfile(preview, target)
            else:
                subprocess.run(
                    [
                        "pdftoppm",
                        "-jpeg",
                        "-scale-to",
                        "1650",
                        "-singlefile",
                        "-f",
                        str(n),
                        "-l",
                        str(n),
                        str(pdf),
                        str(target.with_suffix("")),
                    ],
                    check=True,
                )
            if target.stat().st_size < 100:
                raise ValueError(name)
    order = ["Full test", "Pretest", "Exercises", "Worked", "Formats"]
    cards = []
    for r in sorted(rows, key=lambda row: order.index(row["source"])):
        assert r["status"] == "match" and tasks[r["task"]]["subject"] == r["subject"]
        card = {
            k: r[k]
            for k in (
                "id",
                "task",
                "file",
                "line",
                "part",
                "subject",
                "source",
                "section",
                "reason",
                "book",
                "page",
            )
        }
        card.update(
            {k: plain(r[k]) for k in ("question", "passage", "before", "after")}
        )
        assert card["question"] and 1 <= card["page"] <= limits[card["book"]]
        cards.append(card)
    payload = json.dumps(
        dict(tasks=tasks, cards=cards, limits=limits), ensure_ascii=False
    )
    digest = hashlib.sha256(payload.encode()).hexdigest()
    (dest / "deck.json").write_text(
        json.dumps(
            dict(revision=digest, tasks=tasks, cards=cards, limits=limits),
            ensure_ascii=False,
        )
    )
    print(len(cards), "cards", sum(limits.values()), "pages", digest)


def replace(path, old, new):
    s = path.read_text()
    if s.count(old) != 1:
        raise ValueError(f"Unexpected template in {path}")
    path.write_text(s.replace(old, new))


def stage():
    STAGE.mkdir(parents=True, exist_ok=True)
    for d in ["android", "assets", "lib"]:
        shutil.copytree(
            APP / d,
            STAGE / d,
            dirs_exist_ok=True,
            ignore=shutil.ignore_patterns(
                "build", ".gradle", ".kotlin", "key.properties", "*.jks", "*.keystore"
            ),
        )
    for f in ["pubspec.yaml", "pubspec.lock", "analysis_options.yaml"]:
        shutil.copyfile(APP / f, STAGE / f)
    # Exclude device-test registration from the staged release.
    replace(STAGE / "pubspec.yaml", "  integration_test:\n    sdk: flutter\n", "")
    replace(
        STAGE / "pubspec.yaml",
        "  assets:\n",
        "  assets:\n    - assets/owner/deck.json\n    - assets/owner/pages/\n",
    )
    replace(
        STAGE / "android/app/build.gradle.kts",
        'applicationId = "com.jlptn5my.jlpt_n5_mobile"',
        'applicationId = "com.jlptn5my.jlpt_n5_mobile.owner"',
    )
    main = STAGE / "android/app/src/main"
    replace(
        main / "AndroidManifest.xml",
        'android:label="GED Prep"',
        'android:label="GED Review" android:allowBackup="false"',
    )
    replace(
        main / "AndroidManifest.xml",
        'android:name=".MainActivity"',
        'android:name="com.jlptn5my.jlpt_n5_mobile.MainActivity"',
    )
    shutil.copyfile(
        Path(__file__).with_name("MainActivity.kt"),
        main / "kotlin/com/jlptn5my/jlpt_n5_mobile/MainActivity.kt",
    )
    prepare_assets(STAGE / "assets/owner")


if __name__ == "__main__":
    stage()
