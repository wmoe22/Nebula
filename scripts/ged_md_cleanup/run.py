import json
from .input import OUT, packets
from scripts.ged_data_cleaner.guards import lock


def main():
    items = list(packets())
    dest = OUT / "decisions"
    dest.mkdir(exist_ok=True, parents=True)
    with lock(OUT):
        todo = [
            (k, text)
            for k, _, _, _, text in items
            if not (dest / (k + ".json")).exists()
        ]
        print(len(todo), "pending of", len(items), flush=True)
        if not todo:
            return
        from .remote import scan, app
        import modal

        for i in range(2):
            reservation = OUT / f"reservation-{i}"
            if not reservation.exists():
                break
        with reservation.open("x") as f:
            f.write(str(len(todo)))
        with modal.enable_output(), app.run():
            for i, (key, data, elapsed) in enumerate(scan.remote_gen(todo)):
                if key != todo[i][0]:
                    raise ValueError("Unexpected packet")
                path = dest / (key + ".json")
                tmp = path.with_suffix(".tmp")
                tmp.write_text(json.dumps(dict(actions=data, seconds=elapsed)))
                tmp.replace(path)
                print("Saved", i + 1, "of", len(todo), round(elapsed, 1), flush=True)
        if any(not (dest / (key + ".json")).exists() for key, _ in todo):
            raise SystemExit("Partial run")


if __name__ == "__main__":
    main()
