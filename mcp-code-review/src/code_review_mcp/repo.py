"""Repository operations and boundary validation for code review tools."""

from __future__ import annotations

import ast
import re
import subprocess
from collections import Counter
from dataclasses import asdict, dataclass
from pathlib import Path
from typing import Any, Literal

MAX_READ_LINES = 400
MAX_DIFF_LINES = 800
MAX_SEARCH_MATCHES = 200
MAX_HISTORY_LIMIT = 50
MAX_LIST_FILES = 500
MAX_BLAME_LINES = 200
MAX_WRITE_BYTES = 1_000_000
WriteMode = Literal["create", "overwrite", "append"]
_GIT_REF_RE = re.compile(r"^[A-Za-z0-9_./~^@{}]+$")
_SYMBOL_PATTERNS: dict[str, re.Pattern[str]] = {
    ".ts": re.compile(
        r"^(?:export\s+)?(?:async\s+)?(?:function|class|interface|type|enum)\s+([A-Za-z_][A-Za-z0-9_]*)"
    ),
    ".tsx": re.compile(
        r"^(?:export\s+)?(?:async\s+)?(?:function|class|interface|type|enum)\s+([A-Za-z_][A-Za-z0-9_]*)"
    ),
    ".js": re.compile(
        r"^(?:export\s+)?(?:async\s+)?(?:function|class)\s+([A-Za-z_][A-Za-z0-9_]*)"
    ),
    ".jsx": re.compile(
        r"^(?:export\s+)?(?:async\s+)?(?:function|class)\s+([A-Za-z_][A-Za-z0-9_]*)"
    ),
    ".dart": re.compile(
        r"^(?:abstract\s+)?(?:class|mixin|enum|extension)\s+([A-Za-z_][A-Za-z0-9_]*)"
    ),
    ".sql": re.compile(
        r"^CREATE\s+(?:OR\s+REPLACE\s+)?(?:TABLE|VIEW|FUNCTION|POLICY|INDEX)\s+(?:IF\s+NOT\s+EXISTS\s+)?([A-Za-z0-9_.\"]+)",
        re.IGNORECASE,
    ),
}


class RepoError(ValueError):
    """Raised when a repository operation fails validation or execution."""


@dataclass(frozen=True)
class ChangedFile:
    status: str
    path: str


@dataclass(frozen=True)
class SearchMatch:
    path: str
    line: int
    text: str


@dataclass(frozen=True)
class CommitEntry:
    sha: str
    author: str
    date: str
    subject: str


@dataclass(frozen=True)
class WriteResult:
    path: str
    mode: WriteMode
    created: bool
    bytes_written: int
    total_lines: int


@dataclass(frozen=True)
class EditResult:
    path: str
    replacements: int
    total_lines: int


def resolve_repo_root(repo_root: str | Path) -> Path:
    """Resolve and verify an existing directory as the repository root."""
    root = Path(repo_root).expanduser().resolve()
    if not root.is_dir():
        raise RepoError(f"Repository root is not a directory: {repo_root}")
    return root


def resolve_repo_path(repo_root: Path, relative_path: str) -> Path:
    """Resolve a relative path and enforce that it stays inside repo_root."""
    if not relative_path or "\x00" in relative_path:
        raise RepoError("Path must be a non-empty string without null bytes.")

    candidate = Path(relative_path)
    if candidate.is_absolute():
        raise RepoError(f"Absolute paths are not allowed: {relative_path}")

    resolved = (repo_root / candidate).resolve()
    try:
        resolved.relative_to(repo_root)
    except ValueError as exc:
        raise RepoError(f"Path escapes repository root: {relative_path}") from exc
    return resolved


def resolve_writable_path(repo_root: Path, relative_path: str) -> Path:
    """Resolve a writable path inside repo_root, rejecting .git internals and directories."""
    resolved = resolve_repo_path(repo_root, relative_path)
    rel = resolved.relative_to(repo_root)
    if rel.parts and rel.parts[0] == ".git":
        raise RepoError(f"Cannot write inside .git directory: {relative_path}")
    if resolved.is_dir():
        raise RepoError(f"Path is an existing directory: {relative_path}")
    return resolved


