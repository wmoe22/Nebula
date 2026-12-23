"""MCP server exposing deduplicated code review and sandboxed coding agent tools."""

from __future__ import annotations

import argparse
import os
from pathlib import Path
from typing import Any, Literal

from mcp.server.mcpserver import Image, MCPServer
from mcp.server.transport_security import TransportSecuritySettings
from mcp.types import ToolAnnotations

from code_review_mcp import repo, tools_exec, tools_fs, tools_state, tools_web
from code_review_mcp.output import ToolError
from code_review_mcp.sandbox import SandboxConfig

_READ_ONLY_TOOL = ToolAnnotations(
    readOnlyHint=True,
    destructiveHint=False,
    idempotentHint=True,
    openWorldHint=False,
)
_WRITE_TOOL = ToolAnnotations(
    readOnlyHint=False,
    destructiveHint=True,
    idempotentHint=False,
    openWorldHint=False,
)
_WEB_TOOL = ToolAnnotations(
    readOnlyHint=True,
    destructiveHint=False,
    idempotentHint=False,
    openWorldHint=True,
)


def create_server(
    repo_root: str | Path,
    *,
    read_only: bool = False,
    use_bwrap: bool = True,
    allow_network: bool = False,
) -> MCPServer:
    """Create and configure an MCPServer bound to repo_root."""
    root = repo.resolve_repo_root(repo_root)
    config = SandboxConfig(
        workspace_root=root,
        use_bwrap=use_bwrap,
        allow_network=allow_network,
    )
    instructions = (
        "Read-only code review, search, lint, and web tools scoped to a single git repository. "
        "Use glob, grep, read_file, get_repo_overview, get_commit_details, get_file_history, "
        "get_file_blame, get_file_symbols, lint_typecheck, and git (status/diff/log) to inspect code."
        if read_only
        else "Sandboxed coding agent and code review tools scoped to a single git repository. "
        "Use glob and grep to locate code, read_file to inspect line ranges, "
        "edit_file and write_file (which auto-run lint_typecheck) to modify files, "
        "bash, run_tests, lint_typecheck, and git to execute and verify changes, "
        "get_repo_overview, get_commit_details, get_file_history, get_file_blame, and get_file_symbols "
        "for deep repository inspection, todo to track multi-step work, "
        "and web_search, web_fetch, and browser_screenshot when external docs or UI rendering are needed."
    )
    mcp = MCPServer(
        name="code-review-mcp",
        instructions=instructions,
    )

    # Unique code-review tools (non-overlapping with lean agent tools)
    @mcp.tool(
        description="Get branch, HEAD commit, working tree change count, and directory/extension breakdown.",
        annotations=_READ_ONLY_TOOL,
    )
    def get_repo_overview() -> dict[str, Any]:
        return repo.get_repo_overview(root)

    @mcp.tool(
        description="Show metadata, changed file stats, and bounded patch for a git commit ref.",
        annotations=_READ_ONLY_TOOL,
    )
    def get_commit_details(
        ref: str,
        max_lines: int = repo.MAX_DIFF_LINES,
    ) -> dict[str, Any]:
        return repo.get_commit_details(root, ref, max_lines=max_lines)

    @mcp.tool(
        description="List recent git commits touching the repository or a specific file.",
        annotations=_READ_ONLY_TOOL,
    )
    def get_file_history(
        path: str | None = None,
        limit: int = 10,
    ) -> dict[str, Any]:
        return repo.get_file_history(root, path=path, limit=limit)

    @mcp.tool(
        description="Return line-by-line git blame metadata for a bounded line range of a file.",
        annotations=_READ_ONLY_TOOL,
    )
    def get_file_blame(
        path: str,
        start_line: int = 1,
        end_line: int = 100,
    ) -> dict[str, Any]:
        return repo.get_file_blame(root, path, start_line=start_line, end_line=end_line)

    @mcp.tool(
        description="Return a structural outline of classes, functions, and declarations in a file.",
        annotations=_READ_ONLY_TOOL,
    )
    def get_file_symbols(path: str) -> dict[str, Any]:
        return repo.get_file_symbols(root, path)

    # Read-only lean agent tools
    @mcp.tool(
        description="Read a bounded 1-based line range from a UTF-8 file inside the workspace.",
        annotations=_READ_ONLY_TOOL,
    )
    def read_file(
        path: str,
        start_line: int = 1,
        end_line: int | None = None,
    ) -> dict[str, Any]:
        return tools_fs.read_file(config, path, start_line=start_line, end_line=end_line)

    @mcp.tool(
        description="Find files in the workspace matching a glob pattern (e.g. '**/*.py').",
        annotations=_READ_ONLY_TOOL,
    )
    def glob(
        pattern: str,
        path: str | None = None,
        max_results: int = tools_fs.MAX_GLOB_RESULTS,
    ) -> dict[str, Any]:
        return tools_fs.glob_files(config, pattern, path=path, max_results=max_results)

    @mcp.tool(
        description="Search workspace files with ripgrep and return structured line matches.",
        annotations=_READ_ONLY_TOOL,
    )
    def grep(
        pattern: str,
        path: str | None = None,
        glob: str | None = None,
        case_sensitive: bool = True,
        literal: bool = False,
        max_results: int = tools_fs.MAX_GREP_RESULTS,
    ) -> dict[str, Any]:
        return tools_fs.grep_search(
            config,
            pattern,
            path=path,
            glob=glob,
            case_sensitive=case_sensitive,
            literal=literal,
            max_results=max_results,
        )

    @mcp.tool(
        description="Run linters and typecheckers (ruff, eslint, tsc) on target paths or the workspace.",
        annotations=_READ_ONLY_TOOL,
    )
    def lint_typecheck(
        paths: list[str] | None = None,
        timeout_seconds: int = 30,
    ) -> dict[str, Any]:
        return tools_exec.lint_typecheck(
            config,
            paths=paths,
            timeout_seconds=timeout_seconds,
        )

    @mcp.tool(
        description="Run local git operations: status, diff, commit, revert (cheap undo), or log.",
        annotations=_READ_ONLY_TOOL if read_only else _WRITE_TOOL,
    )
    def git(
        action: tools_exec.GitAction = "status",
        paths: list[str] | None = None,
        message: str | None = None,
        staged: bool = False,
        stage_all: bool = False,
        commit_ref: str | None = None,
        max_lines: int = 200,
    ) -> dict[str, Any]:
        if read_only and action in ("commit", "revert"):
            raise ToolError(
                f"git action='{action}' is disabled in --read-only mode.",
                fix="Use action='status', 'diff', or 'log', or restart without --read-only.",
            )
        return tools_exec.git_tool(
            config,
            action=action,
            paths=paths,
            message=message,
            staged=staged,
            stage_all=stage_all,
            commit_ref=commit_ref,
            max_lines=max_lines,
        )

    @mcp.tool(
        description="Search the web for documentation or error messages and return structured results.",
        annotations=_WEB_TOOL,
    )
    def web_search(query: str, max_results: int = 5) -> dict[str, Any]:
        return tools_web.web_search(query, max_results=max_results)

    @mcp.tool(
        description="Fetch an HTTP/HTTPS URL and return clean, truncated readable text.",
        annotations=_WEB_TOOL,
    )
    def web_fetch(url: str, max_chars: int = 12_000) -> dict[str, Any]:
        return tools_web.web_fetch(url, max_chars=max_chars)

    @mcp.tool(
        description="Render a URL or workspace HTML file in headless Chrome and return a PNG screenshot.",
        annotations=_WEB_TOOL,
    )
    def browser_screenshot(
        url: str,
        width: int = 1280,
        height: int = 800,
        wait_ms: int = 1000,
        save_path: str | None = None,
    ) -> list[Any]:
        res = tools_web.browser_screenshot(
            config,
            url,
            width=width,
            height=height,
            wait_ms=wait_ms,
            save_path=save_path,
        )
        meta = {
            "url": res["url"],
            "width": res["width"],
            "height": res["height"],
            "bytes": res["bytes"],
            "saved_path": res["saved_path"],
        }
        return [meta, Image(data=res["png_bytes"], format="png")]

    if not read_only:

        @mcp.tool(
            description="Run a shell command in the workspace sandbox with timeout, cwd, captured stdout/stderr, and exit code.",
            annotations=_WRITE_TOOL,
        )
        def bash(
            command: str,
            cwd: str | None = None,
            timeout_seconds: int = 30,
            allow_network: bool = False,
        ) -> dict[str, Any]:
            return tools_exec.run_bash(
                config,
                command,
                cwd=cwd,
                timeout_seconds=timeout_seconds,
                allow_network=allow_network,
            )

        @mcp.tool(
            description="Create, overwrite, or append UTF-8 text to a file inside the workspace and auto-run lint_typecheck.",
            annotations=_WRITE_TOOL,
        )
        def write_file(
            path: str,
            content: str,
            mode: Literal["overwrite", "append", "create_only"] = "overwrite",
            create_parents: bool = True,
            run_lint: bool = True,
        ) -> dict[str, Any]:
            return tools_fs.write_file(
                config,
                path,
                content,
                mode=mode,
                create_parents=create_parents,
                run_lint=run_lint,
                lint_fn=tools_exec.lint_typecheck,
            )

        @mcp.tool(
            description="Replace an exact string in an existing file (fails if missing or not unique) and auto-run lint_typecheck.",
            annotations=_WRITE_TOOL,
        )
        def edit_file(
            path: str,
            old_string: str,
            new_string: str,
            replace_all: bool = False,
            run_lint: bool = True,
        ) -> dict[str, Any]:
            return tools_fs.edit_file(
                config,
                path,
                old_string,
                new_string,
                replace_all=replace_all,
                run_lint=run_lint,
                lint_fn=tools_exec.lint_typecheck,
            )

        @mcp.tool(
            description="Run the project's test suite in the sandbox and return structured pass/fail summaries.",
            annotations=_WRITE_TOOL,
        )
        def run_tests(
            paths: list[str] | None = None,
            command: str | None = None,
            timeout_seconds: int = 90,
        ) -> dict[str, Any]:
            return tools_exec.run_tests(
                config,
                paths=paths,
                command=command,
                timeout_seconds=timeout_seconds,
            )

        @mcp.tool(
            description="Manage a persistent workspace task list (list, add, update, remove, clear).",
            annotations=_WRITE_TOOL,
        )
        def todo(
            action: tools_state.TodoAction = "list",
            id: int | None = None,
            title: str | None = None,
            status: tools_state.TodoStatus | None = None,
            notes: str | None = None,
        ) -> dict[str, Any]:
            return tools_state.manage_todo(
                config,
                action=action,
                id=id,
                title=title,
                status=status,
                notes=notes,
            )

    return mcp


