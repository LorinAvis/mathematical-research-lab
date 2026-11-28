"""Verify supplied historical archives against sources.json without extracting them."""
import argparse
from hashlib import sha256
from io import BytesIO
import json
from pathlib import Path
from zipfile import ZipFile


def file_hash(path):
    h = sha256()
    with path.open("rb") as source:
        for chunk in iter(lambda: source.read(1024*1024), b""):
            h.update(chunk)
    return h.hexdigest()


def validate(tree, archive, prefix=()):
    checks = 0
    for entry in tree:
        data = archive.read(entry["member"])
        name = " ! ".join((*prefix, entry["member"]))
        if sha256(data).hexdigest() != entry["sha256"]:
            raise ValueError("Incorrect member hash: " + name)
        checks += 1
        if entry.get("members"):
            with ZipFile(BytesIO(data)) as nested:
                checks += validate(entry["members"], nested, (*prefix, entry["member"]))
    return checks


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archives", nargs="+", type=Path, help="original ZIP files")
    args = parser.parse_args()
    manifest = json.loads(Path(__file__).with_name("sources.json").read_text(encoding="utf8"))
    by_hash = {a["sha256"]: a for a in manifest["archives"]}
    for path in args.archives:
        digest = file_hash(path)
        if digest not in by_hash:
            raise ValueError("Unrecognized archive SHA-256: " + digest)
        entry = by_hash[digest]
        with ZipFile(path) as archive:
            count = validate(entry["members"], archive)
        print(f"{entry['name']}: {count} member hashes verified")


if __name__ == "__main__":
    main()
