#!/usr/bin/env python3
"""Generate Japanese TTS audio via ElevenLabs and upload to Supabase Storage."""

from __future__ import annotations

import argparse
import csv
import json
import os
import sys
import urllib.error
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CACHE_DIR = ROOT / "content" / ".audio_cache"

DEFAULT_FEMALE_VOICE = "EXAVITQu4vr4xnSDxMaL"  # Sarah (multilingual v2)
DEFAULT_MALE_VOICE = "onwK4e9ZLuTAKqWW03F9"  # Daniel (multilingual v2)


def load_env(path: Path) -> dict[str, str]:
    env: dict[str, str] = {}
    if not path.exists():
        return env
    for raw in path.read_text(encoding="utf-8").splitlines():
        line = raw.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        k, v = line.split("=", 1)
        env[k.strip()] = v.strip().strip('"').strip("'")
    return env


def voice_for_gender(gender: str, female_id: str, male_id: str) -> str:
    return male_id if gender.strip().lower() == "male" else female_id


def synthesize_tts(
    api_key: str,
    voice_id: str,
    text: str,
    speed: float,
) -> bytes:
    url = f"https://api.elevenlabs.io/v1/text-to-speech/{voice_id}?output_format=mp3_44100_128"
    payload = {
        "text": text,
        "model_id": "eleven_multilingual_v2",
        "voice_settings": {
            "stability": 0.55,
            "similarity_boost": 0.75,
            "speed": max(0.7, min(1.2, speed)),
        },
    }
    req = urllib.request.Request(
        url,
        data=json.dumps(payload).encode("utf-8"),
        headers={
            "xi-api-key": api_key,
            "Content-Type": "application/json",
            "Accept": "audio/mpeg",
        },
        method="POST",
    )
    try:
        with urllib.request.urlopen(req, timeout=45) as res:
            return res.read()
    except urllib.error.HTTPError as err:
        detail = err.read().decode("utf-8", errors="replace")
        raise RuntimeError(f"ElevenLabs TTS failed ({err.code}): {detail}") from err


def upload_to_supabase(
    supabase_url: str,
    secret_key: str,
    filename: str,
    audio_bytes: bytes,
) -> str:
    base = supabase_url.rstrip("/")
    upload_url = f"{base}/storage/v1/object/audio/{filename}"
    req = urllib.request.Request(
        upload_url,
        data=audio_bytes,
        headers={
            "Authorization": f"Bearer {secret_key}",
            "apikey": secret_key,
            "Content-Type": "audio/mpeg",
            "x-upsert": "true",
        },
        method="POST",
    )
    try:
        with urllib.request.urlopen(req, timeout=30) as res:
            if res.status not in (200, 201):
                raise RuntimeError(f"Unexpected upload status {res.status}")
    except urllib.error.HTTPError as err:
        detail = err.read().decode("utf-8", errors="replace")
        raise RuntimeError(f"Supabase upload failed ({err.code}): {detail}") from err

    return f"{base}/storage/v1/object/public/audio/{filename}"


def verify_public_url(public_url: str) -> tuple[int, str, int]:
    req = urllib.request.Request(public_url, method="GET")
    with urllib.request.urlopen(req, timeout=20) as res:
        body = res.read()
        return res.status, res.headers.get("Content-Type", ""), len(body)


def collect_entries(batch: str | None, target_file: str | None) -> list[dict[str, str]]:
    if batch:
        manifests = sorted((ROOT / "content" / batch).glob("*_audio_manifest.csv"))
    else:
        manifests = sorted((ROOT / "content").glob("batch*/*_audio_manifest.csv"))
    rows: list[dict[str, str]] = []
    for manifest in manifests:
        with manifest.open("r", encoding="utf-8", newline="") as f:
            for row in csv.DictReader(f):
                if target_file and row["audio_filename"].strip() != target_file:
                    continue
                rows.append(row)
    return rows


def main() -> int:
    parser = argparse.ArgumentParser(description="Generate & upload JLPT N5 lesson audio.")
    parser.add_argument("--batch", help="Only process one batch folder (e.g. batch0)")
    parser.add_argument("--file", help="Only process one audio filename (e.g. u00_l04_q01.mp3)")
    parser.add_argument("--limit", type=int, default=0, help="Max number of tracks to process")
    parser.add_argument("--female-voice", default=DEFAULT_FEMALE_VOICE)
    parser.add_argument("--male-voice", default=DEFAULT_MALE_VOICE)
    parser.add_argument("--apply", action="store_true", help="Generate and upload the selected tracks.")
    args = parser.parse_args()

    entries = collect_entries(args.batch, args.file)
    if args.limit > 0:
        entries = entries[: args.limit]
    if not entries:
        print("No matching audio manifest entries found.", file=sys.stderr)
        return 1
    if not args.apply:
        print(f"{len(entries)} tracks selected. Use --apply to generate and upload.")
        return 0

    env = {**load_env(ROOT / ".env.local"), **os.environ}
    el_key = env.get("ELEVENLABS_API_KEY", "")
    sb_url = env.get("SUPABASE_URL") or env.get("NEXT_PUBLIC_SUPABASE_URL")
    sb_secret = env.get("SUPABASE_SERVICE_ROLE_KEY")
    if not el_key or not sb_url or not sb_secret:
        print("Missing ELEVENLABS_API_KEY, SUPABASE_URL, or SUPABASE_SERVICE_ROLE_KEY.", file=sys.stderr)
        return 2

    CACHE_DIR.mkdir(parents=True, exist_ok=True)
    for idx, row in enumerate(entries, start=1):
        fname = row["audio_filename"].strip()
        script = row["japanese_script"].strip()
        gender = row.get("speaker_gender", "female")
        rate = float(row.get("speech_rate") or 0.85)
        cache_path = CACHE_DIR / fname

        if cache_path.exists() and cache_path.stat().st_size > 0:
            audio_bytes = cache_path.read_bytes()
            source = "cache"
        else:
            vid = voice_for_gender(gender, args.female_voice, args.male_voice)
            audio_bytes = synthesize_tts(el_key, vid, script, rate)
            cache_path.write_bytes(audio_bytes)
            source = "tts"

        public_url = upload_to_supabase(sb_url, sb_secret, fname, audio_bytes)
        status, ctype, size = verify_public_url(public_url)
        print(f"[{idx}/{len(entries)}] {fname} ({source}, {len(audio_bytes)}B) -> HTTP {status} {ctype} ({size}B) | {public_url}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
