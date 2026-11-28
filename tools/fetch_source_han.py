"""Download the exact Source Han fonts used to reproduce the release PDFs."""
import argparse
import hashlib
import json
from pathlib import Path
from urllib.request import urlopen

ROOT = Path(__file__).resolve().parents[1]
MANIFEST = ROOT / "verification/source-han-fonts.json"


def verify_font(path, font):
    with path.open("rb") as stream:
        actual = hashlib.file_digest(stream, "sha256").hexdigest()
    if actual != font["sha256"]:
        raise ValueError(f"SHA-256 mismatch: {font['file']}")


def fetch(destination):
    destination = destination.resolve()
    if destination == ROOT or ROOT in destination.parents:
        raise ValueError("Place the full build fonts outside the repository.")
    destination.mkdir(parents=True, exist_ok=True)
    for font in json.loads(MANIFEST.read_text(encoding="utf-8"))["fonts"]:
        path = destination / font["file"]
        if not path.exists():
            with urlopen(font["url"], timeout=120) as response:
                data = response.read()
            if hashlib.sha256(data).hexdigest() != font["sha256"]:
                raise ValueError(f"SHA-256 mismatch: {font['file']}")
            path.write_bytes(data)
        verify_font(path, font)
        print(font["file"], font["sha256"])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("destination", type=Path)
    fetch(parser.parse_args().destination)
