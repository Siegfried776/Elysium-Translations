# Evil Girls Party! — English Retranslation

A new English translation of **Evil Girls Party!** (イビルガールズパーティー！, Project FW, [Steam](https://store.steampowered.com/app/4142570/)), an RPG set in the world of Great Wall March, translated from the Japanese. It replaces the game's official English.

> **This is an AI translation.** Claude Opus 5.5 (Anthropic) translated, edited and reviewed the script and wrote the patch tools. I directed the project: scope, voice, creative and terminology calls, the English of some scenes, the opening song's lyrics, and all play-testing and bug reports.

**Version 1.0** · story, side events, NPCs, H-scenes, menus, database, battle text, plugin UI, images and the opening movie.

## What's in it

- **Full retranslation** from the Japanese, edited for natural English and each character's voice, then checked line by line against the Japanese
- **Names and terms** shared with [Great Wall March FA](../Great-Wall-March-FA-English), so the two games read as one world (Gravedigger, Gran Stadt, the Demon Generals)
- **Images:** 25 name plates, the Guard Ranking frame, sound-effect lettering, the Game Over notice
- **Opening movie** with English captions on the character cards and narration; I wrote the song's English lyrics myself
- **Character guide:** "Characters" in the menu, a profile page for each party member as they join, and five more after the ending
- **Both Steam editions:** works on the Censored Edition and with the official 18+ patch
- **Fixes for original-game bugs** (see the [changelog](CHANGELOG.md))

### Quality-of-life extras

- **HD rendering** at 2× for sharp text and sprites (Options)
- **Borderless fullscreen** (Options, on by default)
- **Text Speed** option: Slow, Normal, Fast, Instant
- **Window opacity slider** in 5% steps
- **Colored character names** for party members (Options)
- **Controller shortcuts** on spare buttons; the DualSense D-pad works without Steam Input
- Challenges you can report at the Broadcast Owl now show in blue; defeated Guards turn blue on the watch list

## How it was checked

- Independent AI meaning review of every AI-translated line against the Japanese, after the editing pass
- Blind A/B test on 100 message boxes against the official English, three AI reviewers: this translation preferred in 270 of 300 votes, the official in 7, the rest equal
- Automated checks: box fitting with the game's own font and wrapping, control codes, names, leftover Japanese
- Full play-through by me (about 33 hours); all 178 reports, questions and requests handled

Found overflowing text, an odd line break or a wrong line? Please report it with a screenshot.

## Install

1. Requires **Evil Girls Party!** on Steam (build 23521479), Censored Edition or with the official 18+ patch
2. Download `EGP_English_Retranslation_1.0.zip` from the [release page](https://github.com/Siegfried776/Elysium-translations/releases/tag/egp-v1.0)
3. Extract it and copy the `EGP English Retranslation` folder into the game folder, next to `Game.exe`
4. Run `install.bat`
5. Choose English in the game's language options and restart

The installer checks every file's hash, refuses files it doesn't recognize, backs up the originals to `EGP English Retranslation\backup` and is safe to rerun.

**Order:** Steam update → 18+ patch (optional) → this patch. Steam updates also remove the 18+ patch, so reinstall both in that order.

**After a Steam update or "Verify integrity of game files":** run `install.bat` again. It adds the patch's plugins back into the game's current plugin list, so an update that only changes the game's plugins doesn't block it.

**Uninstall:** run `uninstall.bat` to restore all original files.

## Repository layout

| Path | Contents |
|---|---|
| `installer/` | Installer and uninstaller (batch + PowerShell) |
| Release zip | On the Releases page, not committed |

## Disclaimer

Unofficial fan translation, not affiliated with or endorsed by Project FW or BokiBoki Games. You need to own the game. The patch ships no game files: changed files are binary diffs that only apply to your own copy.

## License

The English text and translated images of this patch are licensed under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/): you may share and build on them with credit to Siegfried776, not for commercial use, and anything based on them must carry the same license. If you want to port, repack or build on this translation, please get in touch first: siegfried776elysium+contact@gmail.com. I'd like to know where it goes, and I can often help. The tools are under the MIT License (`LICENSE`).

## Credits

- **Evil Girls Party!** © Project FW (まーしゅ), published on Steam by BokiBoki Games
- Translation, editing, review, patch tools: Claude Opus 5.5 (Anthropic)
- Project direction, voice and creative decisions, naming and terminology, the English of some scenes, play-testing, line fixes and bug reports: Siegfried776
- Opening song lyrics in English: Siegfried776
- Fonts: Noto Serif Bold / Bold Italic (Google, SIL Open Font License 1.1); 07LogoTypeGothic7 (fontna.com, based on M+ FONTS), with added glyphs
- `xdelta3.exe` (in the release zip): [xdelta](https://github.com/jmacd/xdelta) 3.1.0 by Joshua MacDonald, Apache License 2.0
