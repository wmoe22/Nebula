"""Local, page-scoped transcription checks. Never send document pages to a model."""

import hashlib
import re
import subprocess
from functools import lru_cache
from pathlib import Path
from urllib.parse import quote

SAVED = Path(__file__).resolve().parents[2] / "saved"
CITATION = re.compile(
    r"(GED (?:Language|Math|Science|Social|Answer Explanations|pretest)\.pdf), PDF pages? (\d+)(?:[–-](\d+))?"
)


def citation(lines, number):
    # Ignore visual placeholders for unrelated items. Stop at a section boundary.
    for i in range(number - 1, max(-1, number - 151), -1):
        line = lines[i]
        if i != number - 1 and line.startswith(("## ", "### ")):
            break
        match = CITATION.search(line)
        if match and not line.startswith("> Visual needed"):
            name, first, last = match.groups()
            return name, int(first), int(last or first), i + 1
    return None


def normalize(text):
    return " ".join(text.replace("**", "").split())


@lru_cache(maxsize=6)
def pages(name):
    path = SAVED / name
    if not path.is_file() or path.is_symlink():
        return "", []
    with path.open("rb") as f:
        sha = hashlib.file_digest(f, "sha256").hexdigest()
    result = subprocess.run(
        ["pdftotext", "-layout", str(path), "-"],
        capture_output=True,
        check=True,
        timeout=60,
    )
    return sha, [
        normalize(page) for page in result.stdout.decode().rstrip("\f").split("\f")
    ]


def locate(lines, number):
    ref = citation(lines, number)
    if not ref:
        return dict(status="uncited")
    name, first, last, marker = ref
    sha, document = pages(name)
    info = dict(pdf=name, first=first, last=last, citation_line=marker, sha256=sha)
    if not 1 <= first <= last <= len(document):
        return dict(**info, status="unavailable")
    text = normalize(lines[number - 1])
    if len(text) < 16 or CITATION.search(text) or text.startswith(("~~~", "###", "> ")):
        return dict(**info, status="insufficient_text")
    matches = [i for i in range(first, last + 1) if text in document[i - 1]]
    status = (
        "text_found"
        if len(matches) == 1
        else ("multiple_pages" if matches else "not_located")
    )
    return dict(**info, status=status, matches=matches)


def attach(flag, lines, folder):
    ref = locate(lines, flag["line"])
    flag["reference"] = ref
    if ref["status"] in {"uncited", "unavailable"}:
        return
    page = ref["matches"][0] if ref["status"] == "text_found" else ref["first"]
    ref["link"] = "../../saved/" + quote(ref["pdf"]) + f"#page={page}"
    if flag["kind"] != "spacing_gap":
        return
    # A single-page citation can be inspected even if text extraction failed.
    if ref["first"] != ref["last"] and ref["status"] != "text_found":
        return
    dest = folder / "pages"
    if dest.is_symlink():
        raise ValueError("Refusing redirected PDF previews")
    dest.mkdir(exist_ok=True)
    preview = dest / f"{ref['sha256'][:16]}-{page}.png"
    if preview.is_symlink():
        raise ValueError("Refusing redirected PDF preview")
    if not preview.exists():
        result = subprocess.run(
            [
                "pdftoppm",
                "-singlefile",
                "-f",
                str(page),
                "-l",
                str(page),
                "-scale-to",
                "1550",
                "-png",
                str(SAVED / ref["pdf"]),
            ],
            capture_output=True,
            timeout=30,
            check=True,
        )
        if not result.stdout.startswith(b"\x89PNG"):
            raise ValueError("Unexpected page render")
        from tempfile import NamedTemporaryFile

        with NamedTemporaryFile(dir=dest, delete=False) as f:
            f.write(result.stdout)
        Path(f.name).replace(preview)
    ref["preview"] = str(preview.relative_to(folder))
