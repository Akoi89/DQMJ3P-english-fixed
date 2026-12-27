# Test route for the fixed DQMJ3 Professional build

Nothing here needs a full playthrough; check the Library first (it opens after your
first scout), since it proves the most in the least time.

**Back up your save before any of this.** Nothing in the build touches the
save format, but that is an assumption, not a measurement.

Install steps and file hashes are in the README, not here.

v2.25 is finished and I've looked at about 300 of its dialogue boxes in an emulator. On a real 3DS I've started it and begun a new game, and both went fine. I haven't tried loading a save, naming a monster, the Library, fusion or a race there, so if you do, tell me how it goes.

## What to report

Note the screen, the exact text, and whether the box clips or wraps, and
take a screenshot (or a phone photo of the screen): where a line breaks or
a word is cut is far easier to diagnose from a picture than from a
description. Post it in [the reports thread](https://github.com/Akoi89/DQMJ3P-english-fixed/issues/3).

The tables below are grouped by where you'll be in the game. A row marked "seen" was
confirmed on screen during the builds; one marked "never seen" or "not yet seen on
screen" hasn't been, so your game is the first chance. For every other row a report
from your own game is worth having too. Don't worry about whether it's already known,
I'd much rather read the same report twice than miss one.

## Title screen and which build you have

| Check | Where | Looking for |
|---|---|---|
| The version stamps | the title menu, after Press Start | the box above Continue says "EN 2.25" and the bottom right corner "base EN 2.25". If the corner shows an older number, such as "base EN 2.21", the old base is still installed. An older number in the box, such as "EN 2.23", means the old update is. If either stays old after you reinstall, an old Luma folder is on the SD card: delete it and build a new one with the new script. Before v2.12 the box said "Ver.1.3" and there was no corner line |
| The title menu's top bar | the title menu, after Press Start | the bar at the top of the menu is a patterned plate behind white lettering with a dark outline ("DQM Joker 3 PROFESSIONAL"), with no dark specks above or around the letters. Seen on screen in v2.20 |
| The new game warning | Title screen, then Start from the beginning, and read the warning | all three lines are on the screen. Before v2.8 it was one long line and the end of it was off the edge |

## Library, shops and skill books

Open the Library from the menu (bottom-left icon of the grid).

| Check | Where | Looking for |
|---|---|---|
| Family table (seen on the ninth build) | Library > Monster, top screen | nine family names ("Slime", "Dragon" ...) each fitting its cell; no letter wrapped under the table |
| Bestiary text (seen on the ninth build) | Library > Monster > any monster, second page (R) | four lines broken between words, no word split at the edge like "pleasa / nt" |
| A long entry (never seen) | same, for a monster whose entry runs to five lines (52 do; the Slime does not) | whether a fifth line is visible or cut. Either answer is useful |
| Item descriptions (seen) | Library > Items > any crafting material, e.g. Sunstone or Strange Seaweed | every line breaks between words. Before v2.14 the Sunstone line read "shines bri" / "lliantly with" |
| Trait info box (seen on the ninth build) | Library > Traits > All > any trait | text broken between words, not mid-word |
| Item help in the bag (seen) | the bag menu | same |
| Skill books in a shop | any item shop that sells books | names read "<skill> Book" matching the skill list: "Quake Ward Book", "HP Boost SP Book" |
| A book's help line | select a book | it lists the abilities the skill teaches, the same ones as in Library > Skill |
| Crack family | any monster with the Crack skill set, skill list | Crack, Crack+, Crack SP, Crack EX |
| Trainee skills | a monster with a trainee class skill | "Trainee Warrior", "Trainee Wizard", "Trainee Fighter" ... |
| Card suits | the three card monsters in the Library | Diamagon Ace, Hawkhart Queen, Cluboon Jack |
| Trait list width | any long trait name in a list (longest shipped is 27 characters) | whether it clips |
| Monster names | Library > Monster > any family; Manage Monsters, the header; Change Name on any monster | species names drawn whole in the rows ("Metal King Slime"); an 11-letter name whole in the header; the keyboard shows 11 slots and keeps all 11 after OK |
| A skill book's monster list | Items, pick a skill book (Slime SP Book, for one) | the monster rows show "Unlearned" or "Learned" at the right, whole and clear of the monster names. Before v2.23 they said "Forget" and "Remember". Seen in an emulator on 2026-12-20 (Slime SP Book and Monk EX Book) |
| The book shop | the Book Shop, with a book you don't have | the "Don't have" label has its apostrophe; "Yggdrasil Dew" in the item list and "Sizz Ward SP Book" have capitals. Not yet seen on screen (Yggdrasil Dew was seen in an emulator) |
| Books, habitats, Ground Zero | the bag's book pages; Library > Monster > Coalslime (habitat); the diary's chapter 7 and 8 pages and the Zoom list | "Gravity Ward SP Book", "Quake & Gravity Ward EX Book" whole in their rows (since v2.11 "Quake/Gravity Ward EX Book", shortened to fit); "Fiery Volcano etc." whole in the Habitat field; "Ground Zero", never "Point Zero" |
| Long names on three panels | a monster's Basic Info, the Skill panel on the right; Library > Monster > "Metal King Slime", the header; Library > Skill > any skill, the Monsters list | "Wisdom Boost EX" whole; "Metal King Slime" whole in the header; "Metal King Slime" whole in the Monsters list |
| Fifteen more skill books, the Sublime mist | the bag's book pages; a book's info window; Library > Skill; a monster's traits | "Black / Red / White / Netherworld / Sublime Mister SP Book", "HP Boost EX Book" to "Wisdom Boost EX Book", "Shepherd Book"; "Black Mister SP" in the skill list; "Chance Sublime Mister", never "Blue". The mist names have changed since (see "The mist skill sets" row under Library) |
| Help lines and outliers | the info window of a Dai collab book (Kill-Vearn, Gome-chan, Brass); the bag's book pages; Library > Skill | one skill per line, nothing past the box; "Cure-All SP Book", "Wildcard Book", "Pusugon the Monstrous Book" whole; "Cure-All SP" in the skill list |
| The other 18-character screens | Library > Abilities > All (Combustive Rending Arts, A Dark, Cold, Place...); a monster's status screen, R to its skill pages, and the same pages from the battle Swap screen (Gome-chan: Giga Essence Extractor, Miracle of the Stars); the field ability menu (the wand icon), a spell, Info (Y) and Use | every name whole, nothing over the column divider or the row edge |
| Library counts | Library > Collection, Speed Road, and Records | the Collection counts read as bare numbers ("385", not "385Type"); the Speed Road totals read "880pt" on one line; Records reads "# Stealth Boxes Found" |
| UI labels | Library > Monster: the second page of an entry, the list header, the Model page | "Foe #1" and "Foe #2" whole in their capsules; the header "Unlocked"; "Left" beside the left arrow and "Right" beside the right, unchanged (pushing left turns the model's face to your left) |
| Meaning pass leftovers | the top screen's Nochorin Ally page (R from the menu); Library > Summary, Fiery Volcano and Demon Realm, all three pages; Library > Skill, the ward trees | "Rabble Rouser a gogo!" and "Wound healing a gogo!" whole; the diary one bullet per line, "Leapt from the peak of Mt. Elpis", the 《Demon Realm》 header; "Dumb Ward" then "Dumb Ward+" |
| Meaning pass | Library > Monster > Slime family, the Slime's Info page; Library > Traits, Ultra Body and Dizzying Body; Library > Skill, Material+; Helpful Tips 3 and 5; Tactics & Abilities > Change Tactics, a monster's tactic list | the new wording in each box, inside it: the Slime's entry in four lines, "May inflict confusion on enemies that physically attack you", "Ba-Bounce" on Material+, "Don't use Abilities" in the tactic list |
| Monster names | the Library, a party list, synthesis | the series names: Pocus Poppet, Thriller Wave, Picuda, Wharfhorse, Evil Slime rather than a delta |
| Resistance traits | a monster's trait list | "... Crafty" on the break traits, "... Ward" still on the guard traits |
| The mist skill sets | Library, then Skill, and find Black Mist Master SP | the skill list says "Black Mist Master SP" and its book in the bag is "Black Mist SP Book". Before v2.11 these said "Black Mister SP" and "Black Mister SP Book" |
| The gravity spells | Library, then Skill: Gravity, Gravity+ and Gravity SP | the last spell on each page is Kadonk, Kadonkle and Donkrumble in that order, and the first spell of each page matches the last of the page before. Before v2.11 they read Donkle, Kadonk and Kadonkle |
| A skill book named after a monster | the bag's book pages, or Library > Skill | the book and the skill set use the same name for the monster, e.g. "Zenith Dragon Book" and "Zenith Dragon". Before v2.12 many books and skill sets kept the 2021 name while the help line used the new one |
| A Library skill page that used to overflow | Library, then any monster, Skills, and read a skill description | every line sits inside the box. Before v2.8 thirteen of them were cut in the middle of a word |
| The Slider family descriptions | Library, then Ultra Slime, Nemeslime, Slider Girl or Slider Kids, and read the Info box | they name Ultra Slime, Nemeslime and Slider Girl. Before v2.8 they named "Slamen Rider", which is not a monster in this game |
| A Library description that used to overflow | Library, then Beastly Baboorood, Kukri, Elder Pipit or Bishop Ladja, and read the Info box | all the text sits inside the box. Before v2.7 a fifth line was drawn below it, over the "Foe #1" row |
| The Library Fusion panel | Library, then Golem, Basic Info, and look at the Fusion box | it lists Discombombulator and Lantern Soldier and then "etc.", which says more recipes exist |
| The renamed pair | Library, ??? family, after Rigor Mortex | they read "Beastly Baboorood" and "Baboodread", and each one's Skill row says "Baboodread" too |

## Menus, status screens and Helpful Tips

| Check | Where | Looking for |
|---|---|---|
| The naming keyboard on a SHORT name | Scout a Slime, or fuse any two monsters, and let the naming keyboard open | it opens and shows the whole name; it must not crash. v2.6 crashed here on any name under eleven characters |
| Skill-set help lists | synthesis > Inherited Skills > Info (Y) on a Dai collab skill set (Great King Vearn, Gome-chan, Brass), which needs a parent that has one; any skill-set help with a Ward or Pile Hammer | one skill per line, nothing past the box; "Blunt Ward+", "Sap Ward+", "Pile Hammer", never "Attack Ward+", "Defense Ward+" or "Pile Driver" |
| Colosseum "Battle" pane | Colosseum or Grand Prix screens | the word fits its 20 px pane |
| Helpful Tips titles | the tips list | every title whole, none cut mid-word, no 【Category】 prefix |
| Small grey second values (not a defect) | Equip Compare's "after" column, the party screen's max HP/MP | this is the original game's design: the layout draws the max value at 80 % (MonStatus part, same in the Japanese file) and the code shrinks an unchanged compare value; a changed one is full size with an arrow |
| Item names | any item list, the item info window, Equip Accessories | full names, nothing cut at 14 characters; nothing wider than its row |
| Menus | the Speed Road attack list and its descriptions, the diary, the Present Code screen, any network prompt | nothing runs past its box; the diary's Grim Tundra page reads whole; attack ranges match the list |
| The top-screen skill list | Allocate Skill Points on Witch Valencia (the first skill set) | "Extractor Dance" on one row, clear of the SP column. Before v2.23 it read "Essence Extractor Dance" and wrapped. Seen in an emulator on 2026-12-20. "Combustive Rending" (it was "Combustive Rending Arts") is in the same list; I haven't found a monster to check it on |
| The trait "Chance Unnatural Order" | the trait list of a monster that has it | the name sits on one line. It is the longest trait name and may just wrap, so a wrap here is worth a screenshot. Not yet seen on screen, and no monster that has it found yet |
| Moreheal and the Teaches column | Allocate Skill Points or Library > Skill on a skill set that teaches a long action name (Gome-chan: Giga Essence Extractor, Miracle of the Stars); the help list of a set or book that teaches ベホイマ (Slime SP, Healer SP, Archfiend Zoma Book) | the whole name, clear of the SP numbers; "Moreheal", never "Fullheal", in those lists |
| The skill-point hint, round 31 | Allocate Skill Points on a skill set with points left to spend; raise the counter a step at a time; Library > Abilities > All; the bag's accessories | the "Learns:" / "NN SP unlocks:" line shows the whole name ("Disruptive Ripple", not "Disruptive"); "A Dark, Cold Place..."; "Amulet of Cleansing" |
| Species and family wording | status screen; Library; the community rules screen | the status screen and Library say "Species" for the monster itself, and the community rules say "family"; the rules panel label is the one to watch, it is 36 px where the Japanese was 30 |
| Loose ends | Menu > Helpful Tips, 70 and 74 | "70. Manage Favorites"; 74. Training, two paragraphs ("In the Wi-Fi Square you can hold Training Battles...") |
| The second read | Menu > Helpful Tips > 7. Monster Recovery | two paragraphs with a blank line between; the second reads "When a Monster Levels Up, its HP and MP will also be fully restored." |
| Letter spacing | the status screen's AGI and INT labels, the bestiary second page's "Items" pill, a map place name, the StreetPass list | letters no longer run into each other; nothing now too wide for its pill |
| The Set AI list | a party monster's Tactics & Abilities, then Set AI, on a monster that knows Giga Essence Extractor | the row and its Y: Info window both say "Giga Essence Extractor". Before v2.12 both cut it to "Giga Essence Extra" |
| The race stat labels | Colosseum reception, pick a monster for a race, read the stat list | the rows read "Pwr" and "Acc". Before v2.9 they read "Hors" and "Accel", cut mid-word |
| The top player title | Open the main menu and read the Title row, then Library, Title, All | it reads "Legend Master" in both places. Before v2.8.1 both showed "Legendary Scou", cut one character short |
| The scout keyboard | Scout a monster and let the naming keyboard open | the whole species name is filled in, not its first two letters |
| The Size and Set pills | Center Building 1F, the big man Hogan at the north end: "Are you here to synthesize?", Yes, Fusion, pick two monsters, then look at the child's preview on the top screen | a gold "SET" pill to the left of a fixed trait, whole and rounded, the lettering legible. Seen on screen in v2.20. The "Size" pill is the same graphic and is not yet seen on screen |
| The Quick Fusion Filters list | Center Building 1F, the big man Hogan: Yes, then the Quick Fusion Filters entry (it opens after enough fusions), Apply Filters, then pick a monster | each row shows both parents' names and the second one is whole, even a very long name; before v2.21 it stopped after ten letters (Emperor Slime read "Emperor Sl"). Seen on screen with the v2.21 code and text: long second names such as "Liquid Metal Slime King" and "Evil Dragon Zombie" show whole, and the one monster name that was too wide for the row, now shortened, sits on one line inside it. Rows with Emperor Slime or Metal Slime as the second name were not found in the part of the list that was looked through |
| The racers' names | a Great Riders Cup race, the results at the end | your opponents have English names (Red, Yellow and Green in the cup's five ranks). Before v2.25 they were in Japanese. Red, Yellow and Green seen in an emulator on 2026-12-23, in the race and on the results list. The table holds five more line-ups with names such as Nochosky; I haven't found where those show up in the game, but I put the longest of them in a test build and they fit in the same places. |
| The Summary | Library > Summary, each chapter's page | place and character names match the rest of the game. The chapter list shows "Darkiron Bastille" whole (before v2.25 it lost its last two letters). Seen in an emulator on 2026-12-24 |
| Fusion help | fuse two monsters and look at the skill and trait choices | it says you must pick at least one skill, that inherited skills keep half their points, and that the ones you leave out can become Books. After the fusion, the Books you got are listed one per line. Seen in an emulator on 2026-12-24 |
| Long names | fuse a monster with a long name, such as Nameless King of Darkness, and look at the title over the keyboard; use the Reactor on a monster with a long name | the name is whole. Earlier versions cut it. The naming title was seen in an emulator on 2026-12-24; so was the Reactor, in a test copy that gave wild monsters the longest name in the game. |
| Skill books | the bag, a skill book's description | nearly every book is named after its skill, and the description lists every ability it teaches, up to ten lines. The Kill-Vearn and Barkeros Books were opened in an emulator on 2026-12-26 and each showed its full list of ten. |
| Small headings | "Ride Type:" on a monster's status, "Family / Lv. / Rank" in the Reactor, "Battle" and the number in the Survival Battle, the U icon on an Ultra Body monster | the headings line up, "Battle" stays on one line, and the icon is a U. All of these were seen in an emulator on 2026-12-26, with the Arena on Battle 224 and the U icon in the Library. |
| Shortcut help | a one-time help message about menu shortcuts; I haven't found when it appears (registering a shortcut late in the game didn't show it) | it says you can put up to 3 icons on the map. Not yet seen on screen |
| Everything else | anywhere: skill and trait help, story scenes, towns, menus | about 4,800 lines changed in v2.25. I opened a sample of them in an emulator and checked the rest in the files only, so a line that looks wrong or runs out of its box is worth reporting |
| Race banners | a race: wait for a sudden event; leave the marked area; the Grand Prix elimination round results | the "SUDDEN EVENT" banner with an unbroken glow, "Return to the area or forfeit!" in gold on red, and a clean gold "1st" tag. The "RANKED!!" tag belongs to the online Global Cup ranking, which may not be reachable offline. Not yet seen on screen |

