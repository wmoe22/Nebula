"""Check shared palette parity and prevent new hard-coded UI colors or fonts."""

import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
BASELINE = ROOT / "scripts/brand_exceptions.tsv"
MOBILE_THEME = "mobile/lib/core/theme/app_theme.dart"
WEB_THEME = "web/app/brand.css"
WEB_ROLES = {
    "page": "background",
    "surface": "surfaceLow",
    "raised": "surfaceHigh",
    "ink": "textPrimary",
    "muted": "textMuted",
    "line": "border",
    "control-line": "controlBorder",
    "action": "primary",
    "action-hover": "primaryDark",
    "on-action": "onPrimary",
    "selected": "primaryContainer",
    "focus": "focusRing",
    "warning": "streakOrange",
    "success": "success",
    "error": "error",
    "error-surface": "errorContainer",
}

DART_STYLE = re.compile(
    r"""\b(?:Color\s*\(\s*0x[\da-fA-F]+|Color\.(?:fromARGB|fromRGBO|from)\s*\([^)]*\)"""
    r"""|(?:Cupertino)?Colors\.(?!transparent\b)\w+"""
    r"""|fontFamily\s*:\s*['"][^'"\n]+['"])""",
)
WEB_COLOR = re.compile(
    r"(?<![\w-])#(?:[\da-f]{8}|[\da-f]{6}|[\da-f]{4}|[\da-f]{3})(?![\w-])"
    r"|\b(?:rgba?|hsla?|hwb|lab|lch|oklab|oklch|color)\(\s*[^()]*\)",
    re.IGNORECASE,
)
CSS_STYLE = re.compile(
    r"(?<![^;{])\s*(?:color|(?:background|border|outline)(?:-color)?|fill|stroke)"
    r"\s*:\s*(?!transparent\b|currentcolor\b|inherit\b|initial\b|unset\b|revert\b|none\b)"
    r"([a-z]+)\s*(?=[;}])"
    r"|\b(font(?:-family)?:(?!\s*var\(--font-)\s*[^;{}]+)",
    re.IGNORECASE,
)
INLINE_FONT = re.compile(r"""\bfontFamily\s*:\s*['"](?!var\(--font-)[^'"\n]+['"]""")
TAILWIND_STYLE = re.compile(
    r"(?<![\w-])(?:bg|text|border(?:-[trblxyse])?|ring(?:-offset)?|outline|fill|stroke|"
    r"divide|shadow|accent|caret|decoration|from|via|to)-"
    r"(?:(?:slate|gray|zinc|neutral|stone|red|orange|amber|yellow|lime|green|emerald|"
    r"teal|cyan|sky|blue|indigo|violet|purple|fuchsia|pink|rose|mauve|olive|mist|taupe)-\d+"
    r"|(?:white|black)(?![\w-]))(?:/\d+)?"
)
COMMENTS = re.compile(r"/\*.*?\*/|^[ \t]*//[^\n]*", re.MULTILINE | re.DOTALL)


def ui_styles():
    sources = (
        (ROOT / "mobile/lib", {".dart"}),
        (ROOT / "web/app", {".css", ".ts", ".tsx"}),
        (ROOT / "web/components", {".css", ".ts", ".tsx"}),
    )
    locations = defaultdict(list)
    for directory, extensions in sources:
        for path in sorted(directory.rglob("*")):
            if path.suffix not in extensions or path.name.endswith(
                (".g.dart", ".freezed.dart")
            ):
                continue
            relative = path.relative_to(ROOT).as_posix()
            if relative in {MOBILE_THEME, WEB_THEME}:
                continue
            source = COMMENTS.sub(
                lambda match: "\n" * match[0].count("\n"),
                path.read_text(encoding="utf-8"),
            )
            patterns = {
                ".dart": (DART_STYLE,),
                ".css": (WEB_COLOR, CSS_STYLE, TAILWIND_STYLE),
            }.get(path.suffix, (WEB_COLOR, TAILWIND_STYLE, INLINE_FONT))
            for pattern in patterns:
                for match in pattern.finditer(source):
                    value = next((group for group in match.groups() if group), match[0])
                    value = " ".join(value.lower().split())
                    locations[relative, value].append(
                        source.count("\n", 0, match.start()) + 1
                    )
    return locations


def luminance(rgb):
    def linear(channel):
        value = channel / 255
        return value / 12.92 if value <= 0.04045 else ((value + 0.055) / 1.055) ** 2.4

    red, green, blue = map(linear, bytes.fromhex(rgb))
    return 0.2126 * red + 0.7152 * green + 0.0722 * blue


def contrast_errors(mode, theme):
    levels = {role: luminance(theme[field]) for role, field in WEB_ROLES.items()}
    pairs = [
        ("on-action", "action", 4.5),
        ("on-action", "action-hover", 4.5),
        ("error", "error-surface", 4.5),
    ]
    for surface in ("page", "surface", "raised", "selected"):
        for role in ("ink", "muted", "success", "error", "warning"):
            pairs.append((role, surface, 4.5))
        for role in ("control-line", "focus"):
            pairs.append((role, surface, 3))

    for foreground, background, minimum in pairs:
        low, high = sorted((levels[foreground], levels[background]))
        ratio = (high + 0.05) / (low + 0.05)
        if ratio < minimum:
            yield f"{mode}: {foreground} on {background} is {ratio:.3f}:1, needs {minimum}:1"


def palette_errors():
    dart = (ROOT / MOBILE_THEME).read_text(encoding="utf-8")
    css = (ROOT / WEB_THEME).read_text(encoding="utf-8")
    themes = []
    for mode in ("light", "dark"):
        theme = re.search(
            rf"static const {mode} = AppPalette\((.*?)\n  \);", dart, re.DOTALL
        )
        if theme is None:
            return [f"{MOBILE_THEME}: could not read AppPalette.{mode}"]
        themes.append(
            dict(re.findall(r"(\w+): Color\(0xFF([\da-fA-F]{6})\)", theme[1]))
        )

    errors = []
    for role, field in WEB_ROLES.items():
        values = tuple(re.findall(rf"--brand-{role}:\s*#([\da-f]{{6}});", css))
        expected = tuple(theme.get(field, "").lower() for theme in themes)
        if values != expected:
            errors.append(
                f"{WEB_THEME}: --brand-{role} must match AppPalette.{field} in both themes"
            )
    for mode, theme in zip(("light", "dark"), themes):
        if theme.get("textSecondary") != theme.get("textMuted"):
            errors.append(f"{mode}: textSecondary must match the shared muted role")
        if all(field in theme for field in WEB_ROLES.values()):
            errors.extend(contrast_errors(mode, theme))
    return errors


def main():
    baseline = Counter()
    for row in BASELINE.read_text(encoding="utf-8").splitlines():
        if row and not row.startswith("#"):
            path, value, count = row.split("\t")
            baseline[path, value] = int(count)

    locations = ui_styles()
    current = Counter({key: len(lines) for key, lines in locations.items()})
    errors = palette_errors()
    for path, value in sorted(current - baseline):
        key = path, value
        lines = ", ".join(map(str, locations[key]))
        errors.append(
            f"{path}:{lines}: use a shared brand token for {value!r} (found {current[key]}, baseline {baseline[key]})"
        )
    for path, value in sorted(baseline - current):
        key = path, value
        errors.append(
            f"{path}: reduce the baseline count for {value!r} to {current[key]}"
        )
    if errors:
        print("\n".join(errors), file=sys.stderr)
        print("See docs/BRAND_GUIDELINES.md.", file=sys.stderr)
        return 1
    print("Brand checks passed.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
