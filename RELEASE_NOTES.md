# Dragon Quest Monsters: Joker 3 Professional, English fixed build

A rebuild of the 2021 English fan translation (3DS, Ver.1.3) with its mistakes fixed. The translation is the Joker 3 Translation Team's; this only fixes what was broken in it. Every change is scripted and reproduced from the two 2021 CIAs.

## What this build fixes

- **Hidden chests no longer crash.** Some hidden chests crashed the game while the item name was being typed out. The pop-up is built differently now, so it can't happen, and long item names in it show in full.
- **A crash and five stuck prompts.** A broken font crashed the game at a cutscene. Five yes/no questions closed before you could answer, and two of those locked you out of the later Speed Road races.
- **Text that said the wrong thing.** Every translated line was read against the Japanese. A few thousand said something else and are corrected: bestiary entries with the story backwards, spells listing the wrong element, directions that sent you the wrong way, menu buttons labelled the opposite of what they do.
- **Spelling, and one name for one thing.** Just over a thousand spelling and wrong-word slips. Monsters, skills, items and places are now called the same thing in dialogue, menus and tables, and most monster names match the ones the series uses.
- **Text that didn't fit its box.** The game won't shrink text or move a word to the next line. Too wide, and it chops the line off partway through a word; one line too many, and the extra is drawn outside the box on top of whatever's there. Fixed across descriptions, warnings and conversations.
- **Names cut short.** In menus, in the Library, on the naming keyboard, and under wild monsters in battle, where 438 species used to show nothing at all.
- **Japanese that was never translated.** 167 lines, plus menus, tips, textures, signs and the names of the racers in the Great Riders Cup.
- **Characters that all sounded the same.** In Japanese the Nochoros end their sentences with a little "cho", the King speaks like royalty, Toto like an old gang boss and Azamook with oily politeness. The 2021 English flattened most of that, and it's back.

`FIXES.md` has the detail under the same headings. `BUILD_NOTES.md` is the full record.

## Version history

Newest first.

