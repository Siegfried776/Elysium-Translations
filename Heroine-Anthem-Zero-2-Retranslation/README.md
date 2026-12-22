# Heroine Anthem Zero 2: Scalescars Oath — English Retranslation

A complete new English translation of **Heroine Anthem Zero 2: Scalescars Oath** ([Steam](https://store.steampowered.com/app/787850/), WindThunder Studio, 2022), translated from the original Traditional Chinese script. It follows my [Heroine Anthem Zero retranslation](https://github.com/Siegfried776/Elysium-translations/tree/main/Heroine-Anthem-Zero-Retranslation).

> **How this was made:** translated with **Claude Opus 5.5 and 5.6** (Anthropic's AI models), working under my direction. Claude translated the script from the Chinese, edited it, checked it line by line, redrew the title art and wrote the patch tools. I chose the scope and the voice, made the naming and terminology calls, played the game and reported what didn't work.

**Version 1.0** · about 22,600 dialogue lines and choices, 3,450 quest, item, map and menu texts, and 2,700 in-level lines and hints.

## What's in it

- **The whole story,** chapters 1 to 20 and every side scene, translated from the Chinese. The translators worked without seeing the official English.
- **Everything around it:** quest log, items, equipment, skills, cooking, maps, menus, loading tips, tutorials and in-level dialogue.
- **Voice.** A separate editing pass for voice and natural English. Characters keep their jokes, nicknames and running gags.
- **Names and terms** follow my retranslation of the first game where the two share them.
- **Images.** All 21 chapter title cards, the equipment screen headers and several title-screen labels, redrawn in the game's own lettering.
- **Videos.** New English subtitles for the two story videos, shown over the game's own videos as they play.

Left as they are: the opening credits video and the credits.

## Changes beyond the text

Disclosed so you know what isn't original.

### Gameplay

- **Chapter 20 gives more EXP.** The chapter raises the level cap to 85, but its enemies (levels 75 to 82) gave so little EXP that reaching 85 was extremely difficult. They now pay out as level 86 enemies: small ones as middle ones, middle and tough ones as tough ones, bosses as bosses. The weakest type keeps its EXP. This changes the payout only, not the enemies.
- **The final fight is 4 levels higher.** With level 85 in reach, its enemies went up by 4 levels each so the fight still holds up. The game reduces your damage against enemies above your level, so this matters most if you arrive below 85. I beat it on Nightmare too.

### Sound

- **System voices play in Japanese.** The short voice clips in shops and menus had English recordings with broken English ("Your crystal marble is not enough now."). English now plays the Japanese clips, like the character voices.

### Controls

- **The bottom button confirms and the right one cancels** by default on every controller. The game did this only for Xbox controllers. To switch, use "Controller Confirm Button" in the system menu. Settings you already saved are kept.

### Display and features

- **Weapon tier numerals (I to V)** on weapons that share a name, so you can tell them apart.
- **Bigger description boxes** in the shop, bag, equipment and cooking screens, and more room for item names in the bag.
- **Timed cutscenes are readable.** In 168 timed lines the text types faster, and one line stays up longer.
- **Pages break at sentence ends** in the bottom text box.
- **Text styling:** the red keywords in tips are smaller, yellow values are readable on the beige panels, and keyboard prompts are colored so they stand out.
- **English spacing:** the letter spacing in equipment names and the stretched word gaps in descriptions, both made for Chinese, are gone.

## Bugs fixed

Mistakes in the original game, fixed by the patch.

### In the game's code

- The controller's confirm button sometimes stopped working, in dialogue and on the reborn screen's countdown. The game thought Alt was held down when it wasn't.
- A chest with two goblets announced only the first. Each now gets its own panel.
- The last line of scrolling text, such as the quest log, was cut off at the bottom.
- Some item hints showed a raw number like "0.25" instead of a percentage.
- One-line dialogue pages sat on the middle line, and four-line pages in portrait boxes split into three and one.

### In the game's data

- 14 lines carried another character's name.
- One speaker's name lost its color.
- A character portrait covered the text box for four lines in chapter 6.
- An Early Access notice ("Chapter 11 ends here") was still in the finished game.
- The parts of Devotion Bridge were numbered out of order.
- The chapter 14 title card's lettering sat off-center.
- Unnamed characters' text was larger than everyone else's.

## How it was checked

- **Pipeline:** every line went through translation, an editing pass for voice, a punctuation pass, a check of the edit against the Chinese, and an independent review of the final English.
- **Code checks:** line breaks are measured with the game's own font, and scripts check names, terms, tags and placeholders.
- **Speaker check:** the name on each voiced line was compared with the voice clip that plays, and the label on in-level lines with the character's icon.
- **Play-test:** I played the whole game with the patch, 39 hours in all: 156 issues reported, 144 fixed.

## How the patch works

It is a plugin for [BepInEx](https://github.com/BepInEx/BepInEx), a mod loader for Unity games. It adds files next to the game and changes none of the game's own.

- The English is applied in memory while the game runs. Before replacing a line, the plugin checks that the game's Chinese is still the text it was translated from. The patch stores only a fingerprint of that text, not the text itself.
- If a game update changes a line, that line shows the game's own text and the rest stays translated.
- Steam's "Verify integrity of game files" doesn't remove the patch.
- `BepInEx\LogOutput.log` in the game folder lists what was applied and what was skipped.

## Install

You need the Steam version of the game. The patch was made for Steam build 16497022.

1. Download `HAZ2_English_Retranslation_v1.0.zip` from its [release page](https://github.com/Siegfried776/Elysium-translations/releases/tag/haz2-v1.0) and extract it.
2. In Steam, right-click the game → *Manage* → *Browse local files*.
3. Copy the `HAZ2 English Retranslation` folder into the game folder, next to `HeroineAnthemZero2.exe`.
4. Double-click `install.bat` in that folder.
5. Start the game. If it isn't in English, change the language to English in its settings.

If you already use BepInEx for another mod, the installer keeps it and only adds this patch's plugin.

**Steam Deck and Linux:** copy everything inside `Steam Deck - Linux (copy manually)` into the game folder, and set this launch option in Steam:

```
WINEDLLOVERRIDES="winhttp=n,b" %command%
```

I tested this with Wine on Linux, but not on a Steam Deck. Step-by-step instructions are in `HOW TO INSTALL.txt` in the zip.

**Uninstall:** double-click `uninstall.bat`. It removes exactly the files the patch added. On Steam Deck and Linux, see `HOW TO INSTALL.txt`.

## Disclaimer

This is an unofficial fan translation, not affiliated with or endorsed by WindThunder Studio. You need to own the game. The patch contains no game files: only the new English text, the redrawn lettering and the plugin.

## License

The English text and translated images of this patch are licensed under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/): you may share and build on them with credit to Siegfried776, not for commercial use, and anything based on them must carry the same license. If you want to port, repack or build on this translation, please get in touch first: siegfried776elysium+contact@gmail.com. I'd like to know where it goes, and I can often help. The tools are under the MIT License (`LICENSE`). BepInEx, included in the zip, has its own license (LGPL 2.1), and so does the Michroma font used for the video subtitles (SIL Open Font License).

## Credits

- **Heroine Anthem Zero 2: Scalescars Oath** © WindThunder Studio.
- Translation, editing, review, image work and patch tools: Claude Opus 5.5 and 5.6 (Anthropic).
- Project direction, voice and creative decisions, play-testing and bug reports: Siegfried776.
- The original English release, whose terms are kept where they fit.
- [BepInEx](https://github.com/BepInEx/BepInEx) 5.4.23.6, included unmodified, LGPL 2.1.
- Video subtitle font: [Michroma](https://fonts.google.com/specimen/Michroma), SIL Open Font License.
- [UnityPy](https://github.com/K0lb3/UnityPy) for reading the game's files.
