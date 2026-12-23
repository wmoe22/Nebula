"""Run with Python and python-dotenv to regenerate the prototype using ElevenLabs credits."""

import base64
import json
import os
import re
import urllib.error
import urllib.request
from pathlib import Path

from dotenv import dotenv_values

HERE = Path(__file__).resolve().parent
VOICE = "0lp4RIz96WD1RUtvEu3Q"


def narrate(script):
    key = os.getenv("ELEVENLABS_API_KEY") or dotenv_values(
        HERE.parents[1] / ".env.local"
    ).get("ELEVENLABS_API_KEY")
    if not key:
        raise SystemExit("Set ELEVENLABS_API_KEY before generating audio.")
    request = urllib.request.Request(
        f"https://api.elevenlabs.io/v1/text-to-speech/{VOICE}/with-timestamps",
        headers={"Content-Type": "application/json", "xi-api-key": key},
        data=json.dumps({
            "text": script,
            "model_id": "eleven_v4",
            "voice_settings": {"stability": 0.4},
        }).encode(),
    )
    try:
        with urllib.request.urlopen(request, timeout=120) as response:
            return json.load(response)
    except urllib.error.HTTPError as error:
        detail = json.load(error)["detail"]
        raise SystemExit(detail["message"]) from None


def main():
    page = HERE / "voice.html"
    before, body = page.read_text().split("const cues =")
    raw, after = body.split("const byId")
    cues = json.loads(raw)
    lines = (HERE / "voice-script.txt").read_text().strip().splitlines()
    if len(lines) != len(cues) or not all(lines):
        raise ValueError("Provide one line per highlight.")
    script = "\n\n".join(lines)
    result = narrate(script)
    alignment = result["alignment"]
    if "".join(alignment["characters"]) != script:
        raise ValueError("Speech alignment differs from the script.")
    starts = alignment["character_start_times_seconds"]
    offset = 0
    for cue, line in zip(cues, lines):
        times = [starts[offset + m.start()] for m in re.finditer(r"\S+", line)]
        cue[0] = times[0] if offset else 0
        cue[3:] = [line, times]
        offset += len(line) + 2
    duration = round(alignment["character_end_times_seconds"][-1])
    before = re.sub(r"\d+ sec", f"{duration} sec", before)
    before = re.sub(r'voice.mp3\?[^"]+', "voice.mp3?eleven-v4", before)
    rows = ",\n  ".join(json.dumps(c, ensure_ascii=False) for c in cues)
    rows = rows.replace("<", r"\u003c")
    html = before + "const cues =\n[\n  " + rows + "\n]\nconst byId" + after
    audio = base64.b64decode(result["audio_base64"], validate=True)
    if not audio:
        raise ValueError("Empty audio response.")
    page.with_suffix(".mp3").write_bytes(audio)
    page.write_text(html)


if __name__ == "__main__":
    main()