def _ensure_not_binary(raw_bytes: bytes, path: str, verb: str = "modify") -> None:
    if b"\x00" in raw_bytes[:8192]:
        raise RepoError(f"Cannot {verb} binary file: {path}")


def validate_git_ref(ref: str) -> str:
    """Validate a git ref or range expression to prevent flag injection."""
    if not ref or ref.startswith("-") or not _GIT_REF_RE.fullmatch(ref):
        raise RepoError(f"Invalid git ref: {ref!r}")
    return ref


def _run_git(repo_root: Path, args: list[str]) -> str:
    proc = subprocess.run(
        ["git", *args],
        cwd=repo_root,
        capture_output=True,
        text=True,
        check=False,
    )
    if proc.returncode != 0:
        detail = proc.stderr.strip() or proc.stdout.strip() or f"exit {proc.returncode}"
        raise RepoError(f"git {' '.join(args)} failed: {detail}")
    return proc.stdout


def _truncate_lines(text: str, max_lines: int) -> tuple[str, bool, int]:
    lines = text.splitlines()
    total = len(lines)
    if total <= max_lines:
        return text, False, total
    return "\n".join(lines[:max_lines]), True, total


def get_changed_files(
    repo_root: Path,
    *,
    base_ref: str | None = None,
) -> dict[str, Any]:
    """Return branch info and changed files in the working tree or against base_ref."""
    branch = _run_git(repo_root, ["rev-parse", "--abbrev-ref", "HEAD"]).strip()

    if base_ref is not None:
        safe_ref = validate_git_ref(base_ref)
        raw = _run_git(repo_root, ["diff", "--name-status", f"{safe_ref}...HEAD"])
        files = []
        for line in raw.splitlines():
            if not line.strip():
                continue
            parts = line.split("\t", 1)
            status = parts[0].strip()
            path = parts[1].strip() if len(parts) > 1 else ""
            files.append(ChangedFile(status=status, path=path))
        return {
            "branch": branch,
            "scope": f"{safe_ref}...HEAD",
            "count": len(files),
            "files": [asdict(f) for f in files],
        }

    raw = _run_git(repo_root, ["status", "--porcelain=v1"])
    files = []
    for line in raw.splitlines():
        if len(line) < 4:
            continue
        status = line[:2].strip() or "M"
        path = line[3:].strip()
        files.append(ChangedFile(status=status, path=path))
    return {
        "branch": branch,
        "scope": "working_tree",
        "count": len(files),
        "files": [asdict(f) for f in files],
    }


def get_diff(
    repo_root: Path,
    *,
    mode: Literal["unstaged", "staged", "range"] = "unstaged",
    base_ref: str | None = None,
    target_ref: str | None = None,
    paths: list[str] | None = None,
    context_lines: int = 3,
    max_lines: int = MAX_DIFF_LINES,
) -> dict[str, Any]:
    """Return a bounded unified diff for working tree, staged, or ref-range changes."""
    if context_lines < 0 or context_lines > 20:
        raise RepoError("context_lines must be between 0 and 20.")
    if max_lines < 1 or max_lines > MAX_DIFF_LINES:
        raise RepoError(f"max_lines must be between 1 and {MAX_DIFF_LINES}.")

    args = ["diff", f"-U{context_lines}"]
    if mode == "staged":
        args.append("--cached")
    elif mode == "range":
        if not base_ref:
            raise RepoError("base_ref is required when mode is 'range'.")
        safe_base = validate_git_ref(base_ref)
        if target_ref:
            safe_target = validate_git_ref(target_ref)
            args.append(f"{safe_base}...{safe_target}")
        else:
            args.append(safe_base)
    elif mode != "unstaged":
        raise RepoError(f"Unsupported diff mode: {mode!r}")

    if paths:
        resolved_rel = [
            resolve_repo_path(repo_root, p).relative_to(repo_root).as_posix()
            for p in paths
        ]
        args.extend(["--", *resolved_rel])

    raw_diff = _run_git(repo_root, args)
    content, truncated, total_lines = _truncate_lines(raw_diff, max_lines)
    return {
        "mode": mode,
        "truncated": truncated,
        "total_lines": total_lines,
        "diff": content,
    }


