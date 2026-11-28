"""Verify the included checks alone or also compare to an original research archive."""
import argparse
from hashlib import sha256
import io
import json
from pathlib import Path
import subprocess
import sys
from zipfile import ZipFile


HERE = Path(__file__).resolve().parent


def digest(data):
    return sha256(data).hexdigest()


def verify_archive(content, entry):
    if digest(content) != entry["sha256"]:
        raise ValueError("ZIP digest differs: " + entry["archive"])
    with ZipFile(io.BytesIO(content)) as historic:
        for member in entry["members"]:
            if digest(historic.read(member["path"])) != member["sha256"]:
                raise ValueError("member digest differs: " + member["path"])


def verify_originals(path, entries):
    checked = []
    if path.is_dir():
        for entry in entries:
            anchor = Path(entry["archive"])
            options = [path / anchor, path / anchor.name, path / "originals" / anchor.name]
            source = next((candidate for candidate in options if candidate.is_file()), None)
            if source is None:
                raise FileNotFoundError(anchor.name)
            verify_archive(source.read_bytes(), entry)
            checked.append(anchor.name)
    else:
        with ZipFile(path) as container:
            names = set(container.namelist())
            nested = [entry for entry in entries if entry["archive"] in names]
            if nested:
                if len(nested) != len(entries):
                    raise ValueError("the collection is missing an expected member archive")
                for entry in nested:
                    verify_archive(container.read(entry["archive"]), entry)
                    checked.append(Path(entry["archive"]).name)
            else:
                content = path.read_bytes()
                matched = next((e for e in entries if e["sha256"] == digest(content)), None)
                if matched is None:
                    raise ValueError("unrecognized archive; use a recorded original or its collection")
                verify_archive(content, matched)
                checked.append(Path(matched["archive"]).name)
    print("Verified historical ZIPs and listed inner members:", ", ".join(checked))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--archive", type=Path, help="collection ZIP, one original ZIP, or an originals directory")
    args = parser.parse_args()
    manifest = json.loads((HERE / "sources.json").read_text(encoding="utf8"))
    for entry in manifest["verification_files"]:
        if digest((HERE / entry["path"]).read_bytes()) != entry["sha256"]:
            raise ValueError("verification file digest differs: " + entry["path"])
    subprocess.run([sys.executable, "-B", str(HERE / manifest["python_check"])], check=True)
    if args.archive is not None:
        verify_originals(args.archive, manifest["historical_archives"])
    else:
        print("Local certificate passed. Historical archive comparison requires --archive.")


if __name__ == "__main__":
    main()