## Battle

| Check | Where | Looking for |
|---|---|---|
| The healing flute (not yet seen on screen) | in battle, use Hymn of Healing, then check the status panel | "Hymn of Healing" whole in the condition list; "Hymn of Healing effect faded!" when it ends |
| Ride Fuse and fusion names | in battle, Ride on one monster, then Ride on the other and pick "Nochorin Rides"; Ride Fuse; page Fusion Info with L/R; the Tactics menu's fusion settings; Allocate Skill Points, Info (Y) | "Fusion Ability", "Fusion Traits", "Fused From", the name line without 合体; whole ability names on every page; the settings labels inside their boxes; the Info header whole; the Liquid Metal King's bestiary entry in four lines; a new StreetPass profile's comment "Hello there!" |
| A monster that gets back up | win battles until a beaten monster gets back up and asks to join, then answer No | "(name) got back up and seems to want to join you" with a space after the name, then "(name) sulked off sadly...". Before v2.16 the name ran into the next word ("Golemgot back up"). Not yet seen on screen |
| One-shot battle reflects | a battle where a one-shot reflect is used, then wears off | the effect reads "x1" where it is the one-shot kind, and the wear-off line matches |
| Max HP and Max MP Down casing | the status list and the battle log for the same effect | both read "Max HP Down" and "Max MP Down"; neither screen reads "MAX" while the other reads "Max" |
| The forfeit button | a boss fight you cannot win | it reads "Give up" |
| Names in battle | any wild fight with a long-named species (a Halberdsaurus south of the Wood Park zoom point is the easiest) | the name printed under the monster and on its Status page, "Halberdsaur" rather than nothing |
| Two of a kind | a fight with two monsters of the same species | "Halberdsa A" and "Halberdsa B", or "Slime A" and "Slime B" for a short name: a name, a space, a letter |
| Boss names | any boss fight: Bundold, Azamook or Itaburu in the story or again on the bird flight, the four emperors, the old Dragon Quest villains | the name under the boss whole: "Bundold", "Azamook", "Death Psaro", "Emp Windeo". Before v2.19 they were cut ("Bundold, th"). Library > Monster still shows "Bundold, the Thief". Not yet seen on screen |
| A late-game monster family | the monsters near the end of the story: the cutscenes, the name under them in battle, Library > Monster | The first one has its 2021 name in all of them; before v2.20 it read differently. The family's last monster fights under a shorter name (before v2.20 the battle cut its name partway) and keeps its full name in the Library. Seen on screen in v2.20: the Library entries (Library > Monster, near the end of the ??? family). The cutscenes and the battle name are not yet seen |

