"""Filesystem and search tools: read_file, edit_file, write_file, glob, grep."""

from __future__ import annotations

import json
from pathlib import Path
import shutil
from typing import Any, Callable, Literal

from code_review_mcp.output import ToolError, truncate_text
from code_review_mcp.sandbox import SandboxConfig, rel_path, resolve_workspace_path, run_sandboxed

MAX_READ_LINES = 400
MAX_WRITE_BYTES = 1_000_000
MAX_GLOB_RESULTS = 200
MAX_GREP_RESULTS = 100

LintCallback = Callable[[SandboxConfig, list[str]], dict[str, Any]]


def _read_utf8_text(target: Path, display_path: str) -> str:
    if target.is_dir():
        raise ToolError(
            f"'{display_path}' is a directory, not a file.",
            fix="Use 'glob' to list files inside this directory.",
        )
    raw = target.read_bytes()
    if b"\x00" in raw[:8192]:
        raise ToolError(
            f"'{display_path}' appears to be a binary file.",
            fix="Only read or edit UTF-8 text files.",
        )
    try:
        return raw.decode("utf-8")
    except UnicodeDecodeError as exc:
        raise ToolError(
            f"'{display_path}' is not valid UTF-8 text.",
            fix="Inspect the file encoding or avoid editing non-UTF-8 files.",
        ) from exc


def read_file(
    config: SandboxConfig,
    path: str,
    *,
    start_line: int = 1,
    end_line: int | None = None,
) -> dict[str, Any]:
    """Read a bounded 1-based line range from a UTF-8 text file."""
    target = resolve_workspace_path(config.workspace_root, path, must_exist=True)
    display = rel_path(config.workspace_root, target)
    text = _read_utf8_text(target, display)

    lines = text.splitlines()
    total_lines = len(lines)
    if total_lines == 0:
        return {
            "path": display,
            "start_line": 1,
            "end_line": 0,
            "total_lines": 0,
            "truncated": False,
            "content": "",
        }

    if start_line < 1:
        raise ToolError(
            f"start_line={start_line} must be >= 1.",
            fix="Pass start_line=1 or higher.",
        )
    if start_line > total_lines:
        raise ToolError(
            f"start_line={start_line} exceeds total_lines={total_lines} in '{display}'.",
            fix=f"Pass start_line between 1 and {total_lines}.",
        )

    requested_end = total_lines if end_line is None else end_line
    if requested_end < start_line:
        raise ToolError(
            f"end_line={requested_end} is less than start_line={start_line}.",
            fix="Pass end_line >= start_line.",
        )

    capped_end = min(requested_end, start_line + MAX_READ_LINES - 1, total_lines)
    line_truncated = capped_end < min(requested_end, total_lines)

    numbered = [
        f"{idx}: {lines[idx - 1]}" for idx in range(start_line, capped_end + 1)
    ]
    joined, char_truncated = truncate_text(
        "\n".join(numbered),
        hint=f"Call read_file('{display}', start_line={capped_end + 1}) to continue.",
    )
    truncated = line_truncated or char_truncated
    result: dict[str, Any] = {
        "path": display,
        "start_line": start_line,
        "end_line": capped_end,
        "total_lines": total_lines,
        "truncated": truncated,
        "content": joined,
    }
    if line_truncated and not char_truncated:
        result["next_start_line"] = capped_end + 1
    return result


