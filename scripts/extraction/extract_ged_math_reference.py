#!/usr/bin/env python3
"""Extract and reconcile private Math reference Markdown from the supplied PDFs."""

from __future__ import annotations

import argparse
from collections import Counter, defaultdict
from dataclasses import dataclass, replace
from difflib import SequenceMatcher
from hashlib import sha256
from pathlib import Path
import re
import subprocess
import tempfile
import unicodedata
from xml.etree import ElementTree

ROOT = Path(__file__).resolve().parents[2]
MATH = "GED Math.pdf"
ANSWERS = "GED Answer Explanations.pdf"
PRETEST = "GED pretest.pdf"
CHAPTER = re.compile(r"CHAPTER ([1-7])")
LESSON = re.compile(r"Lesson \d+: .+")
PRACTICE = re.compile(r"Practice (\d+(?:\.\d+)?)")
ANSWER_PRACTICE = re.compile(r"Practice (\d+(?:\.\d+)?), pages? \d+.*", re.I)
ANSWER_POINTER = re.compile(r"Answers and explanations (?:begin|start) on page", re.I)
EXAMPLE = re.compile(r"Examples?(?: \d+)?:?\s*$|Examples?(?: \d+)?:\s*.+")
EMBEDDED_EXAMPLE = re.compile(r"\b(?:for example|suppose|let's say|let’s say)\b", re.I)
NUMBER = re.compile(r"^\s*(?:\s*_+[0-9,.-]*\s*)?([1-9]\d*)\.(?:\s|$)")
CHOICE = re.compile(r"^\s*([A-E])\.(?:\s|$)")
SHARED = re.compile(r"^\s*Questions?\s+(\d+(?:\s*(?:through|and|to|[–-])\s*\d+)?).*\b(?:refer|based|use)", re.I)
TITLES = (
    "Number Sense and Problem Solving",
    "Decimals and Fractions",
    "Ratio, Proportion, and Percent",
    "Data, Statistics, and Probability",
    "Algebra Basics, Expressions, and Polynomials",
    "Equations, Inequalities, and Functions",
    "Geometry",
)
SLOPE_CHOICE_LABELS = {
    "14.": "A. y = x − 4",
    "15.": "B. y = −x − 4",
    "16.": "C. y = x + 4",
    "17.": "D. y = −x + 4",
}
CHOICE_BUBBLE = "342c3c8b10165665b38d014a1ef40048a46d6b267f1a1a3792b3f485c9963ccb"


@dataclass(frozen=True)
class Line:
    page: int
    text: str
    images: int = 0


@dataclass
class Topic:
    title: str
    practices: dict[str, list[Line]]
    examples: list[list[Line]]


def canonical(text: str) -> str:
    return "".join(
        char for char in unicodedata.normalize("NFKC", text).casefold() if char.isalnum()
    )


