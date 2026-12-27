# Dragon Quest Monsters: Joker 3 Professional, fixed English build

The 2021 English fan translation of DQM Joker 3 Professional (3DS), rebuilt with its defects fixed. You get two patches for your own copy of the Japanese game. The translation is the Joker 3 Translation Team's; this build only fixes what was broken in it.

### [⬇ Download v2.25](https://github.com/Akoi89/DQMJ3P-english-fixed/releases/latest)

<p>
  <img src="images/reactor.png" width="400" alt="The Reactor scanning a Slime Knight, with its skills and item drops in English">
  <img src="images/monster-info.png" width="400" alt="A Slime's Basic Info page, with its stats and traits in English">
</p>

## What's fixed

- **Crashes and stuck prompts.** Some hidden chests and one cutscene crashed the game, and five yes/no questions closed before you could answer.
- **Text that said the wrong thing.** Every translated line was read against the Japanese, and a few thousand were corrected.
- **Spelling and names.** Monsters, skills, items and places are called the same thing everywhere.
- **Text that didn't fit its box.** Lines no longer get chopped off partway through a word or drawn outside the box.
- **Names cut short** in menus, in the Library, on the naming keyboard and in battle. A monster's own name still stops at 11 letters.
- **Japanese that was never translated,** including menus, tips, signs and textures.

The [release notes](RELEASE_NOTES.md) say what each version changed, and [FIXES.md](FIXES.md) lists every fix in detail.

## What you need