def edit_file(
    config: SandboxConfig,
    path: str,
    old_string: str,
    new_string: str,
    *,
    replace_all: bool = False,
    run_lint: bool = True,
    lint_fn: LintCallback | None = None,
) -> dict[str, Any]:
    """Replace an exact string in a UTF-8 file; fails if missing or ambiguous."""
    if not old_string:
        raise ToolError(
            "old_string must not be empty.",
            fix="Provide the exact non-empty text to replace, or use 'write_file'.",
        )
    if old_string == new_string:
        raise ToolError(
            "old_string and new_string are identical.",
            fix="Provide a different new_string.",
        )
    if "\x00" in new_string:
        raise ToolError(
            "new_string contains null bytes.",
            fix="Remove null bytes from new_string.",
        )

    target = resolve_workspace_path(config.workspace_root, path, must_exist=True)
    display = rel_path(config.workspace_root, target)
    original = _read_utf8_text(target, display)

    count = original.count(old_string)
    if count == 0:
        raise ToolError(
            f"old_string was not found in '{display}'.",
            fix=f"Call read_file('{display}') to verify exact text, indentation, and line breaks.",
        )
    if count > 1 and not replace_all:
        match_lines: list[int] = []
        offset = 0
        while len(match_lines) < 5:
            pos = original.find(old_string, offset)
            if pos == -1:
                break
            match_lines.append(original.count("\n", 0, pos) + 1)
            offset = pos + len(old_string)
        raise ToolError(
            f"old_string matched {count} times in '{display}' (at lines {match_lines}).",
            fix="Include more surrounding lines in old_string to make it unique, or pass replace_all=True.",
        )

    updated = original.replace(old_string, new_string) if replace_all else original.replace(old_string, new_string, 1)
    if len(updated.encode("utf-8")) > MAX_WRITE_BYTES:
        raise ToolError(
            f"Resulting file exceeds {MAX_WRITE_BYTES} bytes limit.",
            fix="Keep edited files under 1 MB.",
        )

    target.write_text(updated, encoding="utf-8")
    result: dict[str, Any] = {
        "path": display,
        "replacements": count if replace_all else 1,
        "bytes_written": len(updated.encode("utf-8")),
    }
    if run_lint and lint_fn is not None:
        result["lint"] = lint_fn(config, [display])
    return result


def write_file(
    config: SandboxConfig,
    path: str,
    content: str,
    *,
    mode: Literal["overwrite", "append", "create_only"] = "overwrite",
    create_parents: bool = True,
    run_lint: bool = True,
    lint_fn: LintCallback | None = None,
) -> dict[str, Any]:
    """Create, overwrite, or append UTF-8 text to a file inside the workspace."""
    if "\x00" in content:
        raise ToolError(
            "content contains null bytes.",
            fix="Only write UTF-8 text with write_file.",
        )
    if len(content.encode("utf-8")) > MAX_WRITE_BYTES:
        raise ToolError(
            f"content exceeds {MAX_WRITE_BYTES} bytes limit.",
            fix="Write smaller files or split content.",
        )

    target = resolve_workspace_path(config.workspace_root, path, must_exist=False)
    display = rel_path(config.workspace_root, target)

    if target.exists() and target.is_dir():
        raise ToolError(
            f"'{display}' is an existing directory.",
            fix="Pass a file path inside the directory instead.",
        )
    if mode == "create_only" and target.exists():
        raise ToolError(
            f"File '{display}' already exists and mode='create_only'.",
            fix="Use mode='overwrite' or 'edit_file' to modify an existing file.",
        )

    if not target.parent.exists():
        if not create_parents:
            raise ToolError(
                f"Parent directory '{rel_path(config.workspace_root, target.parent)}' does not exist.",
                fix="Pass create_parents=True or create the directory first.",
            )
        target.parent.mkdir(parents=True, exist_ok=True)

    if mode == "append" and target.exists():
        existing = _read_utf8_text(target, display)
        final_text = existing + content
    else:
        final_text = content

    target.write_text(final_text, encoding="utf-8")
    result: dict[str, Any] = {
        "path": display,
        "mode": mode,
        "bytes_written": len(final_text.encode("utf-8")),
    }
    if run_lint and lint_fn is not None:
        result["lint"] = lint_fn(config, [display])
    return result


