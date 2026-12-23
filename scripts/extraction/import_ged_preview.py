"""Build the Flutter prototype catalog from the supplied GED.pdf.

Run from the repository root with Python 3 and Poppler's pdftotext.
The page ranges and selections refer to this edition's PDF page numbers.
The appended pretest key does not match these practice questions. Solutions
and explanations are worked independently from the exported practice prompts.
"""

import argparse
from bisect import bisect_right
from itertools import accumulate
import json
import re
import subprocess
from pathlib import Path


# Keep the numbered practice tests. The pages after them answer a different pretest.
SECTIONS = (
    ("math", 36, 57, 46, {1, 2, 7, 8, 11, 12, 19, 20, 21, 28, 30, 32, 33, 34, 36, 38, 40, 44}),
    ("languageArts", 2, 34, 53, set(range(1, 54)) - {35, 37, 39, 40}),
    ("socialStudies", 58, 82, 34, {2, 5, 6, 7, 8, 9, 10, 11, 15, 16, 17, 20, 21, 22, 23, 28, 34}),
    ("science", 82, 106, 36, {2, 3, 8, 9, 10, 11, 14, 15, 16, 17, 21, 22, 24, 25, 28, 30, 31, 32, 33, 35, 36}),
)

# Descriptions of the missing source components, indexed by original question
# number. Keep these out of the playable question/solution collection.
MISSING_COMPONENTS = {
    "math": {
        3: "Polynomial expressions in the answer choices",
        4: "Fence layout and board width",
        5: "Expression to evaluate",
        6: "Box labels and weights",
        9: "Quadrilateral with its dimensions",
        10: "Algebraic expression and answer choices",
        13: "Formula referencing spreadsheet cells",
        14: "Expression to simplify and answer choices",
        15: "Trapezoid with its dimensions",
        16: "Printing cost function and variable definitions",
        17: "Coordinate plane with labeled points and line equation",
        18: "Line graph and equation choices",
        22: "Cylinder dimensions and surface-area choices",
        23: "Rational expression and answer choices",
        24: "Sales by channel chart",
        25: "Inequality and graph choices",
        26: "Line equations and coordinate-pair choices",
        27: "Cable diagram and length expressions",
        29: "Household budget chart",
        31: "Weekly counts and editable dot plot",
        35: "System of equations and coordinate grid",
        37: "Cone with its dimensions",
        39: "Fraction values and interactive number line",
        41: "Fractional duration in the repair-time list",
        42: "Scientific notation in the answer choices",
        43: "Line graph for reading slope",
        45: "Equation for the proposed solutions",
        46: "Equations in the matching table",
    },
    "languageArts": {
        35: "Poverty estimates bar graph for the shared passage",
        37: "Poverty estimates bar graph for the shared passage",
        39: "Poverty estimates bar graph and sorting columns",
        40: "Poverty estimates bar graph for the shared passage",
    },
    "socialStudies": {
        1: "U.S. imports and exports graph",
        3: "GDP per capita map with point selection",
        4: "GDP per capita map and country ordering",
        12: "Map of forced relocation of Indigenous nations",
        13: "Map of forced relocation of Indigenous nations",
        14: "Political cartoon about access to Congress",
        18: "World hunger map and its legend",
        19: "World hunger map and its legend",
        24: "Apple supply and demand graph",
        25: "Apple supply and demand graph",
        26: "Civil War map and state classification table",
        27: "Federal court system diagram",
        29: "Federal court system diagram",
        30: "World War I poster",
        31: "World map projections for comparison",
        32: "World map projections for comparison",
        33: "Frontier map with fortification labels",
    },
    "science": {
        1: "Diagram of forces on an airplane",
        4: "Nitrogen cycle diagram",
        5: "Nitrogen cycle diagram",
        6: "Nitrogen cycle diagram",
        7: "Solubility versus temperature graph",
        12: "Animal images for selecting radial symmetry",
        13: "Hydrogen peroxide reaction diagram",
        18: "Blood pressure classification diagram",
        19: "Titration curve with pH and volume axes",
        20: "Dog and sheep teeth diagrams",
        23: "Volcano cross-section diagram",
        26: "Elemental composition graphs for humans and bacteria",
        27: "Wheel and axle and screw diagrams",
        29: "Molecular structures of ether and ethanol",
        34: "Reservoir level graph with selectable points",
    },
}