def image_lines(pdf: Path, first: int, last: int, pages: list[str]) -> dict[tuple[int, int], int]:
    """Assign embedded images to the closest text baseline on the same PDF page."""
    attached: dict[tuple[int, int], int] = Counter()
    with tempfile.TemporaryDirectory(prefix="ged-math-position-") as directory:
        # Poppler also writes image files alongside its output. Keep these temporary.
        path = Path(directory) / "source.pdf"
        path.symlink_to(pdf)
        result = subprocess.run(
            ["pdftohtml", "-xml", "-zoom", "1", "-noroundcoord", "-f", str(first),
             "-l", str(last), "-stdout", str(path)],
            capture_output=True, check=True,
        )
        document = ElementTree.fromstring(result.stdout)
        for node in document.findall("page"):
            for image in node.findall("image"):
                width = float(image.attrib["width"])
                height = float(image.attrib["height"])
                if width == height == 10.5:
                    digest = sha256(Path(image.attrib["src"]).read_bytes()).hexdigest()
                    if digest == CHOICE_BUBBLE:
                        node.remove(image)
    for node in document.findall("page"):
        page = int(node.attrib["number"])
        images = node.findall("image")
        if not images:
            continue
        lines = pages[page - 1].splitlines()
        # Match the stripped text of pdftotext -layout to ordered coordinate rows,
        # so original spacing in readable tables survives the extraction.
        fragments = sorted(
            [(float(e.attrib["top"]), float(e.attrib["left"]), float(e.attrib["height"]),
              "".join(e.itertext())) for e in node.findall("text")],
            key=lambda row: row[0] + row[2] / 2,
        )
        coordinate_rows = []
        for top, x, height, value in fragments:
            y = top + height / 2
            if coordinate_rows and abs(y - coordinate_rows[-1][0]) <= 3:
                coordinate_rows[-1][1].append((x, value))
            else:
                coordinate_rows.append((y, [(x, value)]))
        xml_values = [
            canonical(" ".join(text for _, text in sorted(row))) for _, row in coordinate_rows
        ]
        layout_values = [canonical(line) for line in lines]
        layout_indices = [i for i, value in enumerate(layout_values) if value]
        xml_indices = [i for i, value in enumerate(xml_values) if value]
        matcher = SequenceMatcher(
            None, [xml_values[i] for i in xml_indices], [layout_values[i] for i in layout_indices],
            autojunk=False,
        )
        coordinates = {}
        for _, a, b, c, d in matcher.get_opcodes():
            if a == b or c == d:
                continue
            for j in range(a, b):
                target = c + min(d - c - 1, round((j - a) * (d - c) / (b - a)))
                coordinates[xml_indices[j]] = layout_indices[target]
        for image in images:
            top = float(image.attrib["top"])
            height = float(image.attrib["height"])
            left = float(image.attrib["left"])
            right = left + float(image.attrib["width"])
            if not coordinates:
                if lines:
                    attached[page, 0] += 1
                continue
            # Fractions and operators are often inline. A graph or a worked
            # calculation between lines belongs after the preceding line.
            inline = None
            for i, (y, row) in enumerate(coordinate_rows):
                if i not in coordinates or not top <= y <= top + height:
                    continue
                min_x = min(x for x, _ in row)
                max_x = max(x for x, _ in row)
                if height < 25 or (right < max_x and left > min_x) or (
                    len(xml_values[i]) <= 2 and left - min_x < 55
                ):
                    inline = i
                    break
            prior = [i for i, (y, _) in enumerate(coordinate_rows) if y <= top and i in coordinates]
            anchor = inline if inline is not None else prior[-1] if prior else None
            if anchor is None:
                # A figure above the first line can continue the preceding page.
                attached[page, -1] += 1
            else:
                attached[page, coordinates[anchor]] += 1
    return attached


def load(name: str, ranges: list[tuple[int, int]]) -> list[Line]:
    pdf = ROOT / "saved" / name
    raw = subprocess.check_output(["pdftotext", "-layout", str(pdf), "-"], text=True)
    pages = raw.split("\f")
    lines = []
    for first, last in ranges:
        image_map = image_lines(pdf, first, last, pages)
        for page in range(first, last + 1):
            if image_map.get((page, -1)):
                lines.append(Line(page, "", image_map[page, -1]))
            for i, text in enumerate(pages[page - 1].splitlines()):
                lines.append(Line(page, text.rstrip(), image_map.get((page, i), 0)))
    return lines


def section_starts(lines, regex):
    return [(i, m) for i, line in enumerate(lines) if (m := regex.fullmatch(line.text.strip()))]


def without_blank_edges(rows):
    start, end = 0, len(rows)
    while start < end and not (rows[start].text.strip() or rows[start].images):
        start += 1
    while start < end and not (rows[end - 1].text.strip() or rows[end - 1].images):
        end -= 1
    return rows[start:end]


def heading(rows, index):
    title = rows[index].text.strip()
    if title.endswith((" Decimal", " the", " in", " Signed", "Decimal and Fraction")):
        title += " " + rows[index + 1].text.strip()
    return title


