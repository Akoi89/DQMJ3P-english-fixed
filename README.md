# Dragon Quest Monsters: Joker 3 Professional, fixed English build

The 2021 English fan translation of DQM Joker 3 Professional (3DS), rebuilt with its defects fixed. Released as two xdelta patches for the Japanese game. The translation is the Joker 3 Translation Team's; this build only fixes what was broken in it.

- `RELEASE_NOTES.md` - what each version fixed
- `FIXES.md` - every fix in detail, grouped by what you'd notice
- `TESTING.md` - the test route, and what nobody has checked yet
- `BUILD_NOTES.md` - the full record
- `CODE_PATCH_NOTES.md` - addresses and traps, for anyone porting the code patch to another language

## What you get

Two xdelta patches that produce the two CIAs from the Japanese game. The CIAs aren't distributed; the table lets you check what the patches produced.

| File | Size | SHA-256 |
|---|---:|---|
| `DQMJ3P-base-fixed-0.1.0.cia` | 1,596,019,712 | 7e0cc8d9f7f8868dafd186633eb9e0313399873e16e7ef571aa61e41c0135255 |
| `DQMJ3P-update-fixed-3.4.0.cia` | 24,728,576 | 9c8e5e0a12f990f86f6b498263c473cd5c459111cc71fd0297b90c8124adba71 |
| `patches/DQMJ3P-base-fixed-0.1.0.xdelta` | 13,632,377 | f3ed33bc62deee4b7e47a790af6acca4c345f92453ea3a3ba69cd32dc67220c8 |
| `patches/DQMJ3P-update-fixed-3.4.0.xdelta` | 4,654,777 | b82c765daea3f7018ad1c5ca9b1a0e665ecc3204394eaa7ce59f3b7951b6adb4 |

Install **both CIAs**, the base first and then the update. The update carries the Ver.1.3 content and the executable, including the code fixes; the base carries the rest of the game's data. With only one of them installed you get a mix of old and new text.

**Back up your save before updating from an older build.** Installing a new build over the old one keeps your save, so there's no need to delete the game first, and deleting it in FBI or the Home Menu can take the save with it. On a 3DS, Checkpoint or JKSM makes the backup. In Azahar or Citra, right click the game, pick Open Save Data Location, and copy that folder somewhere safe.

**Coming from an older version?** Redo both patches on your Japanese files and install both CIAs again, the base first. The base CIA stayed the same from v2.21 to v2.23, but v2.25 changes it, so don't skip it this time. If you made a Luma folder, it shows the old text over both CIAs, so delete it, build a new one with this release's script and copy it to the card again. It starts on a real 3DS and a new game begins fine; the rest of my testing was in an emulator.

## Applying the patches

> **Dump both titles as encrypted CIAs and decrypt them on the PC.**
> - With GodMode9, dump each title to CIA with **no decrypt and no trim**, copy them to your computer, and decrypt there. Where GodMode9 offers **Build CIA (legit)** and **Build CIA (standard)**, pick **legit**: standard decrypts while it builds.
> - GodMode9's own decrypt hands you a file of the **right size** that isn't the same bytes, and the patch will refuse it. A size matching the table is **not** proof the file is right.
> - That has now caught several people. Nearly every "target window checksum mismatch" report has turned out to be this.

