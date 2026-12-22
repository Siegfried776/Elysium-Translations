# Heroine Anthem Zero -Sacrifice- — English Retranslation

A complete new English translation of **Heroine Anthem Zero -Sacrifice-** ([Steam](https://store.steampowered.com/app/537990/), WindThunder Studio, 2016), translated from scratch from the original Traditional Chinese script.

**Why a retranslation?** The official English often gets the Chinese wrong: a line-by-line check of Chapter 1 found about 1 line in 12 to 15 mistranslated, some saying the opposite of what the character means. It also loses many of the characters' jokes.

> **How this was made:** translated with **Claude Opus 5.5 and 5.6** (Anthropic's AI models), working under my direction. Claude translated the script from the Chinese, edited it, checked it line by line, redrew the menu lettering and wrote the patch tools. I chose the scope and the voice, made the naming and terminology calls, played the game and reported what didn't work. No human translator worked on this text.

**Version 1.1** · 3,973 dialogue lines, plus the quest log, items, skills, maps, menus, loading tips and name plates. What's new is in the [changelog](CHANGELOG.md).

## What's in it

- **The whole story** and every side scene, village conversation, tip scene and shop scene.
- **Everything around it:** quest log, items, gear, skills, map and area names, menus, loading tips and name plates.
- **Voice.** A separate editing pass for voice and natural English. Characters keep their personalities, jokes and running gags, and the crude humor isn't toned down.
- **Names and terms.** Official terms are kept where they work. Some are changed to match the Chinese, such as "Star Ark Maiden" for "Heroine of Engora Valdraken", "Red-Eyed Witch" for "Red Hag" and "Momo Dazzle Skyburst" for "The Flying Ferret". Names shared with the second game match my retranslation of it.
- **Images.** The SETTINGS, WEAPONS and CLOTHING headers and the title screen's fullscreen hint, redrawn in the game's own lettering.

Only the English text is replaced; the other languages keep theirs. The redrawn images show in every language.

## Changes beyond the text

Disclosed so you know what isn't original. These changes apply in every language.

- **Starts in fullscreen.** The game forced a 1280×720 window on every launch. Alt+Enter still switches.
- **Quieter by default.** The three volume sliders start at 70% instead of maximum. Settings you already saved are kept.
- **Controller stick.** It now needs a half-tilt to count as a direction (the game used a quarter), so walking sideways no longer registers as Up, which talks to people and opens doors.
- **English spacing.** Letter spacing made for Chinese is adjusted in area titles, equipment names and item descriptions, so names no longer look like "S w a m p".
- **More room for equipment names.** Long names in the equipment lists show in full when they aren't selected.

## Bugs fixed

Mistakes in the original game, fixed by the patch:

- One enemy could drop an item that doesn't exist. It now drops what its sibling enemies drop.
- One of Mormolia's tip scenes could never play because of a typo in its map ID.
- One of Wanin's lines carried Brandr's name.
- The last line of scrolling text, such as the quest log, was cut off at the bottom.

## How it was checked

- **Independent review:** separate AI reviewers compared every line against the Chinese.
- **Blind comparison:** AI judges read 22 sampled scenes of v1.0 next to the official English, unlabeled, and preferred the retranslation in all 22.
- **English-only reads:** AI readers who saw only the new English read the main story and the side content, to catch anything that reads oddly.
- **Code checks:** line breaks are measured with the game's own font, and scripts check tags, names and leftover Chinese.
- **Play-test:** I played the whole game with v1.0. The v1.1 changes were checked by scripts and in the game's menus.

If you spot text overflowing a box or an odd line break, please report it.

## How the patch works

It is a plugin for [BepInEx](https://github.com/BepInEx/BepInEx), a mod loader for Unity games. It adds files next to the game and changes none of the game's own. (Version 1.0 replaced four game files.)

- The English is applied in memory while the game runs. Before replacing a line, the plugin checks that the game's text is still what the patch was made for. It stores only a fingerprint of that text, not the text itself.
- If a game update changes a line, that line shows the game's own text and the rest stays translated.
- Steam's "Verify integrity of game files" doesn't remove the patch.
- `BepInEx\LogOutput.log` in the game folder lists what was applied and what was skipped.

## Install

You need the Steam version of the game. The patch was made for Steam build 2914242.

1. Download `HAZ_English_Retranslation_v1.1.zip` from its [release page](https://github.com/Siegfried776/Elysium-translations/releases/tag/haz-v1.1) and extract it.
2. Close the game. In Steam, right-click it → *Manage* → *Browse local files*.
3. Copy the `HAZ1 English Retranslation` folder into the game folder, next to `HeroineAnthemZero.exe`.
4. Double-click `install.bat` in that folder.
5. Start the game. If it isn't in English, change the language to English in its settings.

If you already use BepInEx for another mod, the installer keeps it and only adds this patch's plugin.

**Updating from v1.0:** install v1.1 the same way. The installer first puts the original game files back from v1.0's backup; after that you can delete the old `HAZ Retranslation Patch` folder. If the backup is missing or damaged, it changes nothing and asks you to run Steam's *Verify integrity of game files* first.

**Steam Deck and Linux:** if v1.0 is installed, run *Verify integrity of game files* first. Then copy everything inside `Steam Deck - Linux (copy manually)` into the game folder, and set this launch option in Steam:

```
WINEDLLOVERRIDES="winhttp=n,b" %command%
```

I tested that the patch loads with Wine on Linux, but not with Proton or on a Steam Deck. Step-by-step instructions are in `HOW TO INSTALL.txt` in the zip.

**Uninstall:** double-click `uninstall.bat` in the `HAZ1 English Retranslation` folder. It removes exactly the files the patch added. On Steam Deck and Linux, see `HOW TO INSTALL.txt`.

## Disclaimer

This is an unofficial fan translation, not affiliated with or endorsed by WindThunder Studio or the game's publishers. You need to own the game. The patch contains no game files: only the new English text, the redrawn lettering and the plugin.

## License

The English text and translated images of this patch are licensed under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/): you may share and build on them with credit to Siegfried776, not for commercial use, and anything based on them must carry the same license. If you want to port, repack or build on this translation, please get in touch first: siegfried776elysium+contact@gmail.com. I'd like to know where it goes, and I can often help. The tools are under the MIT License (`LICENSE`). BepInEx, included in the zip, has its own license (LGPL 2.1).

## Credits

- **Heroine Anthem Zero -Sacrifice-** © WindThunder Studio / Winking Entertainment.
- Translation, editing, review, image work and patch tools: Claude Opus 5.5 and 5.6 (Anthropic).
- Project direction, voice and creative decisions, naming and terminology, play-testing, line fixes and bug reports: Siegfried776.
- The original English release, whose terms are kept where they fit.
- [BepInEx](https://github.com/BepInEx/BepInEx) 5.4.23.6, included unmodified, LGPL 2.1.
- [UnityPy](https://github.com/K0lb3/UnityPy) for reading the game's files.