def math_topics(rows):
    chapters = section_starts(rows, CHAPTER)
    assert [int(m[1]) for _, m in chapters] == list(range(1, 8))
    topics = []
    for (start, m), (stop, _) in zip(chapters, chapters[1:] + [(len(rows), None)]):
        title = TITLES[int(m[1]) - 1]
        source = rows[start:stop]
        lessons = section_starts(source, LESSON)
        chapter_topics = []
        review_start = None
        for (a, _), (b, _) in zip(lessons, lessons[1:] + [(len(source), None)]):
            lesson = Topic(heading(source, a), {}, [])
            examples = source[a+1:b]
            start_at = 0
            for i, practice in section_starts(examples, PRACTICE):
                answer_pointer = next(
                    j for j in range(i + 1, len(examples)) if ANSWER_POINTER.search(examples[j].text)
                )
                lesson.practices[practice[1]] = without_blank_edges(examples[i+1:answer_pointer])
                if title == TITLES[5] and practice[1] == "9.1":
                    lesson.practices[practice[1]] = normalize_slope_choices(lesson.practices[practice[1]])
                if block := extract_examples(examples[start_at:i]):
                    lesson.examples.append(block)
                start_at = answer_pointer + 1
            if b == len(source):
                after_practice = without_blank_edges(examples[start_at:])
                review_first = next(
                    i for i, line in enumerate(after_practice)
                    if re.match(r"\s*Directions:", line.text) or NUMBER.match(line.text) or SHARED.match(line.text)
                )
                review_end = next(
                    (i for i, line in enumerate(after_practice) if ANSWER_POINTER.search(line.text)),
                    len(after_practice),
                )
                if block := extract_examples(after_practice[:review_first]):
                    lesson.examples.append(block)
                review_start = after_practice[review_first:review_end]
            else:
                if block := extract_examples(examples[start_at:]):
                    lesson.examples.append(block)
            chapter_topics.append(lesson)
        assert review_start, title
        chapter_topics.append(Topic("Chapter review", {"review": review_start}, []))
        topics.append((title, chapter_topics))
    return topics


def extract_examples(rows):
    """Keep each example with its explanation up to the next practice."""
    start = next(
        (i for i, row in enumerate(rows)
         if EXAMPLE.fullmatch(row.text.strip()) or EMBEDDED_EXAMPLE.search(row.text)),
        None,
    )
    if start is None:
        return []
    if not EXAMPLE.fullmatch(rows[start].text.strip()):
        while start and rows[start - 1].text.strip():
            start -= 1
    return without_blank_edges(rows[start:])


def normalize_slope_choices(rows):
    """Recover question 13's choices under the answer key's A–D labels."""
    result = []
    for row in rows:
        printed = row.text.strip()
        if row.page in (382, 383) and printed in SLOPE_CHOICE_LABELS:
            text = f"    {SLOPE_CHOICE_LABELS[printed]} [printed label {printed[:-1]}]"
            row = replace(row, text=text, images=0)
        result.append(row)
    return result


def math_solutions(rows):
    start = next(i for i, row in enumerate(rows) if row.text.strip() == "Mathematical Reasoning")
    # The pretest answer material is loaded separately.
    rows = rows[start + 1:]
    groups = []
    chapter, current, buffer = None, None, []

    def finish():
        if current is not None:
            groups.append((chapter, current, without_blank_edges(buffer)))

    for row in rows:
        s = row.text.strip()
        if s in TITLES or any(title[:-5] in s and not re.match(r"^\d+\.", s)
                             and "Practice" not in s for title in TITLES[0:6] if len(title) > 28):
            finish()
            chapter = next(t for t in TITLES if t == s or t[:-5] in s)
            current, buffer = None, []
        elif s.startswith("Social Studies"):
            break
        elif m := ANSWER_PRACTICE.fullmatch(s):
            finish()
            current, buffer = m[1], []
        elif "Practice Questions" in s and not NUMBER.match(s):
            finish()
            current, buffer = "review", []
        elif LESSON.fullmatch(s):
            finish()
            current, buffer = None, []
        elif current is not None:
            buffer.append(row)
    finish()
    return {(ch, label): block for ch, label, block in groups}


def numbered(rows):
    """Return the source's sequential top-level item numbers."""
    found = []
    for row in rows:
        if match := NUMBER.match(row.text):
            n = int(match[1])
            if n == len(found) + 1:
                found.append(n)
    return found


def page_range(rows):
    start, end = rows[0].page, rows[-1].page
    return f"PDF page {start}" if start == end else f"PDF pages {start}–{end}"


