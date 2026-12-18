# LostMaria -The Nameless Flower- — English Translation

A complete English fan translation of **LostMaria -名もなき花-** (LuciferBrand / ImCyan, 2005), a horror RPG made in RPG Maker 2000, translated directly from the Japanese.

> **Get the game:** buy LostMaria from the official store, [LuciferBrand on BOOTH](https://luciferbrand.booth.pm/items/4591083) (666 JPY). This patch contains no game files and is made for the current release (v1.21). If you bought an older version, download it again from BOOTH: your purchase includes the update. Please support the creators.

> **How this was made:** translated with **Claude Opus 5.5** (AI), directed and play-tested by **Siegfried776**, who set the style, made the creative calls, went over sentence structure and how the text fits the boxes, and played the whole game to find and fix what didn't work. Claude also re-typeset the images and wrote the tools and installer.

**Version 1.1.1** · about 5,800 text entries (dialogue, narration, choices, menus, database) and about 550 images (menus, item and skill cards, battle screen, ending cards, staff roll, title screen), plus the game's manual.

Content warning (from the creators): horror, grotesque imagery and depictions of murder. The creators allow streaming and let's plays, monetized or not.

## Features

- **Natural English**, edited for voice and checked line by line against the Japanese.
- **A real proportional font:** text is set in [Ark Pixel](https://github.com/TakWolf/ark-pixel-font) 12 px, with every message box re-filled to read like English (no one-word lines, waits and key presses kept where the Japanese has them).
- **Images re-typeset** in the game's own pixel style and palette, and corrected by the game's creator for v1.21 (alignment with the cursor, letter spacing, the title subtitle).
- **Runs on modern Windows:** since v1.21 the game ships with [EasyRPG Player](https://easyrpg.org/) and the RPG Maker 2000 RTP, so the patch only adds the translation.
- **Photosensitivity:** the four "old film" strobe effects (originally 12–15 flashes per second) now stay within the common guideline of at most 3 flashes per second.

## Install

1. Buy and download the game from [BOOTH](https://luciferbrand.booth.pm/items/4591083) and extract it. Keep its Japanese file names: if Windows shows garbled names, extract it again with [7-Zip](https://www.7-zip.org/).
2. Download `LostMaria_English_v1.1.1.zip` from the [Releases](https://github.com/Siegfried776/Elysium-translations/releases) page and extract it.
3. Put the `LostMaria_English` folder inside the game folder, next to `start.exe` and `data`.
4. Double-click `LostMaria_English\Install.bat`.
5. Play with `start.exe`.

The installer checks that your files are v1.21, backs up every original file it touches to `_original\`, and verifies every file it writes. No internet connection is needed. Your saves are never touched.

**Uninstall:** double-click `LostMaria_English\Uninstall.bat`. It restores the original Japanese game exactly.

Still on game v1.20? Re-download the game from BOOTH (recommended), or use patch v1.0.1 from the Releases page, which was made for v1.20.

## Changes beyond the text

Disclosed so you know what isn't original:

- The four "old film" strobe effects flash about 3 times per second instead of 12–15, and the flickering-light effect in many rooms dims the screen at half strength.
- The loud RTP "buzz" plays at half volume in menus, shops and when canceling a choice (story scenes keep it at full volume).
- One added hint line at the Geofront gate, pointing to the next step.
- The three shops' Info talks each end with one added sentence explaining Invest (the game never explains it).
- Sword Arts menu: pressing Up on the first art goes to the last learned art.
- Each body-part food item has its own description card; the save screen shows the "†" mark.

Patch v1.0 also added a full heal in the sealed room before the final battle, so a low-health save there can't leave you stuck. Since v1.21 that heal is part of the official game.

## Repository layout

| Path | Contents |
|---|---|
| `installer/` | The installer and uninstaller shipped in the release zip, the RTP sound list, and the player README. |
| `manual/manual_en.htm` | The game's manual, translated. |
| `tools/` | The RPG Maker 2000 tools used to build the patch (see below). |
| `docs/lessons_rpgm2000.md` | Notes for anyone translating an RPG Maker 2000 game: engine, font, message-box fitting, events, saves, release. |

### Tools

Pure-Python tools for RPG Maker 2000 games (Python 3.9+; Pillow and fontTools for the font and image tools). They were written for this project and use its folder layout, so expect to adapt paths.

- `lcf.py`: reads and writes RPG Maker 2000 LCF files (`.lmu`, `.ldb`, `.lmt`) byte-identically; event command lists are parsed and their sizes recomputed on write.
- `extract.py` / `inject.py` / `textunits.py`: text extraction with stable IDs, and injection that re-splits messages into 4-line boxes and rebuilds choice headers. `roundtrip.py` and `selftest.py` prove both directions.
- `fontfit.py` / `fit_font.py`: pixel-width line fitting for a proportional font (speech refill, note and caption layout, key-wait-aware breaks).
- `patch_font_metrics.py` / `font_remap.py`: make a TTF render at the right size in EasyRPG; remap a glyph.
- `patch_events.py`: targeted, verified event edits (sound volumes, screen effects, added lines).
- `read_save.py`: read and edit `.lsd` save files (switches, variables, names).
- `rtp_needs.py` / `rtp_map.py`: list the RTP files a game uses and map them to the official English RTP.
- `img_segments.py` / `img_typeset.py`: find text in 8-bit palette images and re-typeset it in the image's own palette.
- `build_release.py` / `test_release.py`: build the xdelta patch package and test install / uninstall end to end.

## Disclaimer

This is an unofficial fan translation. LostMaria's creator kindly reviewed the patch, corrected many of its images, and links to it from the official BOOTH page; all rights to the game belong to its creators (LuciferBrand / ImCyan). You need to own the game; the patch only describes changes to files you already have.

## License

The English text and translated images of this patch are licensed under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/): you may share and build on them with credit to Siegfried776, not for commercial use, and anything based on them must carry the same license. If you want to port, repack or build on this translation, please get in touch first: siegfried776elysium+contact@gmail.com. I'd like to know where it goes, and I can often help. The tools are under the MIT License (`LICENSE`).

## Credits

- **LostMaria -名もなき花-:** LuciferBrand (Rova) / ImCyan.
- **Translation, editing, images and tools:** Claude Opus 5.5 (Anthropic).
- **Project direction, style and creative decisions, naming and terminology, play-testing, line fixes and bug reports:** Siegfried776.
- **Image corrections for v1.21:** ImCyan.
- [Ark Pixel Font](https://github.com/TakWolf/ark-pixel-font) (OFL-1.1), [xdelta3](https://github.com/jmacd/xdelta) (Apache-2.0); for patch v1.0.x also [EasyRPG Player](https://github.com/EasyRPG/Player) 0.8.1.1 (GPL-3.0) and [7-Zip](https://www.7-zip.org/) (LGPL). See `installer/THIRD_PARTY.txt`.

Third-party software keeps its own license.
