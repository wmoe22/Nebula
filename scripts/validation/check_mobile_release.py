"""Read-only checks for committed mobile inputs and GitHub Actions settings."""

import json
import shlex
from pathlib import Path
from subprocess import check_output
from urllib.parse import urlsplit

root = Path(__file__).resolve().parents[2]
issues = []
paths = [
    "mobile",
    ":(exclude,glob)mobile/*.md",
    "backend/app",
    "supabase/migrations",
    "supabase/config.toml",
    "supabase/templates",
    ".github/workflows/cd.yml",
]
changes = check_output(
    ["git", "status", "--porcelain", "--untracked-files=all", "--", *paths],
    cwd=root,
    text=True,
)
if changes:
    issues.append(
        "Release inputs differ from HEAD. Review git status -- " + shlex.join(paths)
    )

tracked = set(
    check_output(
        ["git", "ls-tree", "-r", "--name-only", "HEAD"],
        cwd=root,
        text=True,
    ).splitlines()
)
for required in (
    "mobile/lib/features/ged/ged_app.dart",
    "mobile/assets/ged/practice_sets.json",
    "supabase/migrations/0021_ged_online_practice.sql",
    "supabase/templates/recovery.html",
):
    if required not in tracked:
        issues.append(f"Missing from HEAD: {required}")

if any(path.startswith("mobile/assets/owner/") for path in tracked):
    issues.append("Private owner assets are tracked.")
if "GED_OWNER_REVIEW=true" in (root / ".github/workflows/cd.yml").read_text():
    issues.append("Owner review is enabled in the delivery workflow.")

variables = json.loads(
    check_output(
        ["gh", "variable", "list", "--json", "name,value"],
        cwd=root,
    )
)
urls = {item["name"]: item["value"] for item in variables}
for name in (
    "API_BASE_URL",
    "SUPABASE_PROXY_URL",
    "SUPPORT_URL",
    "PRIVACY_POLICY_URL",
    "TERMS_OF_SERVICE_URL",
):
    url = urlsplit(urls.get(name, ""))
    if url.scheme != "https" or not url.hostname or url.username is not None:
        issues.append(f"Missing or invalid GitHub HTTPS variable: {name}")

secrets = json.loads(check_output(["gh", "secret", "list", "--json", "name"], cwd=root))
required_secrets = {
    "SUPABASE_PUBLISHABLE_KEY",
    "ANDROID_KEYSTORE_BASE64",
    "ANDROID_KEYSTORE_PASSWORD",
    "ANDROID_KEY_ALIAS",
    "ANDROID_KEY_PASSWORD",
}
for name in sorted(required_secrets - {item["name"] for item in secrets}):
    issues.append(f"Missing GitHub secret: {name}")

if issues:
    raise SystemExit("\n".join(issues))
print("Release input paths, URL formats and secret names passed.")
