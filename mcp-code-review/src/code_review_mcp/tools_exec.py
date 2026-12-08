"""Execution tools: bash, run_tests, lint_typecheck, and git."""

from __future__ import annotations

import json
import re
import shutil
from typing import Any, Literal

from code_review_mcp.output import ToolError, truncate_text
from code_review_mcp.sandbox import SandboxConfig, rel_path, resolve_workspace_path, run_sandboxed

GitAction = Literal["status", "diff", "commit", "revert", "log"]

_PYTEST_FAILED_RE = re.compile(r"^FAILED\s+([^\s]+)(?:\s+-\s+(.*))?$")
_PYTEST_SUMMARY_RE = re.compile(r"^=+\s*(.+?)\s*=+$")
_TSC_DIAG_RE = re.compile(r"^(.+?)\((\d+),(\d+)\):\s+(error|warning)\s+(TS\d+):\s+(.+)$")


def run_bash(
    config: SandboxConfig,
    command: str,
    *,
    cwd: str | None = None,
    timeout_seconds: int = 30,
    allow_network: bool = False,
) -> dict[str, Any]:
    """Run a shell command inside the workspace sandbox with timeout and captured output."""
    if not command.strip():
        raise ToolError(
            "command must not be empty.",
            fix="Pass a shell command to execute.",
        )

    work_dir = resolve_workspace_path(config.workspace_root, cwd, must_exist=True)
    res = run_sandboxed(
        ["/bin/bash", "-lc", command],
        config=config,
        cwd=work_dir,
        timeout_seconds=timeout_seconds,
        allow_network=allow_network,
    )
    stdout, out_trunc = truncate_text(
        res.stdout,
        hint="Pipe output through head/tail/grep or write to a file to inspect.",
    )
    stderr, err_trunc = truncate_text(
        res.stderr,
        hint="Fix the failing command or filter stderr.",
    )
    return {
        "exit_code": res.exit_code,
        "timed_out": res.timed_out,
        "sandboxed": res.sandboxed,
        "cwd": rel_path(config.workspace_root, work_dir),
        "truncated": out_trunc or err_trunc,
        "stdout": stdout,
        "stderr": stderr,
    }


def _detect_test_command(config: SandboxConfig, paths: list[str] | None) -> tuple[str, list[str]]:
    root = config.workspace_root
    target_args: list[str] = []
    if paths:
        for p in paths:
            resolved = resolve_workspace_path(root, p, must_exist=True)
            target_args.append(rel_path(root, resolved))

    venv_pytest = root / ".venv" / "bin" / "pytest"
    if venv_pytest.exists():
        return "pytest", [str(venv_pytest), "-q", "--tb=short", *target_args]

    if shutil.which("pytest") and (
        (root / "pyproject.toml").exists()
        or (root / "tests").is_dir()
        or any(p.endswith(".py") for p in (paths or []))
    ):
        return "pytest", ["pytest", "-q", "--tb=short", *target_args]

    if (root / "package.json").exists() and shutil.which("npm"):
        cmd = ["npm", "test", "--silent"]
        if target_args:
            cmd.extend(["--", *target_args])
        return "npm", cmd

    if shutil.which("pytest"):
        return "pytest", ["pytest", "-q", "--tb=short", *target_args]

    raise ToolError(
        "Could not auto-detect a test runner in the workspace.",
        fix="Pass an explicit 'command' (e.g. command='pytest tests/') or ensure pytest/npm is installed.",
    )


def _parse_pytest_output(output: str) -> tuple[str, list[dict[str, str]]]:
    failures: list[dict[str, str]] = []
    summary = ""
    current_test: str | None = None
    current_lines: list[str] = []

    for line in output.splitlines():
        m_sum = _PYTEST_SUMMARY_RE.match(line.strip())
        if m_sum and any(k in m_sum.group(1) for k in ("passed", "failed", "error", "skipped")):
            summary = m_sum.group(1)

        m_fail = _PYTEST_FAILED_RE.match(line.strip())
        if m_fail:
            failures.append(
                {
                    "test": m_fail.group(1),
                    "message": (m_fail.group(2) or "").strip(),
                }
            )
            continue

        if line.startswith("___ ") and line.endswith(" ___"):
            if current_test and current_lines:
                failures.append({"test": current_test, "message": "\n".join(current_lines[-6:])})
            current_test = line.strip("_ ").strip()
            current_lines = []
        elif current_test is not None:
            if line.startswith("E   ") or line.startswith(">   ") or ":" in line[:80]:
                current_lines.append(line.rstrip())

    if current_test and current_lines:
        # Merge detailed tracebacks into matching FAILED entries when available.
        by_name = {f["test"].split("::")[-1]: f for f in failures}
        key = current_test.split(".")[-1]
        snippet = "\n".join(current_lines[-6:])
        if key in by_name and not by_name[key]["message"]:
            by_name[key]["message"] = snippet
        elif not any(f["test"] == current_test for f in failures):
            failures.append({"test": current_test, "message": snippet})

    deduped: list[dict[str, str]] = []
    seen: set[str] = set()
    for f in failures:
        name = f["test"]
        if name not in seen:
            seen.add(name)
            msg = f["message"][:500]
            deduped.append({"test": name, "message": msg})
        if len(deduped) >= 20:
            break

    return summary, deduped


