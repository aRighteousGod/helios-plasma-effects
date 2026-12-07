"""Build or verify the public HELIOS package from this checkout. Requires Python 3.11+."""
import argparse
import hashlib
import json
from pathlib import Path
import os
import tempfile
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo


ROOT = Path(__file__).resolve().parents[1]
NAME = "helios-plasma-effects"
LIMIT = 262_100_000


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def verify(archive, files, folder):
    if archive.stat().st_size > LIMIT:
        raise ValueError(f"{archive.name} exceeds {LIMIT:,} bytes")
    with ZipFile(archive) as z:
        expected = {folder + "/" + rel for rel in files}
        if len(z.infolist()) != len(expected) or set(z.namelist()) != expected:
            raise ValueError("ZIP inventory differs from the mod source")
        for rel, source in files.items():
            with z.open(folder + "/" + rel) as entry:
                if hashlib.file_digest(entry, "sha256").hexdigest() != digest(source):
                    raise ValueError(f"ZIP contents differ from {source}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=ROOT / "releases")
    args = parser.parse_args()
    src = ROOT / NAME
    info = json.loads((src / "info.json").read_bytes())
    if info["name"] != NAME:
        raise ValueError("Source folder and mod ID disagree")
    folder = f"{NAME}_{info['version']}"
    files = {p.relative_to(src).as_posix(): p for p in sorted(src.rglob("*")) if p.is_file()}
    reference = json.loads((ROOT / "docs/release-layout.json").read_bytes())
    ordered = [rel for rel in reference["order"] if rel in files]
    ordered.extend(sorted(files.keys() - set(ordered)))
    args.output.mkdir(parents=True, exist_ok=True)
    archive = args.output / (folder + ".zip")
    if not archive.exists():
        with tempfile.TemporaryDirectory(dir=args.output) as scratch:
            pending = Path(scratch) / archive.name
            with ZipFile(pending, "x", allowZip64=False) as z:
                for rel in ordered:
                    item = ZipInfo(folder + "/" + rel, tuple(reference["timestamp"]))
                    item.create_system = reference["create_system"]
                    item.external_attr = reference["external_attr"]
                    z.writestr(item, files[rel].read_bytes(), compress_type=ZIP_DEFLATED, compresslevel=6)
            verify(pending, files, folder)
            # Link the complete file into place without overwriting another concurrent build.
            try:
                os.link(pending, archive)
            except FileExistsError:
                pass
    verify(archive, files, folder)
    print(f"{archive}  |  {len(files)} files  |  {archive.stat().st_size:,} bytes  |  SHA-256 {digest(archive)}")


if __name__ == "__main__":
    main()