TOPICS = {
    "math": {
        "Algebra": {2, 12, 19, 20, 34, 44},
        "Geometry": {32},
        "Number operations": {7, 11, 21},
        "Probability and counting": {28, 36, 38},
        "Rates and percentages": {1, 8, 30, 33, 40},
    },
    "languageArts": {
        "Informational reading": {1, 2, 3, 4, 5, 6, *range(21, 28), 36, 38, 41, *range(42, 46)},
        "Literary reading": {*range(7, 13), *range(28, 35)},
        "Grammar and usage": {*range(13, 19), *range(46, 50), 52, 53},
        "Editing and revision": {19, 20, 50, 51},
    },
    "socialStudies": {
        "Civics and government": {2, 9, 20, 22, 28, 34},
        "Economics": {5, 10},
        "Geography and environment": {11},
        "U.S. history": {6, 8, 15, 16, 17, 21, 23},
        "World history": {7},
    },
    "science": {
        "Earth and space science": {10, 21, 28, 31},
        "Experiments and data": {3, 8, 16, 25, 30, 32, 33},
        "Life science": {2, 11, 15, 22},
        "Physical science": {9, 14, 17, 24, 35, 36},
    },
}

GROUP = re.compile(
    r"^ *(?:Directions: )?Questions? (\d+)(?: (?:through|and) (\d+))? "
    r"(?:refer(?:s)? to|(?:are|is) based on) the following[^\n]*\.?",
    re.MULTILINE,
)
END = re.compile(
    r"^ *(?:Directions: (?:Use |Based on )|End of |Answers and explanations begin)",
    re.MULTILINE,
)
CHOICE = re.compile(r"^ *([A-E])\. *", re.MULTILINE)
WRITTEN_WITH_OPTIONS = {
    "languageArts": {
        5: "In what order do the following claims appear in the passage? Enter the letters in order.",
        9: "Put the plot elements in order from earliest to latest. Enter the letters in order.",
        25: "Which statements describe causes, and which describe effects? Label each letter as a cause or an effect.",
    },
    "socialStudies": {
        11: "For each statement, say whether the author would agree, disagree, or does not address it.",
    },
    "science": {
        8: "Following the scientific method, a researcher conducted an experiment using houseplants. Match each action to its step. Enter the letters in the order shown.",
        31: "Match each mineral-forming process to an example. Enter the letters in the order shown.",
        33: "Match each part of Brock’s experiment to a step in the outline. Enter the letters in the order shown.",
    },
}


def reflow(raw):
    paragraphs = []
    for block in re.split(r"\n\s*\n", raw.strip()):
        line = " ".join(block.split())
        line = re.sub(r"(?<=\w)- (?=\w)", "-", line)
        if line:
            paragraphs.append(line)
    return "\n\n".join(paragraphs)


def mark_blanks(raw):
    # The PDF draws dropdown controls as images. Restore their text positions.
    return re.sub(r"(?<=\S) {4,}(?=\S)", " ____ ", raw)


def passage(raw):
    raw = re.sub(r"^ *(\d{1,2}) +(?=\S)", r"\n\1. ", raw, flags=re.MULTILINE)
    raw = re.sub(r"^(?= *(?:by Fred Jandt|Dorothy West, excerpt))", "\n", raw, flags=re.MULTILINE)
    return reflow(raw)


def table(raw, labels, row_pattern):
    rows = re.findall(row_pattern, raw, re.MULTILINE)
    if not rows:
        raise ValueError("Expected rows in the source table")
    return "\n".join(
        f"{name} — " + ", ".join(f"{label} {value}" for label, value in zip(labels, values, strict=True))
        for name, *values in rows
    )


def history_table(raw, row_pattern):
    lines = []
    matches = list(re.finditer(row_pattern, raw, re.MULTILINE))
    for index, row in enumerate(matches):
        end = matches[index + 1].start() if index + 1 < len(matches) else len(raw)
        name = [" ".join(row[1].split())]
        description = [row[2]]
        for line in raw[row.end():end].splitlines():
            if line.strip():
                left = line[:row.start(2) - row.start()].strip()
                right = line[row.start(2) - row.start():].strip()
                if left:
                    name.append(left)
                if right:
                    description.append(right)
        lines.append(f"{' '.join(name)} — {' '.join(description)}")
    if not lines:
        raise ValueError("Expected rows in the history table")
    return "\n\n".join(lines)


