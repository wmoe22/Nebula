"""Check local navigation, public script paths and GED Dart file references."""
import re
from pathlib import Path
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[2]


def missing_paths():
    guides = [
        "README.md", "AGENTS.md", "scripts/README.md", "docs/PROJECT_STRUCTURE.md",
        "improve/README.md", "improve/2026-12-13-codebase-cleanup.md",
        "docs/architecture/OVERVIEW.md", "docs/development/SETUP.md",
        "docs/development/COMMANDS.md", "docs/development/CONVENTIONS.md",
        "docs/development/DATA_PIPELINE.md",
    ]
    for name in guides:
        guide = ROOT / name
        if not guide.is_file():
            yield name
            continue
        for href in re.findall(r"\]\(([^)\s]+)\)", guide.read_text()):
            url = urlsplit(href)
            if not url.scheme and not url.netloc and url.path:
                if not (guide.parent / unquote(url.path)).exists():
                    yield f"{name} -> {href}"

    scripts = ROOT / "scripts"
    for path in scripts.iterdir():
        if path.is_symlink() and not path.is_file():
            yield str(path.relative_to(ROOT))
    for name in ("ged_bank.py", "check_brand.py", "clean_ged.sh", "improve_ged.sh"):
        if not (scripts / name).is_file():
            yield f"scripts/{name}"

    for path in (ROOT / "mobile/lib/features/ged").rglob("*.dart"):
        for target in re.findall(r"^(?:import|export|part(?: of)?) '([^':]+)'", path.read_text(), re.M):
            if not (path.parent / target).is_file():
                yield f"{path.relative_to(ROOT)} -> {target}"


if __name__ == "__main__":
    errors = list(missing_paths())
    if errors:
        raise SystemExit("\n".join(errors))
    print("Project navigation, script links and relative GED Dart paths passed.")
