"""Extract one SAT Standard English Conventions MCQ per page using Poppler."""
import argparse
import json
from pathlib import Path
import re
import subprocess


def unwrap(text):
    text = re.sub(r"(?<=\d–)\n(?=\d)", "", text)
    return " ".join(text.split())


def parse_page(text):
    header, body = text.strip().split("\nQuestion\n")
    meta = re.fullmatch(
        r"Question ID: (?P<id>\w+) Assessment Test Domain Skill Difficulty "
        r"(?P<assessment>SAT) (?P<section>Reading and Writing) "
        r"(?P<domain>Standard English Conventions) "
        r"(?P<skill>Boundaries|Form, Structure, and Sense) "
        r"(?P<difficulty>Easy|Medium|Hard)", unwrap(header)
    )
    if not meta:
        raise ValueError("unsupported page header")
    question, answers = body.split("\nAnswer\n")
    stimulus, prompt = question.split("\nWhich choice ")
    prompt = unwrap("Which choice " + prompt)
    if stimulus.count("______") != 1 or not prompt.endswith("?"):
        raise ValueError("unexpected question layout")
    options, key = answers.split("\nCorrect Answer: ")
    answer, rationale = key.split("\nRationale\n")
    parts = re.split(r"(?m)^([A-D])\. ", options)
    if parts[0] or parts[1::2] != list("ABCD"):
        raise ValueError("expected choices A through D")
    choices = dict(zip(parts[1::2], map(unwrap, parts[2::2])))
    if not all(choices.values()) or len(set(choices.values())) != 4:
        raise ValueError("missing or duplicate choice")
    if answer not in choices or not rationale.startswith(f"Choice {answer} is the best answer."):
        raise ValueError("check key and rationale")
    return dict(meta.groupdict(), format="mcq", stimulus=unwrap(stimulus),
                prompt=prompt, choices=choices, answer=answer, rationale=unwrap(rationale))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pdf", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    raw = subprocess.check_output(
        ["pdftotext", "-raw", "-enc", "UTF-8", str(args.pdf.resolve()), "-"]
    ).decode("utf-8")
    items = {}
    for page, text in enumerate(raw.removesuffix("\f").split("\f"), 1):
        try:
            item = parse_page(text)
            if item["id"] in items:
                raise ValueError("duplicate question ID")
        except ValueError as error:
            parser.error(f"page {page} requires review ({error})")
        item["source"] = {"file": args.pdf.name, "page": page}
        items[item["id"]] = item
    with args.output.open("x", encoding="utf-8") as output:
        for item in items.values():
            print(json.dumps(item, ensure_ascii=False), file=output)
    print(f"Extracted {len(items)} questions to {args.output}")


if __name__ == "__main__":
    main()