- A modded 3DS with GodMode9 and FBI. You have both if you followed the usual modding guide.
- The Japanese game (CTR-P-BDQJ) and its Ver.1.3 update (CTR-U-BDQJ), dumped from your 3DS as **encrypted** CIAs. A [cartridge](INSTALL.md#dumping-from-a-cartridge) works too.
- A Windows PC with about 2 GB of free RAM. On Linux, follow [these steps](INSTALL.md#on-linux) instead.
- [Batch CIA 3DS Decryptor](https://gbatemp.net/download/batch-cia-3ds-decryptor.35098/download?version=35152).

> [!IMPORTANT]
> **Dump both as encrypted CIAs and decrypt them on the PC, not in GodMode9.** GodMode9's own decrypt gives you a file of the right size with different bytes in it, and the patch will refuse it. Nearly every "target window checksum mismatch" report has turned out to be this.

## <a name="applying-the-patches"></a><a name="step-by-step-if-youre-having-trouble"></a>Install

Already playing an older build? Read [Updating](#updating-from-an-older-version) first.

1. In GodMode9, dump the game and the update to CIA with **no decrypt and no trim**. If it offers Build CIA (legit) and Build CIA (standard), pick **legit**. If you already have both as **encrypted** `.cia` files, skip this step, and don't install and dump them again first. [Where to find them in GodMode9](INSTALL.md#getting-the-right-dump)
2. Copy both to your PC and check their sizes. The game must be 1,591,612,416 bytes and the update 15,725,568 bytes (right click, Properties, the Size line). If either is different, stop and see [Why a patch gets refused](INSTALL.md#why-a-patch-gets-refused).
3. Extract Batch CIA 3DS Decryptor to a new folder and put the two CIAs in it. Rename them to `game.cia` and `update.cia`.
4. Run `Batch CIA 3DS Decryptor.bat`. It takes a while on the game. You should end up with `game-decrypted.cci` and `update (Patch)-decrypted.cia`.
5. Download the patches zip, listed under Assets on the [latest release](https://github.com/Akoi89/DQMJ3P-english-fixed/releases/latest), and extract it to another new folder.
6. Copy the two decrypted files into that folder, select both, and drag them onto `apply_patches.bat`. It makes `DQMJ3P-base-fixed-0.1.0.cia` and `DQMJ3P-update-fixed-3.4.0.cia`, and the window says Done when both worked. To be sure, compare them with the [hashes](#file-sizes-and-hashes).
7. Copy both new CIAs to your SD card. With the installed game, that takes about 3.3 GB of free space.
8. Open FBI, go to SD, and install **the base first, then the update**. You need both; with only one you get a mix of old and new text.
9. Start the installed game (not the cartridge, if you have one) and look at the title menu. The box above Continue should say **EN 2.25** and the bottom right corner **base EN 2.25**. If either says something else, see [Check both went on](INSTALL.md#check-both-went-on).

Thanks to oho, who wrote the original steps out on Discord.

## <a name="why-it-usually-goes-wrong"></a>If something goes wrong

- **"Checksum mismatch", or the patch is refused:** go back to how you dumped, then see [Why a patch gets refused](INSTALL.md#why-a-patch-gets-refused). There's a script there that checks your decrypted game file.
- **The menu says 2.25 in both places but the text or names still look old:** an old [mods or Luma folder](INSTALL.md#the-text-still-looks-old) is covering the new files.

## Updating from an older version

Back up your save first, with Checkpoint or JKSM. Redo both patches on your Japanese files and install both CIAs over the old ones, the base first. **Don't delete the game first,** since that can take your save with it.

v2.25 changes the base CIA too, so don't skip it. If you made a Luma folder with an older version, delete it and build a new one. [More on updating](INSTALL.md#updating-and-backing-up-your-save)

## Other ways to install and play

- <a name="playing-on-the-cartridge-itself-luma"></a>**On the cartridge itself (Luma):** the patches install an English copy next to your cartridge. Start that copy, not the cartridge: once the English update is in, the cartridge can show a jumble of Japanese and English. If you'd rather play the cartridge, a script can build a folder that Luma3DS reads from your SD card, and the cartridge shows up in English. Nothing gets written to the cartridge. [Steps are here](INSTALL.md#playing-on-the-cartridge-itself-luma).
- <a name="on-linux"></a>**On Linux:** the patches work there too, with [these steps](INSTALL.md#on-linux).
- **Running xdelta3 yourself:** the commands are in [Patching by hand](INSTALL.md#patching-by-hand).
- **Online:** it isn't part of this patch, but [two other projects](INSTALL.md#playing-online-and-other-mods) bring a lot of it back.

## <a name="not-fixed-known"></a>Known problems

- **Long monster names get shortened.** The game keeps 11 characters of a name, and changing that would change the save format.
- **A long disc name can lose its last letters.** The game keeps 31 characters of it.
- **Names already in your save don't change.** Only monsters you get from now on use the corrected names.
- **The local wireless battle counter might look cramped.** I haven't seen it on screen yet, so a screenshot would settle it.
- **A line may run into a name or number the game fills in.** If a line reads like two things run together, tell me.

[More about each of these](RELEASE_NOTES.md#not-fixed-known)

## Testing and reports

v2.25 starts on a real 3DS and a new game begins fine. The rest of my testing was in an emulator, and [TESTING.md](TESTING.md) lists the screens nobody has checked yet. The v2.25 Luma folder for the cartridge hasn't been on a real 3DS yet either.

Found something? Note the exact text and which screen, and post it in [the reports thread](https://github.com/Akoi89/DQMJ3P-english-fixed/issues/3). Don't worry about whether it's already known, I'd much rather read the same report twice than miss one.

## <a name="what-you-get"></a>File sizes and hashes

Your Japanese files. The SHA-256 differs from one dump to the next, so only the size is listed, and a matching size alone doesn't prove the file is right.

| Source | Title ID | Version | Encrypted `.cia` | Once decrypted |
|---|---|---|---:|---:|
| Japanese base (CTR-P-BDQJ) | 00040000001ACB00 | 0.1.0 (16) | 1,591,612,416 | 1,591,599,104 (`.cci`) |
| Japanese Ver.1.3 update (CTR-U-BDQJ) | 0004000E001ACB00 | 3.4.0 (3136) | 15,725,568 | 15,725,568 (`.cia`) |

The patches, and what they should produce. The CIAs aren't distributed; the hashes let you check yours.

| File | Size | SHA-256 |
|---|---:|---|
| `DQMJ3P-base-fixed-0.1.0.cia` | 1,596,019,712 | 7e0cc8d9f7f8868dafd186633eb9e0313399873e16e7ef571aa61e41c0135255 |
| `DQMJ3P-update-fixed-3.4.0.cia` | 24,728,576 | 9c8e5e0a12f990f86f6b498263c473cd5c459111cc71fd0297b90c8124adba71 |
| `patches/DQMJ3P-base-fixed-0.1.0.xdelta` | 13,632,377 | f3ed33bc62deee4b7e47a790af6acca4c345f92453ea3a3ba69cd32dc67220c8 |
| `patches/DQMJ3P-update-fixed-3.4.0.xdelta` | 4,654,777 | b82c765daea3f7018ad1c5ca9b1a0e665ecc3204394eaa7ce59f3b7951b6adb4 |

## All the documents

- [INSTALL.md](INSTALL.md): the longer install guide, with cartridges, Linux, Luma and troubleshooting
- [RELEASE_NOTES.md](RELEASE_NOTES.md): what each version fixed
- [FIXES.md](FIXES.md): every fix in detail, grouped by what you'd notice
- [TESTING.md](TESTING.md): the test route, and what nobody has checked yet
- [BUILD_NOTES.md](BUILD_NOTES.md): the full record
- [CODE_PATCH_NOTES.md](CODE_PATCH_NOTES.md): addresses and traps, for anyone porting the code patch to another language

## Credits

The translation is the Joker 3 Translation Team's work (team lead Z6n4; the GBAtemp Joker 3 project). This rebuild starts from the 2021-05-30 Professional patch posted on the woodus.com forum, which used the team's text without their full consent, so the team is credited as the authors of every line it didn't write.

- The font fix is Lurpigi's.
- The click by click walkthrough is oho's.
- Fifteen UI textures are reused from Team Incarnus's French patch where they had already drawn English.
- A number of these fixes began as Retho's reports on Discord, including Great Godbird's name and the skill set whose name sent me back to check every other one against the official releases.

The fixes were made with Claude (Anthropic) doing the reading, measuring and scripting. Every wording decision was reviewed and every change checked against the shipped files. This rebuild only fixes what was broken; it doesn't claim the translation.
