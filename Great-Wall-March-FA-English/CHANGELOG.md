# Changelog

## 1.1 — unreleased

### Translation

- Opening movie subtitled: the story narration and closing title card, with the original's red and yellow
  highlights. Credits, logo and character cards stay as artwork.
- Opening song subtitled: I transcribed, translated and timed the lyrics myself.
- Crimson Flame and Azure Flame (were Red Flame and Blue Flame).
- Funérailles now has its accent.
- Tower of Elysium and Gran Stadt (were Elysion and Granstadt), spelled as on the world map in the opening movie.
- Status screen: M.Evasion and M.Reflect (were Magic Guard and Reflect).
- Rules and strategy text reworded where it still read like a translation: Lyrika's enemy analyses, lessons and shop
  explanations (78 boxes). Stat and element names now match the menus.
- Stock phrases reworded so characters sound like themselves: "I'm counting on you", "can't be helped", "Good grief".
- No more Japanese reference marks (※) in English text.

### Bugs fixed

Mistakes in the original Japanese game, fixed by the patch.

- The title screen no longer falls back to an earlier picture after you return to Touya's room late in the game.
- "Better chance to inflict X" on equipment and passive skills now works (Poison Frog, Apple Perfume, Strong
  Cannon, Ultra Bad Luck Charm and others). A plugin conflict had switched every one of them off.
- Three effects now do what their descriptions promise: Pepe's Code No. 3 raises Attack like the other codes,
  Diga's Soaring Kick reduces damage taken until the next turn like Barmy's, and the Bad Omen Bell blocks Unlucky
  Shot's damage (the attack had the wrong element, so the Bell never worked).
- Miracle Potion now also cures Poison, and the Good Health Talisman also cures Item Poisoning, as their
  descriptions say.
- Spirit Potion is now used up like other potions (it never ran out).
- Skill and equipment descriptions checked against what the game really does: 27 corrected where the Japanese text
  was wrong or left out an effect (Wraith Crest gives HP, not FP; Boost Chip: Adapt resists Fire, Cold and
  Lightning only; Karakuri Guns hit twice; immunities and penalties added on a dozen accessories).

### Interface and quality of life

- Item lists at 24 px (were 28), so every item name fits at full size: item, battle, shop and equipment lists, and
  both encyclopedias.
- Options > Controller Config: bind the directions and every action to your controller. Works with D-pads that
  older controllers report as a hat switch, which the game couldn't read before.
- Controllers can now reach everything the keyboard can: Y/Triangle skips text and toggles battle speed (Ctrl),
  Select heals (L), Start uses the Sky-Soaring Wings (J), and Cancel also opens the menu.
- The Options window is one row taller, so every option fits without scrolling.
- Credits: Yuki Sei's old website now belongs to someone else, so the YouTube channel is listed too.

### Installer and tools

- Updating from 1.0: extract the new zip over the old patch folder and run install.bat again.
- Patch credits in readme_en.txt and credits_en.txt brought in line with the README.

## 1.0 — 2026-10-17

### Translation

- The whole game translated from the Japanese (v1.043): story, side events, NPCs, tutorials, battle and common
  events, choices, database, system terms, map names, plugin UI, options, readme and credits.
- Independent translation check, a flow review of the climax and ending, and code checks (control codes, numbers,
  names, puzzle text, leftover Japanese).
- Voice edit of the whole script, with a second translation check on all 4,260 changed lines. Blind A/B: the edit was
  preferred in 103 of 108 votes.
- Read-throughs after play-testing: about 70 lines smoothed across Years 1–3; the Demon Generals are always "Nth
  Demon General" in dialogue.
- Lyrika's enemy analyses speak as one of the party ("we", "our FP") instead of addressing the player (48 lines).
- Number puzzles (the painting passcode, the Midas riddle) work in English.
- 44 images with text translated; title screens and splash unchanged.
- Character guidebook: all 22 sheets translated, folders renamed in English; the demon side keeps its spoiler warning.
- Character names in Japanese saves switch to English.

#### Names and terms

- Months use the game's own calendar ("Month 6", "Months 1–3"), not Earth month names.
- FP Potions (were Stamina Potions), with tiers Super and Hyper.
- Adamantite Ore (was Adamant Ore); wardstones (were guardian stones).
- Esmeralda's "Grant Arts" (were Treasure Arts) and "Gem Hammer" weapons (were Treasure Blade).
- Sky Road chambers use the zodiac's Latin names ("Chamber of Aries" … "Chamber of Pisces").
- Enemy names: Brat Oni, Nuisance Karakuri, Needle Man, Frost Giant, Karakuri Deathie.
- "Bad Omen Bell" and "Bad Omen Cry" (were "Ill Omen", hard to read in the game font).
- Koto's "Warding Prayer" with the chant "Purify us~ Cleanse us~!"; "Apocalypse Dance" (was Apocalyptic Sword Dance).
- Festival stalls "Pop-a-Prize" and "Goldfish Dip".
- Directions use the map's own place names.
- Waxing / Waning Moon Tower barriers "cut your Attack / Magic to almost nothing".
- Forche's hide-and-seek says "find me 7 more times".
- The Great Invasion is named in full in narration.