def run_tests(
    config: SandboxConfig,
    *,
    paths: list[str] | None = None,
    command: str | None = None,
    timeout_seconds: int = 90,
) -> dict[str, Any]:
    """Run tests in the sandbox and return structured pass/fail summaries."""
    if command:
        runner = "custom"
        args = ["/bin/bash", "-lc", command]
    else:
        runner, args = _detect_test_command(config, paths)

    res = run_sandboxed(
        args,
        config=config,
        cwd=config.workspace_root,
        timeout_seconds=timeout_seconds,
        allow_network=False,
    )
    combined = (res.stdout + "\n" + res.stderr).strip()
    summary, failures = _parse_pytest_output(combined) if runner == "pytest" else ("", [])

    if not summary:
        tail_lines = [ln for ln in combined.splitlines() if ln.strip()]
        summary = tail_lines[-1] if tail_lines else ("passed" if res.exit_code == 0 else "failed")

    tail_text, tail_trunc = truncate_text(
        "\n".join(combined.splitlines()[-40:]),
        max_chars=4000,
        max_lines=40,
        hint="Pass specific test paths to narrow output.",
    )
    result: dict[str, Any] = {
        "passed": res.exit_code == 0 and not res.timed_out,
        "exit_code": res.exit_code,
        "timed_out": res.timed_out,
        "runner": runner,
        "summary": summary,
        "failure_count": len(failures),
        "failures": failures,
    }
    if res.exit_code != 0 or not failures:
        result["output_tail"] = tail_text
        result["truncated"] = tail_trunc
    return result


def _collect_lint_targets(config: SandboxConfig, paths: list[str] | None) -> tuple[list[str], list[str]]:
    py_files: list[str] = []
    js_files: list[str] = []
    if not paths:
        return ["."], []
    for raw in paths:
        resolved = resolve_workspace_path(config.workspace_root, raw, must_exist=True)
        rel = rel_path(config.workspace_root, resolved)
        if resolved.is_dir():
            py_files.append(rel)
            js_files.append(rel)
        elif resolved.suffix == ".py":
            py_files.append(rel)
        elif resolved.suffix in {".js", ".jsx", ".ts", ".tsx", ".mjs", ".cjs"}:
            js_files.append(rel)
    return py_files, js_files


def lint_typecheck(
    config: SandboxConfig,
    paths: list[str] | None = None,
    *,
    timeout_seconds: int = 30,
) -> dict[str, Any]:
    """Run available linters/typecheckers (ruff, eslint, tsc) on target paths."""
    py_targets, js_targets = _collect_lint_targets(config, paths)
    diagnostics: list[dict[str, Any]] = []
    tools_run: list[str] = []

    if py_targets and shutil.which("ruff"):
        tools_run.append("ruff")
        res = run_sandboxed(
            ["ruff", "check", "--output-format=json", *py_targets],
            config=config,
            cwd=config.workspace_root,
            timeout_seconds=timeout_seconds,
            allow_network=False,
        )
        if res.stdout.strip():
            try:
                items = json.loads(res.stdout)
                for item in items:
                    loc = item.get("location", {})
                    diagnostics.append(
                        {
                            "tool": "ruff",
                            "path": item.get("filename", ""),
                            "line": loc.get("row", 0),
                            "col": loc.get("column", 0),
                            "code": item.get("code", ""),
                            "message": item.get("message", ""),
                        }
                    )
            except json.JSONDecodeError:
                pass
    elif py_targets and py_targets != ["."]:
        # Syntax check fallback when ruff is unavailable.
        tools_run.append("python-py_compile")
        res = run_sandboxed(
            ["python3", "-m", "py_compile", *py_targets],
            config=config,
            cwd=config.workspace_root,
            timeout_seconds=timeout_seconds,
            allow_network=False,
        )
        if res.exit_code != 0 and res.stderr.strip():
            diagnostics.append(
                {
                    "tool": "py_compile",
                    "path": py_targets[0],
                    "line": 0,
                    "col": 0,
                    "code": "SyntaxError",
                    "message": res.stderr.strip()[:400],
                }
            )

    if js_targets and shutil.which("eslint"):
        tools_run.append("eslint")
        res = run_sandboxed(
            ["eslint", "--format=json", *js_targets],
            config=config,
            cwd=config.workspace_root,
            timeout_seconds=timeout_seconds,
            allow_network=False,
        )
        if res.stdout.strip():
            try:
                files = json.loads(res.stdout)
                for f in files:
                    fpath = f.get("filePath", "")
                    for msg in f.get("messages", []):
                        diagnostics.append(
                            {
                                "tool": "eslint",
                                "path": fpath,
                                "line": msg.get("line", 0),
                                "col": msg.get("column", 0),
                                "code": msg.get("ruleId") or "eslint",
                                "message": msg.get("message", ""),
                            }
                        )
            except json.JSONDecodeError:
                pass

    if (config.workspace_root / "tsconfig.json").exists() and shutil.which("tsc"):
        tools_run.append("tsc")
        res = run_sandboxed(
            ["tsc", "--noEmit", "--pretty", "false"],
            config=config,
            cwd=config.workspace_root,
            timeout_seconds=timeout_seconds,
            allow_network=False,
        )
        for line in (res.stdout + "\n" + res.stderr).splitlines():
            m = _TSC_DIAG_RE.match(line.strip())
            if m:
                diagnostics.append(
                    {
                        "tool": "tsc",
                        "path": m.group(1),
                        "line": int(m.group(2)),
                        "col": int(m.group(3)),
                        "code": m.group(5),
                        "message": m.group(6),
                    }
                )

    max_diags = 50
    truncated = len(diagnostics) > max_diags
    return {
        "ok": len(diagnostics) == 0,
        "tools_run": tools_run,
        "diagnostic_count": len(diagnostics),
        "truncated": truncated,
        "diagnostics": diagnostics[:max_diags],
    }


