"""Play the six-lane night range or run its two Factorio acceptance scenarios."""
import argparse
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[1]
ESIR = ROOT.parent / "exotic-space-industries-remembrance"
PACK = "helios-plasma-effects"
RANGE = "esir-plasma-range"
GRAPHICS = ["exotic-space-industries-remembrance-graphics-1", "exotic-space-industries-remembrance-graphics-2"]


def graphics_source(parent, name):
    choices = []
    for p in parent.glob(name + "*"):
        if p.name != name and not p.name.startswith(name + "_"):
            continue
        if p.is_dir() and (p / "info.json").is_file():
            info = json.loads((p / "info.json").read_bytes())
        elif p.suffix == ".zip":
            with ZipFile(p) as z:
                info = json.loads(z.read(p.stem + "/info.json"))
        else:
            continue
        if info["name"] == name:
            choices.append((tuple(map(int, info["version"].split("."))), p))
    if not choices:
        raise FileNotFoundError(f"Missing {name} in {parent}. Supply --graphics-root.")
    return max(choices)[1].resolve()


def expose(source, name):
    if source.is_dir():
        if os.name == "nt":
            import _winapi
            _winapi.CreateJunction(str(source), str(name))
        else:
            name.symlink_to(source, target_is_directory=True)
    else:
        try:
            os.link(source, name)
        except OSError:
            shutil.copyfile(source, name)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--engine", type=Path, default=ESIR / ".factorio-qc/engine-2.1.25/bin/x64/factorio.exe")
    parser.add_argument("--graphics-root", type=Path, default=ESIR)
    parser.add_argument("--archive", type=Path)
    parser.add_argument("--test", action="store_true", help="Check the six families and six scale combinations per family")
    parser.add_argument("--work", type=Path, default=ROOT / ".factorio-qc")
    args = parser.parse_args()
    engine = args.engine.resolve(strict=True)
    info = json.loads((ROOT / PACK / "info.json").read_bytes())
    archive = (args.archive or ROOT / "releases" / f"{PACK}_{info['version']}.zip").resolve(strict=True)
    graphics = [graphics_source(args.graphics_root, name) for name in GRAPHICS]
    args.work.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="range-", dir=args.work) as tmp:
        profile = Path(tmp).resolve()
        mods = profile / "mods"
        mods.mkdir()
        for source in [archive, *graphics]:
            expose(source, mods / source.name)
        scenario = mods / RANGE
        shutil.copytree(ROOT / "night-range" / RANGE, scenario)
        if args.test:
            shutil.copyfile(ROOT / "scripts/art/plasma-projectiles/night_light_test.lua", scenario / "data-final-fixes.lua")
        enabled = ["base", PACK, RANGE, *GRAPHICS]
        (mods / "mod-list.json").write_text(json.dumps({"mods": [
            {"name": n, "enabled": n in enabled} for n in enabled + ["quality", "space-age", "elevated-rails"]
        ]}), encoding="utf-8")
        write = profile / "write" if args.test else args.work.resolve() / "player"
        write.mkdir(exist_ok=True)
        config = profile / "config.ini"
        data = engine.parents[2] / "data"
        config.write_text(f"[path]\nread-data={data.as_posix()}\nwrite-data={write.as_posix()}\n"
                          "[graphics]\nfull-screen=false\ntexture-compression-level=high-quality\n", encoding="utf-8")
        cmd = [str(engine), "--config", str(config), "--mod-directory", str(mods), "--disable-migration-window"]
        env = dict(os.environ, SteamAppId="427520", SteamGameId="427520")
        if not args.test:
            subprocess.run(cmd + ["--load-scenario", RANGE + "/night-range", "--window-size", "1600x900"], env=env, check=True)
            return
        results = Path(tempfile.mkdtemp(prefix="results-", dir=args.work)).resolve()
        for mode, ticks, receipt in [("range", "1800", "plasma-range-test.json"), ("scale", "3500", "plasma-size-test.json")]:
            with (results / (mode + ".log")).open("wb") as log:
                status = subprocess.run(cmd + ["--disable-audio", "--test-scenario", RANGE + "/night-range",
                                        "--test-ticks", ticks, "--test-arg", mode + "-acceptance"],
                                        env=env, stdout=log, stderr=subprocess.STDOUT, timeout=240)
            if status.returncode:
                raise RuntimeError(f"{mode} failed. See {results / (mode + '.log')}")
            output = write / "script-output" / receipt
            records = json.loads(output.read_bytes())
            if mode == "range":
                if records["pack"] != info["version"] or len(records["lanes"]) != 6 or not all(
                        row["cold"] and row["hits"] == [1, 1, 1, 1] for row in records["lanes"]):
                    raise ValueError(records)
            elif len(records) != 36:
                raise ValueError(records)
            shutil.copyfile(output, results / receipt)
        print(f"Both night-range checks passed. Results: {results}")


if __name__ == "__main__":
    main()
