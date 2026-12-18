# GUN-KATANA -Non Human Killer- — English Translation

An English fan translation of **GUN-KATANA -Non Human Killer-** (銃刀, Black Cyc, 2007, [vndb](https://vndb.org/v300)), an adult action game: a visual novel with 3D battles, translated directly from the Japanese. vndb lists no other English release.

> **18+ only.** The game is an adult title with sexual content and graphic violence.

> **How this was made:** translated with **Claude Opus 5.5** (Anthropic's AI model), working under my direction. Claude translated the script from the Japanese, edited it, checked it line by line, re-typeset the images and wrote the patch tools. I chose the scope and the voice, made the naming and terminology calls, played the game and reported what didn't work.

**Version 1.0** · about 28,700 script entries (story, choices, system messages), all menus and the config tool, item, ability, skill, achievement and mission text, and about 200 interface images.

The whole game is translated, and I play-tested it with the patch for about 35 hours. This is a dark and gritty game, as you'd expect from Black Cyc. It has plenty of action gameplay sequences (after your first ending, you can skip story battles on later playthroughs), but don't go into it expecting CoD Zombies.

## What's in it

- **The whole story,** every route and ending, plus menus, the config tool, system messages and the backlog.
- **Battle and item text:** items, abilities, support skills, achievements and mission goals.
- **Voice.** The script went through a full editing pass for voice and natural English, then a check of every edited line against the Japanese and an independent review. No honorifics; characters keep their tics and registers.
- **Images.** Map and area names, buttons and tabs, config pages, dialogs, rank and medal plates, voice-setting labels, scene-recollection titles, the opening staff cards and the full-screen cards are re-typeset in English.
- **The game's manual** (`manual\index.htm` in the game folder), translated, with new screenshots of the English game.
- **Subtitles** for the voiced speeches at the end of the NON-HUMAN ending, which have no text box in the original, and for the opening movie's song.
- **Half-width English.** The engine only drew full-width characters, so English ran double-spaced; the patch draws normal half-width letters.
- **Walkthrough** (`GUN-KATANA Walkthrough.pdf` in the zip): every ending, the story game overs, the three Sacred Treasures and the optional bosses. It names events and endings, so I recommend it only after your first ending. I made this myself.

Still in Japanese: the support-character cards (each already shows the name in romaji).

### Changes beyond the text

Disclosed so you know what isn't original:

- Space advances the text like Enter and a click.
- The font setting stays on Gothic, even if Mincho is picked (Mincho drew faint dots between English letters).
- Fullscreen keeps your desktop resolution and shows the game 4:3, smoothly scaled. In the 3D program (the default on most PCs) this needs the optional dgVoodoo2 files.
- Battles: the frame-rate number next to the timer is a 2-second average, and the kill popup reads COMBO.
- Skipping a battle (offered on later playthroughs) also gives you +5% of your current ELS.
- Scrapping bullets and shells gives at least 1 scrap per 500 rounds, so big stacks are worth scrapping. Heat, Acid and Rust ammo gives twice as much.

### Bugs fixed

Mistakes in the original game, fixed by the patch:

- The GAME OVER picture sat a little too low, so a band of the previous screen showed at the top. It now fills the screen.
- Racing Sakiyada: the race asks you to earn 100,000 ELS during the battle to avoid a story game over. ELS stops at 99,999,999, so if you started the race with 99,900,000 or more, you couldn't reach the goal and got the game over even after winning. Now a win from there counts. To see the game over scene anyway, spend enough ELS in a shop to drop below 99,900,000, then earn less than 100,000 ELS in the race.

## How it was checked

- **Pipeline:** every line went through translation, an editing pass for voice, a punctuation pass, a check of the edit against the Japanese, and an independent review of the final English.
- **Code checks:** every message is fitted to the game's text box as measured in game (3 rows under a name plate, 4 without), and the build checks control codes, quotes and dashes.
- **Play-test:** I played the patched game for about 35 hours. More than 400 reports came out of that play-test; about 210 of them led to fixes or changes in the patch, all included in this release.

## Install

1. You need **GUN-KATANA -Non Human Killer-** updated to **version 2.10** with Black Cyc's two official updaters, 2.00 first, then 2.10. The download links on Black Cyc's pages no longer work; the Internet Archive kept copies:
   - [gun_patch_200.exe](http://web.archive.org/web/20230521104605/http://download3.cyc-soft.jp/b_gun/gun_patch_200.exe) ([Black Cyc's page](https://www.cyc-soft.com/b-cyc-pro/gun/g_dl11.htm))
   - [gun_patch_210.exe](http://web.archive.org/web/20230521104450/http://download3.cyc-soft.jp/b_gun/gun_patch_210.exe) ([Black Cyc's page](https://www.cyc-soft.com/b-cyc-pro/gun/g_dl12.htm))

   Run each one, then the patch program in the folder it unpacks (`gktpatch.exe`, then `gktPatch210.exe`), and check that the folder it offers to update is your game folder. The 2.00 updater makes older saves unloadable and resets unlocked CGs, scenes, music, medals, abilities and support levels.
2. Download `GUN-KATANA_English_Patch_v1.0.zip` from its [release page](https://github.com/Siegfried776/Elysium-translations/releases/tag/gunkatana-v1.0) and extract it.
3. Copy the `GUN-KATANA English Patch` folder into the game folder, next to `g2.exe`.
4. Double-click `install.bat` in that folder.

The installer checks every game file before it changes anything and refuses a version it wasn't made for. It backs up each original and verifies every patched file. Running it again is safe. Step-by-step instructions are also in `HOW TO INSTALL.txt` in the zip.

**Highly recommended (optional):** copy `D3D9.dll` and `dgVoodoo.conf` from the `Optional - dgVoodoo2` folder into the game folder for high-quality 4:3 fullscreen and sharper 3D battles. Delete them again to turn it off.

**Uninstall:** double-click `uninstall.bat`. It restores the original files from the backup folder. Remove the dgVoodoo2 files yourself if you added them.

## Battle controls

From the game's manual:

- **Move:** W A S D or the arrow keys. **Turn:** move the mouse.
- **Dodge roll:** A or D (sideways) + Space. Brief invincibility; the dodge gauge refills over time.
- **Weapons:** right click for the right hand, left click for the left. Guns fire on click; with a katana, drag to slash.
- **Support items:** keys 1 to 0.
- **Support skills:** Z (support character 1), X (support character 2). Every battle starts with none switched on (the boxes say "Press Z" and "Press X"), so press Z or X once; the skill then fires by itself when its conditions are met.

## Disclaimer

This is an unofficial fan translation, not affiliated with or endorsed by Black Cyc. You need to own the game. The patch contains no game files: every changed file ships as a binary diff that only works against your own copy.

## License

The English text and translated images of this patch are licensed under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/): you may share and build on them with credit to Siegfried776, not for commercial use, and anything based on them must carry the same license. If you want to port, repack or build on this translation, please get in touch first: siegfried776elysium+contact@gmail.com. I'd like to know where it goes, and I can often help. The tools are under the MIT License (`LICENSE`).

## Credits

- **GUN-KATANA -Non Human Killer-** © 2007 Black Cyc.
- Translation, editing, review, image work and patch tools: Claude Opus 5.5 (Anthropic).
- Project direction, voice and creative decisions, naming and terminology, play-testing, line fixes and bug reports: Siegfried776.
- Walkthrough: Siegfried776.
- Opening song translation and manual screenshots: Siegfried776. Subtitle font: [New Rocker](https://fonts.google.com/specimen/New+Rocker) by Pablo Impallari, Brenda Gallo and Rodrigo Fuenzalida, SIL Open Font License.
- Walkthrough cover and closing page: Black Cyc's free GUN-KATANA wallpapers.
- [dgVoodoo2](http://dege.fw.hu/) by Dege, included unmodified.
- `xdelta3.exe` (in the release zip) is [xdelta](https://github.com/jmacd/xdelta) by Joshua MacDonald, Apache License 2.0.
- Script tools built on [VNTextPatch](https://github.com/arcusmaximus/VNTranslationTools) (arcusmaximus, MIT).