def render(rows, name, section, *, numbered_items=False, examples=False, initial_label="Shared material"):
    """Preserve source line breaks and alignment, with figure notes outside text blocks."""
    output, text = [], []
    number, next_n, context = initial_label, 1, ""
    markers = defaultdict(list)

    def flush():
        nonlocal text
        if any(line.strip() for line in text):
            output.append("~~~text\n" + "\n".join(text).strip("\n") + "\n~~~")
        text = []

    for row in rows:
        shared_text = re.sub(r"^\s*\d+\.\s+", "", row.text)
        shared = SHARED.match(shared_text) if numbered_items else None
        if shared and not row.text.lstrip().startswith(f"{next_n}."):
            label = "Questions" if re.search(r"\D", shared[1]) else "Question"
            number, context = f"{label} {shared[1]}", row.text.strip()
        if numbered_items and (m := NUMBER.match(row.text)) and int(m[1]) == next_n:
            flush()
            number, context = f"Question {next_n}", row.text.strip()
            output.append(f"**{number}** · {name}, PDF page {row.page}")
            next_n += 1
        if examples and EXAMPLE.fullmatch(row.text.strip()):
            namepart = row.text.strip().partition(":")[0]
            number, context = namepart, row.text.strip()
            flush()
            output.append(f"**{number}** · {name}, PDF page {row.page}")
        text.append(row.text)
        if row.images:
            if m := CHOICE.match(row.text):
                detail = f"Image in choice {m[1]}"
            elif re.search(r"\b(graph|diagram|figure|pictograph|illustration|map|number line)\b", context, re.I):
                detail = "Referenced figure or graph content"
            elif re.search(r"\b(table|chart)\b", context, re.I):
                detail = "Referenced table or chart content"
            elif name == ANSWERS:
                detail = "Equation or figure in the source explanation"
            elif row.images > 1:
                detail = f"{row.images} embedded figures or expressions"
            else:
                detail = "Embedded expression, figure, or answer component"
            mark = f"> Visual needed — {name}, PDF page {row.page}, {section}, {number}: {detail}"
            key = row.page, number, detail
            if not markers[key]:
                flush()
                output.append(mark)
            markers[key].append(mark)
    flush()
    return "\n\n".join(output)


def write_format_examples(output):
    rows = load(MATH, [(2, 6)])
    samples = (
        ("Multiple choice", "A painter needs to cover", "GED® TEST TIP"),
        ("Fill in the blank", "Type your answer in the box", "Drop-down questions"),
        ("Drop-down", "Sarah runs an open babysitting", "Drag-and-drop items"),
        ("Drag and drop", "A clown creates an equation", "Hot-spot questions"),
        ("Hot spot", "Jessica has 20 hours a week", "Using the Texas Instruments"),
    )
    text = [
        "# Math question format examples",
        "The subject PDF illustrates five response formats. The source supplies no answer key for these samples.",
    ]
    render_notes = {
        "Drop-down": "The PDF shows both dropdowns closed, so their option lists are unavailable.",
        "Drag and drop": "Equation layout: y = [ ] [ ] + [ ]. Tiles: 0.7, 0.8, −0.7, −0.8, 5, 5.2, 5.4, and x.",
        "Hot spot": "Number line labels: integers 0 through 9.",
    }
    for title, first, stop in samples:
        start = next(i for i, row in enumerate(rows) if row.text.strip().startswith(first))
        end = next(i for i in range(start + 1, len(rows)) if rows[i].text.strip().startswith(stop))
        sample = without_blank_edges(rows[start:end])
        if title == "Fill in the blank":
            sample = [replace(row, images=0) for row in sample]
            end_of_prompt = next(i for i, row in enumerate(sample) if "radical form." in row.text)
            sample.insert(end_of_prompt + 1, Line(3, "  √60 ÷ √5"))
            sample.append(Line(3, "  [Type answer]"))
        elif title == "Drop-down":
            sample = [
                replace(row, images=0, text="  The number of children in attendance ranged from [Select] to [Select].")
                if "attendance ranged from" in row.text else replace(row, images=0)
                for row in sample
            ]
        elif title == "Drag and drop":
            sample = [
                replace(row, images=0, text=row.text.replace("plus of an inch", "plus 4/5 of an inch"))
                if "plus of an inch" in row.text else row
                for row in sample
            ]
        text.extend([f"## {title}", f"Source: {MATH}, {page_range(sample)}.",
                     render(sample, MATH, "Question format examples", initial_label=title)])
        if title in render_notes:
            text.append(render_notes[title])
    (output / "Question Format Examples.md").write_text("\n\n".join(text) + "\n", encoding="utf-8")
    return len(samples)


def part(rows, first_label, next_label):
    start = next(i for i, row in enumerate(rows) if row.text.strip().startswith(first_label))
    end = next((i for i in range(start + 1, len(rows)) if rows[i].text.strip().startswith(next_label)), len(rows))
    stop = next((i for i in range(start, end) if rows[i].text.strip().startswith("Answers and explanations for")), end)
    return without_blank_edges(rows[start + 1:stop])