def read_file_lines(
    repo_root: Path,
    path: str,
    *,
    start_line: int = 1,
    end_line: int = 200,
) -> dict[str, Any]:
    """Read a bounded 1-based line range from a text file inside repo_root."""
    if start_line < 1:
        raise RepoError("start_line must be >= 1.")
    if end_line < start_line:
        raise RepoError("end_line must be >= start_line.")
    if end_line - start_line + 1 > MAX_READ_LINES:
        raise RepoError(f"Cannot read more than {MAX_READ_LINES} lines per call.")

    target = resolve_repo_path(repo_root, path)
    if not target.is_file():
        raise RepoError(f"File not found: {path}")

    raw_bytes = target.read_bytes()
    _ensure_not_binary(raw_bytes, path, verb="read")

    lines = raw_bytes.decode("utf-8", errors="replace").splitlines()
    total_lines = len(lines)
    actual_end = min(end_line, total_lines)
    selected = lines[start_line - 1 : actual_end]
    numbered = "\n".join(
        f"{idx}: {line}" for idx, line in enumerate(selected, start=start_line)
    )
    return {
        "path": target.relative_to(repo_root).as_posix(),
        "start_line": start_line,
        "end_line": actual_end,
        "total_lines": total_lines,
        "content": numbered,
    }


def search_code(
    repo_root: Path,
    pattern: str,
    *,
    glob: str | None = None,
    max_matches: int = 50,
    case_sensitive: bool = True,
) -> dict[str, Any]:
    """Search the repository with ripgrep and return structured matches."""
    if not pattern:
        raise RepoError("Search pattern must be non-empty.")
    if max_matches < 1 or max_matches > MAX_SEARCH_MATCHES:
        raise RepoError(f"max_matches must be between 1 and {MAX_SEARCH_MATCHES}.")

    args = [
        "rg",
        "--line-number",
        "--no-heading",
        "--color=never",
        "--max-count",
        str(max_matches),
    ]
    if not case_sensitive:
        args.append("--ignore-case")
    if glob:
        if "\x00" in glob or glob.startswith("-"):
            raise RepoError(f"Invalid glob pattern: {glob!r}")
        args.extend(["--glob", glob])

    args.extend(["--", pattern, "."])
    proc = subprocess.run(
        args,
        cwd=repo_root,
        capture_output=True,
        text=True,
        check=False,
    )
    if proc.returncode not in (0, 1):
        detail = proc.stderr.strip() or f"exit {proc.returncode}"
        raise RepoError(f"rg failed: {detail}")

    matches: list[SearchMatch] = []
    for raw_line in proc.stdout.splitlines():
        parts = raw_line.split(":", 2)
        if len(parts) < 3:
            continue
        rel_path = parts[0].removeprefix("./")
        try:
            line_no = int(parts[1])
        except ValueError:
            continue
        matches.append(SearchMatch(path=rel_path, line=line_no, text=parts[2]))
        if len(matches) >= max_matches:
            break

    return {
        "pattern": pattern,
        "count": len(matches),
        "matches": [asdict(m) for m in matches],
    }


def get_file_history(
    repo_root: Path,
    *,
    path: str | None = None,
    limit: int = 10,
) -> dict[str, Any]:
    """Return recent git commits for the repository or a specific file."""
    if limit < 1 or limit > MAX_HISTORY_LIMIT:
        raise RepoError(f"limit must be between 1 and {MAX_HISTORY_LIMIT}.")

    args = [
        "log",
        f"-n{limit}",
        "--date=iso-strict",
        "--pretty=format:%H%x1f%an%x1f%ad%x1f%s",
    ]
    resolved_rel: str | None = None
    if path is not None:
        resolved_rel = resolve_repo_path(repo_root, path).relative_to(repo_root).as_posix()
        args.extend(["--", resolved_rel])

    raw = _run_git(repo_root, args)
    commits: list[CommitEntry] = []
    for line in raw.splitlines():
        if not line.strip():
            continue
        parts = line.split("\x1f", 3)
        if len(parts) != 4:
            continue
        commits.append(
            CommitEntry(
                sha=parts[0],
                author=parts[1],
                date=parts[2],
                subject=parts[3],
            )
        )

    return {
        "path": resolved_rel,
        "count": len(commits),
        "commits": [asdict(c) for c in commits],
    }