## Field and dialogue

| Check | Where | Looking for |
|---|---|---|
| The 天敵 readout | the reactor | reads in English |
| Map marker | the Silent Meadows navi map, the marker with the NEXT icon | its pill reads "Wood Park", not "NOW_PRINTING" |
| Map place names (seen) | the area maps of Fallen City, Fiery Volcano and Incarnus Realm | "Center Building", "Power Plant", "Secret Base" and "Incarnus Village" each whole on one line inside its tag. Before v2.15 the last letter or two sat under the tag |
| Quest hints | the Silent Meadows scout-quest board, the Shiny Sap and mine puzzle hints | the hint names the same place, container and count as the Japanese; the mine hints say clockwise / counterclockwise |
| Dialogue | any town, the Aroma quest board, the crystal-cave boulders | no line runs past the box, no page needs a third line, no name insert or highlight looks out of place |
| Lines with an item or your name in them (not yet seen on screen) | Ace's break-monster fusion at the Center Building ("handed over the ... and ..."), Kandata handing over an item, the scroll-pair quests, the ruin keys | each line breaks between words; nothing runs past the box |
| Super Synthesis names (not yet seen on screen) | Ace and Hogan in the Center Building, the Helpful Tips, Scout-Q missions 13 and 16, the trait choice after a Super Synthesis | only "Super Synthesis" and "Super Synthesis+"; no Super Fusion or Ultra Reincarnation |
| Help and tutorial lines (not yet seen on screen) | the field menu's shortcut explanation (registering a command as a shortcut), the battle speed tutorial, the Slime race tutorial, a StreetPass help line, a disc keyword help line, two fusion screen lines | every line inside its window, broken between words |
| Fusion guide menu (not yet seen on screen) | the advice board on the fusion machine, About Fusion | the topics read "Super Synthesis" and "Super Synthesis+" and fit their rows |
| Reactor analyze panes (not yet seen on screen) | outdoors, reactor on, the two item lines in the analyze readout | item names longer than 10 characters drawn in full; nothing wider than its line |
| Page layout | any multi-page dialogue, the Aroma contact call, the summoning shrine | no page opens with a blank line or a leading space; no page needs a third line except the results and instruction panels |
| Term fixes | the Darkiron Bastille dialogue, the lines about the late-game monster family, the chapter 7 hint | "Break Remodeling Device" or "Remodeling Device" for the machine; the family's names consistent with each other; the chapter 7 hint says you beat the minions and reached the boss |
| Names the game fills in | a disc prompt in the Disc menu; Don Mogura handing over a reward | the sentences read "Use <disc> and freely roam" and "Take this <item>." with a space before the name |
| Partner order menu | field, Order Partner > Go Scout | the four errands read "5 min", "15 min", "30 min" with a space, and nothing is clipped |
| The player's name in dialogue | any story scene that addresses you by name; the king's line after demo 108 is a good one | the line breaks between words, never mid-word, with a long name in the save |
| Your name inside a line | in the Center Building's basement, when Theresa hands you 5 Beastie Bites after a battle she arranged | "(your name) received 5 Beastie Bites from Theresa!", with a space after your name. Before v2.11 it ran into the next word |
| A roaming boss | walk up to a roaming boss on the field | it asks "Challenge (name) to a fight?". Before v2.11 the name ran straight into "Do you challenge to a fight?" |
| A Rainbow Fromage trade | Wood Park, Red (the red Rainbow Fromage), once rescued | "If you have them, could we exchange / Red Gem (x4) for my treasure?", and the menu lists Werebeast Leather, Saint's Ashes, Essence of Labor and Temporal Crystal. Before v2.12 it asked for "Red Gem of your 4" and listed the Yellow trader's rewards |
| A pedestal | one of the six Incarnus-area devices that reacts to the Light Orb | "Bring (title), (monster), and power will dwell in the Light Orb.", every line inside the box. Before v2.12 three of the six swapped the monster and the Light Orb |
| A Nochoro inn | talk to the innkeeper at the Wood Park inn | "Welcome to the Inn! Here, weary travelers can rest / and recover, cho.", then a page with the yes/no question and no "cho" on it. Before v2.13 there was no "cho" |
| The King on Lucia | the King, after you meet Lucia in the prison | "So she is doing well...". Before v2.13 he said "he" |
| A MAP Disc quest reward | finish a MAP Disc quest that pays Gold or Exp. | "For successfully completing this, you / received 1000 Gold." (or "received Exp. 300."). Before v2.13 it read "found 1000 xGold." Not yet seen on screen |
| Tiko in the Reactor | the Reactor record for Tiko | "A hard-working member of the Pipit tribe who fights / with luck as her weapon. She is not a baby chick." Before v2.13 it said "his" and "He". Not yet seen on screen |
| A rescued Rainbow Fromage | Free any Rainbow Fromage from a Stealth Box and read what they say | no line is cut in the middle of a word and nothing is drawn below the message window |
| A hidden chest by the Icy Monolith | the Grim Tundra, the hidden chest next to the Icy Monolith warp, the one holding Memoirs of a Witch | "Inside the Stealth Box, / you found Memoirs of a Witch!" and no crash. Before v2.17 the game crashed partway through the name. Two players confirmed on Discord that v2.17 opens it with no crash, and the Darkiron Bastille chest too |
| Scout-Q #4 | hand in a Boreal Serpent for Scout-Q mission 4 | "You've brought a Boreal Serpent." and "Boreal Serpents have the "Mega Body" trait". Before v2.18 both said Snow Dragon. Not yet seen on screen |
| Scout-Q #11 | take on Scout-Q mission 11, or report back before finishing it | the hint says "you can get Purrgatroyd when you synthesize 4 Kaleidocats". Before v2.22 it said "4 Prism Pussies". Not yet seen on screen |
| The King's Mini Medals | hand Mini Medals to the King | "did you bring me any more Mini Medals?", with a space. Before v2.23 it was "anymore". Not yet seen on screen |
| A long fusion result | fuse a monster soul with a long name (Evil Prism Peacock's Soul) and a Darkonium (Pure Darkonium) | "Fusing the ... with the ..." on the first line and "created the ..." on the second, no word split across the two lines. Before v2.23 the "the" came out as "th" and "e". Not yet seen on screen |
| The Book Shop and the shop owner | give a book to the Book Shop; the scene where you hand the shop owner the Secrets of the Trade, or the butcher the Secrets of the Butcher | "<name> gave ... to the Book Shop." and "<name> handed the shop owner the ..." each break before "to" and "the" and stay inside the box. Not yet seen on screen |
| The Zoom List message | add the Resistance Secret Base's Underground Lab (Fiery Volcano) to the Zoom List | "Added ... to the Zoom List!" breaks before "to", with no name needed to see it. Not yet seen on screen |
| Chiu and the Gome-chan | Chiu's scene where she looks at your Gome-chan | the line breaks before the Gome-chan's name. Not yet seen on screen |
| The Djinn and the green Rainbow Fromage | win the Djinn fight; trade four gems to the green Rainbow Fromage once it is rescued | "<name> received ... from the Djinn." and "<name> exchanged ... for ..." break before "from" and "for" and stay inside the box. Since v2.23 these two scenes are in the update's own files. Neither line is seen on screen yet. A test copy showed the game reads the update's copy of the green one's folder (the red Rainbow Fromage's lines come from the same folder); the Djinn's folder was not checked |
| The Broken monster souls | the bag, once you have one | "Evil Slime's Soul", "Evil Chimaera's Soul", "Evil King Squid's Soul", "Evil Liege Lizard's Soul", "Evil Prism Peacock's Soul", each whole in its row. Before v2.18 they were "Δ ... Heart" and "Δ Slime's Soul". Not yet seen on screen |

