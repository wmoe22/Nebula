"""Read-only integrity check of the completed private experiment."""
from pathlib import Path
import check as c

PIN = "c6873da0ea67bf2af80cd13e14ffd06f3b5ecec3d7a4ca162ad7b2ece85c5ce2"


def main():
    if c.digest(c.RUN / "final-lock.json") != PIN:
        raise ValueError("Changed final manifest")
    if c.digest(Path(__file__).with_name("PROTOCOL.md")) != c.PROTOCOL:
        raise ValueError("Changed protocol")
    manifest = c.load("final-lock.json")
    for name, expected in manifest.items():
        path = c.RUN / name
        if path.is_symlink() or c.digest(path) != expected:
            raise ValueError(name)
    print("Verified frozen protocol and", len(manifest), "private artifacts")


if __name__ == "__main__":
    main()
