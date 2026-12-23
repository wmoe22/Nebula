"""Read small, raised integers from PDF coordinates without guessing missing symbols."""

import re
from .crops import layout
from .report import tokens


def notation(text):
    """Preserve operators and digits. Only normalize explicitly marked exponents."""
    text = re.sub(r"<sup>([−+-]?\d+)</sup>", r"^\1", text)
    text = re.sub(
        r"[⁰¹²³⁴⁵⁶⁷⁸⁹⁻]+",
        lambda m: "^" + m[0].translate(str.maketrans("⁰¹²³⁴⁵⁶⁷⁸⁹⁻", "0123456789-")),
        text,
    )
    text = re.sub(r"(?<!_)_([A-Za-z]+)_(?!_)", r"\1", text)
    return tokens(text.replace("−", "-"))


def positioned(rows, top, bottom):
    spans = [
        (x, y, r, b, t)
        for y, items in rows.items()
        if top <= y < bottom
        for x, r, b, t in items
    ]
    output = []
    raised = []
    for x, y, r, b, t in spans:
        if b - y <= 11 and re.fullmatch(r"[−+-]?\d+", t):
            # Require one immediately preceding larger base on a lower baseline.
            bases = [
                (left, base_y, right)
                for left, base_y, right, end, label in spans
                if left < x
                and abs(right - x) <= 2
                and 2 <= base_y - y <= 4
                and end - base_y >= 13
                and end - b >= 4
                and re.search(r"[a-zA-Z0-9)]$", label)
            ]
            if len(bases) == 1:
                raised.append(dict(x=x, y=y, exponent=t, base_y=bases[0][1]))
                output.append((bases[0][1], x, "^" + t))
                continue
        output.append((y, x, t))
    return " ".join(t for _, _, t in sorted(output)), raised


def read(job):
    lines = []
    evidence = []
    for page, top, end, _ in job["boxes"]:
        rows = layout(job["pdf"], page)[0]
        text, raised = positioned(rows, top, end)
        lines.append(text)
        evidence.extend(dict(page=page, **e) for e in raised)
    return "\n".join(lines), evidence


def numeric_signature(text):
    return [v for v in notation(text) if v.isdigit() or v in "+-×÷*/^=<>≤≥.%√:$"]


def body(data):
    return " ".join([data["stem"], *data["choices"]])


def dual(a, b):
    if not a or not b:
        return "missing_read"
    if numeric_signature(body(a)) != numeric_signature(body(b)):
        return "numeric_conflict"
    if notation(body(a)) != notation(body(b)):
        return "text_conflict"
    return "same_body"


def division_check(md, number, data):
    """Compare printed divisor)dividend with the requested dividend ÷ divisor."""
    pairs = re.findall(
        rf"(?<!\S){number}\.\s+(\d+(?:\.\d+)?)\)(\d+(?:\.\d+)?)(?=\s|$)", md
    )
    if len(pairs) != 1:
        return None
    divisor, dividend = pairs[0]
    expression = data.get("stem", "") if isinstance(data, dict) else ""
    if not isinstance(expression, str):
        return "unreadable_division"
    match = re.fullmatch(r"\s*(\d+(?:\.\d+)?)\s*[÷/]\s*(\d+(?:\.\d+)?)\s*", expression)
    if not match:
        return "unreadable_division"
    if match.groups() == (dividend, divisor):
        return "same_operands"
    if match.groups() == (divisor, dividend):
        return "reversed_operands"
    return "changed_operands"
