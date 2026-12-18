# Great Wall March FA — English Translation

A complete English translation of **Great Wall March FA** (グレートウォール行進曲ＦＡ, Project FW, [DLsite RJ277619](https://www.dlsite.com/home/work/=/product_id/RJ277619.html), [Nepchan](https://nepchan.org/v140)), an all-ages fantasy school RPG, translated from the Japanese.

> **This is an AI translation.** Claude Opus 5.5 (Anthropic) translated, edited and reviewed the script and wrote the patch tools. I directed the project: scope, voice, creative and terminology calls, a few lines of my own, the opening song's lyrics, and all play-testing and bug reports.

**Version 1.1** · ~13,750 unique dialogue lines, plus menus, database, battle text, plugin UI, images, the opening movie and the character guidebook.

## Why FA

FA is Project FW's all-ages remake of their adult RPG *Great Wall March*. Rather than just cutting scenes, the developer added new events and two new companions, Pandemi and Pepe. I consider it the definitive version, and it's the one this translation is for.

## What's in it

- **Full translation:** story, side events, NPCs, tutorials, battle messages, quests, shops, database, options and window title
- **Voice edit:** a separate editing pass for voice and natural English, followed by a fresh meaning check. Character tics kept (Koto's soldier-speak, Lyrika's robot hedging, Melo's baby talk, Barmy's "nya")
- **Names and terms** picked by blind reviewer votes (Schützen, Lyrika, the Great Invasion, Demon Generals)
- **No honorifics;** tone carries respect and familiarity
- **44 images** translated (month plates, signs, banners, cut-ins); title screens and splash unchanged
- **Opening movie** subtitled, song included; I transcribed, translated and timed the lyrics myself
- **Character guidebook:** all 22 sheets. `Demon Side (Spoilers)` reveals the Demon Generals, so read it after the ending
- **Font:** missing glyphs added (— – é ä ü…)

### Quality-of-life extras

- **HD rendering** at 2× (3× on large screens) for sharp text and sprites; can be turned off in Options
- **Borderless fullscreen** with F4, Alt+Enter or Options; remembered between sessions
- **Window opacity slider** in Options
- **Colored character names** for party members; can be turned off in Options
- **Timeless Labyrinth:** Labyrinth of Dreams trips no longer cost a month; instead you can go down once a month. Can be turned off in Options (details in the changelog)
- **Title music starts immediately** (skips 2.4 s of leading silence)
- **Japanese saves load fine,** with names switched to English

## How it was checked

- Independent AI meaning review of every line against the Japanese, repeated on the 4,260 lines the voice edit changed
- Blind A/B test on 36 scenes: edited version preferred in 103 of 108 votes
- Automated checks: box fitting with the real font, control codes, numbers, names, puzzle text, leftover Japanese
- Full play-through by me (~53 h, post-game and both endings); all 244 reports and requests handled

Found overflowing text, an odd line break or a wrong line? Please report it with a screenshot.

## Install

1. Requires **Great Wall March FA v1.043** (final DLsite version)
2. Download `GWM_FA_English_v1.1.zip` from the [release page](https://github.com/Siegfried776/Elysium-translations/releases/tag/gwm-v1.1)
3. Extract it so `GWM English Patch` sits in the game folder, next to `Game.exe` and `www`
4. Run `install.bat`

The installer checks every file's hash, refuses other game versions, backs up originals to `GWM English Patch\backup` and is safe to rerun. The game folder can be renamed freely.

**Updating:** extract the new zip over your `GWM English Patch` folder (keep `backup`) and run `install.bat` again. Saves carry over.

**Optional:** `exe_icon_and_name.bat` adds the game's icon and renames `Game.exe` to `GWMFA.exe` (original kept in the backup).

**Uninstall:** run `uninstall.bat` to restore all original files.

## Repository layout

| Path | Contents |
|---|---|
| `installer/` | Installer and uninstaller (batch + PowerShell) |
| `release/` | Release zip (on the Releases page, not committed) |

## Tips (spoiler-free)

- The **Tournament** (Month 4) and **Academy Festival** (Month 9) happen once per school year
- Each month starts with a class or school event; skipping a class costs nothing, but classes carry much of the world's background
- You can't save during a **Great Invasion**, so keep a save from before one starts. Merit points matter more than they seem to
- **Divine Beasts** only appear in certain months; their cards say when
- Some dungeon **rest points** work only once, and the game tells you so
- Shops, the Labyrinth of Dreams and the mines can be revisited; ore regrows every school year
- Difficulty can be changed in your dorm room at any time and only affects battles

## Disclaimer

Unofficial fan translation, not affiliated with or endorsed by Project FW. You need to own the game. The patch ships no game files: changed files are binary diffs that only apply to your own copy, and the guidebook sheets are text-only overlays.

## License

The English text and translated images of this patch are licensed under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/): you may share and build on them with credit to Siegfried776, not for commercial use, and anything based on them must carry the same license. If you want to port, repack or build on this translation, please get in touch first: siegfried776elysium+contact@gmail.com. I'd like to know where it goes, and I can often help. The tools are under the MIT License (`LICENSE`).

## Credits

- **Great Wall March FA** © 2019–2020 Project FW (まーしゅ)
- Translation, editing, review, patch tools: Claude Opus 5.5 (Anthropic)
- Project direction, voice and creative decisions, naming and terminology, play-testing, line fixes and bug reports: Siegfried776
- Opening song lyrics in English: transcribed, translated and timed by Siegfried776; shown in MV Boli, a Windows font (not included)
- Game font: 07LogoTypeGothic7 (fontna.com, based on M+ FONTS), with added glyphs
- `xdelta3.exe` (in the release zip): [xdelta](https://github.com/jmacd/xdelta) 3.1.0 by Joshua MacDonald, Apache License 2.0
