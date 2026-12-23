"""Persistent task list tool (`todo`) scoped to the workspace."""

from __future__ import annotations

import json
from pathlib import Path
from typing import Any, Literal

from code_review_mcp.output import ToolError
from code_review_mcp.sandbox import SandboxConfig

TodoStatus = Literal["pending", "in_progress", "done", "blocked"]
TodoAction = Literal["list", "add", "update", "remove", "clear"]


def _todo_file(config: SandboxConfig) -> Path:
    return config.workspace_root / ".agent-tools" / "todos.json"


def _load_todos(path: Path) -> list[dict[str, Any]]:
    if not path.exists():
        return []
    try:
        data = json.loads(path.read_text(encoding="utf-8"))
        if isinstance(data, list):
            return data
    except (OSError, json.JSONDecodeError):
        pass
    return []


def _save_todos(path: Path, items: list[dict[str, Any]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(items, indent=2) + "\n", encoding="utf-8")


def _summarize(items: list[dict[str, Any]]) -> dict[str, Any]:
    counts = {"pending": 0, "in_progress": 0, "done": 0, "blocked": 0}
    for item in items:
        st = item.get("status", "pending")
        if st in counts:
            counts[st] += 1
    return {
        "total": len(items),
        "counts": counts,
        "items": items,
    }


def manage_todo(
    config: SandboxConfig,
    *,
    action: TodoAction = "list",
    id: int | None = None,
    title: str | None = None,
    status: TodoStatus | None = None,
    notes: str | None = None,
) -> dict[str, Any]:
    """Manage a persistent workspace task list to track multi-step work."""
    store = _todo_file(config)
    items = _load_todos(store)

    if action == "list":
        return _summarize(items)

    if action == "clear":
        _save_todos(store, [])
        return _summarize([])

    if action == "add":
        if not title or not title.strip():
            raise ToolError(
                "title is required for action='add'.",
                fix="Pass a short imperative title, e.g. title='Fix failing auth test'.",
            )
        next_id = max((int(item.get("id", 0)) for item in items), default=0) + 1
        new_item: dict[str, Any] = {
            "id": next_id,
            "title": title.strip(),
            "status": status or "pending",
        }
        if notes:
            new_item["notes"] = notes
        items.append(new_item)
        _save_todos(store, items)
        return _summarize(items)

    if id is None:
        raise ToolError(
            f"id is required for action='{action}'.",
            fix="Call todo(action='list') first to see valid item ids.",
        )

    idx = next((i for i, item in enumerate(items) if item.get("id") == id), None)
    if idx is None:
        valid_ids = [item.get("id") for item in items]
        raise ToolError(
            f"Todo item id={id} not found.",
            fix=f"Use one of the existing ids: {valid_ids}.",
        )

    if action == "remove":
        items.pop(idx)
        _save_todos(store, items)
        return _summarize(items)

    if action == "update":
        if title is not None:
            if not title.strip():
                raise ToolError("title cannot be blank.", fix="Pass a non-empty title.")
            items[idx]["title"] = title.strip()
        if status is not None:
            items[idx]["status"] = status
        if notes is not None:
            items[idx]["notes"] = notes
        _save_todos(store, items)
        return _summarize(items)

    raise ToolError(
        f"Unsupported todo action '{action}'.",
        fix="Use one of: 'list', 'add', 'update', 'remove', 'clear'.",
    )
