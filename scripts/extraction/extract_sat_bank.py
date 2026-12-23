"""Export PDF text and draft items with review flags. Requires Poppler pdftotext."""
import argparse
from collections import Counter
import json
from pathlib import Path
import re
import subprocess

HEADER = re.compile(
    r"Question ID: (\w+) Assessment Test Domain Skill Difficulty SAT "
    r"(Math|Reading and Writing) (Algebra|Advanced Math|Problem-Solving and Data Analysis|"
    r"Geometry and Trigonometry|Standard English Conventions|Craft and Structure|"
    r"Information and Ideas|Expression of Ideas) (.+) (Easy|Medium|Hard)"
)


def unwrap(value):
    return " ".join(re.sub(r"(?<=\d–)\n(?=\d)", "", value).split())


def parse(text, source):
    header, body = text.split("\nQuestion\n", 1)
    match = HEADER.fullmatch(unwrap(header))
    if not match:
        raise ValueError(f"Unknown header on {source}")
    uid, section, domain, skill, level = match.groups()
    flags = []
    body, _, rationale = body.partition("\nRationale\n")
    if not rationale.strip():
        flags.append("missing_rationale")
    body, _, key = body.partition("\nCorrect Answer:")
    key = key.strip() or None
    if not key:
        flags.append("missing_key")
    question, marker, options = body.partition("\nAnswer\n")
    choices = None
    if marker:
        parts = re.split(r"(?m)^([A-D])\.", options)
        if parts[1::2] == list("ABCD") and not parts[0].strip():
            choices = dict(zip(parts[1::2], map(unwrap, parts[2::2])))
        if not choices or not all(choices.values()) or len(set(choices.values())) != 4:
            flags.append("check_choices")
        if key and key not in list("ABCD"):
            flags.append("invalid_label")
        stated = re.match(r"Choice ([A-D]) is (?:the best answer|correct)", rationale)
        if stated and key and stated[1] != key:
            flags.append("key_conflict")
    stimulus = prompt = None
    if section == "Math":
        flags.append("verify_math_against_pdf")
    else:
        starts = list(re.finditer(
            r"(?m)^(?:Which |Based on |According to |As used |What |Taken together|"
            r"It can most reasonably|The text makes|The text most strongly|Information in the text|"
            r"Assuming |The student wants |In the (?:text|passage))", question))
        if starts:
            split = starts[-1].start()
            stimulus, prompt = question[:split].strip(), unwrap(question[split:])
        if not stimulus or not prompt or not prompt.endswith("?"):
            flags.append("check_prompt")
        if re.search(r"\b(?:graph|table|chart|figure|underlined)\b", question, re.I):
            flags.append("check_visual_or_formatting")
    return dict(id=uid, assessment="SAT", section=section, domain=domain, skill=skill,
                difficulty=level, format="mcq" if marker else "spr",
                question_text=question, stimulus=stimulus, prompt=prompt,
                choices=choices, choices_text=options or None, answer=key,
                rationale=rationale.strip(), source=source, review_flags=flags)


def extract(pdf, folder):
    raw = folder / (pdf.stem + ".txt")
    subprocess.run(["pdftotext", "-raw", "-enc", "UTF-8", pdf.resolve(), raw], check=True)
    pages = raw.read_text(encoding="utf-8").removesuffix("\f").split("\f")
    starts = [i for i, page in enumerate(pages) if page.startswith("Question ID:")]
    if not starts or starts[0] or len(starts) != sum(p.count("Question ID:") for p in pages):
        raise ValueError(f"Unexpected page boundaries in {pdf}")
    counts = Counter()
    ids = set()
    with (folder / (pdf.stem + ".jsonl")).open("w", encoding="utf-8") as out:
        for i, end in zip(starts, starts[1:] + [len(pages)]):
            source = dict(file=pdf.name, first_page=i+1, last_page=end)
            item = parse("\n".join(pages[i:end]).strip(), source)
            if item["id"] in ids:
                raise ValueError(f"Duplicate ID on {source}")
            ids.add(item["id"])
            counts.update(item["review_flags"])
            counts.update([item["format"]])
            print(json.dumps(item, ensure_ascii=False), file=out)
    print(pdf, len(pages), len(ids), counts)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("folder", type=Path)
    parser.add_argument("pdfs", nargs="+", type=Path)
    args = parser.parse_args()
    args.folder.mkdir(parents=True, exist_ok=False)
    for pdf in args.pdfs:
        extract(pdf, args.folder)
