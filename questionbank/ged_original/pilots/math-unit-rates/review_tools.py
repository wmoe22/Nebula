"""Create key-free packets and run the repository's short-answer grader."""
import argparse
from datetime import datetime, timezone
import json
from pathlib import Path
from shutil import copyfile
import subprocess
from tempfile import TemporaryDirectory

PILOT = Path(__file__).resolve().parent
ROOT = PILOT.parents[3]
SLOTS = "C1 C2 C3 C4 P1 P2 P3 P4 I1 I2 I3 I4".split()
RUNS = ("v0.1-baseline", "v0.2-development", "v0.3-a", "v0.3-b")


def read(path):
    return json.loads(path.read_text())


def write(path, data):
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n")


def packet(run_name, run):
    report = run / "review"
    blind = report / "blind"
    blind.mkdir(parents=True, exist_ok=True)
    anchors = read(PILOT / "benchmark-private/anchors.json")["slots"]
    items = {row["id"]: row for row in read(run / "bank/batches/submission.json")}
    slot_map = {
        entry["slot"]: entry["itemId"] for entry in read(run / "author-notes.json")
    }
    key_free = {}
    order = {}
    for i, slot in enumerate(SLOTS):
        row = items.get(slot_map.get(slot))
        if row is None:
            key_free[slot] = {"missingDraft": True}
            continue
        anchor = anchors[slot]
        is_matched = "id" in anchor
        draft_index = 1 + (int(is_matched) * ((i + RUNS.index(run_name)) % 2))
        label = f"Item {draft_index}"
        order[slot] = label
        presentation = {
            "prompt": row["prompt"], "passage": row.get("passage"),
            "choices": row["choices"], "response": row["format"],
        }
        if figure := row.get("figure"):
            filename = f"{slot}-{draft_index}.png"
            copyfile(run / "bank/media" / figure["file"], blind / filename)
            presentation.update(figure=filename, description=figure["description"])
        pair = {label: presentation}
        if is_matched:
            ref_index = 3 - draft_index
            ref = {"prompt": anchor["packet"], "response": row["format"]}
            if anchor.get("figure"):
                filename = f"{slot}-{ref_index}.png"
                copyfile(PILOT / "benchmark-private" / anchor["figure"], blind / filename)
                ref["figure"] = filename
            pair[f"Item {ref_index}"] = ref
        key_free[slot] = dict(sorted(pair.items()))
    write(report / "source-order.json", order)
    write(blind / "packet.json", {"tool": "Basic calculator allowed", "slots": key_free})
    (report / "packet-created.txt").write_text(datetime.now(timezone.utc).isoformat() + "\n")


def phone(run):
    from PIL import Image, ImageDraw, ImageFont

    width = 280
    font = ImageFont.truetype(str(ROOT / "mobile/assets/fonts/Geist-Variable.ttf"), 16)
    blind = run / "review/blind"
    destination = run / "review/phone-width"
    destination.mkdir(exist_ok=True)
    for slot, pair in read(blind / "packet.json")["slots"].items():
        for label, item in pair.items():
            if not isinstance(item, dict) or not item.get("figure"):
                continue
            original = Image.open(blind / item["figure"]).convert("RGB")
            figure_height = round(original.height * width / original.width)
            scaled = original.resize((width, figure_height), Image.Resampling.LANCZOS)
            lines = []
            for paragraph in (item.get("description") or item["prompt"]).splitlines():
                line = ""
                for word in paragraph.split():
                    next_line = (line + " " + word).strip()
                    if line and font.getlength(next_line) > width:
                        lines.append(line)
                        line = word
                    else:
                        line = next_line
                lines.append(line)
            preview = Image.new("RGB", (320, figure_height + 40 + 22 * len(lines)), "white")
            preview.paste(scaled, (20, 10))
            drawing = ImageDraw.Draw(preview)
            for i, line in enumerate(lines):
                drawing.text((20, figure_height + 20 + 22 * i), line, font=font, fill="black")
            preview.save(destination / item["figure"])


def grade(run, dart):
    scorer = (ROOT / "mobile/lib/features/ged/catalog/ged_catalog.dart").read_text()
    implementation = (
        scorer[scorer.index("enum GedAnswerOutcome"):scorer.index("class GedSet")]
        + scorer[scorer.index("GedSolution _parseSolution("):]
    )
    items = read(run / "bank/batches/submission.json")
    slots = {row["itemId"]: row["slot"] for row in read(run / "author-notes.json")}
    trials = read(run / "review/scoring-input.json")
    data = [
        {"slot": slots[row["id"]], "solution": row["solution"], "probes": trials[slots[row["id"]]]}
        for row in items if row["format"] == "short"
    ]
    with TemporaryDirectory(prefix="ged-pilot-scoring-") as temp:
        scratch = Path(temp)
        write(scratch / "cases.json", data)
        program = scratch / "probe.dart"
        program.write_text("import 'dart:convert';\nimport 'dart:io';\n"
                           + implementation + """
void main(List<String> args) {
  final cases = jsonDecode(File(args.single).readAsStringSync()) as List;
  for (final row in cases) {
    final solution = _parseSolution(row['solution']);
    for (final probe in row['probes']) {
      final answer = probe['response'] as String;
      final actual = solution.assess(answer).name;
      final result = actual == probe['expected'] ? 'PASS' : 'FAIL';
      print("${row['slot']} ${probe['case']} ${jsonEncode(answer)}: "
            "$actual (expected ${probe['expected']}) $result");
    }
  }
}
""")
        with (run / "review/scoring.txt").open("w") as log:
            log.write("Executed the verbatim Dart solution parser and scorer from ged_catalog.dart.\n")
            log.flush()
            subprocess.run([dart, str(program), str(scratch / "cases.json")],
                           stdout=log, stderr=subprocess.STDOUT, check=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("operation", choices=("packet", "phone", "score"))
    parser.add_argument("run", choices=RUNS)
    parser.add_argument("--dart", default="dart")
    args = parser.parse_args()
    run = PILOT / "runs" / args.run
    if args.operation == "packet":
        packet(args.run, run)
    elif args.operation == "phone":
        phone(run)
    else:
        grade(run, args.dart)
