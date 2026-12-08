# code-review-mcp

MCP server providing deduplicated code review and sandboxed coding agent tools for AI agents.

## Tools

### Core Agent Tools
- `bash`: Run shell commands inside a bubblewrap (`bwrap`) sandbox with timeout, `cwd` confinement, exit code, and truncated output.
- `read_file`: Read bounded 1-based line ranges from UTF-8 workspace files.
- `edit_file`: Replace an exact string (fails if missing or ambiguous) and auto-run `lint_typecheck`.
- `write_file`: Create, overwrite, or append UTF-8 workspace files and auto-run `lint_typecheck`.
- `glob`: Find workspace files matching a glob pattern.
- `grep`: Ripgrep-backed structured code search.
- `run_tests`: Run pytest/npm tests in the sandbox and return structured pass/fail summaries.
- `lint_typecheck`: Run `ruff`, `eslint`, or `tsc` and return structured diagnostics.
- `git`: Local `status`, `diff`, `commit`, `revert` (cheap undo), and `log`.
- `todo`: Persistent workspace task list (`list`, `add`, `update`, `remove`, `clear`).
- `web_search`: Search the web via DuckDuckGo HTML.
- `web_fetch`: Fetch an HTTP/HTTPS URL and extract truncated readable text.
- `browser_screenshot`: Capture a headless Chrome PNG screenshot of a URL or workspace HTML file.

### Code Review Tools
- `get_repo_overview`: Return branch, HEAD commit, working tree change count, and top-level file breakdown.
- `get_commit_details`: Show metadata, changed file stats, and bounded patch for a git commit ref.
- `get_file_history`: List recent git commits touching the repository or a specific file.
- `get_file_blame`: Return line-by-line git blame metadata for a bounded line range of a file.
- `get_file_symbols`: Return a structural outline of classes, functions, and declarations in a file.

Pass `--read-only` to disable mutating tools (`bash`, `write_file`, `edit_file`, `run_tests`, `todo`, and `git commit`/`revert`).

## Running

```bash
uv --directory /home/wmoe/Programming/Work/testtake/mcp-code-review run code-review-mcp --repo-root /home/wmoe/Programming/Work/testtake
```

Streamable HTTP:

```bash
uv --directory /home/wmoe/Programming/Work/testtake/mcp-code-review run code-review-mcp \
  --repo-root /home/wmoe/Programming/Work/testtake \
  --transport streamable-http \
  --host 127.0.0.1 \
  --port 8000
```
