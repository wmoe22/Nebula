"""Unit tests for repository operations and boundary validation."""

from __future__ import annotations

import subprocess
from pathlib import Path

import pytest

from code_review_mcp import repo


def _git(cwd: Path, *args: str) -> str:
    proc = subprocess.run(
        ["git", *args],
        cwd=cwd,
        capture_output=True,
        text=True,
        check=True,
    )
    return proc.stdout


@pytest.fixture()
def sample_repo(tmp_path: Path) -> Path:
    _git(tmp_path, "init", "-b", "main")
    _git(tmp_path, "config", "user.name", "Reviewer")
    _git(tmp_path, "config", "user.email", "reviewer@example.com")

    app_py = tmp_path / "app.py"
    app_py.write_text("def greet(name: str) -> str:\n    return f'hello {name}'\n", encoding="utf-8")
    _git(tmp_path, "add", "app.py")
    _git(tmp_path, "commit", "-m", "initial commit")

    app_py.write_text(
        "def greet(name: str) -> str:\n    return f'hi {name}'\n\n"
        "def farewell(name: str) -> str:\n    return f'bye {name}'\n",
        encoding="utf-8",
    )
    (tmp_path / "notes.txt").write_text("untracked note\n", encoding="utf-8")
    return tmp_path


def test_path_traversal_and_absolute_paths_rejected(sample_repo: Path) -> None:
    with pytest.raises(repo.RepoError, match="escapes repository root"):
        repo.resolve_repo_path(sample_repo, "../outside.txt")

    with pytest.raises(repo.RepoError, match="Absolute paths"):
        repo.resolve_repo_path(sample_repo, "/etc/passwd")

    with pytest.raises(repo.RepoError, match="non-empty"):
        repo.resolve_repo_path(sample_repo, "")


def test_invalid_git_ref_rejected(sample_repo: Path) -> None:
    with pytest.raises(repo.RepoError, match="Invalid git ref"):
        repo.validate_git_ref("--exec=evil")

    with pytest.raises(repo.RepoError, match="Invalid git ref"):
        repo.validate_git_ref("main; rm -rf /")


def test_get_changed_files_and_diff(sample_repo: Path) -> None:
    changed = repo.get_changed_files(sample_repo)
    assert changed["branch"] == "main"
    assert changed["count"] == 2
    paths = {entry["path"]: entry["status"] for entry in changed["files"]}
    assert paths["app.py"] == "M"
    assert paths["notes.txt"] == "??"

    diff = repo.get_diff(sample_repo, mode="unstaged", paths=["app.py"])
    assert diff["mode"] == "unstaged"
    assert diff["truncated"] is False
    assert "-    return f'hello {name}'" in diff["diff"]
    assert "+    return f'hi {name}'" in diff["diff"]


def test_read_file_lines_and_binary_guard(sample_repo: Path) -> None:
    result = repo.read_file_lines(sample_repo, "app.py", start_line=4, end_line=5)
    assert result["start_line"] == 4
    assert result["end_line"] == 5
    assert "4: def farewell(name: str) -> str:" in result["content"]

    binary_file = sample_repo / "blob.bin"
    binary_file.write_bytes(b"\x00\x01\x02\x03")
    with pytest.raises(repo.RepoError, match="binary file"):
        repo.read_file_lines(sample_repo, "blob.bin")


def test_search_code_and_history(sample_repo: Path) -> None:
    matches = repo.search_code(sample_repo, "farewell", glob="*.py")
    assert matches["count"] == 1
    assert matches["matches"][0]["path"] == "app.py"
    assert matches["matches"][0]["line"] == 4

    history = repo.get_file_history(sample_repo, path="app.py", limit=5)
    assert history["count"] == 1
    assert history["commits"][0]["subject"] == "initial commit"


def test_list_files_and_repo_overview(sample_repo: Path) -> None:
    sub = sample_repo / "pkg"
    sub.mkdir()
    (sub / "mod.ts").write_text("export function runTask() {}\n", encoding="utf-8")

    listed = repo.list_files(sample_repo, path="pkg")
    assert listed["total"] == 1
    assert listed["files"] == ["pkg/mod.ts"]

    overview = repo.get_repo_overview(sample_repo)
    assert overview["branch"] == "main"
    assert overview["head_commit"]["subject"] == "initial commit"
    assert overview["total_files"] >= 3
    assert ".py" in overview["file_extensions"]


def test_commit_details_blame_and_symbols(sample_repo: Path) -> None:
    details = repo.get_commit_details(sample_repo, "HEAD")
    assert details["commit"]["subject"] == "initial commit"
    assert "app.py" in details["details"]

    blame = repo.get_file_blame(sample_repo, "app.py", start_line=1, end_line=2)
    assert len(blame["lines"]) == 2
    assert blame["lines"][0]["author"] == "Reviewer"

    py_symbols = repo.get_file_symbols(sample_repo, "app.py")
    assert [s["name"] for s in py_symbols["symbols"]] == ["greet", "farewell"]

    ts_file = sample_repo / "widget.ts"
    ts_file.write_text("export class ReviewPanel {}\nexport interface Finding {}\n", encoding="utf-8")
    ts_symbols = repo.get_file_symbols(sample_repo, "widget.ts")
    assert [s["name"] for s in ts_symbols["symbols"]] == ["ReviewPanel", "Finding"]


