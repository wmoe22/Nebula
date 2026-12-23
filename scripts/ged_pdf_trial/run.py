import json
import secrets
import subprocess
import time
import modal
from .sample import OUT, ids, digest, prepare
from .vision import app, extract


def main():
    if not (OUT / "sample.json").exists():
        prepare()
    sample = json.loads((OUT / "sample.json").read_text())
    dest = OUT / "vision"
    dest.mkdir(exist_ok=True)
    pending = []
    for key in ids():
        jpg = (OUT / "pages" / (key + ".jpg")).read_bytes()
        if digest(jpg) != sample[key]["render"]:
            raise ValueError(key)
        if not (dest / (key + ".json")).exists():
            pending.append((key, jpg))
    if not pending:
        return
    code = str(100000 + secrets.randbelow(900000))
    test = subprocess.check_output(
        [
            "convert",
            "-size",
            "640x300",
            "xc:white",
            "-font",
            "DejaVu-Sans-Bold",
            "-pointsize",
            "100",
            "-fill",
            "black",
            "-gravity",
            "center",
            "-annotate",
            "+0+0",
            code,
            "jpeg:-",
        ]
    )
    for i in range(2):
        log = OUT / f"run-{i}.jsonl"
        if not log.exists():
            break
    with log.open("x") as f:
        t = time.monotonic()
        with modal.enable_output(), app.run():
            for key, results, elapsed in extract.remote_gen(test, code, pending):
                if key != "test":
                    with (dest / (key + ".json")).open("x") as out:
                        json.dump(
                            dict(render=sample[key]["render"], results=results), out
                        )
                print(key, round(elapsed, 1), flush=True)
                print(
                    json.dumps(
                        dict(key=key, remote=elapsed, wall=time.monotonic() - t)
                    ),
                    file=f,
                    flush=True,
                )


if __name__ == "__main__":
    main()