def _list_repo_paths(
    repo_root: Path,
    *,
    subdir: str | None = None,
    glob: str | None = None,
) -> list[str]:
    search_root = "."
    if subdir is not None:
        resolved = resolve_repo_path(repo_root, subdir)
        if not resolved.is_dir():
            raise RepoError(f"Directory not found: {subdir}")
        search_root = resolved.relative_to(repo_root).as_posix() or "."

    args = ["rg", "--files"]
    if glob:
        if "\x00" in glob or glob.startswith("-"):
            raise RepoError(f"Invalid glob pattern: {glob!r}")
        args.extend(["--glob", glob])
    args.extend(["--", search_root])

    proc = subprocess.run(
        args,
        cwd=repo_root,
        capture_output=True,
        text=True,
        check=False,
    )
    if proc.returncode not in (0, 1):
        detail = proc.stderr.strip() or f"exit {proc.returncode}"
        raise RepoError(f"rg --files failed: {detail}")

    paths = [line.removeprefix("./") for line in proc.stdout.splitlines() if line.strip()]
    paths.sort()
    return paths


def list_files(
    repo_root: Path,
    *,
    path: str | None = None,
    glob: str | None = None,
    max_results: int = 200,
) -> dict[str, Any]:
    """List non-ignored repository files, optionally scoped to a subdirectory or glob."""
    if max_results < 1 or max_results > MAX_LIST_FILES:
        raise RepoError(f"max_results must be between 1 and {MAX_LIST_FILES}.")

    all_paths = _list_repo_paths(repo_root, subdir=path, glob=glob)
    truncated = len(all_paths) > max_results
    selected = all_paths[:max_results]
    return {
        "path": path or ".",
        "total": len(all_paths),
        "truncated": truncated,
        "files": selected,
    }


def get_repo_overview(repo_root: Path) -> dict[str, Any]:
    """Return branch, HEAD commit, working tree summary, and top-level file breakdown."""
    branch = _run_git(repo_root, ["rev-parse", "--abbrev-ref", "HEAD"]).strip()
    head_raw = _run_git(
        repo_root,
        ["log", "-n1", "--date=iso-strict", "--pretty=format:%H%x1f%an%x1f%ad%x1f%s"],
    ).strip()
    head_commit: dict[str, str] | None = None
    if head_raw:
        parts = head_raw.split("\x1f", 3)
        if len(parts) == 4:
            head_commit = asdict(CommitEntry(sha=parts[0], author=parts[1], date=parts[2], subject=parts[3]))

    changed = get_changed_files(repo_root)
    all_files = _list_repo_paths(repo_root)

    top_dirs: Counter[str] = Counter()
    extensions: Counter[str] = Counter()
    for rel in all_files:
        top = rel.split("/", 1)[0] if "/" in rel else "."
        top_dirs[top] += 1
        ext = Path(rel).suffix.lower() or "(none)"
        extensions[ext] += 1

    return {
        "branch": branch,
        "head_commit": head_commit,
        "working_tree_changes": changed["count"],
        "total_files": len(all_files),
        "top_level_directories": dict(top_dirs.most_common(25)),
        "file_extensions": dict(extensions.most_common(20)),
    }