- **v2.25** - I read the whole text against the Japanese again and changed about 4,800 lines. Help that gave a wrong rule or place is right now, and names match from one screen to the next. Skill descriptions use the same words everywhere to say whether a move hits one enemy, a group or all of them. A lot of story lines that had drifted from the Japanese match it again. The racers in the Great Riders Cup have English names. "Cyclown" (a monster) is Wind Sickles again in skill lists. The headings on the naming screen and in the Reactor no longer cut a long monster name (the name a monster keeps still stops at 11 letters), and the Summary list shows "Darkiron Bastille" whole. Nearly every skill book is named after the skill it teaches, and all of them list every ability, and the "Wake & Bang" family of skills is "Awakened Bang" and so on. Both patches need redoing and both CIAs reinstalled, the base first. If you play the cartridge with Luma, an old folder shows the old text over both CIAs: delete it, build a new one with the new script and copy it to the card. The executable changed. I looked at about 300 dialogue boxes in an emulator. On a real 3DS it starts and a new game begins fine, and that's as far as I've tried it there. (v2.24 was a test build and was never released.)
- **v2.23** - the fusion line that split "the" across two lines ("created th" / "e") breaks before "created" now, and seven more lines that print a long name (the Book Shop, the shop owner, the butcher, the Zoom List, Chiu, the Djinn, the green Rainbow Fromage) break early enough that no word gets split. "Essence Extractor Dance" and "Combustive Rending Arts" no longer wrap in the skill list, and a skill book says "Unlearned" and "Learned" instead of "Forget" and "Remember". "Anymore" is "any more" where it means that, and "Yggdrasil Dew", "Sizz Ward SP Book" and "Don't" are written right. The base patch is the same as v2.22, so only the update needs redoing; the executable changed only in the title menu's version number.
- **v2.22** - the base patch now ignores the header bytes where a game dumped from a cartridge could differ from the download. A cartridge dump turned out to match the download and patch fine with v2.21 already, so this is a safeguard. Scout-Q #11's hint names Kaleidocats instead of the 2021 "Prism Pussies". The base patch makes the same base file as v2.21, so coming from v2.21 only the update needs redoing; the executable changed only in the title menu's version number. Later the same day I added a script for playing on the cartridge itself through Luma; the patches didn't change.
- **v2.21** - the second monster's name in the Quick Fusion Filters list shows whole now. It used to stop after ten letters, so Emperor Slime read "Emperor Sl" and Metal Slime read "Metal Slim". One very long monster name is a little shorter in the monster list so it fits that row. Both patches need redoing, and the executable changed.
- **v2.20** - one late-game monster's name is back to the 2021 wording. A player asked why I had changed it in v2.5 while the other monsters in its family kept their puns, and one line of dialogue showed the clash. A second monster in that family had its name cut off partway in battle; it fights under a shorter name now and keeps the full one in the Library. I also redrew a few banners and tags that had been left damaged where the Japanese lettering was wiped out: the title menu's top bar, the Network Coin "BRONZE", the race warning banners, the "SUDDEN EVENT" banner, the Grand Prix "1st" and "RANKED!!" tags and the Size and Set pills.
- **v2.19** - boss names fit in battle. The game shows only the first 11 letters of a monster's name there, and the full titles I gave the bosses in v2.5 were longer, so the reported one read "Bundold, th" and others "Cunning Kin" or "Psaro the M". The main boss fights now use a short name (Bundold, Zoma, Death Psaro, Emp Windeo and so on), and most of those bosses keep the full title in the Library. The queen is spelled Freshia everywhere.
- **v2.18** - a few quest and story lines still used monster names from before v2.5 (a Scout-Q asked for a Boreal Serpent, then said you'd brought a "Snow Dragon"); they use the current names now. The five Broken monster souls are named after their monsters ("Δ Chimaera's Heart" is "Evil Chimaera's Soul"), and the StreetPass Legend Master's name tag fits its space.
- **v2.17** - opening some hidden chests no longer crashes the game (the one by the Grim Tundra Icy Monolith warp crashed partway through "Memoirs of a Witch"), item names in that pop-up show in full instead of being cut short, and the pop-up says the item came from the Stealth Box, like the Japanese.
- **v2.16** - a monster that gets back up after a battle no longer has its name run into the next word ("Golemgot back up"), and neither do a few lines like it; the StreetPass Legend Master prize line reads as a sentence.
- **v2.15** - four place names on the bottom-screen map (Center Building, Power Plant, Secret Base, Incarnus Village) fit their name tags now; the last letter or two used to drop under the tag.
- **v2.14** - text that ran off the edge of its box breaks between words now: Library item descriptions, four lines that print an item or your name, and a few help and tutorial lines. Some item names lose a stray space that left a double gap, the healing flute is "Hymn of Healing", and the upgraded fusion is "Super Synthesis" everywhere.
- **v2.13** - characters talk the way they do in Japanese again (the Nochoros' "cho", Chomach's speed talk, the Queen's airs, Toto, Azamook, the King and others), about a hundred lines that said something the Japanese doesn't are corrected (the King no longer calls Lucia "he", and Tiko and Kukuri are girls again), the harsh swearing and made-up laughs the 2021 English added are gone, and MAP Disc quest rewards no longer read "found 1000 xGold."
- **v2.12** - lines that put a name or number in the wrong place (a trader asking for "Red Gem of your 4") read the right way round, the Red Colour Fondude's trade menu offers its own rewards, the six pedestal texts fit their box, a few names lose their typos, the Set AI list shows ability names in full, skill sets and books named after a monster use that monster's name, and the title screen shows which version of each patch you have.
- **v2.11** - your name no longer runs into the next word, the roaming boss prompts read as sentences, and the mist skill sets and gravity spells held back from v2.10 are renamed.
- **v2.10** - names checked against the series. About fifty spells, skills, traits and one monster now use the name the official English releases use, and the Courage skill set is Cleric again.
- **v2.9** - nine labels in the menus were too wide for their box, so the game cut them off partway through a word. The race screen showed "Hors" and "Accel" instead of Horsepower and Acceleration. They are abbreviated to fit now, and the Wi-Fi ranking label that said "Score" says "W/L", which is what the Japanese means.
- **v2.8.1** - the top player title was one letter too long to draw, so it showed as "Legendary Scou". It's now "Legend Master".
- **v2.8** - four Library descriptions named monsters that aren't in the game. Thirteen skill pages, three warnings and the Fondude rescue speeches didn't fit their boxes. The build now measures every line against its box and won't finish if one doesn't fit.
- **v2.7** - 49 Library descriptions spilled a line out over the row below. Two monsters got the names the Joker 2 Professional translation uses, and the fusion list shows "etc." again when a monster has more recipes than it can list.
- **v2.6.1** - fixes a crash v2.6 introduced in the naming keyboard. If you installed v2.6, replace it.
- **v2.6** - wild monsters have their names back in battle, and scouting one stops asking you to retype it.
- **v2.5** - 356 monster names changed to the ones the series uses, and dialogue lines that include your name are measured with the name in them.
- **v2.4** - the patches were rebuilt so any correctly decrypted dump works, not just mine.
- **v2.3** - the meaning pass finished, and the game says the same thing the same way everywhere.
- **v2.2** - the interface text, a second read of the meaning pass, and the partner's lines.
- **v2.1** - the leftovers from v2.0's meaning pass.
- **v2.0** - the meaning pass. Earlier versions fixed how the English reads; this one fixed what it says. 1,573 lines corrected.
- **v1.9** - the Ride Fuse screen, and one name for fusion instead of five.
- **v1.8** - the skill-point hint stops cutting names at 10 letters.
- **v1.7** - the rest of the screens that cut action names at 18.
- **v1.6** - one spell name, and one column that cut names short.
- **v1.5** - the last of the help lists that didn't match their skill.
- **v1.4** - sixteen help lines that named the wrong thing, and names that now agree across skill, book and help line.
- **v1.3.1** - one corrected sentence in `FIXES.md`. Patches identical to v1.3.
- **v1.3** - three more panels stopped cutting names at 14 characters.
- **v1.2** - thirty skill books named after the skill they teach, not the 2021 "Xguard" name.
- **v1.1** - monster names no longer cut at 10 in the Library, and the rename keyboard takes 11 characters instead of 8.
- **v1.0.1** - documents only, after a fact audit. Patches identical to v1.0.
- **v1.0** - first release.

## Not fixed, known

- **Long monster names get shortened.** A stored name holds 11 characters, so "Metal King Slime" is cut to 11 when you obtain or rename it. A wild one shows its first 11 in battle, or its first 9 plus " A" and " B" when two of a kind are on the field. The main bosses fight under a short name that fits ("Bundold" rather than "Bundold, the Thief"), and most of them keep the full title in the Library. Some bosses are still cut, like the Insurgent Demons. The record field is 24 bytes; widening it would change the save format.
- **A long disc name can lose its last letters.** A disc's name is built from three words, and the game keeps 31 characters of it.
- **Names already in your save don't change.** The name is written onto the monster once, when you scout or fuse it, so monsters already in your party keep whatever your old build gave them. Only ones you get from now on use the corrected names. Names already cut to 8 stay until renamed.
- **Online content isn't part of this patch** (the Wi-Fi Square shop, download monsters and events, StreetPass and SpotPass exclusives, the transfers). [Anthony's plugin](https://github.com/Anthcny144/DQMJ3P-unobtainable-content) restores much of it. Every address it uses still holds the stock instructions in this build, so the two should coexist, but they haven't been run together. [DQMJ3P Online](https://github.com/Lurpigi/DQMJ3P-Online), by Lurpigi, is a beta with replacement servers; [INSTALL.md](INSTALL.md#playing-online-and-other-mods) says which of its files to pick.
- **One label might not fit.** The local wireless battle counter uses the word "Battle" instead of a single character, so it might look cramped. I haven't seen it on screen yet, so a screenshot would settle it.
- **Text that lands against a number or a name the game prints.** The game writes some values in at the moment it draws the line, a monster's name, a count, a place. Where a translated line sits right up against one of those with no space, nothing in the toolchain can see it, because in the stored text the two halves are separate. Every one found so far was found by somebody playing. If a line reads like two things run together, that is this, and I want it.
- **Unchecked screens** are listed in `TESTING.md`, grouped by where they are in the game.

## Files

`DQMJ3P_luma_pack.ps1` (on the release page and in `tools/`) builds a Luma folder from your two patched CIAs, so the cartridge itself can be played in English. The steps are in [INSTALL.md](INSTALL.md#playing-on-the-cartridge-itself-luma).

Two xdelta patches, one for the Japanese base and one for the Japanese Ver.1.3 update. They apply to the decrypted Japanese retail files, from a download or a cartridge, and produce the two CIAs you install. Sizes, hashes and the source files expected are in `README.md`, and the exact commands are in `INSTALL.md`. Install the base first, then the update; both are needed.

## Credits

The translation is the Joker 3 Translation Team's work (team lead Z6n4; the GBAtemp Joker 3 project). This rebuild starts from the 2021-05-30 Professional patch posted on the woodus.com forum, which used the team's text without their full consent, so the team is credited as the authors of every line it didn't write. The font fix is Lurpigi's. Fifteen UI textures are reused from Team Incarnus's French patch where they had already drawn English. A number of these fixes began as Retho's reports on Discord, including Great Godbird's name and the skill set whose name sent me back to check every other one against the official releases. The click by click instructions in the README, and the Linux route in INSTALL.md, are oho's.

The fixes were made with Claude (Anthropic) doing the reading, measuring and scripting, with every wording decision reviewed and every change checked against the shipped files.
