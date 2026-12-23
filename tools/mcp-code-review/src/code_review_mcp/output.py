"""Output truncation and actionable error helpers."""

from __future__ import annotations

DEFAULT_MAX_CHARS = 12_000
DEFAULT_MAX_LINES = 250


class ToolError(ValueError):
    """Error raised when a tool call fails, including a concrete fix hint."""

    def __init__(self, message: str, fix: str | None = None) -> None:
        full = f"{message} Fix: {fix}" if fix else message
        super().__init__(full)
        self.message = message
        self.fix = fix


def truncate_text(
    text: str,
    *,
    max_chars: int = DEFAULT_MAX_CHARS,
    max_lines: int = DEFAULT_MAX_LINES,
    hint: str = "Narrow the command or read a smaller range.",
) -> tuple[str, bool]:
    """Bound text by line count and character count, returning (output, truncated)."""
    if not text:
        return "", False

    lines = text.splitlines(keepends=True)
    truncated = False
    omitted_lines = 0

    if len(lines) > max_lines:
        omitted_lines = len(lines) - max_lines
        lines = lines[:max_lines]
        truncated = True

    joined = "".join(lines)
    omitted_chars = 0
    if len(joined) > max_chars:
        omitted_chars = len(joined) - max_chars
        joined = joined[:max_chars]
        truncated = True

    if not truncated:
        return joined, False

    details = []
    if omitted_lines:
        details.append(f"{omitted_lines} lines omitted")
    if omitted_chars:
        details.append(f"{omitted_chars} chars omitted")
    footer = f"\n...[TRUNCATED: {', '.join(details)}. {hint}]"
    return joined.rstrip("\n") + footer, True