def shared_stimulus(subject, number, raw):
    match subject, number:
        case "languageArts", 13 | 17 | 46 | 50:
            raw = mark_blanks(raw)
            if number == 13:
                raw = raw.replace("Painting\nnew look", "Painting ____\nnew look")
            if number == 46:
                raw = raw.replace("Do these\nIf so", "Do these ____\nIf so")
            if number == 50:
                raw = re.sub(r"^ +will send", " ____ will send", raw, flags=re.MULTILINE)
                raw = raw.replace("(5)", "(5) ____")
            return reflow(raw)
        case "languageArts", 35:
            result = passage(raw)
            return re.sub(r" The graph below shows .*? by the SPM\.", "", result)
        case "languageArts", _:
            return passage(raw)
        case "socialStudies", 5:
            rows = table(raw, ["CPI", "change"], r"^ *(20\d\d) +([\d.]+) +(-?[\d.]+)$")
            return reflow(raw.split("\n Year")[0]) + "\n\n" + rows + "\n\nSource: Bureau of Labor Statistics"
        case "socialStudies", 8:
            return (
                "The Effect of World War II on Industry\n\n"
                "1939 — Manufacturing index 100, corporate profits before taxes $6.4 billion, after taxes $5 billion\n"
                "1940 — Manufacturing index 116, corporate profits before taxes $9.3 billion, after taxes $6.5 billion\n"
                "1941 — Manufacturing index 154, corporate profits before taxes $17 billion, after taxes $9.4 billion"
            )
        case "socialStudies", 16:
            return "Acts of Parliament Directed at the American Colonies\n\n" + history_table(
                raw, r"^ *(\S[^\n]*?Acts? of \d{4}(?: \(Sugar Act\))?) {3,}(\S[^\n]*)$"
            )
        case "socialStudies", 20:
            return "Important Political Documents\n\n" + history_table(
                raw, r"^ *(\d{4} +(?:Magna Carta|Mayflower Compact|Petition of Right|Great Fundamentals|English Bill of)) +(\S[^\n]*)$"
            )
        case "socialStudies", 27:
            return reflow(raw)
        case "science", 14:
            rows = table(raw, ["melting", "boiling"], r"^ *(\w+) +([–\d,]+) +([\d,]+)$")
            return "Melting and Boiling Points (°F)\n\n" + rows
        case "science", 21:
            rows = table(raw, ["distance (Earth = 1)", "orbit"], r"^ *(\w+) +(\d\.\d+) +(\d\.\d+ years)$")
            return "The Five Largest Asteroids\n\n" + rows
        case "science", 32:
            rows = table(raw, ["2008–2009", "2009–2010"], r"^ *([A-Za-z ]+?) +(\d+\.\d+) +(\d+\.\d+)$")
            return "Rainfall in 5 Cities in California (inches)\n\n" + rows + "\n\nSource: Golden Gate Weather Services"
        case _:
            raise ValueError(f"Unexpected stimulus for {subject} question {number}")


