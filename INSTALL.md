# Installation guide

The main steps are in the [README](README.md#install). This page covers dumping, Linux, cartridges, updating and troubleshooting.

- [Getting the right dump](#getting-the-right-dump)
- [Dumping from a cartridge](#dumping-from-a-cartridge)
- [Patching by hand](#patching-by-hand)
- [On Linux](#on-linux)
- [Verify both patches are installed](#check-both-went-on)
- [Updating, and backing up your save](#updating-and-backing-up-your-save)
- [Why a patch gets refused](#why-a-patch-gets-refused)
- [The text still looks old](#the-text-still-looks-old)
- [Playing on the cartridge itself (Luma)](#playing-on-the-cartridge-itself-luma)
- [Playing online, and other mods](#playing-online-and-other-mods)

## Getting the right dump

- To get to an installed title in GodMode9, press HOME, choose Title manager and the SD card, press A on the title, then Manage Title. The game is 00040000001ACB00 and the update 0004000E001ACB00.
- With GodMode9, dump each title to CIA with **no decrypt and no trim**, copy them to your computer, and decrypt there. Where GodMode9 offers **Build CIA (legit)** and **Build CIA (standard)**, pick **legit**: standard decrypts while it builds.
- GodMode9's own decrypt hands you a file of the **right size** that isn't the same bytes, and the patch will refuse it. A size matching the [table](README.md#file-sizes-and-hashes) is **not** proof the file is right. This has caught several people.
- **Finding the right dump:** in most filenames the game is `ドラゴンクエストモンスターズ - Joker 3 PROFESSIONAL`, product code CTR-P-BDQJ, and the update is its Ver.1.3 patch, CTR-U-BDQJ. The game's banner writes the name on two lines; the hyphen is just how dump tools flatten the line break.
- **Already have both as `.cia` files?** Check their sizes and go straight to decrypting. Don't install them and build them again with GodMode9 first, since that is how a good file turns into a wrong one.
- **Check the source sizes before decrypting,** or you'll sit through a long decrypt before the patch refuses the file.
- Batch CIA 3DS Decryptor gives you a `.cci` for the game and a `.cia` for the update. Feed those straight to the patches. Don't rebuild, trim or re-pack them first.

## Dumping from a cartridge

There's no installed title to dump, so use GodMode9's "Build CIA" on the cartridge, copy that CIA to your PC and decrypt it with Batch CIA 3DS Decryptor like any other. Patch the `.cci` it gives you as usual; if it comes out bigger than 1,591,599,104 bytes, patch it anyway, since the base patch ignores extra data at the end. Use that CIA, not the raw `.3ds` cartridge image, which nobody has tried.

**The update still comes from your console.** If the cartridge game's title menu says "Ver.1.3" in the box above Continue, it's installed: dump it as above (Build CIA, legit) and decrypt it on the PC. If it doesn't, the console has to download the update first.

**The English game installs as its own copy next to the cartridge.** Play that one, or [set up Luma to play the cartridge itself](#playing-on-the-cartridge-itself-luma). Without that, the two share one update, so once the English update is in, starting the cartridge gives you a jumble of Japanese and English menus with text running over itself. I've only seen that in an emulator. Your cartridge save stays on the cartridge; Checkpoint can back it up and restore it to the installed copy, though I haven't tried that.

A cartridge owner's dump came out at exactly the sizes in the README's table, matched the file this patch was built from, and patched and installed fine, with v2.21 as well as v2.22. Nobody has reported a long play on one yet, so a report is welcome.

## Patching by hand

Dragging both decrypted files onto `apply_patches.bat` (it's in the patches zip, and in `patches/` here) does all of this for you, and so does passing them as arguments. It uses the bundled `xdelta3.exe` (3.2.0, Apache License 2.0). To run the commands yourself you need xdelta3 3.1 or newer:

```
xdelta3 -d -B 1879048192 -s "<japanese base decrypted>.cci" DQMJ3P-base-fixed-0.1.0.xdelta DQMJ3P-base-fixed-0.1.0.cia
```

```
xdelta3 -d -B 268435456 -s "<japanese update decrypted>.cia" DQMJ3P-update-fixed-3.4.0.xdelta DQMJ3P-update-fixed-3.4.0.cia
```

The base one needs about 2 GB of free RAM. Check both outputs against the [SHA-256 table](README.md#file-sizes-and-hashes), then install **the base first, then the update**.

## On Linux

The walkthrough in the [README](README.md#install) leans on two Windows tools. You don't need either of them here. All the patches need is the base decrypted to a `.cci` of exactly 1,591,599,104 bytes, the update decrypted to a `.cia` of exactly 15,725,568 bytes, and xdelta3.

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
   - **Turn trimming on in rom-converto for this step.** This isn't GodMode9's trim, which you still leave off. Without it the output is around 2.1 GB instead of 1,591,599,104 bytes.
   - Run `rom-converto ctr --help` if that doesn't match your build. Its flags move between releases and the help output is the authority, not this page.
   - oho walked this route on Fedora 44 for v2.4 and reproduced that version's hashes, using the GUI AppImage build rather than the CLI, and had to tick the trim option there.
5. **Check both sizes before going further:** base `.cci` exactly 1,591,599,104, update `.cia` exactly 15,725,568. A larger `.cci` is very likely padded out to a card size; the patch needs the file without that padding, a 16 KiB header followed by the CIA's two contents back to back. If yours is larger, go back and turn trimming on.
6. Apply both patches with the two xdelta3 commands from [Patching by hand](#patching-by-hand). The base one wants about 2 GB of free RAM.
7. Check what came out: `sha256sum DQMJ3P-base-fixed-0.1.0.cia DQMJ3P-update-fixed-3.4.0.cia`.
8. Copy both to the SD card, open FBI, install the base first and then the update.

I built and checked these patches on Windows only. Step 5 catches a wrong size, but only the hashes in step 7 tell you it worked, so compare both hashes with the [README](README.md#file-sizes-and-hashes) before you install. If rom-converto won't give you a `.cci` of the right length, both Windows tools run under Wine, and that's the same code path everyone else uses.

## <a name="check-both-went-on"></a>Verify both patches are installed

The title menu shows which versions you have. The small box above Continue is the update patch, and the bottom right corner is the base patch.

| What you see | What it means |
|---|---|
| "EN 2.25" in the box and "base EN 2.25" in the corner | Both are installed. |
| An older number in the corner, such as "base EN 2.21" | The old base is still installed. Patch and install the base again. |
| An older number in the box, such as "EN 2.23" | The old update is still installed. Patch and install the update again. |
| No line in the corner | The base didn't install, so install the base CIA too. If you have the cartridge, make sure you started the installed copy and not the cartridge. |
| "Ver.1.3" in the box | The update didn't install. |

If you've ever set up the [Luma folder](#playing-on-the-cartridge-itself-luma), look there first: an old one shows its own numbers and text over whatever you install. Delete it, build a new one with this release's script and copy it to the card. Builds before v2.12 show neither number.

The update carries the Ver.1.3 content and the executable, including the code fixes. The base carries the rest of the game's data. With only one of them installed you get a mix of old and new text.

## Updating, and backing up your save

**Back up your save before updating from an older version.** Installing a new version over the old one keeps your save, so there's no need to delete the game first, and deleting it in FBI or the Home Menu can take the save with it. On a 3DS, Checkpoint or JKSM makes the backup. In Azahar or Citra, right click the game, pick Open Save Data Location, and copy that folder somewhere safe.

Redo both patches on your Japanese files and install both CIAs again, the base first. The base CIA stayed the same from v2.21 to v2.23, but v2.25 changes it, so don't skip it this time.

If you made a Luma folder, it shows the old text over both CIAs, so delete it, build a new one with this release's script and copy it to the card again.

## Why a patch gets refused

- **It's usually the dump.** If it stops with a checksum mismatch, go back to how you dumped. Both have to be encrypted dumps decrypted on the PC, not decrypted or trimmed by GodMode9.
- **"File open failed" usually means the path is too long, not that your dump is bad.** The patcher can't open a file when its folders and filename add up to more than about 260 characters. Move everything to a folder like `C:\dqm-patch`, shorten long filenames, and run it again. If it still fails, a file is missing: extract the patches zip again and check that both decrypted files are there.
- **The base is the file people get wrong.** The encrypted `.cia` from GodMode9 should be 1,591,612,416 bytes, and the decrypted `.cci` 1,591,599,104. Any other size usually means a repack or a build with the update already merged in, and the patch won't take those. There is only one correct Japanese base. If yours came from a [cartridge](#dumping-from-a-cartridge) and its `.cci` is bigger, patch it anyway. If the size is off in any other way, run the checker below before giving up.
- **Not sure your base dump is right?** [`tools/DQMJ3P_source_check.ps1`](tools/DQMJ3P_source_check.ps1) in the GitHub repo reads your decrypted `.cci` and ends with VERDICT: MATCH, or says which part of the file differs. It doesn't change or send anything. Put it next to the `.cci`, click the folder's address bar in Explorer, type powershell and press Enter, and run:

  ```
  powershell -ExecutionPolicy Bypass -File .\DQMJ3P_source_check.ps1 .\game-decrypted.cci
  ```

  Right clicking the script and picking Run with PowerShell can close the window straight away, because Windows asks first whether to allow scripts. The command above skips that question for this one run.
- **The base patch turns a `.cci` into a `.cia`.** The decryptor produces a `.cci` for game titles, and a `.cia` is what installs.
- **Your decrypted files won't have the same SHA-256 as mine, and that's fine.** The decryptor writes random bytes into everything it makes (a card seed in the `.cci`, ticket bytes in the update `.cia`), and dumps from different places carry different tickets. Since v2.4 the patches don't depend on any of that. v2.3 and earlier did, which is why the update patch failed for some people.
- **Which build of the decryptor you use makes no difference.** Its `.cci` is a 16 KiB header followed by the CIA's two contents back to back with no padding, and both sizes are recorded inside the CIA, so the same `.cia` always comes out the same length from any build of it.
- **Don't force a mismatch with `-n`.** That builds a CIA with the wrong bytes in it. Both patches were proven to give exactly the CIAs in the [README's table](README.md#file-sizes-and-hashes) from a fresh decrypt and from copies whose header bytes (card seed, certificates, ticket, TMD) were overwritten with random data, and the base patch also from copies with the header areas a cartridge dump can change overwritten the same way, so a mismatch means the source is wrong.

## The text still looks old

**On an emulator, if the names still look old after installing both CIAs:** right click the game in Azahar or Citra and pick Open Mods Location. A `romfs` folder in there overrides the game's data files with whatever it contains, and it beats anything you install as a CIA, so reinstalling will never help. Rename it to `romfs_off` and boot again. It replaces data files only, not the executable, so you can end up running this patch's code with the old translation's text: monster names appear in battle the way this patch added them, but they're the old names. Found by Retho on Discord.

**The same override exists elsewhere.** On Android, Azahar keeps it in its user folder under `load/mods/00040000001ACB00/`. On a real 3DS with Luma, it's `/luma/titles/00040000001ACB00/romfs` on the SD card, and Luma loads it whenever game patching is on. If an old translation's files are in either place, rename the folder the same way. The title menu tells you which is happening: if the box and the corner say this patch's version but the text is still old, something is overriding it.

## Playing on the cartridge itself (Luma)

The patches give you an English copy that installs next to the cartridge. If you'd rather play the cartridge, a script can build a folder that Luma3DS reads from your SD card, and the cartridge shows up in English. Nothing gets written to the cartridge.

One tester has played v2.22 this way on a real cartridge, with the installed English copy deleted. Their old save loaded, and the status screen, the Standby menu, the town dialogue and a battle were in English with nothing overlapping. A save made on the cartridge loaded again after switching the 3DS off and on. The v2.25 folder hasn't been on a real 3DS yet, and nobody has reported a long play, so if you try either, tell me how it goes.

**You need**

- Your cartridge and a 3DS with Luma3DS.
- The two patched CIAs on a Windows PC, made as the [README](README.md#install) describes.
- The English Ver.1.3 update (`DQMJ3P-update-fixed-3.4.0.cia`, v2.25) installed on the 3DS. Without a Ver.1.3 update this folder just gives you a black screen.

**Steps**

1. Back up your cartridge save with Checkpoint. Do this first.
2. Download `DQMJ3P_luma_pack.ps1` from the [latest release](https://github.com/Akoi89/DQMJ3P-english-fixed/releases/latest) (it's also in `tools/`) and put it in the folder with your two patched CIAs.
3. Open that folder, click the address bar, type `powershell` and press Enter. Then run the line below. Don't right click the script and pick "Run with PowerShell", which can close straight away without doing anything.

   ```
   powershell -ExecutionPolicy Bypass -File .\DQMJ3P_luma_pack.ps1
   ```

   It should end with "DONE: 907 files and code.ips, all checked." and leave you a folder called `DQMJ3P_luma`.
4. If your SD card already has a `luma/titles/00040000001ACB00` folder, from an older translation or an older version of this patch, rename or delete it. Then copy the `luma` folder from inside `DQMJ3P_luma` to the root of the card. If there's already a `luma` folder there, merge them, don't replace it.
5. With the 3DS off, hold SELECT and power on. In the Luma menu turn on "Enable game patching", then save and continue.
6. Start the game from the cartridge's icon on the HOME Menu. The title menu should say "EN 2.25" in the box above Continue and "base EN 2.25" in the bottom right corner. The corner line comes from the folder you just copied.

**To undo it**, delete `luma/titles/00040000001ACB00` from the SD card. While that folder is there, it also applies to the installed English copy. When a release changes the patches, as v2.25 does, delete the folder, redo both patches on the PC, install the new update CIA, build the folder again with that release's script and copy it to the card, or you'll keep seeing the old text.

**Don't add the DQMJ3P Online patch for the installed game to this folder.** Both use a file called `code.ips` in the same place, so putting theirs in wipes out this patch's code fixes, like the longer names in menus and battle. Lurpigi has made a file for the cartridge that has both, but so far it's for a folder built with v2.23. If you want to play online with v2.25, play the installed English copy instead: rename the `00040000001ACB00` folder this script made, then follow their guide.

Please don't share the `DQMJ3P_luma` folder. It's made of game files. The script itself holds none: it reads your two CIAs, checks them against the hashes in the README, and copies out what the translation changed, plus the patch's own changes to the game's code.

## Playing online, and other mods

Online content isn't part of this patch: online battles, the Wi-Fi Square shop, download monsters and events, StreetPass and SpotPass exclusives, and the monster transfers. Two separate projects bring a lot of it back.

**[DQMJ3P Online](https://github.com/Lurpigi/DQMJ3P-Online),** by Lurpigi, is a beta with replacement servers for Wi-Fi battles, the G-Cup, the Grand Prix, present codes and the coin shop.

- Follow its setup guide, and report online problems to that project.
- With the two CIAs installed, use the files marked English Fixed 2.21. They were made for v2.21 to v2.23, and I compared them with v2.25 too: they don't touch any of this patch's code fixes. I haven't played online with it.
- Pick the one for your system, because the Azahar file can crash a real 3DS.
- Don't put those files in the [Luma cartridge folder](#playing-on-the-cartridge-itself-luma).

**[Anthony's plugin](https://github.com/Anthcny144/DQMJ3P-unobtainable-content)** unlocks the discontinued content on your own system, without a server, on a modded 3DS with the Luma plugin loader or on Azahar. I haven't checked whether it works alongside DQMJ3P Online.

- The plugin's page lists this patch as compatible. This patch changes 220 words of the update's code: the keyboard tab, the name buffers, the keyboard limits, one built-in prefix, one default greeting, the routines that write a wild monster's name for battle, the Set AI list, the Quick Fusion Filters list, the title over the naming keyboard, the Reactor's heading, the Summary's chapter list, and the title menu's version box.
- I checked all nine addresses the plugin uses (five hooks, four version probes). Every one still holds the stock instructions. The nearest changed word is about 400 bytes away, in a different function, so the two should coexist. I haven't run them together.
