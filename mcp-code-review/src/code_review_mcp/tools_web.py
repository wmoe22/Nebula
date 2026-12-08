"""Web and browser tools: web_search, web_fetch, browser_screenshot."""

from __future__ import annotations

import base64
from html.parser import HTMLParser
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
from typing import Any
from urllib.parse import parse_qs, quote_plus, unquote, urlparse
import urllib.request

from code_review_mcp.output import ToolError, truncate_text
from code_review_mcp.sandbox import SandboxConfig, rel_path, resolve_workspace_path

_USER_AGENT = "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Safari/537.36"


class _TextExtractor(HTMLParser):
    def __init__(self) -> None:
        super().__init__()
        self._skip_depth = 0
        self.parts: list[str] = []

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        if tag in {"script", "style", "noscript", "svg"}:
            self._skip_depth += 1
        elif tag in {"p", "br", "div", "li", "h1", "h2", "h3", "h4", "tr"}:
            self.parts.append("\n")

    def handle_endtag(self, tag: str) -> None:
        if tag in {"script", "style", "noscript", "svg"} and self._skip_depth > 0:
            self._skip_depth -= 1

    def handle_data(self, data: str) -> None:
        if self._skip_depth == 0:
            text = " ".join(data.split())
            if text:
                self.parts.append(text + " ")


class _DDGParser(HTMLParser):
    def __init__(self) -> None:
        super().__init__()
        self.results: list[dict[str, str]] = []
        self._in_title = False
        self._in_snippet = False
        self._cur_title: list[str] = []
        self._cur_url = ""
        self._cur_snippet: list[str] = []

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        attr_map = dict(attrs)
        cls = attr_map.get("class") or ""
        if tag == "a" and "result__a" in cls:
            self._in_title = True
            self._cur_title = []
            href = attr_map.get("href") or ""
            if "uddg=" in href:
                qs = parse_qs(urlparse(href).query)
                self._cur_url = unquote(qs.get("uddg", [href])[0])
            else:
                self._cur_url = href
        elif tag in {"a", "div", "span"} and "result__snippet" in cls:
            self._in_snippet = True
            self._cur_snippet = []

    def handle_endtag(self, tag: str) -> None:
        if self._in_title and tag == "a":
            self._in_title = False
        elif self._in_snippet and tag in {"a", "div", "span"}:
            self._in_snippet = False
            if self._cur_url:
                self.results.append(
                    {
                        "title": "".join(self._cur_title).strip(),
                        "url": self._cur_url,
                        "snippet": "".join(self._cur_snippet).strip(),
                    }
                )
                self._cur_url = ""

    def handle_data(self, data: str) -> None:
        if self._in_title:
            self._cur_title.append(data)
        elif self._in_snippet:
            self._cur_snippet.append(data)


def web_search(query: str, *, max_results: int = 5) -> dict[str, Any]:
    """Search the web via DuckDuckGo HTML and return structured titles, URLs, and snippets."""
    if not query.strip():
        raise ToolError("query must not be empty.", fix="Pass a search query string.")
    limit = max(1, min(max_results, 10))
    url = f"https://html.duckduckgo.com/html/?q={quote_plus(query.strip())}"
    req = urllib.request.Request(url, headers={"User-Agent": _USER_AGENT})
    try:
        with urllib.request.urlopen(req, timeout=15) as resp:
            html = resp.read().decode("utf-8", errors="replace")
    except Exception as exc:
        raise ToolError(
            f"web_search failed: {exc}.",
            fix="Check network connectivity or retry with a simpler query.",
        ) from exc

    parser = _DDGParser()
    parser.feed(html)
    return {
        "query": query,
        "count": min(len(parser.results), limit),
        "results": parser.results[:limit],
    }