def write_math(output, *, only=None):
    rows = load(MATH, [(10, 486)])
    answers = load(ANSWERS, [(72, 189)])
    chapters, solutions = math_topics(rows), math_solutions(answers)
    issues, counts = [], Counter()
    for i, (title, topics) in enumerate(chapters, 1):
        if only is not None and i != only:
            continue
        text = [f"# {title}", f"Source: `saved/{MATH}`. The page numbers below are PDF viewer pages."]
        appendix = []
        for topic in topics:
            text.append(f"## {topic.title}")
            if topic.examples:
                text.append("### Worked examples")
                for index, block in enumerate(topic.examples, 1):
                    first_label = f"Worked excerpt {index}"
                    if not EXAMPLE.fullmatch(block[0].text.strip()):
                        text.append(f"**{first_label}** · {MATH}, {page_range(block)}")
                        counts["in-text worked excerpts"] += 1
                    text.append(render(block, MATH, topic.title, examples=True, initial_label=first_label))
                    counts["worked example headings"] += sum(
                        bool(EXAMPLE.fullmatch(row.text.strip())) for row in block
                    )
            for label, questions in topic.practices.items():
                section = "Chapter review" if label == "review" else f"Practice {label}"
                text.extend([
                    f"### Practice questions · {section}", f"Source: {MATH}, {page_range(questions)}.",
                    render(questions, MATH, section, numbered_items=True),
                ])
                if i == 6 and label == "9.1":
                    text.append(
                        "The source prints question 13’s four choices as 14–17 on PDF pages 382–383. "
                        "The labels A–D here follow the source answer key."
                    )
                expected = numbered(questions)
                counts["practice questions"] += len(expected)
                key = solutions.get((title, label))
                if not key or numbered(key) != expected:
                    issues.append((i, section, len(expected), len(numbered(key or []))))
                if key:
                    appendix.extend([
                        f"### {section}", f"Source: {ANSWERS}, {page_range(key)}.",
                        render(key, ANSWERS, section + " answers", numbered_items=True),
                    ])
                    if numbered(key) != expected:
                        appendix.append("The source item and answer counts differ. Verify this answer section against the PDF.")
                else:
                    appendix.extend([f"### {section}", "Source answers could not be matched to this section."])
        if appendix:
            text += ["## Answer key and explanations"] + appendix
        if i == 7:
            text.extend([
                "## Formula sheet",
                "> Visual needed — GED Math.pdf, PDF page 488, Formula sheet: Geometry, data, and algebra formulas",
            ])
        destination = output / (f"{i:02d} {title}.md")
        destination.write_text("\n\n".join(text) + "\n", encoding="utf-8")
    if only is None:
        counts["format samples"] = write_format_examples(output)
        pretest = load(PRETEST, [(28, 49)])
        keys = load(ANSWERS, [(7, 16)])
        text = ["# Mathematical Reasoning pretest", "Page references use PDF viewer numbers."]
        appendix = []
        for roman, name, next_part, count in [
            ("I", "Quantitative Reasoning", "Part II:", 18),
            ("II", "Algebraic Reasoning and Geometry", "Social Studies", 22),
        ]:
            title = f"Part {roman}: {name}"
            questions = part(pretest, title, next_part)
            solution = part(keys, title, next_part)
            text.extend([f"## {title}", f"Source: {PRETEST}, {page_range(questions)}."])
            if roman == "II":
                text.append("> Visual needed — GED pretest.pdf, PDF page 38, Part II reference: Formula sheet")
            text.append(render(questions, PRETEST, title, numbered_items=True))
            appendix.extend([f"### {title}", f"Source: {ANSWERS}, {page_range(solution)}.",
                             render(solution, ANSWERS, title + " answers", numbered_items=True)])
            counts["pretest questions"] += len(numbered(questions))
            if len(numbered(questions)) != count or len(numbered(solution)) != count:
                issues.append((0, title, len(numbered(questions)), len(numbered(solution))))
        text += ["## Answer key and explanations"] + appendix
        (output / "Pretest.md").write_text("\n\n".join(text) + "\n", encoding="utf-8")
    return counts, issues


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--chapter", type=int, choices=range(1, 8), help="Extract just one chapter.")
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    counts, issues = write_math(args.output, only=args.chapter)
    for key, value in counts.items():
        print(f"{key}: {value}")
    for chapter, section, questions, answers in issues:
        print(f"Chapter {chapter}, {section}: {questions} question markers, {answers} answer markers")
    if issues:
        raise SystemExit(1)