## StreetPass and network

More StreetPass and network checks sit with their screens: the StreetPass profile comment is in the "Ride Fuse and fusion names" row under Battle, and the StreetPass list and the network prompts are under Menus.

| Check | Where | Looking for |
|---|---|---|
| A StreetPass greeting | a StreetPass arrival on the menu | the Nochorin's bubble ends in "cho!" ("came to play, cho!") and every word is inside the bubble. Not yet seen on screen |
| The Legend Master prize | beat the Legend Master through StreetPass | "You've earned (item) x(count) as your prize." with a space before the x. Before v2.16 it read "And as a reward, (item)x(count)." Not yet seen on screen |
| The Legend Master's name tag | a StreetPass Legend Master, the name above the message box | "Legend". Before v2.18 the game copied "Legend Master" into a space too small for it. Not yet seen on screen |
| Network Coin "BRONZE" | collect a Network Coin on the coin screen | "BRONZE" is drawn in the same style as the other coin names. Not yet seen on screen |

## The Ver.1.3 content, where the new writing lives

39 of the newly translated strings are in the Dai crossover event chain
(A01_02). The Collab Battle at the Monster Arena covers most of them: the
announcement, the ticket prompt, the win and loss lines, and the Vearn,
Myst-Vearn, Great King Vearn and Chiu dialogue.