def glob_files(
    config: SandboxConfig,
    pattern: str,
    *,
    path: str | None = None,
    max_results: int = MAX_GLOB_RESULTS,
) -> dict[str, Any]:
    """Find files inside the workspace matching a glob pattern."""
    if not pattern.strip():
        raise ToolError(
            "pattern must not be empty.",
            fix="Provide a glob pattern such as '**/*.py' or '*.ts'.",
        )
    limit = max(1, min(max_results, MAX_GLOB_RESULTS))
    base = resolve_workspace_path(config.workspace_root, path, must_exist=True)
    if not base.is_dir():
        raise ToolError(
            f"'{rel_path(config.workspace_root, base)}' is not a directory.",
            fix="Pass a directory path for 'path' or omit it to search the workspace root.",
        )

    matches: list[str] = []
    if shutil.which("rg"):
        res = run_sandboxed(
            ["rg", "--files", "--glob", pattern, "."],
            config=config,
            cwd=base,
            timeout_seconds=15,
            allow_network=False,
        )
        if res.exit_code not in (0, 1):
            raise ToolError(
                f"glob failed: {res.stderr.strip() or 'ripgrep error'}.",
                fix="Check the glob pattern syntax (e.g. '**/*.py').",
            )
        for line in res.stdout.splitlines():
            line = line.strip()
            if not line:
                continue
            full = (base / line).resolve()
            try:
                rel = full.relative_to(config.workspace_root).as_posix()
            except ValueError:
                continue
            if ".git/" in rel or rel.startswith(".git"):
                continue
            matches.append(rel)
    else:
        for candidate in base.glob(pattern):
            if candidate.is_file():
                rel = candidate.resolve().relative_to(config.workspace_root).as_posix()
                if ".git/" not in rel and not rel.startswith(".git"):
                    matches.append(rel)

    matches.sort()
    truncated = len(matches) > limit
    return {
        "pattern": pattern,
        "base": rel_path(config.workspace_root, base),
        "count": min(len(matches), limit),
        "total_matched": len(matches),
        "truncated": truncated,
        "files": matches[:limit],
    }


def grep_search(
    config: SandboxConfig,
    pattern: str,
    *,
    path: str | None = None,
    glob: str | None = None,
    case_sensitive: bool = True,
    literal: bool = False,
    max_results: int = MAX_GREP_RESULTS,
) -> dict[str, Any]:
    """Search files with ripgrep and return structured line matches."""
    if not pattern:
        raise ToolError(
            "pattern must not be empty.",
            fix="Provide a non-empty search pattern.",
        )
    if not shutil.which("rg"):
        raise ToolError(
            "ripgrep (rg) is not installed on PATH.",
            fix="Install ripgrep (rg) or use bash with grep.",
        )

    limit = max(1, min(max_results, MAX_GREP_RESULTS))
    target = resolve_workspace_path(config.workspace_root, path, must_exist=True)
    search_cwd = target if target.is_dir() else target.parent
    search_arg = "." if target.is_dir() else target.name

    cmd = ["rg", "--json", "--line-number", "--no-heading"]
    if not case_sensitive:
        cmd.append("--ignore-case")
    if literal:
        cmd.append("--fixed-strings")
    if glob:
        cmd.extend(["--glob", glob])
    cmd.extend(["--", pattern, search_arg])

    res = run_sandboxed(
        cmd,
        config=config,
        cwd=search_cwd,
        timeout_seconds=20,
        allow_network=False,
    )
    if res.exit_code == 2:
        raise ToolError(
            f"Invalid grep pattern or arguments: {res.stderr.strip()}.",
            fix="Fix the regex syntax or pass literal=True for plain text search.",
        )

    matches: list[dict[str, Any]] = []
    truncated = False
    for raw_line in res.stdout.splitlines():
        if not raw_line.strip():
            continue
        try:
            event = json.loads(raw_line)
        except json.JSONDecodeError:
            continue
        if event.get("type") != "match":
            continue
        data = event["data"]
        file_text = data["path"]["text"]
        full_file = (search_cwd / file_text).resolve()
        try:
            display = full_file.relative_to(config.workspace_root).as_posix()
        except ValueError:
            continue
        line_text = data["lines"]["text"].rstrip("\r\n")
        if len(line_text) > 300:
            line_text = line_text[:300] + "..."
        matches.append(
            {
                "path": display,
                "line": data["line_number"],
                "text": line_text,
            }
        )
        if len(matches) >= limit:
            truncated = True
            break

    return {
        "pattern": pattern,
        "count": len(matches),
        "truncated": truncated,
        "matches": matches,
    }
