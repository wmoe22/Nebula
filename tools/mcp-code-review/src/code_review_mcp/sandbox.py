"""Path confinement and bubblewrap (bwrap) process sandboxing."""

from __future__ import annotations

from dataclasses import dataclass
import os
from pathlib import Path
import shutil
import subprocess

from code_review_mcp.output import ToolError


@dataclass(frozen=True, slots=True)
class SandboxConfig:
    """Configuration for workspace confinement and OS-level process sandboxing."""

    workspace_root: Path
    use_bwrap: bool = True
    allow_network: bool = False


@dataclass(frozen=True, slots=True)
class ExecResult:
    """Captured result from a sandboxed subprocess."""

    exit_code: int
    stdout: str
    stderr: str
    timed_out: bool
    sandboxed: bool


def resolve_workspace_root(workspace_root: str | Path) -> Path:
    """Resolve and validate the workspace root directory."""
    root = Path(workspace_root).expanduser().resolve()
    if not root.exists():
        raise ToolError(
            f"Workspace root does not exist: {root}.",
            fix="Pass an existing directory to --workspace-root.",
        )
    if not root.is_dir():
        raise ToolError(
            f"Workspace root is not a directory: {root}.",
            fix="Pass a directory path to --workspace-root.",
        )
    return root


def resolve_workspace_path(
    root: Path,
    raw_path: str | None = None,
    *,
    must_exist: bool = False,
    allow_git_internals: bool = False,
) -> Path:
    """Resolve a path strictly inside root, rejecting traversal and .git writes."""
    if raw_path is None or raw_path == "" or raw_path == ".":
        target = root
    else:
        candidate = Path(raw_path)
        target = (candidate if candidate.is_absolute() else root / candidate).resolve()

    try:
        rel = target.relative_to(root)
    except ValueError as exc:
        raise ToolError(
            f"Path '{raw_path}' escapes workspace root '{root}'.",
            fix="Use a relative path inside the workspace (e.g. 'src/app.py').",
        ) from exc

    if not allow_git_internals and ".git" in rel.parts:
        raise ToolError(
            f"Refusing to access git internal path '{rel}'.",
            fix="Use the 'git' tool for repository operations instead of editing '.git' directly.",
        )

    if must_exist and not target.exists():
        raise ToolError(
            f"Path does not exist: '{rel}'.",
            fix="Use 'glob' to find existing files or check the spelling.",
        )

    return target


def rel_path(root: Path, path: Path) -> str:
    """Return a clean POSIX path relative to root."""
    rel = path.relative_to(root).as_posix()
    return "." if rel == "" else rel


def bwrap_available() -> bool:
    """Return True if bubblewrap (bwrap) is installed on PATH."""
    return shutil.which("bwrap") is not None


def build_bwrap_command(
    args: list[str],
    *,
    workspace_root: Path,
    cwd: Path,
    allow_network: bool,
) -> list[str]:
    """Wrap command args in a bubblewrap sandbox scoped to workspace_root."""
    bwrap_bin = shutil.which("bwrap")
    if not bwrap_bin:
        raise ToolError(
            "Bubblewrap (bwrap) is not installed on PATH.",
            fix="Install bubblewrap or start the server with --no-sandbox.",
        )

    cmd = [
        bwrap_bin,
        "--ro-bind",
        "/",
        "/",
        "--dev",
        "/dev",
        "--proc",
        "/proc",
        "--tmpfs",
        "/tmp",
        "--bind",
        str(workspace_root),
        str(workspace_root),
        "--unshare-pid",
        "--die-with-parent",
        "--new-session",
        "--chdir",
        str(cwd),
    ]
    if not allow_network:
        cmd.append("--unshare-net")
    cmd.append("--")
    cmd.extend(args)
    return cmd


def run_sandboxed(
    args: list[str],
    *,
    config: SandboxConfig,
    cwd: Path | None = None,
    timeout_seconds: int = 30,
    allow_network: bool | None = None,
    env: dict[str, str] | None = None,
) -> ExecResult:
    """Execute args inside the workspace sandbox with timeout and captured output."""
    if timeout_seconds < 1 or timeout_seconds > 300:
        raise ToolError(
            f"timeout_seconds={timeout_seconds} is out of range (1..300).",
            fix="Pass timeout_seconds between 1 and 300.",
        )

    work_dir = cwd or config.workspace_root
    work_dir = resolve_workspace_path(
        config.workspace_root,
        str(work_dir),
        must_exist=True,
        allow_git_internals=True,
    )
    if not work_dir.is_dir():
        raise ToolError(
            f"cwd '{rel_path(config.workspace_root, work_dir)}' is not a directory.",
            fix="Pass a directory path for cwd (or omit cwd to use the workspace root).",
        )

    net = config.allow_network if allow_network is None else allow_network
    use_bwrap = config.use_bwrap and bwrap_available()
    cmd = (
        build_bwrap_command(
            args,
            workspace_root=config.workspace_root,
            cwd=work_dir,
            allow_network=net,
        )
        if use_bwrap
        else args
    )

    proc_env = os.environ.copy()
    if env:
        proc_env.update(env)

    try:
        completed = subprocess.run(
            cmd,
            cwd=str(work_dir),
            env=proc_env,
            capture_output=True,
            text=True,
            encoding="utf-8",
            errors="replace",
            timeout=timeout_seconds,
            check=False,
        )
        return ExecResult(
            exit_code=completed.returncode,
            stdout=completed.stdout,
            stderr=completed.stderr,
            timed_out=False,
            sandboxed=use_bwrap,
        )
    except subprocess.TimeoutExpired as exc:
        out = exc.stdout.decode("utf-8", errors="replace") if isinstance(exc.stdout, bytes) else (exc.stdout or "")
        err = exc.stderr.decode("utf-8", errors="replace") if isinstance(exc.stderr, bytes) else (exc.stderr or "")
        return ExecResult(
            exit_code=-1,
            stdout=out,
            stderr=(err + f"\nCommand timed out after {timeout_seconds}s.").strip(),
            timed_out=True,
            sandboxed=use_bwrap,
        )
    except FileNotFoundError as exc:
        raise ToolError(
            f"Executable not found: {args[0]}.",
            fix=f"Verify '{args[0]}' is installed and available on PATH.",
        ) from exc
