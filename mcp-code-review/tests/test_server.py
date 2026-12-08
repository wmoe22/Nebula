"""End-to-end MCP stdio client-server integration test."""

from __future__ import annotations

import asyncio
import json
import subprocess
import sys
from pathlib import Path

from mcp.client.session import ClientSession
from mcp.client.stdio import StdioServerParameters, stdio_client


def _init_repo(tmp_path: Path) -> Path:
    subprocess.run(["git", "init", "-b", "main"], cwd=tmp_path, check=True, capture_output=True)
    subprocess.run(["git", "config", "user.name", "Tester"], cwd=tmp_path, check=True, capture_output=True)
    subprocess.run(["git", "config", "user.email", "t@example.com"], cwd=tmp_path, check=True, capture_output=True)
    sample = tmp_path / "main.py"
    sample.write_text("VALUE = 1\n", encoding="utf-8")
    subprocess.run(["git", "add", "main.py"], cwd=tmp_path, check=True, capture_output=True)
    subprocess.run(["git", "commit", "-m", "init"], cwd=tmp_path, check=True, capture_output=True)
    sample.write_text("VALUE = 2\n", encoding="utf-8")
    return tmp_path


_REMOVED_DUPLICATES = {
    "list_files",
    "get_changed_files",
    "get_diff",
    "read_file_lines",
    "search_code",
}

_READ_ONLY_TOOLS = {
    "get_repo_overview",
    "get_commit_details",
    "get_file_history",
    "get_file_blame",
    "get_file_symbols",
    "read_file",
    "glob",
    "grep",
    "lint_typecheck",
    "git",
    "web_search",
    "web_fetch",
    "browser_screenshot",
}

_WRITE_TOOLS = {
    "bash",
    "write_file",
    "edit_file",
    "run_tests",
    "todo",
}


def test_mcp_stdio_roundtrip(tmp_path: Path) -> None:
    repo_dir = _init_repo(tmp_path)

    async def _run() -> None:
        params = StdioServerParameters(
            command=sys.executable,
            args=["-m", "code_review_mcp.server", "--repo-root", str(repo_dir)],
        )
        async with stdio_client(params) as (read, write):
            async with ClientSession(read, write) as session:
                await session.initialize()
                tools_result = await session.list_tools()
                tools_by_name = {tool.name: tool for tool in tools_result.tools}
                assert set(tools_by_name) == _READ_ONLY_TOOLS | _WRITE_TOOLS
                assert _REMOVED_DUPLICATES.isdisjoint(tools_by_name)
                assert tools_by_name["write_file"].annotations is not None
                assert tools_by_name["write_file"].annotations.read_only_hint is False
                assert tools_by_name["edit_file"].annotations is not None
                assert tools_by_name["edit_file"].annotations.read_only_hint is False

                diff_result = await session.call_tool("git", {"action": "diff"})
                assert diff_result.is_error is False
                payload = json.loads(diff_result.content[0].text)
                assert "+VALUE = 2" in payload["diff"]

                write_result = await session.call_tool(
                    "write_file",
                    {
                        "path": "generated/note.txt",
                        "content": "alpha\nbeta\n",
                        "mode": "create_only",
                    },
                )
                assert write_result.is_error is False
                write_payload = json.loads(write_result.content[0].text)
                assert write_payload["path"] == "generated/note.txt"
                assert write_payload["bytes_written"] == 11

                edit_result = await session.call_tool(
                    "edit_file",
                    {
                        "path": "generated/note.txt",
                        "old_string": "beta",
                        "new_string": "gamma",
                    },
                )
                assert edit_result.is_error is False
                edit_payload = json.loads(edit_result.content[0].text)
                assert edit_payload["path"] == "generated/note.txt"
                assert edit_payload["replacements"] == 1

                read_result = await session.call_tool(
                    "read_file",
                    {"path": "generated/note.txt", "start_line": 1, "end_line": 2},
                )
                assert read_result.is_error is False
                read_payload = json.loads(read_result.content[0].text)
                assert read_payload["content"] == "1: alpha\n2: gamma"

    asyncio.run(_run())


def test_mcp_stdio_read_only_mode(tmp_path: Path) -> None:
    repo_dir = _init_repo(tmp_path)

    async def _run() -> None:
        params = StdioServerParameters(
            command=sys.executable,
            args=["-m", "code_review_mcp.server", "--repo-root", str(repo_dir), "--read-only"],
        )
        async with stdio_client(params) as (read, write):
            async with ClientSession(read, write) as session:
                await session.initialize()
                tools_result = await session.list_tools()
                tool_names = {tool.name for tool in tools_result.tools}
                assert tool_names == _READ_ONLY_TOOLS

                commit_res = await session.call_tool(
                    "git",
                    {"action": "commit", "message": "should fail"},
                )
                assert commit_res.is_error is True

    asyncio.run(_run())