def make_question(subject, number, raw):
    choices = list(CHOICE.finditer(raw))
    prompt = reflow(raw[:choices[0].start()] if choices else raw)
    options = [
        reflow(raw[match.end():choices[index + 1].start() if index + 1 < len(choices) else len(raw)])
        for index, match in enumerate(choices)
    ]
    written_prompt = WRITTEN_WITH_OPTIONS.get(subject, {}).get(number)
    if written_prompt:
        if (subject, number) == ("socialStudies", 11):
            prompt = prompt.split("Place the letter")[0].strip()
            prompt = f"{prompt}\n\n{written_prompt}"
        elif (subject, number) == ("science", 8):
            prompt = written_prompt + "\n\nFormulate a question\nCollect data\nForm a hypothesis\nTest the hypothesis\nDraw a conclusion"
        elif (subject, number) == ("science", 31):
            definitions = prompt[prompt.index("The four types"):].split("Type of Process")[0].strip()
            prompt = f"{definitions}\n\n{written_prompt}\n\nMagmatic\nHydrothermal\nMetamorphic\nSurficial"
        elif (subject, number) == ("science", 33):
            prompt = (
                "Brock’s physics teacher asked the class to conduct an experiment. "
                + written_prompt
                + "\n\nFormulate a question\nCollect data\nForm a hypothesis\nTest the hypothesis\nDraw a conclusion"
            )
        else:
            prompt = written_prompt
        prompt += "\n\n" + "\n\n".join(f"{match[1]}. {text}" for match, text in zip(choices, options, strict=True))
        options = []

    match subject, number:
        case "languageArts", 13 | 14 | 15 | 16 | 17 | 18 | 48 | 49:
            prompt = reflow(mark_blanks(raw[:choices[0].start()])).replace("if line break necessary", "if necessary")
        case "languageArts", 34:
            prompt = "Match Obedient, Diplomatic, and Proud to the characters Marjie, Jennie, and the narrator. Use each description once."
        case "languageArts", 46 | 47 | 52 | 53:
            prompt += " ____"
        case "languageArts", 50:
            prompt = "Which sentence best completes paragraph B at (5)?"
        case "math", 2:
            prompt = prompt.replace("(3 + x)2", "(3 + x)²")
        case "math", 11:
            prompt = (
                "A scientist measures the outside temperature at noon each day over a 3-day period.\n\n"
                "Saturday: −1 °F\nSunday: 2 °F\nMonday: −4 °F\n\n"
                "What was the average temperature on these three days?"
            )
        case "math", 12:
            prompt = prompt.replace("47?", "4⁷?")
        case "math", 20:
            prompt = (
                "Evening tickets to a play are $24.50 each. Tickets for the afternoon show are $19 each. "
                "Janice wants to buy 6 tickets. Write an expression that shows how much less she would spend "
                "on the afternoon show."
            )
        case "math", 34:
            prompt = prompt.split("Arrange terms")[0].strip()
        case "socialStudies", 2:
            rows = table(raw, ["Republicans", "Independents", "Democrats"],
                         r"^ *([A-Z][a-z]{2} 2013) +(\d+) +(\d+) +(\d+) *$")
            before = prompt.split("Republicans%")[0].strip()
            after = prompt.split("Source: Gallup")[1].strip()
            prompt = f"{before}\n\n{rows}\n\nSource: Gallup\n\n{after}"
        case "socialStudies", 6:
            prompt = prompt.split("On the timeline")[0].strip()
            prompt += "\n\nIn which two years were voting rights expanded in the United States?"
        case "science", 3:
            rows = table(raw, ["angle (degrees)"], r"^ *([A-F]) +(\d+|\?) *$")
            prompt = prompt.split("Liquid Angle")[0].strip() + "\n\n" + rows + "\n\n" + prompt[prompt.index("However,"):]
        case "science", 22:
            prompt = prompt.split("greater than")[0].strip()
            prompt = prompt.replace("was the estimated", "was ____ the estimated")
            options = ["greater than", "approximately the same as", "less than"]
        case "science", 36:
            for plain, styled in {
                "Gm1m2/d2": "Gm₁m₂/d²",
                "m1 and m2": "m₁ and m₂",
                "1030": "10³⁰",
                "1024": "10²⁴",
                "1011": "10¹¹",
                "10-11": "10⁻¹¹",
                "m2 kg-2": "m² kg⁻²",
            }.items():
                prompt = prompt.replace(plain, styled)
            options = [
                option.replace("1011", "10¹¹").replace("1022", "10²²")
                .replace("1033", "10³³").replace("1044", "10⁴⁴")
                for option in options
            ]

    prompt = re.sub(r"\s*Write your answer in the box below\.\s*", " ", prompt).strip()
    prompt = prompt.replace(" and write your answer in the box below.", ".")
    if not prompt or any(not option for option in options):
        raise ValueError(f"Incomplete text: {subject} question {number}")
    item = {"number": number, "prompt": prompt}
    if options:
        item["choices"] = options
    return item


