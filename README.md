# Wrecked Quake III Arena

![Rockets crater a wall](docs/01-rockets-crater-a-wall.gif)

Destructible walls for Quake III Arena. Rockets blast craters into walls, other weapons chip, melt and bore into them, and rubble in the wall's own material piles up on the floor. Published by breakVanilla.

Players download a ready zip from the [releases page](https://github.com/breakvanilla/quake-iii-arena-wrecked/releases/latest); the `Wrecked Quake III Arena README.txt` inside it explains how to install. On a Mac, take the Mac zip from [1.0.0](https://github.com/breakvanilla/quake-iii-arena-wrecked/releases/tag/v1.0.0), the last version for macOS. You need your own copy of Quake III Arena with the 1.32 point release (`baseq3/pak0.pk3` through `pak8.pk3`; the Steam version has them).

## In action

<table>
<tr><td><img src="docs/02-stone-wall-crumbles-into-rubble.gif" width="100%" alt="Stone walls crumble into rubble"><br>Stone walls crumble into rubble</td><td><img src="docs/03-rockets-crater-the-floor.gif" width="100%" alt="Rockets crater the floor"><br>Rockets crater the floor</td></tr>
<tr><td><img src="docs/04-plasma-melts-glowing-pits.gif" width="100%" alt="Plasma melts glowing pits"><br>Plasma melts glowing pits</td><td><img src="docs/05-machine-gun-chips-add-up-to-a-pit.gif" width="100%" alt="Machine gun chips add up to a pit"><br>Machine gun chips add up to a pit</td></tr>
<tr><td><img src="docs/06-shotgun-pellets-chip-the-wall.gif" width="100%" alt="Shotgun pellets chip the wall"><br>Shotgun pellets chip the wall</td><td><img src="docs/07-railgun-bores-a-deep-hole.gif" width="100%" alt="The railgun bores a deep hole"><br>The railgun bores a deep hole</td></tr>
<tr><td><img src="docs/08-quad-damage-rockets-blast-the-arches.gif" width="100%" alt="Quad Damage rockets blast the arches"><br>Quad Damage rockets blast the arches</td><td><img src="docs/09-bots-fight-in-a-cratered-pit.gif" width="100%" alt="Bots fight in a cratered pit"><br>Bots fight in a cratered pit</td></tr>
</table>

Gameplay videos with the mod, no commentary: [Vertical Vengeance](https://youtu.be/W8W6YUmb4N0), [House of Pain](https://youtu.be/tY0gEcNF2fg), [bots on Vertical Vengeance](https://youtu.be/CagrNyAXaXU), [bots on Temple of Retribution](https://youtu.be/eFavtv1uSqY).

Website: [breakvanilla.com/mods/wrecked-quake-iii-arena](https://breakvanilla.com/mods/wrecked-quake-iii-arena/). Videos: [youtube.com/@BreakVanilla](https://www.youtube.com/@BreakVanilla).

## What is in this repository

- `patches/`: the mod's changes to ioquake3, one patch per part of the engine: holes in the collision model (`01-collision-holes`, with the new file `code/qcommon/cm_holes.c`), hole console commands and keeping things inside craters visible (`02-server`), the weapons that make them (`03-game`), the effects (`04-cgame`), crater meshes (`05-client-crater-meshes`), cutting the holes in the OpenGL 2 renderer (`06-renderer`) and the WRECKED menu (`07-menu`, with the new file `code/q3_ui/ui_wrecked.c`).
- `package/`: what the release zips carry besides the game: the player's README and the launcher, for macOS and Windows.
- `scripts/`: the mod's shaders.
- `docs/`: the GIFs in this README.
- `tools/`: Python scripts that generate the mod's textures, rubble models and sounds at build time, and `update-patches.sh`, which writes engine changes back into `patches/`.
- `build.sh`: on the first run clones ioquake3 into `engine/` in the work folder (see Building) at upstream commit `87a99d1` of https://github.com/ioquake/ioq3 and applies `patches/`. Then it builds the engine and the game code for macOS and installs the mod pk3 into `~/Library/Application Support/Quake3/wrecked-quake-iii-arena/`.
- `package-mac.sh`: packs the macOS release zip into `dist/` in the work folder. Run `build.sh` first.
- `package-windows.sh` and `mingw-w64.cmake`: cross-compile the game for 64-bit Windows on macOS and pack the Windows release zip into `dist/` in the work folder. Run `build.sh` first, it makes the pk3.
- `VERSION`: the release version, which both package scripts put in the zip names, such as `wrecked-quake-iii-arena-1.0.0-mac.zip`.

## Building

Needs macOS with Xcode command line tools, CMake and Python 3. The Windows build also needs MinGW-w64 (`brew install mingw-w64`).

The scripts keep the ioquake3 checkout with its builds (`engine/`) and the release zips (`dist/`) in a work folder: `build/` in this repository, or the folder in `Q3_WRECKED_WORK_DIR` if set. The paths below use the default `build/`.

```sh
./build.sh
./package-mac.sh
./package-windows.sh
```

To play the build, run `build/engine/build/Release/ioquake3.app` with `+set fs_game wrecked-quake-iii-arena`.

## Changing the engine

`build/engine/` is a plain git clone of ioquake3 and is not part of this repository; `git -C build/engine diff` shows everything the mod changes. Edit the code there, then run `tools/update-patches.sh` to write the changes back into `patches/`. `build.sh` warns when `build/engine/` has changes that are not in `patches/` yet. If a changed file is outside every part, `update-patches.sh` stops; add its directory to `PARTS` in the script.

To move to a newer ioquake3: run `tools/update-patches.sh`, move `build/engine/` away, set `IOQ3_REV` in `build.sh` to the new upstream commit and run `build.sh`. Patches that no longer apply cleanly leave conflict markers in `build/engine/`; fix them, run `tools/update-patches.sh` and build again.

## Settings

The WRECKED menu, opened from the main menu or with Esc in a match, changes these four. The console also takes values that this menu does not offer.

- `g_destruction`: the size of a rocket crater (default 40). 0 stops holes from every weapon. It works only in games you host, because craters are not sent over the network.
- `cg_destruction`: rocks, dust and sparks from hits (default 1). 0 turns them off, and the rubble and the view shake with them.
- `cg_rubbleTime`: about how many seconds rubble stays on the floor (default 25).
- `cg_shake`: how strong the view shake is (default 1). 0 turns it off.

## License

GNU General Public License version 2 or (at your option) any later version, see `LICENSE`. Third-party libraries in ioquake3's `code/thirdparty/` (SDL, zlib, curl, OpenAL Soft and others) keep their own licenses. The engine is ioquake3 (https://ioquake3.org), based on the Quake III Arena source code released by id Software. Quake III Arena game data is not included and is not covered by this license.