def get_commit_details(
    repo_root: Path,
    ref: str,
    *,
    max_lines: int = MAX_DIFF_LINES,
) -> dict[str, Any]:
    """Return metadata, changed file stats, and bounded patch for a commit ref."""
    if max_lines < 1 or max_lines > MAX_DIFF_LINES:
        raise RepoError(f"max_lines must be between 1 and {MAX_DIFF_LINES}.")

    safe_ref = validate_git_ref(ref)
    raw = _run_git(
        repo_root,
        [
            "show",
            "--stat",
            "--patch",
            "--date=iso-strict",
            "--pretty=format:%H%x1f%an%x1f%ad%x1f%s%n",
            safe_ref,
        ],
    )
    first_line, _, rest = raw.partition("\n")
    parts = first_line.split("\x1f", 3)
    commit = (
        asdict(CommitEntry(sha=parts[0], author=parts[1], date=parts[2], subject=parts[3]))
        if len(parts) == 4
        else {"ref": safe_ref}
    )
    content, truncated, total_lines = _truncate_lines(rest.lstrip("\n"), max_lines)
    return {
        "commit": commit,
        "truncated": truncated,
        "total_lines": total_lines,
        "details": content,
    }


def get_file_blame(
    repo_root: Path,
    path: str,
    *,
    start_line: int = 1,
    end_line: int = 100,
) -> dict[str, Any]:
    """Return line-by-line git blame metadata for a bounded line range."""
    if start_line < 1:
        raise RepoError("start_line must be >= 1.")
    if end_line < start_line:
        raise RepoError("end_line must be >= start_line.")
    if end_line - start_line + 1 > MAX_BLAME_LINES:
        raise RepoError(f"Cannot blame more than {MAX_BLAME_LINES} lines per call.")

    target = resolve_repo_path(repo_root, path)
    if not target.is_file():
        raise RepoError(f"File not found: {path}")
    rel = target.relative_to(repo_root).as_posix()

    raw = _run_git(
        repo_root,
        ["blame", "--line-porcelain", f"-L{start_line},{end_line}", "--", rel],
    )
    entries: list[dict[str, Any]] = []
    current_sha = ""
    current_author = ""
    current_time = ""
    line_no = start_line
    for raw_line in raw.splitlines():
        if raw_line.startswith("\t"):
            entries.append(
                {
                    "line": line_no,
                    "sha": current_sha[:12],
                    "author": current_author,
                    "author_time": current_time,
                    "text": raw_line[1:],
                }
            )
            line_no += 1
        elif " " in raw_line:
            key, val = raw_line.split(" ", 1)
            if len(key) == 40 and all(c in "0123456789abcdef" for c in key):
                current_sha = key
            elif key == "author":
                current_author = val
            elif key == "author-time":
                current_time = val

    return {
        "path": rel,
        "start_line": start_line,
        "end_line": start_line + len(entries) - 1 if entries else start_line - 1,
        "lines": entries,
    }


def get_file_symbols(repo_root: Path, path: str) -> dict[str, Any]:
    """Return a structural outline of top-level classes, functions, and types in a file."""
    target = resolve_repo_path(repo_root, path)
    if not target.is_file():
        raise RepoError(f"File not found: {path}")

    raw_bytes = target.read_bytes()
    _ensure_not_binary(raw_bytes, path, verb="parse")

    text = raw_bytes.decode("utf-8", errors="replace")
    rel = target.relative_to(repo_root).as_posix()
    suffix = target.suffix.lower()
    symbols: list[dict[str, Any]] = []

    if suffix == ".py":
        try:
            tree = ast.parse(text, filename=rel)
        except SyntaxError as exc:
            raise RepoError(f"Python syntax error in {rel}: {exc.msg}") from exc
        for node in ast.walk(tree):
            if isinstance(node, (ast.ClassDef, ast.FunctionDef, ast.AsyncFunctionDef)):
                kind = "class" if isinstance(node, ast.ClassDef) else "function"
                symbols.append(
                    {
                        "kind": kind,
                        "name": node.name,
                        "line": node.lineno,
                        "end_line": node.end_lineno or node.lineno,
                    }
                )
        symbols.sort(key=lambda item: item["line"])
        return {"path": rel, "count": len(symbols), "symbols": symbols}

    pattern = _SYMBOL_PATTERNS.get(suffix)
    if pattern is not None:
        for idx, line in enumerate(text.splitlines(), start=1):
            match = pattern.match(line.strip())
            if match:
                symbols.append(
                    {
                        "kind": "declaration",
                        "name": match.group(1),
                        "line": idx,
                    }
                )

    return {"path": rel, "count": len(symbols), "symbols": symbols}


