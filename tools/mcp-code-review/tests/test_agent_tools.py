"""Unit and integration tests for code_review_mcp tools."""

from __future__ import annotations

from pathlib import Path
import subprocess

import pytest

from code_review_mcp import tools_exec, tools_fs, tools_state, tools_web
from code_review_mcp.output import ToolError, truncate_text
from code_review_mcp.sandbox import SandboxConfig, bwrap_available


@pytest.fixture()
def workspace(tmp_path: Path) -> SandboxConfig:
    subprocess.run(["git", "init"], cwd=tmp_path, check=True, capture_output=True)
    subprocess.run(["git", "config", "user.email", "test@example.com"], cwd=tmp_path, check=True)
    subprocess.run(["git", "config", "user.name", "Test User"], cwd=tmp_path, check=True)
    (tmp_path / "src").mkdir()
    (tmp_path / "src" / "app.py").write_text(
        "def add(a: int, b: int) -> int:\n    return a + b\n",
        encoding="utf-8",
    )
    subprocess.run(["git", "add", "."], cwd=tmp_path, check=True)
    subprocess.run(["git", "commit", "-m", "init"], cwd=tmp_path, check=True, capture_output=True)
    return SandboxConfig(workspace_root=tmp_path, use_bwrap=True, allow_network=False)


def test_truncate_text_bounds_lines_and_chars() -> None:
    text = "\n".join(f"line {i}" for i in range(50))
    out, truncated = truncate_text(text, max_lines=10, max_chars=5000, hint="Read fewer lines.")
    assert truncated is True
    assert "40 lines omitted" in out
    assert "Read fewer lines." in out


def test_path_escape_rejected_with_fix_hint(workspace: SandboxConfig) -> None:
    with pytest.raises(ToolError) as exc:
        tools_fs.read_file(workspace, "../etc/passwd")
    assert "Fix:" in str(exc.value)


def test_read_edit_write_and_auto_lint(workspace: SandboxConfig) -> None:
    read_res = tools_fs.read_file(workspace, "src/app.py", start_line=1, end_line=2)
    assert read_res["total_lines"] == 2
    assert "1: def add" in read_res["content"]

    # Non-unique edit fails with line numbers and fix hint.
    tools_fs.write_file(workspace, "src/dup.py", "x = 1\nx = 1\n", run_lint=False)
    with pytest.raises(ToolError) as exc:
        tools_fs.edit_file(workspace, "src/dup.py", "x = 1", "x = 2")
    assert "matched 2 times" in str(exc.value)
    assert "Fix:" in str(exc.value)

    # Edit introducing an unused import triggers auto-lint diagnostics.
    edit_res = tools_fs.edit_file(
        workspace,
        "src/app.py",
        "def add(a: int, b: int) -> int:",
        "import os\n\ndef add(a: int, b: int) -> int:",
        lint_fn=tools_exec.lint_typecheck,
    )
    assert edit_res["replacements"] == 1
    assert "lint" in edit_res
    assert edit_res["lint"]["ok"] is False
    assert any("os" in d["message"] for d in edit_res["lint"]["diagnostics"])


def test_glob_and_grep(workspace: SandboxConfig) -> None:
    g = tools_fs.glob_files(workspace, "**/*.py")
    assert "src/app.py" in g["files"]

    s = tools_fs.grep_search(workspace, "def add")
    assert s["count"] == 1
    assert s["matches"][0]["path"] == "src/app.py"
    assert s["matches"][0]["line"] == 1


def test_bash_sandbox_prevents_host_writes(workspace: SandboxConfig) -> None:
    res = tools_exec.run_bash(workspace, "pwd && echo ok")
    assert res["exit_code"] == 0
    assert "ok" in res["stdout"]
    if bwrap_available():
        assert res["sandboxed"] is True
        outside = tools_exec.run_bash(workspace, "touch /var/tmp/should_fail_sandbox_test")
        assert outside["exit_code"] != 0


def test_run_tests_structured_failures(workspace: SandboxConfig) -> None:
    tools_fs.write_file(
        workspace,
        "test_sample.py",
        "def test_pass():\n    assert 1 + 1 == 2\n\ndef test_fail():\n    assert 1 == 2\n",
        run_lint=False,
    )
    res = tools_exec.run_tests(workspace, paths=["test_sample.py"])
    assert res["passed"] is False
    assert res["exit_code"] == 1
    assert res["failure_count"] >= 1
    assert any("test_fail" in f["test"] for f in res["failures"])


def test_git_status_diff_commit_and_revert(workspace: SandboxConfig) -> None:
    tools_fs.edit_file(
        workspace,
        "src/app.py",
        "return a + b",
        "return a + b + 1",
        run_lint=False,
    )
    st = tools_exec.git_tool(workspace, action="status")
    assert st["clean"] is False
    assert "src/app.py" in st["unstaged"]

    diff = tools_exec.git_tool(workspace, action="diff")
    assert "return a + b + 1" in diff["diff"]

    # Cheap undo via revert on working tree paths.
    rev = tools_exec.git_tool(workspace, action="revert", paths=["src/app.py"])
    assert rev["reverted"] == "working_tree"
    assert tools_exec.git_tool(workspace, action="status")["clean"] is True

    # Commit flow.
    tools_fs.write_file(workspace, "src/new.py", "VAL = 42\n", run_lint=False)
    commit_res = tools_exec.git_tool(
        workspace,
        action="commit",
        paths=["src/new.py"],
        message="add new.py",
    )
    assert commit_res["committed"] is True


def test_todo_lifecycle(workspace: SandboxConfig) -> None:
    added = tools_state.manage_todo(workspace, action="add", title="Write tests")
    assert added["total"] == 1
    item_id = added["items"][0]["id"]

    updated = tools_state.manage_todo(workspace, action="update", id=item_id, status="done")
    assert updated["counts"]["done"] == 1

    removed = tools_state.manage_todo(workspace, action="remove", id=item_id)
    assert removed["total"] == 0


def test_browser_screenshot_local_html(workspace: SandboxConfig) -> None:
    tools_fs.write_file(
        workspace,
        "index.html",
        "<html><body><h1>Hello Sandbox</h1></body></html>",
        run_lint=False,
    )
    res = tools_web.browser_screenshot(
        workspace,
        "index.html",
        width=800,
        height=600,
        wait_ms=200,
        save_path="shot.png",
    )
    assert res["bytes"] > 100
    assert res["saved_path"] == "shot.png"
    assert (workspace.workspace_root / "shot.png").exists()