def test_write_file_create_overwrite_append_and_parents(sample_repo: Path) -> None:
    created = repo.write_file(sample_repo, "nested/dir/hello.txt", "line 1\nline 2\n")
    assert created == {
        "path": "nested/dir/hello.txt",
        "mode": "create",
        "created": True,
        "bytes_written": 14,
        "total_lines": 2,
    }
    assert (sample_repo / "nested/dir/hello.txt").read_text(encoding="utf-8") == "line 1\nline 2\n"

    with pytest.raises(repo.RepoError, match="already exists"):
        repo.write_file(sample_repo, "nested/dir/hello.txt", "dup", mode="create")

    overwritten = repo.write_file(sample_repo, "nested/dir/hello.txt", "reset\n", mode="overwrite")
    assert overwritten == {
        "path": "nested/dir/hello.txt",
        "mode": "overwrite",
        "created": False,
        "bytes_written": 6,
        "total_lines": 1,
    }
    assert (sample_repo / "nested/dir/hello.txt").read_text(encoding="utf-8") == "reset\n"

    appended = repo.write_file(sample_repo, "nested/dir/hello.txt", "more\nlast\n", mode="append")
    assert appended == {
        "path": "nested/dir/hello.txt",
        "mode": "append",
        "created": False,
        "bytes_written": 10,
        "total_lines": 3,
    }
    assert (sample_repo / "nested/dir/hello.txt").read_text(encoding="utf-8") == "reset\nmore\nlast\n"

    with pytest.raises(repo.RepoError, match="Parent directory does not exist"):
        repo.write_file(sample_repo, "missing_dir/file.txt", "x", create_parents=False)


def test_write_file_security_and_validation_guards(sample_repo: Path, tmp_path_factory: pytest.TempPathFactory) -> None:
    for bad_path in (".git/config", ".git/hooks/pre-commit", "sub/../.git/HEAD", ".git"):
        with pytest.raises(repo.RepoError, match=r"\.git"):
            repo.write_file(sample_repo, bad_path, "evil", mode="overwrite")

    with pytest.raises(repo.RepoError, match="escapes repository root"):
        repo.write_file(sample_repo, "../outside.txt", "evil")

    (sample_repo / "subdir").mkdir()
    with pytest.raises(repo.RepoError, match="existing directory"):
        repo.write_file(sample_repo, "subdir", "evil", mode="overwrite")

    outside = tmp_path_factory.mktemp("outside")
    (sample_repo / "escape_link").symlink_to(outside)
    with pytest.raises(repo.RepoError, match="escapes repository root"):
        repo.write_file(sample_repo, "escape_link/pwn.txt", "evil")

    binary_file = sample_repo / "blob.bin"
    binary_file.write_bytes(b"\x00\x01\x02\x03")
    with pytest.raises(repo.RepoError, match="binary file"):
        repo.write_file(sample_repo, "blob.bin", "text", mode="overwrite")
    with pytest.raises(repo.RepoError, match="binary file"):
        repo.write_file(sample_repo, "blob.bin", "text", mode="append")

    with pytest.raises(repo.RepoError, match="null bytes"):
        repo.write_file(sample_repo, "bad.txt", "abc\x00def")

    with pytest.raises(repo.RepoError, match="Unsupported write mode"):
        repo.write_file(sample_repo, "bad.txt", "abc", mode="replace")  # type: ignore[arg-type]

    with pytest.raises(repo.RepoError, match="maximum write size"):
        repo.write_file(sample_repo, "huge.txt", "a" * (repo.MAX_WRITE_BYTES + 1))

    repo.write_file(sample_repo, "near_limit.txt", "a" * (repo.MAX_WRITE_BYTES - 5))
    with pytest.raises(repo.RepoError, match="exceeds maximum size"):
        repo.write_file(sample_repo, "near_limit.txt", "123456", mode="append")


def test_edit_file_operations_and_guards(sample_repo: Path) -> None:
    edited = repo.edit_file(
        sample_repo,
        "app.py",
        "    return f'hi {name}'",
        "    return f'hola {name}'",
    )
    assert edited == {
        "path": "app.py",
        "replacements": 1,
        "total_lines": 5,
    }
    assert "hola {name}" in (sample_repo / "app.py").read_text(encoding="utf-8")

    repo.write_file(sample_repo, "repeat.txt", "foo one\nfoo two\nfoo three\n")
    with pytest.raises(repo.RepoError, match="matched 3 times"):
        repo.edit_file(sample_repo, "repeat.txt", "foo", "bar")

    all_edited = repo.edit_file(sample_repo, "repeat.txt", "foo", "bar", replace_all=True)
    assert all_edited == {
        "path": "repeat.txt",
        "replacements": 3,
        "total_lines": 3,
    }
    assert (sample_repo / "repeat.txt").read_text(encoding="utf-8") == "bar one\nbar two\nbar three\n"

    with pytest.raises(repo.RepoError, match="Target text not found"):
        repo.edit_file(sample_repo, "repeat.txt", "missing", "x")

    with pytest.raises(repo.RepoError, match="non-empty"):
        repo.edit_file(sample_repo, "repeat.txt", "", "x")

    with pytest.raises(repo.RepoError, match="null bytes"):
        repo.edit_file(sample_repo, "repeat.txt", "bar", "x\x00y")

    with pytest.raises(repo.RepoError, match=r"\.git"):
        repo.edit_file(sample_repo, ".git/config", "core", "other")

    (sample_repo / "blob.bin").write_bytes(b"\x00\x01\x02")
    with pytest.raises(repo.RepoError, match="binary file"):
        repo.edit_file(sample_repo, "blob.bin", "a", "b")

    with pytest.raises(repo.RepoError, match="File not found"):
        repo.edit_file(sample_repo, "nonexistent.txt", "a", "b")
