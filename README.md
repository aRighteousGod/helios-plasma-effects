# HELIOS

**High-Energy Library of Impacts, Orbs, and Scars** is a Factorio graphics library. Six plasma families combine a spinning projectile, filament and particle trail, target hits, an explosion, a terrain shockwave and a scar that glows as it cools. Mods can register the whole sequence or just its individual effects. The public pack requires Factorio 2.1.25 or later in the 2.1 series.

| Start here | What it contains |
| --- | --- |
| [HELIOS 1.0.0 ZIP](releases/helios-plasma-effects_1.0.0.zip) | Installable release. The editable [mod source and integration examples](helios-plasma-effects/README.md) use the same files. |
| [Portal images and WebP gallery](portal/README.md) | Six 10.9-second cuts from the showcase. Each follows a projectile through impact to its settled scar and fits below 10,000,000 bytes. |
| [4K60 showcase](https://youtu.be/uN4NIZHos2E) | The [local scored master](media/master/HELIOS%20-%20Plasma%20Effects%20for%20Factorio%20-%204K60.mp4) and [production record](docs/showcase/production.json) accompany the six clips. |
| [Library blueprint](blueprints/plasma-effect-library.md) | Registration, scale, event subscriptions, terrain timers and the native cooling-scar handoff. |
| [Night range](night-range/esir-plasma-range) | A separate playable six-lane scenario for comparing the families or comparing six sizes of one family. |
| [Art sources](art/README.md) | Editable Blender scenes, NeXus recipes, motion shaders and the original [render and validation scripts](scripts/art/plasma-projectiles/README.md). |
| [Verification records](docs/verification) | Package size, native registration checks, shockwave benchmark history, scale comparisons and scar alignment. |

## Build and verify the release

From this folder, with Python 3.11 or later, run the command below. It builds the ZIP if absent or verifies the existing one against every source file. For a separate rebuild, give it a fresh output folder.

```powershell
python -B scripts/build_package.py
python -B scripts/build_package.py --output .factorio-qc/rebuild
```

The final 1.0.0 ZIP is 262,095,347 bytes. Its SHA-256 is `8a5cebeb2021eb6cb88ee373106fd93b397fe8571f6c9efd5850db8e73362ce9`. The [release layout](docs/release-layout.json) preserves the original entry order for a repeatable build. Only the contents of the mod source folder enter the archive.

## Fire the six variants

```powershell
python -B scripts/night_range.py
python -B scripts/night_range.py --test
```

The first command opens the night range. The second runs both native checks, including all 36 family/size combinations. On this machine the launcher finds the Factorio 2.1.25 executable and ESIR Graphics 1 and 2 in the adjacent ESIR checkout. Elsewhere, pass `--engine` and `--graphics-root` with the path to a Factorio executable and the directory containing those two mods. Use `--archive` to test a particular build. The range borrows ESIR's turret graphics and sound. The HELIOS release itself depends only on base.

## Repository and media

The [import manifest](docs/import-manifest.json) lists the paths and SHA-256 digests of the copied files. The release ZIP and scored master use Git LFS. After cloning, run `git lfs pull` if those files appear as small text pointers. The six WebPs and editable source files are ordinary Git files. The public library's [license](helios-plasma-effects/LICENSE.md) is GPL-3.0-or-later. The showcase production record identifies the separate soundtrack.