def write_file(
    repo_root: Path,
    path: str,
    content: str,
    *,
    mode: WriteMode = "create",
    create_parents: bool = True,
) -> dict[str, Any]:
    """Create, overwrite, or append UTF-8 text to a scoped file inside repo_root."""
    if mode not in ("create", "overwrite", "append"):
        raise RepoError(f"Unsupported write mode: {mode!r}")
    if "\x00" in content:
        raise RepoError("File content must not contain null bytes.")

    encoded = content.encode("utf-8")
    if len(encoded) > MAX_WRITE_BYTES:
        raise RepoError(f"Content exceeds maximum write size of {MAX_WRITE_BYTES} bytes.")

    target = resolve_writable_path(repo_root, path)
    existed = target.exists()

    if mode == "create":
        if existed:
            raise RepoError(f"File already exists: {path}")
        if target.is_symlink():
            raise RepoError(f"Refusing to create file at symlink: {path}")
    else:
        existing_bytes = b""
        if existed:
            if not target.is_file():
                raise RepoError(f"Path is not a regular file: {path}")
            existing_bytes = target.read_bytes()
            _ensure_not_binary(existing_bytes, path, verb="write")
        elif target.is_symlink():
            raise RepoError(f"Refusing to write through broken symlink: {path}")

        if mode == "append" and len(existing_bytes) + len(encoded) > MAX_WRITE_BYTES:
            raise RepoError(f"Appended file exceeds maximum size of {MAX_WRITE_BYTES} bytes.")

    if create_parents:
        try:
            target.parent.mkdir(parents=True, exist_ok=True)
        except OSError as exc:
            raise RepoError(f"Failed to create parent directories for {path}: {exc}") from exc
    elif not target.parent.is_dir():
        raise RepoError(f"Parent directory does not exist for: {path}")

    target = resolve_writable_path(repo_root, path)

    if mode == "append":
        with target.open("ab") as fh:
            fh.write(encoded)
        final_text = (existing_bytes + encoded).decode("utf-8", errors="replace")
    else:
        target.write_bytes(encoded)
        final_text = content

    return asdict(
        WriteResult(
            path=target.relative_to(repo_root).as_posix(),
            mode=mode,
            created=not existed,
            bytes_written=len(encoded),
            total_lines=len(final_text.splitlines()),
        )
    )


def edit_file(
    repo_root: Path,
    path: str,
    target: str,
    replacement: str,
    *,
    replace_all: bool = False,
) -> dict[str, Any]:
    """Replace an exact target string in an existing UTF-8 text file inside repo_root."""
    if not target or "\x00" in target:
        raise RepoError("target must be a non-empty string without null bytes.")
    if "\x00" in replacement:
        raise RepoError("replacement must not contain null bytes.")

    file_path = resolve_writable_path(repo_root, path)
    if not file_path.is_file():
        raise RepoError(f"File not found: {path}")

    raw_bytes = file_path.read_bytes()
    _ensure_not_binary(raw_bytes, path, verb="edit")
    try:
        original = raw_bytes.decode("utf-8")
    except UnicodeDecodeError as exc:
        raise RepoError(f"File is not valid UTF-8: {path}") from exc

    count = original.count(target)
    if count == 0:
        raise RepoError(f"Target text not found in {path}.")
    if not replace_all and count > 1:
        raise RepoError(
            f"Target text matched {count} times in {path}; provide more context or set replace_all=True."
        )

    updated = original.replace(target, replacement) if replace_all else original.replace(target, replacement, 1)
    replacements = count if replace_all else 1
    encoded = updated.encode("utf-8")
    if len(encoded) > MAX_WRITE_BYTES:
        raise RepoError(f"Edited file exceeds maximum size of {MAX_WRITE_BYTES} bytes.")

    file_path.write_bytes(encoded)
    return asdict(
        EditResult(
            path=file_path.relative_to(repo_root).as_posix(),
            replacements=replacements,
            total_lines=len(updated.splitlines()),
        )
    )