#### Line breaks and punctuation

- Line breaks fitted by measuring the game font; info cards, lists and stat rows keep their layout.
- 70 messages re-laid to avoid stranded words and lone sentence tails.
- Ellipses: about half replaced with ordinary punctuation (1 box in 20 now has one, was 1 in 10).
- American-style quote punctuation everywhere (55 lines fixed).
- The "lost..." pop-up uses three periods (the "…" character drew as raised dots).

### Bugs fixed

Mistakes in the original game, fixed by the patch.

- Lyrika's enemy analyses checked against the enemy data: weaknesses corrected or added for five enemies, and two boss
  analyses fixed to match the skills the boss really has.
- Battle Retry: winning after a retry now runs the event's win branch (a Great Invasion clone boss stayed on the map).
- Pepe is now immune to Sword Princess's Favor, as her Cool-Headed trait promises.
- Skill descriptions checked against the real damage: five powers corrected.
- Good Health Talisman: "sometimes fails" (it works 90% of the time).
- Master Hannibal asks for 15 Adamantite Ore, the amount the quest takes.
- Treasury Key (was Storehouse Key), matching the door it opens.
- Ain Canyon camp names match the signs; Rosiermort's "Power Bloom" is consistent.
- A Great Invasion report line had the wrong name plate.
- Main menu: portraits below the first four party members no longer come up blank.
- Battle: status icons on tall enemies are no longer hidden under the command bar.
- Victory message shows EXP as a whole number.
- Full-screen map animations are centered (one showed as a white box).
- Window frame: no green streak near the bottom of wide windows, no gap at the screen edge.
- Item limit is 999 at all times (it fell back to 99 after loading); the shop quantity box fits 3 digits.
- Title music starts right away (skips 2.4 s of silence).
- Music loops without gaps (73 tracks had up to 9 s of silence; 4 played their intro twice). Audio files unchanged.

### Interface and quality of life

- HD rendering at 2× (3× on large screens), on by default; can be turned off in Options.
- Borderless fullscreen (F4 / Alt+Enter / Options), a window-opacity slider, an English window title.
- Character colors: no 【 】 brackets, and each main character's name in their own color once they've joined, in
  dialogue, menus, battle and map labels. "Character Colors" in Options turns it off.
- Check States shows the turns or steps left on each icon.
- Item pickup bar wraps long entries onto a second line.
- Game over menu: "Retry" / "Load" / "To Title".
- Window backgrounds: seamless wood, no visible repeat.
- To Title moved into Options, with a confirmation; Save is the last main-menu command.
- Battle command bar: one layout for every character, no squeezed names, a second row when needed. Enemy next-action
  labels fit their text and no longer overlap.
- Battle log: one line for a buff or state that hits a whole side ("Everyone's Defense went up!"); long messages wrap.
- Enemy names: "Nimble Neptune", "Worker Ant A".
- Item, skill and equipment lists: more room for names; long names shrink slightly instead of squashing.
- Status screen: wider name columns, so no stat name is squashed.
- Exchange shops show materials as owned/needed.
- Item sorting: each list remembers its own sort mode, and "Newest First" works.
- Goal window sized to its text; "1 more floor" in the singular.
- Bestiary: four-digit stats at full width.
- "CL 37" with a gap before the level.
- Great Invasion clock: no clipped letters, stays on screen.
- Stat buff/debuff icons have a thin dark outline.
- NPC name labels translated (221), wider, and never hidden behind characters or roofs.
- Long map names get a wider banner; the Labyrinth of Dreams banner shows the floor ("9F").
- Minigame banners as plain centered text.
- Master Eileen's bounty list marks defeated monsters and finished tiers in blue.
- Recollection room hints say when a scene needs a party member, year, money or item.
- Weapon-upgrade, Attachment Skill and team-selection rooms: the pointer moves at walking speed.
- Font: dashes and accented letters filled in; the tilde has its own width.
- Saves from an older version reload the current map, so updated labels and events show at once.

### Gameplay changes

Not in the original. **Contains minor spoilers** (late-game and post-game features).

- **Timeless Labyrinth** (Options, on by default): Labyrinth of Dreams trips no longer cost a month; instead you can
  go down once a month. Off restores the original rule.
- **Post-game:** four times the EXP and gold; the calendar stays put, so the month warnings are hidden.
- **Starting floor:** "From my deepest floor" starts you on your deepest floor.
- **Final battle with Gravedigger:** the "GW March" song plays 20% louder.
- **THE END** card: centered and larger.
- **Labyrinth music:** the Pianist plays at the labyrinth entrance and can swap its track for "Mountain Path" (unused
  in the original) or a Demon General's dungeon theme once that General is beaten.
- **Pandemi's weapon:** President Onyx hints where to get it.
- **Pepe:** clearer hints to where she is (Forche, and Koto for early players).
- **Pandemi and Pepe** join at your party's average level minus 5 (never lower than before).
- **Titled enemies** are more common in the labyrinth, more so the deeper you go.

### Installer and tools

- Installer and uninstaller with checksum preflight, backup and verified patching.
- Optional exe_icon_and_name.bat: game icon on the exe, Game.exe renamed to GWMFA.exe (undone by uninstall.bat).