def web_fetch(url: str, *, max_chars: int = 12_000) -> dict[str, Any]:
    """Fetch an HTTP/HTTPS URL and return clean, truncated readable text."""
    parsed = urlparse(url)
    if parsed.scheme not in {"http", "https"}:
        raise ToolError(
            f"Unsupported URL scheme '{parsed.scheme}'.",
            fix="Use an http:// or https:// URL.",
        )

    req = urllib.request.Request(url, headers={"User-Agent": _USER_AGENT})
    try:
        with urllib.request.urlopen(req, timeout=20) as resp:
            content_type = resp.headers.get("Content-Type", "")
            raw = resp.read(500_000).decode("utf-8", errors="replace")
    except Exception as exc:
        raise ToolError(
            f"web_fetch failed for '{url}': {exc}.",
            fix="Verify the URL is reachable and returns HTTP 200.",
        ) from exc

    if "html" in content_type.lower() or "<html" in raw[:500].lower():
        extractor = _TextExtractor()
        extractor.feed(raw)
        text = re.sub(r"\n{3,}", "\n\n", "".join(extractor.parts)).strip()
    else:
        text = raw

    bounded, truncated = truncate_text(
        text,
        max_chars=max(500, min(max_chars, 30_000)),
        max_lines=300,
        hint="Use a more specific URL or smaller max_chars.",
    )
    return {
        "url": url,
        "content_type": content_type,
        "truncated": truncated,
        "content": bounded,
    }


def browser_screenshot(
    config: SandboxConfig,
    url: str,
    *,
    width: int = 1280,
    height: int = 800,
    wait_ms: int = 1000,
    save_path: str | None = None,
) -> dict[str, Any]:
    """Render a URL or workspace HTML file in headless Chrome and return a PNG screenshot."""
    chrome = shutil.which("google-chrome") or shutil.which("chromium") or shutil.which("chromium-browser")
    if not chrome:
        raise ToolError(
            "No headless browser (google-chrome or chromium) found on PATH.",
            fix="Install google-chrome or chromium.",
        )

    parsed = urlparse(url)
    if parsed.scheme in {"http", "https"}:
        target_url = url
    elif parsed.scheme == "" or parsed.scheme == "file":
        local_raw = parsed.path if parsed.scheme == "file" else url
        local_file = resolve_workspace_path(config.workspace_root, local_raw, must_exist=True)
        target_url = local_file.as_uri()
    else:
        raise ToolError(
            f"Unsupported URL scheme '{parsed.scheme}' for browser_screenshot.",
            fix="Pass an http://, https://, or workspace-relative HTML file path.",
        )

    w = max(320, min(width, 2560))
    h = max(240, min(height, 2560))
    budget = max(0, min(wait_ms, 15_000))

    with tempfile.TemporaryDirectory(prefix="agent_chrome_") as tmp_dir:
        tmp_png = Path(tmp_dir) / "screenshot.png"
        user_data = Path(tmp_dir) / "profile"
        cmd = [
            chrome,
            "--headless",
            "--disable-gpu",
            "--no-sandbox",
            f"--user-data-dir={user_data}",
            f"--window-size={w},{h}",
            f"--virtual-time-budget={budget}",
            f"--screenshot={tmp_png}",
            target_url,
        ]
        try:
            proc = subprocess.run(
                cmd,
                capture_output=True,
                text=True,
                timeout=30,
                check=False,
            )
        except subprocess.TimeoutExpired as exc:
            raise ToolError(
                "browser_screenshot timed out after 30s.",
                fix="Verify the URL loads quickly or reduce wait_ms.",
            ) from exc

        if proc.returncode != 0 or not tmp_png.exists():
            raise ToolError(
                f"Headless browser screenshot failed (exit {proc.returncode}): {proc.stderr.strip()[:300]}",
                fix="Check that the URL is valid and the server is running.",
            )

        png_bytes = tmp_png.read_bytes()

    saved_rel: str | None = None
    if save_path:
        dest = resolve_workspace_path(config.workspace_root, save_path, must_exist=False)
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_bytes(png_bytes)
        saved_rel = rel_path(config.workspace_root, dest)

    return {
        "url": target_url,
        "width": w,
        "height": h,
        "bytes": len(png_bytes),
        "saved_path": saved_rel,
        "png_bytes": png_bytes,
        "base64_png": base64.b64encode(png_bytes).decode("ascii"),
    }