def main() -> None:
    """CLI entrypoint for the code-review MCP server."""
    parser = argparse.ArgumentParser(description="Code review & agent tools MCP server")
    parser.add_argument(
        "--repo-root",
        default=os.environ.get("CODE_REVIEW_REPO_ROOT", os.getcwd()),
        help="Path to the target git repository (defaults to CODE_REVIEW_REPO_ROOT or cwd).",
    )
    parser.add_argument(
        "--transport",
        choices=("stdio", "streamable-http"),
        default="stdio",
        help="MCP transport to run (default: stdio).",
    )
    parser.add_argument(
        "--host",
        default="127.0.0.1",
        help="Bind host for streamable-http transport (default: 127.0.0.1).",
    )
    parser.add_argument(
        "--port",
        type=int,
        default=8000,
        help="Bind port for streamable-http transport (default: 8000).",
    )
    parser.add_argument(
        "--allowed-host",
        action="append",
        default=[],
        help="Additional Host header allowed for streamable-http (e.g. 'mcp.example.com').",
    )
    parser.add_argument(
        "--json-response",
        action="store_true",
        help="Return JSON responses to streamable-http POSTs for proxies without SSE support.",
    )
    parser.add_argument(
        "--disable-host-check",
        action="store_true",
        help="Disable DNS rebinding Host header protection (for reverse proxies/tunnels).",
    )
    parser.add_argument(
        "--read-only",
        action="store_true",
        help="Disable mutating tools (bash, write_file, edit_file, run_tests, todo, git commit/revert).",
    )
    parser.add_argument(
        "--no-sandbox",
        action="store_true",
        help="Disable bubblewrap process sandboxing (path confinement remains active).",
    )
    parser.add_argument(
        "--allow-network",
        action="store_true",
        help="Allow network access inside bash/test/lint subprocesses.",
    )
    args = parser.parse_args()
    server = create_server(
        args.repo_root,
        read_only=args.read_only,
        use_bwrap=not args.no_sandbox,
        allow_network=args.allow_network,
    )
    if args.transport == "streamable-http":
        transport_security = None
        if args.disable_host_check:
            transport_security = TransportSecuritySettings(
                enable_dns_rebinding_protection=False,
            )
        elif args.allowed_host:
            transport_security = TransportSecuritySettings(
                enable_dns_rebinding_protection=True,
                allowed_hosts=["127.0.0.1:*", "localhost:*", *args.allowed_host],
            )
        server.run(
            transport="streamable-http",
            host=args.host,
            port=args.port,
            json_response=args.json_response,
            transport_security=transport_security,
        )
    else:
        server.run(transport="stdio")


if __name__ == "__main__":
    main()