**Dumping from a cartridge?** That works too. There's no installed title to dump, so use GodMode9's "Build CIA" on the cartridge, copy that CIA to your PC and decrypt it with Batch CIA 3DS Decryptor like any other. Patch the `.cci` it gives you as usual; if it comes out bigger than 1,591,599,104 bytes, patch it anyway, since the base patch ignores extra data at the end. Use that CIA, not the raw `.3ds` cartridge image, which nobody has tried.
- The update still comes from your console. If the cartridge game's title menu says "Ver.1.3" in the box above Continue, it's installed: dump it as above (Build CIA, legit) and decrypt it on the PC. If it doesn't, the console has to download the update first.
- The English game installs as its own copy next to the cartridge, so play that one, or [set up Luma to play the cartridge itself](#playing-on-the-cartridge-itself-luma). Without that, the two share one update, so once the English update is in, starting the cartridge gives you a jumble of Japanese and English menus with text running over itself. I've only seen that in an emulator. Your cartridge save stays on the cartridge; Checkpoint can back it up and restore it to the installed copy, though I haven't tried that.
- A cartridge owner's dump came out at exactly the sizes in the table below, matched the file this patch was built from, and patched and installed fine, with v2.21 as well as v2.22. Nobody has reported a long play on one yet, so a report is welcome.

Decrypt both with Batch CIA 3DS Decryptor, which gives you a `.cci` for the game and a `.cia` for the update. Feed those straight to xdelta. Don't rebuild, trim or re-pack them first. **Check the source sizes before decrypting**, since a wrong file can only fail at the end of a long decrypt:

| Source | Title ID | Version | Size as a `.cia` | Size once decrypted |
|---|---|---|---:|---:|
| Japanese base (CTR-P-BDQJ) | 00040000001ACB00 | 0.1.0 (16) | 1,591,612,416 | 1,591,599,104 (`.cci`) |
| Japanese Ver.1.3 update (CTR-U-BDQJ) | 0004000E001ACB00 | 3.4.0 (3136) | 15,725,568 | 15,725,568 (`.cia`) |

**The easy way:** drag both decrypted files onto `patches/apply_patches.bat`, or pass them as arguments. It uses the bundled `xdelta3.exe` (3.2.0, Apache License 2.0).

**By hand,** with xdelta3 3.1 or newer:

```
xdelta3 -d -B 1879048192 -s "<japanese base decrypted>.cci" DQMJ3P-base-fixed-0.1.0.xdelta DQMJ3P-base-fixed-0.1.0.cia
```

```
xdelta3 -d -B 268435456 -s "<japanese update decrypted>.cia" DQMJ3P-update-fixed-3.4.0.xdelta DQMJ3P-update-fixed-3.4.0.cia
```

The base one needs about 2 GB of free RAM. Check both outputs against the SHA-256 table above, then install **the base first, then the update**.

Anything go wrong, or never done this before? [Step by step](#step-by-step-if-youre-having-trouble) below. On Linux, see [On Linux](#on-linux).

## Step by step, if you're having trouble

Never done this before, or something already went wrong? Start again from here. On Linux, see [On Linux](#on-linux) instead.

1. Get your **encrypted** game CIA and **encrypted** update CIA, both Japanese originals. The game is `ドラゴンクエストモンスターズ - Joker 3 PROFESSIONAL` (CTR-P-BDQJ), the update is its Ver.1.3 patch (CTR-U-BDQJ). Already have both as `.cia` files? Check their sizes against the table above and carry on from step 2. Don't install them and build them again with GodMode9 first, since that is how a good file turns into a wrong one.
2. Get [Batch CIA 3DS Decryptor](https://gbatemp.net/download/batch-cia-3ds-decryptor.35098/download?version=35152) and extract it to a new folder.
3. Put the two CIAs in there. Rename the game to `game.cia` and the update to `update.cia`.
4. Run `Batch CIA 3DS Decryptor.bat`. It takes a while on the base.
5. You should now have `game-decrypted.cci` and `update (Patch)-decrypted.cia`.
6. Download the patches zip from the [latest release](https://github.com/Akoi89/DQMJ3P-english-fixed/releases/latest) and extract it to another new folder.
7. Copy the two decrypted files into the patch folder, select both, and drag them onto `apply_patches.bat`.
8. If it stops with a checksum mismatch, go back to **how you dumped**. They must be encrypted dumps decrypted on the PC, not decrypted or trimmed by GodMode9. Check the source sizes above too.
9. You should now have `DQMJ3P-base-fixed-0.1.0.cia` and `DQMJ3P-update-fixed-3.4.0.cia`. Copy both to your SD card.
10. Open FBI on your 3DS (you have it if you followed the usual modding guide), go to SD, and install **the base first, then the update**.
11. **Check both went on.** The title menu shows which versions you have: the small box above Continue says "EN 2.25" (the update patch) and the bottom right corner says "base EN 2.25" (the base patch). If the corner shows an older number, such as "base EN 2.21", the old base is still installed, so patch and install the base again. An older number in the box, such as "EN 2.23", means the same for the update. If you've ever set up the [Luma folder](#playing-on-the-cartridge-itself-luma), look there first: an old one shows its own numbers and text over whatever you install. Delete it, build a new one with this release's script and copy it to the card. No corner line means the base didn't install, so install the base CIA too; "Ver.1.3" in the box means the update didn't. Builds before v2.12 show neither.

Thanks to oho, who wrote these steps out on Discord.

### Why it usually goes wrong

- **The base is the file people get wrong.** If yours isn't 1,591,612,416 bytes it's a repack or a build with the update already merged in, and no patch can bridge that. There is only one correct Japanese base. A cartridge dump made as described in "Dumping from a cartridge?" comes out at this same size, so if yours came from a cartridge and the size is off, run the checker below before giving up.
- **Your decrypted files won't have the same SHA-256 as mine, and that's fine.** The decryptor writes random bytes into everything it makes (a card seed in the `.cci`, ticket bytes in the update `.cia`), and dumps from different places carry different tickets. Since v2.4 the patches don't depend on any of that. v2.3 and earlier did, which is why the update patch failed for some people.
- **Which build of the decryptor you use makes no difference.** Its `.cci` is a 16 KiB header followed by the CIA's two contents back to back with no padding, and both sizes are recorded inside the CIA, so the same `.cia` always comes out the same length whatever tool you run.
- **Don't force a mismatch with `-n`.** That builds a CIA with the wrong bytes in it. Both patches were proven to give exactly the CIAs in the table from a fresh decrypt and from copies whose header bytes (card seed, certificates, ticket, TMD) were overwritten with random data, and the base patch also from copies with the header areas a cartridge dump can change overwritten the same way, so a mismatch means the source is wrong.
- **Not sure your base dump is right?** `tools/DQMJ3P_source_check.ps1` in the GitHub repo reads your decrypted `.cci` and ends with VERDICT: MATCH, or says which part of the file differs. It doesn't change or send anything. Put it next to the `.cci`, click the folder's address bar in Explorer, type powershell and press Enter, and run:

  ```
  powershell -ExecutionPolicy Bypass -File .\DQMJ3P_source_check.ps1 .\game-decrypted.cci
  ```

  Right clicking the script and picking Run with PowerShell can close the window straight away, because Windows asks first whether to allow scripts. The command above skips that question for this one run.
- **Yes, the base patch turns a `.cci` into a `.cia`.** That's deliberate: the decryptor produces a `.cci` for game titles, and a `.cia` is what installs.
- **Finding the right dump:** in most filenames it's `ドラゴンクエストモンスターズ - Joker 3 PROFESSIONAL`, product code CTR-P-BDQJ. The game's banner writes that on two lines; the hyphen is just how dump tools flatten the line break.

**On an emulator, if the names still look old after installing both CIAs:** right click the game in Azahar or Citra and pick Open Mods Location. A `romfs` folder in there overrides the game's data files with whatever it contains, and it beats anything you install as a CIA, so reinstalling will never help. Rename it to `romfs_off` and boot again. It replaces data files only, not the executable, so you can end up running this patch's code with the old translation's text: monster names appear in battle the way this build added them, but they're the old names. Found by Retho on Discord.

**The same override exists elsewhere.** On Android, Azahar keeps it in its user folder under `load/mods/00040000001ACB00/`. On a real 3DS with Luma, it's `/luma/titles/00040000001ACB00/romfs` on the SD card, and Luma loads it whenever game patching is on. If an old translation's files are in either place, rename the folder the same way. The title menu tells you which is happening: if the box and the corner say this build's version but the text is still old, something is overriding it.

## On Linux

The walkthrough above leans on two Windows tools. Neither is special. All the patches need is the base decrypted to a `.cci` of exactly 1,591,599,104 bytes, the update decrypted to a `.cia` of exactly 15,725,568 bytes, and xdelta3.

Dumping doesn't change: pull both titles off the 3DS with GodMode9 as **encrypted** CIAs, no decrypt and no trim. Everything below happens on the PC.

1. Install xdelta3, version 3.1 or newer: `sudo apt install xdelta3` (Debian, Ubuntu), `sudo dnf install xdelta` (Fedora), `sudo pacman -S xdelta3` (Arch).
2. Get [rom-converto](https://github.com/DevYukine/rom-converto/releases/latest) for the decrypting. Grab the CLI build, `chmod +x` it, rename it to `rom-converto` and put it on your `PATH`.
3. Decrypt both:
   ```
   rom-converto ctr decrypt "<japanese base>.cia"
   rom-converto ctr decrypt "<japanese update>.cia"
   ```
4. Turn the decrypted base into a `.cci`, which is what the base patch expects:
   ```
   rom-converto ctr convert "<decrypted base>.cia"
   ```
   - **Turn trimming ON.** Without it the output is around 2.1 GB instead of 1,591,599,104 bytes.
   - Run `rom-converto ctr --help` if that doesn't match your build. Its flags move between releases and the help output is the authority, not this README.
   - oho walked this route on Fedora 44 for v2.4 and reproduced that version's hashes, using the GUI AppImage build rather than the CLI, and had to tick the trim option there.
5. **Check both sizes before going further:** base `.cci` exactly 1,591,599,104, update `.cia` exactly 15,725,568. A larger `.cci` is very likely padded out to a card size; the patch needs the untrimmed-but-unpadded layout, a 16 KiB header followed by the CIA's two contents back to back.
6. Apply both patches with the same two xdelta3 commands as above. The base one wants about 2 GB of free RAM.
7. Check what came out: `sha256sum DQMJ3P-base-fixed-0.1.0.cia DQMJ3P-update-fixed-3.4.0.cia`.
8. Copy both to the SD card, open FBI, install the base first and then the update.

Fair warning on step 4: these patches were built and checked on Windows. The size in step 5 is what tells you whether it worked. If rom-converto won't give you a `.cci` of the right length, both Windows tools run under Wine, and that's the same code path everyone else uses.

## Playing on the cartridge itself (Luma)

The patches give you an English copy that installs next to the cartridge. If you'd rather play the cartridge, a script can build a folder that Luma3DS reads from your SD card, and the cartridge shows up in English. Nothing gets written to the cartridge.

One tester has played v2.22 this way on a real cartridge, with the installed English copy deleted. Their old save loaded, and the status screen, the Standby menu, the town dialogue and a battle were in English with nothing overlapping. A save made on the cartridge loaded again after switching the 3DS off and on. The v2.25 folder hasn't been on a real 3DS yet, and nobody has reported a long play, so if you try either, tell me how it goes.

**You need**

- Your cartridge and a 3DS with Luma3DS.
- The two patched CIAs on a Windows PC, made as described above.
- The English Ver.1.3 update (`DQMJ3P-update-fixed-3.4.0.cia`, v2.25) installed on the 3DS. Without a Ver.1.3 update this folder just gives you a black screen.

**Steps**

1. Back up your cartridge save with Checkpoint. Do this first.
2. Download `DQMJ3P_luma_pack.ps1` from the [latest release](https://github.com/Akoi89/DQMJ3P-english-fixed/releases/latest) (it's also in `tools/`) and put it in the folder with your two patched CIAs.
3. Open that folder, click the address bar, type `powershell` and press Enter. Then run the line below. Don't right click the script and pick "Run with PowerShell", which can close straight away without doing anything.

   ```
   powershell -ExecutionPolicy Bypass -File .\DQMJ3P_luma_pack.ps1
   ```

   It should end with "DONE: 907 files and code.ips, all checked." and leave you a folder called `DQMJ3P_luma`.
4. If your SD card already has a `luma/titles/00040000001ACB00` folder, from an older translation or an older version of this build, rename or delete it. Then copy the `luma` folder from inside `DQMJ3P_luma` to the root of the card. If there's already a `luma` folder there, merge them, don't replace it.
5. With the 3DS off, hold SELECT and power on. In the Luma menu turn on "Enable game patching", then save and continue.
6. Start the game from the cartridge's icon on the HOME Menu. The title menu should say "EN 2.25" in the box above Continue and "base EN 2.25" in the bottom right corner. The corner line comes from the folder you just copied.

**To undo it**, delete `luma/titles/00040000001ACB00` from the SD card. While that folder is there, it also applies to the installed English copy. When a release changes the patches, as v2.25 does, delete the folder, redo both patches on the PC, install the new update CIA, build the folder again with that release's script and copy it to the card, or you'll keep seeing the old text.

**Don't add the DQMJ3P Online patch to this folder.** Both use a file called `code.ips` in the same place, so putting theirs in wipes out this build's code fixes, like the longer names in menus and battle. If you want to play online, play the installed English copy instead: rename the `00040000001ACB00` folder this script made, then follow their guide. I've asked its author about a version that has both.

Please don't share the `DQMJ3P_luma` folder. It's made of game files. The script itself holds none: it reads your two CIAs, checks them against the hashes above, and copies out what the translation changed, plus the patch's own changes to the game's code.

## What's fixed

Crashes, soft-locks, text that said the wrong thing, spelling, names cut short in menus and battle, text that didn't fit its box, and Japanese that was never translated. `RELEASE_NOTES.md` has the summary and `FIXES.md` has the detail.

## Not fixed, known

- **Long monster names get shortened.** A stored name holds 11 characters, so "Metal King Slime" is cut to 11 when you obtain or rename it. A wild one shows its first 11 in battle, or its first 9 plus " A" and " B" when two of a kind are on the field. The main bosses fight under a short name that fits ("Bundold" rather than "Bundold, the Thief"), and most of them keep the full title in the Library. Some bosses are still cut, like the Insurgent Demons. The record field is 24 bytes; widening it would change the save format.
- **A long disc name can lose its last letters.** A disc's name is built from three words, and the game keeps 31 characters of it.
- **Names already in your save don't change.** The name is written onto the monster once, when you scout or fuse it, so monsters already in your party keep whatever your old build gave them. Only ones you get from now on use the corrected names. Names already cut to 8 stay until renamed.
- **Online content isn't part of this patch:** online battles, the Wi-Fi Square shop, download monsters and events, StreetPass and SpotPass exclusives, and the monster transfers. Two separate projects bring a lot of it back.
  - [DQMJ3P Online](https://github.com/Lurpigi/DQMJ3P-Online), by Lurpigi, is a beta with replacement servers for Wi-Fi battles, the G-Cup, the Grand Prix, present codes and the coin shop. If you try it, follow its setup guide. The files marked English Fixed 2.21 were right for v2.23, and I haven't compared them with the new code in v2.25 yet. Pick the one for your system, because the Azahar file can crash a real 3DS. Use it with the two CIAs installed, not with the [Luma cartridge folder](#playing-on-the-cartridge-itself-luma). I compared the files with v2.23 and all of its code fixes stay in place that way, but I haven't played online with it. Report online problems to that project.
  - [Anthony's plugin](https://github.com/Anthcny144/DQMJ3P-unobtainable-content) unlocks the discontinued content on your own system, without a server, on a modded 3DS with the Luma plugin loader or on Azahar. I haven't checked whether it works alongside DQMJ3P Online.
  - The plugin's page lists this patch as compatible. This build changes 220 words of the update's code: the keyboard tab, the name buffers, the keyboard limits, one built-in prefix, one default greeting, the routines that write a wild monster's name for battle, the Set AI list, the Quick Fusion Filters list, the title over the naming keyboard, the Reactor's heading, the Summary's chapter list, and the title menu's version box.
  - I checked all nine addresses the plugin uses (five hooks, four version probes). Every one still holds the stock instructions. The nearest changed word is about 400 bytes away, in a different function, so the two should coexist. I haven't run them together.
- **One label might not fit.** The local wireless battle counter uses the word "Battle" instead of a single character, so it might look cramped. I haven't seen it on screen yet, so a screenshot would settle it.
- **Text that lands against a number or a name the game prints.** The game writes some
  values in at the moment it draws the line, a monster's name, a count, a place. Where a
  translated line sits right up against one of those with no space, nothing in the
  toolchain can see it, because in the stored text the two halves are separate. Every one
  found so far was found by somebody playing. If a line reads like two things run together,
  that is this, and I want it.
- **Unchecked screens** are listed in `TESTING.md`, grouped by where they are in the game. Found something? Note the exact text and which screen, and post it in [the reports thread](https://github.com/Akoi89/DQMJ3P-english-fixed/issues/3). Don't worry about whether it's already known, I'd much rather read the same report twice than miss one.

## Credits

The translation is the Joker 3 Translation Team's work (team lead Z6n4; the GBAtemp Joker 3 project). This rebuild starts from the 2021-05-30 Professional patch posted on the woodus.com forum, which used the team's text without their full consent, so the team is credited as the authors of every line it didn't write. The font fix is Lurpigi's. The click by click walkthrough is oho's. Fifteen UI textures are reused from Team Incarnus's French patch where they had already drawn English. A number of these fixes began as Retho's reports on Discord, including Great Godbird's name and the skill set whose name sent me back to check every other one against the official releases.

The fixes were made with Claude (Anthropic) doing the reading, measuring and scripting. Every wording decision was reviewed and every change checked against the shipped files. This rebuild only fixes what was broken; it doesn't claim the translation.