def make_set(pages, subject, first, last, count, selection):
    topic_entries = [(number, topic) for topic, numbers in TOPICS[subject].items() for number in numbers]
    topics = dict(topic_entries)
    if len(topics) != len(topic_entries) or topics.keys() != selection:
        raise ValueError(f"Assign exactly one topic to every {subject} question")
    source_pages = [page.strip("\n") for page in pages[first - 1:last]]
    source = "\n".join(source_pages)
    next_page_offsets = list(accumulate(len(page) + 1 for page in source_pages))
    positions = []
    cursor = 0
    for number in range(1, count + 1):
        match = re.compile(rf"^ *{number}\.(?: +|$)", re.MULTILINE).search(source, cursor)
        if not match:
            raise ValueError(f"Cannot find {subject} question {number}")
        positions.append(match)
        cursor = match.end()

    stimuli = {}
    stimulus_for = {}
    for marker in GROUP.finditer(source):
        start = int(marker[1])
        stop = int(marker[2] or start)
        if (subject, start) == ("socialStudies", 2) or not selection.intersection(range(start, stop + 1)):
            continue
        passage_end = positions[start - 1].start()
        stimuli[str(start)] = shared_stimulus(subject, start, source[marker.end():passage_end])
        stimulus_for.update({number: str(start) for number in range(start, stop + 1)})

    items = []
    for number in sorted(selection):
        start = positions[number - 1].end()
        stop = positions[number].start() if number < count else len(source)
        raw = source[start:stop]
        for boundary in (GROUP, END):
            match = boundary.search(raw)
            if match:
                raw = raw[:match.start()]
        item = make_question(subject, number, raw)
        item["topic"] = topics[number]
        if number in stimulus_for:
            item["stimulus"] = stimulus_for[number]
        items.append(item)
        if subject == "languageArts" and number == 20:
            essay_start = source.index("Passage A:", start)
            essay_end = source.index("Write an Extended Response to Both Passages", essay_start)
            essay = source[essay_start:essay_end]
            essay = essay.replace("Passage B:", "\nPassage B:")
            stimuli["essay"] = reflow(essay)
            instructions = source[essay_end:].split("Type your response", 1)[0]
            items.append({
                "prompt": reflow(instructions.split("\n", 1)[1]),
                "stimulus": "essay",
                "topic": "Extended response",
            })
    missing = MISSING_COMPONENTS[subject]
    if set(missing) != set(range(1, count + 1)) - selection:
        raise ValueError(f"Each omitted {subject} question needs a missing component")
    placeholders = [
        {
            "number": number,
            "questionPage": first + bisect_right(next_page_offsets, positions[number - 1].start()),
            "component": component,
        }
        for number, component in sorted(missing.items())
    ]
    return {"subject": subject, "stimuli": stimuli, "questions": items, "missingReferences": placeholders}


def attach_solutions(sets):
    path = Path(__file__).resolve().parents[2] / "questionbank/ged_preview_solutions.json"
    solutions = json.loads(path.read_text(encoding="utf-8"))
    if solutions.keys() != {practice_set["subject"] for practice_set in sets}:
        raise ValueError("Expected one set of solutions per GED subject")
    for practice_set in sets:
        subject = practice_set["subject"]
        items = practice_set["questions"]
        by_number = {str(item.get("number", "essay")): item for item in items}
        subject_solutions = solutions[subject]
        if subject_solutions.keys() != by_number.keys():
            raise ValueError(f"GED solution coverage does not match the {subject} catalog")
        for number, item in by_number.items():
            solution = subject_solutions[number]
            answer = solution.get("answer")
            explanation = solution.get("explanation")
            if not all(isinstance(value, str) and value.strip() for value in (answer, explanation)):
                raise ValueError(f"Missing worked solution for {subject} question {number}")
            if "choices" in item and item["choices"].count(answer) != 1:
                raise ValueError(f"Answer does not identify a choice for {subject} question {number}")
            accepted = solution.get("accepted", [])
            if not isinstance(accepted, list) or not all(
                isinstance(value, str) and value.strip() for value in accepted
            ):
                raise ValueError(f"Invalid accepted answers for {subject} question {number}")
            item["solution"] = solution


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pdf", type=Path, nargs="?", default=Path("GED.pdf"))
    parser.add_argument(
        "--output", type=Path, default=Path("mobile/assets/ged/practice_sets.json")
    )
    args = parser.parse_args()
    text = subprocess.check_output(
        ["pdftotext", "-layout", "-enc", "UTF-8", str(args.pdf), "-"], encoding="utf-8"
    )
    pages = text.split("\f")
    sets = [make_set(pages, *section) for section in SECTIONS]
    attach_solutions(sets)
    args.output.write_text(json.dumps(sets, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    for practice_set in sets:
        print(practice_set["subject"], len(practice_set["questions"]))


if __name__ == "__main__":
    main()