def _run_git(config: SandboxConfig, args: list[str], *, timeout_seconds: int = 20) -> str:
    if not shutil.which("git"):
        raise ToolError("git is not installed on PATH.", fix="Install git.")
    res = run_sandboxed(
        ["git", *args],
        config=config,
        cwd=config.workspace_root,
        timeout_seconds=timeout_seconds,
        allow_network=False,
    )
    if res.exit_code != 0:
        err = res.stderr.strip() or res.stdout.strip() or f"git {args[0]} failed"
        raise ToolError(
            f"git {args[0]} failed: {err}",
            fix="Check git status or verify paths and arguments.",
        )
    return res.stdout


def git_tool(
    config: SandboxConfig,
    *,
    action: GitAction = "status",
    paths: list[str] | None = None,
    message: str | None = None,
    staged: bool = False,
    stage_all: bool = False,
    commit_ref: str | None = None,
    max_lines: int = 200,
) -> dict[str, Any]:
    """Run safe local git operations: status, diff, commit, revert, log."""
    resolved_paths: list[str] = []
    if paths:
        for p in paths:
            target = resolve_workspace_path(config.workspace_root, p, must_exist=False)
            resolved_paths.append(rel_path(config.workspace_root, target))

    if action == "status":
        branch = _run_git(config, ["rev-parse", "--abbrev-ref", "HEAD"]).strip()
        porcelain = _run_git(config, ["status", "--porcelain=v1"])
        staged_files: list[str] = []
        unstaged_files: list[str] = []
        untracked_files: list[str] = []
        for line in porcelain.splitlines():
            if len(line) < 4:
                continue
            x, y, file_part = line[0], line[1], line[3:]
            if x == "?" and y == "?":
                untracked_files.append(file_part)
            else:
                if x not in (" ", "?"):
                    staged_files.append(file_part)
                if y not in (" ", "?"):
                    unstaged_files.append(file_part)
        return {
            "branch": branch,
            "clean": not (staged_files or unstaged_files or untracked_files),
            "staged": staged_files,
            "unstaged": unstaged_files,
            "untracked": untracked_files,
        }

    if action == "diff":
        cmd = ["diff"]
        if staged:
            cmd.append("--cached")
        if resolved_paths:
            cmd.append("--")
            cmd.extend(resolved_paths)
        raw = _run_git(config, cmd)
        bounded, truncated = truncate_text(
            raw,
            max_lines=max(1, min(max_lines, 500)),
            hint="Pass specific 'paths' to narrow the diff.",
        )
        return {
            "staged": staged,
            "truncated": truncated,
            "diff": bounded,
        }

    if action == "commit":
        if not message or not message.strip():
            raise ToolError(
                "commit message is required for action='commit'.",
                fix="Pass a clear commit message, e.g. message='fix: handle empty input'.",
            )
        if stage_all:
            _run_git(config, ["add", "-u"])
        elif resolved_paths:
            _run_git(config, ["add", "--", *resolved_paths])
        out = _run_git(config, ["commit", "-m", message.strip()])
        head = _run_git(config, ["rev-parse", "--short", "HEAD"]).strip()
        return {"committed": True, "head": head, "output": out.strip()}

    if action == "revert":
        if resolved_paths:
            _run_git(config, ["checkout", "--", *resolved_paths])
            return {"reverted": "working_tree", "paths": resolved_paths}
        if commit_ref:
            out = _run_git(config, ["revert", "--no-edit", commit_ref])
            return {"reverted": "commit", "commit_ref": commit_ref, "output": out.strip()}
        raise ToolError(
            "action='revert' requires 'paths' (to undo working tree edits) or 'commit_ref' (to revert a commit).",
            fix="Pass paths=['file.py'] or commit_ref='HEAD'.",
        )

    if action == "log":
        raw = _run_git(config, ["log", "-n", "15", "--oneline"])
        return {"commits": [line for line in raw.splitlines() if line.strip()]}

    raise ToolError(
        f"Unsupported git action '{action}'.",
        fix="Use one of: 'status', 'diff', 'commit', 'revert', 'log'.",
    )
