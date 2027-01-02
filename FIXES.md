# Full list of fixes

Changes from the 2021-05-30 English patch, grouped by type.

[Crashes and prompts](#crashes-and-stuck-prompts) · [Mistranslations](#text-that-said-the-wrong-thing) · [Spelling and terminology](#spelling-and-one-name-for-one-thing) · [Text overflow](#text-that-didnt-fit-its-box) · [Truncated names](#names-cut-short) · [Previously untranslated text](#japanese-that-was-never-translated) · [Character dialogue](#characters-that-all-sounded-the-same) · [Other fixes](#smaller-things)

The [changelog](RELEASE_NOTES.md) covers each release. The technical side is in [BUILD_NOTES.md](BUILD_NOTES.md) and [CODE_PATCH_NOTES.md](CODE_PATCH_NOTES.md).

## <a name="crashes-and-stuck-prompts"></a>Crashes and broken prompts

- **The font crash at The Core.** The original patch's broken font crashed the game for some players at the cutscene after the Break Archdemon boss. Both CIAs carry a corrected font from Lurpigi's Italian project. It matches the Japanese font layout and loses no glyph, and every character the game's text uses now exists in both fonts.
- **Yes/no prompts that closed before you could answer.** Five prompts had lost the code that shows the choice. Two of them were the Rank 2 and 3 star Speed Road prompts (the second conduit in the Incarnus realm), and because they closed on their own, they locked you out of the later races. All five wait for your answer now. A few system lines with the wrong window style match the Japanese too.

The chest and transfer crashes reported in 2021 were already fixed in the 2021-05-30 patch this starts from.

Versions v2.14 to v2.16 of this patch had a crash of their own, which v2.17 fixed. I'd removed stray spaces from item names, and after that, opening a hidden chest crashed the game if it held Memoirs of a Witch, Mythical Beast Fur, Ring of Protection or Δ Chimaera's Heart (now called Evil Chimaera's Soul). Reported by isanthraxbayad (Grim Tundra) and Bothenheim (Darkiron Bastille).

## <a name="text-that-said-the-wrong-thing"></a>Mistranslations

The first full comparison covered 12,563 translated lines and corrected 1,573. Later ones covered the short interface text, the quests and hints, and the story and event lines again. For v2.25 I compared everything again, and [those changes](#the-full-re-read-v225) are listed below.

### <a name="stories-told-backwards-or-invented"></a>Bestiary and story text

- The Liquid Metal King's bestiary entry had slimes forming the king. In the Japanese, the king's drops become slimes.
- A monster was given its power "by demons in exchange for blood sacrifice". The Japanese says it trained hard.
- A soldier in the bestiary betrayed his king, where the king betrayed him.
- The hero's identity reveal was told backwards.
- A boss's altar of sacrifice had become kneeling before a "new master" the Japanese never mentions.

### <a name="directions-and-hints-that-sent-you-the-wrong-way"></a>Directions and hints

A check of every quest, hint, tutorial, signpost, shop and NPC guidance line found 125 that said something the Japanese doesn't: a place, a direction, a container, a quantity or a condition. The other passes found more like them.

- One door needs all three of Bundold's minions' keys. The text had three doors needing one key each.
- A village guide left out the instruction to find the Prison Key.
- Ace never told you to go and rescue the King from Glutton's Keep.
- The two mine puzzle hints now say clockwise and counterclockwise.

### <a name="descriptions-with-the-wrong-effect"></a>Skill, trait and trophy descriptions

- Sizz spell descriptions said "Fire" damage. They deal Light.
- A regeneration spell was described as an instant full heal.
- A trait that gives strong Ice resistance was said to increase Ice damage.
- Nineteen counter traits had the attacker and target swapped.
- Party Change swaps the opponent's party, not yours.
- 54 trophy conditions were off by one: "more than 100" where the Japanese means 100 or more.

### <a name="menus-that-said-the-opposite-of-what-they-do"></a>Menus and warnings

- Two SD card warnings said not to turn the system on. They mean off.
- A yes/no prompt that gives your books away read as if you'd get them back.
- A StreetPass warning said saving makes your monsters vanish. They vanish if you don't save.
- The status "cannot be revived" read "Cant Breath".
- The Masters GP explainer warned how experienced the other masters are. The Japanese tells beginners not to worry.

### <a name="names-and-numbers-in-the-wrong-spot"></a>Names and numbers in the wrong order

The game fills names and numbers into a sentence in a fixed order, and some lines had them the wrong way round.

- A Rainbow Fromage trader asked for "Red Gem of your 4".
- A reward read "received Incarnus' Stone 1".
- A MAP Disc quest reward read "found 1000 xGold." It says "received 1000 Gold." now.
- Three pedestal devices promised their power to the monster and asked you to bring the Light Orb. All six pedestal texts share one wording now, and fit their box.

### <a name="who-did-what-and-who-is-who"></a>Pronouns and speakers

- 28 of your partner's reports said you had scouted, failed or found something when the partner was the one who did.
- The King called Lucia "he" twice.
- Tiko and Kukuri were called "he" in places, though the game's own monster pages call them both girls.
- The enemy Mother was "mom".

### <a name="the-full-re-read-v225"></a>Second full comparison (v2.25)

I compared the whole English script with the Japanese again and changed about 4,800 lines. The ones you're most likely to notice:

- **A question the wrong way round.** Early in the game you were asked "Are you sure you do not want to..." when Yes meant you did want to.
- **Fusion help.** The fusion screen said inherited skills lose an extra point, which they don't, and never said the ones you leave out can become Books.
- **Plus value.** The bonus a fused monster is born with was called a plus rank, an offset, a positive value and a few other things. It's "plus value" everywhere now.
- **Wind Sickles.** Three skills and their books listed "Cyclown", which is a monster. The move is Wind Sickles.
- **Who a move hits.** Skill descriptions now say it in the same words everywhere. "A group" and "all enemies" used to be mixed up.
- **Traits.** Several had a rule the Japanese doesn't have.
- **Opponents after they beat you.** Two had the wrong attitude. One consoled you where the Japanese says you didn't try hard enough, and one gloated where it praises you.
- **Player battles.** The result didn't make clear which player was you.
- **Racers.** The computer racers in the Great Riders Cup had Japanese names in every earlier version. They're in English now.
- **The altar.** Two people sent you to an altar in the center of their town. It's at the back.

## <a name="spelling-and-one-name-for-one-thing"></a>Spelling and terminology

All of the text was proofread:

| Text | Strings read | Slips fixed |
|---|---|---|
| Item, skill, trait and action descriptions, monster trivia, title descriptions, menu help | 3,570 | 301 |
| NPC, cutscene, quest and shop lines | 5,697 | 595 |
| Menus, tutorials, battle, race and diary text | 1,614 | 122 |
| Helpful Tips | all | 36 |

The three event names are written without an apostrophe now (Riders Cup, Masters GP, Challengers GP), and Rainbow Fromage is spelled the way the bestiary spells it. Guard and break traits have different names now, and the Crack ranks follow the same ladder as every other family. Names with typos in them are fixed too: "Sramp of Blastguard", "Stubborness", "Amulet of Clensing", "Shepard's Book", "Pusugon the Monsterous", "Heavens Thunder" without its apostrophe, and "A Dark, Cold, Place..." with its stray comma.

### Monster names

- **They match the series.** I changed most of the ones that didn't, using this game's bestiary list on the Dragon Quest Wiki and dragon-quest.org, checked against the Japanese the game stores. Both sites are fan-run, so this isn't a claim that every name is an official Square Enix one. Monsters on neither site keep their 2021 names.
- **A few you may notice.** Great Empyrea is Great Godbird, as in Joker 2. Terrorceratops and Tyrannoceratops, which the patch had swapped, have their official names. "Cavorting Column", the doll, is Pocus Poppet, and the card-suit monsters have their suits back. Two Joker 2 Professional monsters use that game's fan translation: Baboodread and Beastly Baboorood.
- **Old names left in dialogue.** When I changed the monster names in v2.5, a few lines kept the old ones, because I'd only changed a mention where I could match it to the Japanese. They all use the current names now. Scout-Q #4 asked for a Boreal Serpent and then said you'd brought a "Snow Dragon".
  - The others were Scout-Q #9, #12 and #16, the title for finishing the Library (Monster Maniac), the Rainbow Fromage brothers in Wood Park, the medal rewards and a few more.
  - Scout-Q #11's hint still said to synthesize "4 Prism Pussies", the 2021 name. It says 4 Kaleidocats now.
  - The five Broken monster souls follow their monsters, so "Δ Chimaera's Heart" is Evil Chimaera's Soul, and the other four match the same way.
  - Reported by isanthraxbayad.
- **Freshia.** The queen's base form, one line about her and one menu string said "Freisha". It's Freshia everywhere now.
- **A late-game monster's name.** The 2021 text gave it a pun that matched the rest of its family, and when I changed it in v2.5 it no longer matched them, which showed in one line of dialogue. It's back to the 2021 name everywhere: the monster's name, its name tag, the cutscenes, the story lines and the bestiary. A different monster nearby keeps its name. The last monster in the family had its name cut off partway in battle, so it fights under a shorter one and keeps the full name in the Library. Reported by hawkEyeDguY.
- **Monsters that aren't in the game.** Library descriptions called Ultra Slime "Slamen Rider", Nemeslime "Slamen Dark", Slider Girl "Slamen Rider Girl" and Nelgel "Negel". They use the real names now.

### Skills, spells and traits

- **Skill books and skill sets.** Books use the skill table's spelling, and skill sets named after a monster use that monster's name, so a book no longer says one name on the cover and another underneath. Help lists that ran several skills into one line list one per line.
- **Official names.** In about fifty places an official English name existed and the text said something else. Those use the official one now. The two regeneration spells are Reheal and Remidheal, for example.
- **The gravity spells** are Kadonk, Kadonkle and Donkrumble. The last one is coined, since that tier has no official English yet.
- **Traits.** 42 resistance traits that read "... Break" are "... Crafty", the series name. Traits that cast a spell use that spell's name ("Chance Buff" now). The rarer version of a trait says Rare now.
- **Hymn of Healing.** The healing flute was "Requiem of Restoration", too long for the battle status list and easy to mix up with Dire Dirge, the flute that really is a requiem. It's Hymn of Healing in the ability list, the status list, the battle log and every skill list.
- **The mist skill sets** match their spells (Black Mist Master, for one).

| Before | Now |
|---|---|
| Gigabreak | Gigagash |
| Fullheal, in 23 help lists that meant Moreheal | Moreheal |
| Blue, in help texts | Sublime Mist |
| Pile Driver, in help texts | Pile Hammer |
| Attack Ward and Defense Ward, in help texts | Blunt Ward and Sap Ward |
| Wisdom Ward | Dumb Ward |
| Gravityguard SP Book | Gravity Ward SP Book |
| Technology Reflect | ART Reflect |

### Fusion

- **One name for it.** The feature was called Unify, Merging, Union and Unity in different places. It's fuse and fusion throughout now, with "Ride Fuse" kept for the command. The battle Ride menu says "Nochorin Rides" and "Nochorin Dismounts" instead of "Ride with Nochorin."
- **Super Synthesis.** The upgraded fusion went by Super Synthesis, Super Fusion, Super Raw Fusion and Ultra Reincarnation Fusion, sometimes on the same screen. It's Super Synthesis everywhere now, and its upgrade is Super Synthesis+.

### Places, menus and everything else

- **Species is not family.** Monsters sort into nine families and many species. The status screen, the Reactor, the Library and the fusion panel mixed the two up, and one rule screen said it restricts entry by species when it restricts by family. Sixteen labels now say whichever one the Japanese says.
- **One wording for one line.** Where the same Japanese line had two different English wordings, and it wasn't down to who was speaking, it reads one way now: 168 short interface strings, monster names and system lines, plus 28 lines of narration and examine text.
- **"Any more", capitals and apostrophes.** The King's Mini Medal question and the accessory trade's "can't carry" line said "anymore" where they mean "any more" ("did you bring me any more Mini Medals?"). "Yggdrasil Dew" and "Sizz Ward SP Book" are capitalised like their neighbours, and "Don't have", "Don't Select Traits" and "Don't Select Skill" have their apostrophe. GoblinGuide reported the Mini Medal line.

| Before | Now |
|---|---|
| Phantom Gate | Demon Realm Gate |
| Point Zero | Ground Zero |
| Madam Deodora (over her dialogue box) | Madame Rummy |
| bookstore | Book Shop |
| Memorable Match-Ups | Battle Memories |
| Frame of Mind | Fighting Spirit |
| SPD | AGI |
| JOKER | Wildcard |

Some things just needed one name:

- One battle tactic was "Psyche Up" on its menu and "Tension Gather" on its own panel. Both say the same now.
- The Bastille's remodeling machine had nine names. It has the two the Japanese gives it.
- The setting is "Break World" everywhere.
- "Max HP" and "Max MP" are written the same way in the status list and item help as in the battle log.
- Present Code, G-Cup, Network Coins and Wi-Fi Square each have one name, and SpotPass and StreetPass are spelled Nintendo's way.
- Names the dialogue spelled two ways match the tables (Nochoro, Tiko, Lenate, Theresa, Mt. Elpis, Don Mole, Darkiron Bastille and more).

## <a name="text-that-didnt-fit-its-box"></a>Text overflow

The game doesn't word wrap and doesn't shrink text. A line wider than its box is cut in the middle of a word, and a line past the bottom is drawn outside the box, over whatever is underneath. Every string is now measured against the box that draws it.

![The Library's Speed Road totals: 880Poi with nt on the next line before, 880pt now](images/speed-road.png)

*The Library's Speed Road totals, before (left) and now (right).*

### Dialogue and story

- **Lines broken between words.** Every dialogue page and description is re-broken between words at its box, and the hand line breaks the original update files had lost are back.
- **Your name counted in.** Lines that print your name used to be measured as though the name were empty, so they ran past the box and onto a third line the window never draws. They're measured with the full 11 letters now.
- **Speeches.** All seven Rainbow Fromage rescue speeches were cut mid-word, and six dialogue pages ran below the message window.
- **Page layout.** 64 lines left a stray space or a blank line at the top of the next page, and 26 pages ran to a third line because a short line had been broken by hand. Eighteen field lines had the wrong speaker marking at their start. All of them follow the Japanese now.
- **Names glued to the next word.** A handful of lines ran a name into the next word ("Please give Jokesmanthe final test", "I will grant youGold Ring."). The game also puts a monster's name in front of a few lines with no space, so one getting back up after a battle read "Golemgot back up and seems to want to join you" or "Golemsulked off sadly...". All of those have their space now, and so does the same kind of line on the Joker 3 transfer screen. The roaming boss prompts now ask "Challenge (name) to a fight?". The StreetPass Legend Master prize line, which ran the prize into its count ("(item)x3") in half a sentence, reads like the other prize lines now.
- **Lines that only broke with a long name in them.** Each of these ran past its box or split a word once the game dropped in a long name or item. They all break between words now:
  - Ace handing over two items for a fusion, Kandata's apology, a scroll-pair quest and a ruin key starting to glow.
  - The Book Shop line where you hand over a book, the shop owner and butcher lines where you hand over an item, the Zoom List line for the Fiery Volcano and the Resistance base, Chiu looking at your Gome-chan, the Djinn giving you a seed, and the green Rainbow Fromage's exchange.
  - The fusion result, "Fusing the ... with the ... created the ...", which split "the" across two lines ("created th", then "e") when the soul and the Darkonium both had long names. It breaks before "created" now. Reported by GoblinGuide.

### Descriptions, help and warnings

- **Library descriptions.** 49 didn't fit, and 37 of those ran to a fifth line drawn over the row below.
- **Item descriptions in the Library.** That box breaks a line partway through a word ("shines bri" / "lliantly with"), and 28 descriptions had a line too wide for it. The lines are re-broken to fit now, with nothing reworded.
- **Skills and traits.** 13 descriptions were wider than their box.
- **Warnings.** The new-game warning, a corrupted-data warning and a reactor readout were half again as wide as the screen. The Collab battle limit notice was one very long line and is two now, like the Japanese.
- **Help and tutorials.** A StreetPass help line, a disc keyword help line, the shortcut help, a Slime race tutorial line, the battle speed tutorial and two fusion screen lines were wider than anything the Japanese puts in those windows. They're re-broken to fit now, with nothing reworded.
- **Helpful Tips.** The 89 titles dropped their category prefix to fit the 20 character limit. 58 had been cut mid-word.

### Menus, lists and labels

- **Squeezed labels.** 135 labels had letter spacing tuned for the wide Japanese font, which ran English letters into each other ("Iems"). It's normal spacing now.
- **Tables and counters.** Resistance values, sort-mode headers and family rows that overprinted or clipped are fixed. The Library's Speed Road totals use "pt" like the race screen, instead of "880Poi" with "nt" on the next line.
- **The fusion guide's menu.** Its last option, "Ultra Reincarnation Fusion Revision", was wider than its row. The options say "Super Synthesis" and "Super Synthesis+" now, like the pages they open.
- **Skill sets in the top-screen list.** "Essence Extractor Dance" and "Combustive Rending Arts" wrapped onto a second row. They're "Extractor Dance" and "Combustive Rending" there and in the help lists that mention them.
- **A letter too wide.** A few item and trait names were just wider than their box, so the last letter could be lost. They're shorter now.

### Skill books

- **Names (v2.25).** Books had names like "Cat's Book" or "Book of the Pyromaniac" that didn't say what they taught. Each is named after its skill now, apart from a few that keep a shorter name.
- **Descriptions (v2.25).** They used to stop at eight abilities. They list them all now.
- **Learned and not learned.** A book's monster rows said "Forget" and "Remember" where the Japanese says not learned and learned. They read "Unlearned" and "Learned" now.
- **Awakened Bang (v2.25).** "Wake & Bang" and its relatives are "Awakened Bang" and so on, which is what the Japanese says.

Two more v2.25 changes from the same reports: the Library's "ABC" sort says "JP Name", since that list follows the Japanese names, and trait descriptions that said "Chance to use" say "Has a chance to use", like the rest. Thanks to GoblinGuide for the reports.

## <a name="names-cut-short"></a>Truncated names

### In battle

- **Wild monsters with no name.** A species name longer than 11 characters was left out entirely, so 408 of the 880 species in the 2021 patch had no battle name, only the "A" or "B" that marks one of a pair. Long names are cut to fit now ("Halberdsaur", or "Halberdsa A" and "Halberdsa B" for a pair). The keyboard that names a monster you scout offers the whole species name instead of its first two letters. Reported by are-gar on GitHub.
- **Boss names.** A monster in battle shows only the first 11 letters of its name, and the full titles I gave the bosses in v2.5 were longer. Boss fights showed "Bundold, th", "Cunning Kin", "Psaro the M", "Emperor Win" or "Leonyx the ". Reported by isanthraxbayad.
  - The main bosses now fight under names that fit: Bundold, Azamook, Itaburu and Boshock; Zoma, Death Psaro, Nimzo, Mortamor and Corvus; Emp Windeo, Emp Freshia, Emp Ackle and Emp Gaogaya; Leonyx, Léon, Slon, Kon, Bjørn, Capt. Crow, Madul Djinn, Madul Marid, I. Guardian, Gatekeeper, Black Drake and Robo Slime.
  - Most bosses fight as a separate copy of their monster, so the Library keeps the full title ("Bundold, the Thief"). Leonyx, the four emperors, Léon, Slon and Kon have only one entry, so the Library shows the short name too.
  - Some bosses are still cut, like the Insurgent Demons.

### In menus and lists

![A monster's skill page: Giga Essence Extra and Miracle of the Sta before, Giga Essence Extractor and Miracle of the Stars now](images/ability-names.png)

*A monster's skill page, before (left) and now (right). "Giga Essence Extractor" and "Miracle of the Stars" used to lose their ends.*

These show in full now:

| Names | Where they were cut | Letters shown before | Example |
|---|---|---|---|
| Items | item lists, the item info window, the equip lists | 14 | "Strong Medicin" |
| Items | the Reactor's analyze panes | 10 | |
| Species | the Library's monster lists | 10 | "Metal Slim" |
| Species | the second parent in the Quick Fusion Filters list | 10 | "Emperor Sl" |
| Your monsters | the Manage Monsters header | 10 | |
| Skill sets | the status screen's Skill panel, the Library's Basic Info header, the Monsters list under Library > Skill | 14 | "Wisdom Boost E" |
| Abilities | the Teaches list, Library > Abilities, a monster's skill pages on the status and battle Swap screens, the field ability menu, the Ride Fuse screen, the Allocate Skill Points Info window, the Set AI list | 18 | "Giga Essence Extra", "Combustive Rending" |
| Abilities | the skill-point hint under the counter | 10 | "Venom Brea" |

- **Hidden chests.** The pop-up used to cut item names over 19 characters. It now reads "Inside the Stealth Box, you found (item)!" and shows the whole name.
- **Quick Fusion Filters.** Each row shows two parents, and only the second was cut. It shows whole now, up to the longest species name. Reported by ProgramerGamer and isanthraxbayad. One very long monster name is also a little shorter in the monster list so it fits that row, and stays as it was in dialogue.
- **The rename keyboard** took 8 characters while a default name holds 11, so pressing OK on a long name cut it to 8. It takes 11 now.
- **Fused monsters.** The name read "合体Qu", with a Japanese prefix in front. It's the name alone now.
- **Long names (v2.25).** The title over the keyboard cut the longest names when you named a monster, the Reactor cut monster names at 15 letters, and the Summary list cut "Darkiron Bastille" to "Darkiron Bastil". All three show the whole name now. I've seen all three in an emulator, the Reactor in a test copy that gave wild monsters the longest name in the game.

### Titles, labels and the map

- **Player titles.** 54 are shortened to the 14 characters the game draws, and nine more are corrected. "Legendary Scout" showed as "Legendary Scou" and is "Legend Master" now.
- **Race screen.** It showed "Hors" and "Accel" for Horsepower and Acceleration. They're Pwr and Acc now.
- **Short labels.** Counting those two, nine labels that were too wide read Pwr, Acc, Plan, Speed, Sp., Rwd, Trait, W/L and "# Traits" now. The Wi-Fi ranking's "Score" is W/L because the Japanese means a win and loss record.
- **Area map.** Center Building, Power Plant, Secret Base and Incarnus Village were wider than their name tags, so the last letter or two dropped under the tag ("Center Buildin", "Power Pla"). The tags are wider now, and the names stay as they are everywhere else.

## <a name="japanese-that-was-never-translated"></a>Previously untranslated text

- **167 untranslated strings** are translated.
- **101 UI textures and 60 layout text panes** are English, along with the boot notice and the home screen title.
- **Banners and tags that had been left damaged.** Where the Japanese lettering had been wiped out of a few pictures, the plate under it was left flat or cut. These are redrawn in the Japanese picture's own colours, outline and glow:
  - The title menu's top bar was a flat strip with a scatter of dark specks, behind lettering that had no outline.
  - The race banners for leaving the area ("Return to the area or forfeit!") and for a sudden event had a hard rectangle cut through their red glow.
  - The Grand Prix "1st" and "RANKED!!" tags were repainted flat pink with blurry white letters.
  - The Size and Set pills on the synthesis screens had lost their shape.
  - "BRONZE" on the Network Coin screen didn't match the other coin names.
- **The StreetPass profile's default comment** was the Japanese よろしくおねがいします! and is "Hello there!" now.
- **Japanese punctuation.** 12 strings use English punctuation now, and 53 with a wide Japanese space have a normal one.
- **The crystal icon**, which the 2021 patch had swapped for a character no font has, is back in the three strings that show it.

## <a name="characters-that-all-sounded-the-same"></a>Character dialogue

In Japanese, many characters have their own way of talking, and the 2021 English mostly lost it. I rewrote their lines to bring it back, without changing what anyone says.

| Who | How they talk now |
|---|---|
| Nochoros | End a sentence with "cho", once per page and never on a yes/no question. Your Nochorin partner's StreetPass greetings do too |
| Chomach | Says "Whoosh!" and is always in a hurry |
| The Nochoro Queen | A grand lady ("good sir", "ever so"), not the Southern belle a handful of 2021 lines made her |
| Toto | A gruff old boss who calls you "lad" |
| Azamook | Politely, unctuously evil ("Ho ho ho!") |
| The King, Itaburu and Madullajah | Drop contractions, the way their Japanese does |
| Sancho | Like a robot butler |
| Lucia | Calls you "kid" |
| Hogan | Says "pal" |

- **The swearing.** The 2021 English added swearing the Japanese doesn't have ("bastard" for a plain "you!", "damn" and worse). Those lines say "curse you", "scoundrel", "blast it" or "heck" now, matched to how strong the Japanese is.
- **The made-up laughs.** On about 25 lines someone laughed where the Japanese doesn't ("Gwahaha, welcome!" from the Dragonlord), and those laughs are gone. Where the Japanese is only a scoff, the English says "Hmph" instead of "Heh heh heh", and Toto's one real laugh is back on the page where he laughs.

## <a name="smaller-things"></a>Other fixes

### Menus and screens

- The name-entry keyboard opens on the Latin "Aa" tab instead of hiragana. Its kanji page, where the 2021 patch had left English words like "Round" and "Breath" on the keys, is restored.
- The title menu shows the version of each patch: the box above Continue reads "EN 2.25" from the update, and a line in the bottom corner reads "base EN 2.25" from the base. No corner line means the base patch didn't install (older builds of this patch show neither).
- The boss-fight forfeit button says "Give up". It said "Defeat All", which read as an order to win the fight.
- The Records page counts "Boxes", not "Box's".
- The StreetPass country list had Malta as "GreatLog" and the Tokai and Chugoku regions as "East Sea" and "China". They have their real names.
- The StreetPass Legend Master's name tag reads "Legend". The game has room for 11 letters and an end mark there, and "Legend Master" left no room for the mark. The title you earn is still "Legend Master".

### Skills and battle

- Ten one-shot battle reflects are marked "x1" so they read differently from the kind that lasts.
- The Full Charge event line says "You learned Full Charge, Ride Fuse and Attempt Fusion!" instead of "remembered how to ride your monsters!".
- Nochorin's moves on his Ally page use his battle orders' names.
- The Nokturnus skill book's last ability no longer runs into "MASTERED" under the wrong name.
- The ride warning no longer says "You cannot ride the" in front of your monster's nickname.

### Library and items

- A monster's Library entry with more fusion recipes than it shows says "etc." under them again, and bestiary habitats read "Fiery Volcano etc." instead of "as Fiery Volcano".
- A few Library descriptions ended with no full stop, ran "Blueeater" and "Redeater" together as single words, or said "Dermlin island".
- 41 item names carried a stray space at the end from the 2021 patch, so a line that printed one put two spaces after it (`Fusing the Δ Chimaera's Heart  with the`). The space is gone.

### Rainbow Fromages and errands

- The red one's menu listed the Yellow trader's rewards and then handed over something else. It lists its own now.
- The yellow one's Ra lens record called its lemon "bitter". The Japanese says sour, and it reads "tart" now.
- The partner's errands read "5 min" and "30 min".
