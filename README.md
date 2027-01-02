# Dragon Quest Monsters: Joker 3 Professional - English Patch

This is an updated version of the 2021 English fan translation of Dragon Quest Monsters: Joker 3 Professional for the Nintendo 3DS. Many of the recent fixes came from player reports.

It fixes a cutscene crash and five broken prompts, two of which locked you out of the later Speed Road races. It also restores wild monsters' names in battle, corrects thousands of translation errors, translates text that was still in Japanese and lets the Nochoros say "cho" again.

The original English translation is the work of the Joker 3 Translation Team. You'll need your own copy of the Japanese game and its Ver.1.3 update. The download has a patch for each.

**[Download v2.25](https://github.com/Akoi89/DQMJ3P-english-fixed/releases/latest)** | [Installation](#applying-the-patches) | [Changelog](RELEASE_NOTES.md) | [Report a bug](https://github.com/Akoi89/DQMJ3P-english-fixed/issues/3)

<p>
  <img src="images/title.png" width="400" alt="The Dragon Quest Monsters Joker 3 Professional title screen">
  <img src="images/dialogue.png" width="400" alt="A green Fondude at a market stall in Wood Park explaining how fusing two Rainbow Fromages mixes their colors, in English">
  <img src="images/battle.png" width="400" alt="A wild Slime at the start of a battle in Silent Meadows">
  <img src="images/reactor.png" width="400" alt="The Reactor scanning a Slime Knight, with its skills and item drops in English">
</p>

## Before and after

<table>
  <tr><th>2021 patch</th><th>This version</th></tr>
  <tr><td colspan="2">Missing monster names and untranslated battle text</td></tr>
  <tr>
    <td><img src="images/battle-2021.png" width="400" alt="Two wild Halberdsaurs labelled only A and B, with the round counter and battle speed in Japanese"></td>
    <td><img src="images/battle-now.png" width="400" alt="The same battle with the monsters labelled Halberdsa A and Halberdsa B, and the round counter and battle speed in English"></td>
  </tr>
  <tr><td colspan="2">Overlapping resistance values</td></tr>
  <tr>
    <td><img src="images/resistances-2021.png" width="400" alt="A Resistances page where words like Normal and Nullify wrap and overlap"></td>
    <td><img src="images/resistances-now.png" width="400" alt="The same page with each resistance on one line"></td>
  </tr>
  <tr><td colspan="2">Words split across two lines</td></tr>
  <tr>
    <td><img src="images/ability-2021.png" width="400" alt="An ability description that splits the word Deals across two lines, with Japanese under the monster list"></td>
    <td><img src="images/ability-now.png" width="400" alt="The same description with whole words on each line, and etc. under the monster list"></td>
  </tr>
  <tr><td colspan="2">Item names cut short</td></tr>
  <tr>
    <td><img src="images/item-names-2021.png" width="320" alt="A material list with names such as Beast's Leathe and Werebeast Leat"></td>
    <td><img src="images/item-names-now.png" width="320" alt="The same list with the full item names"></td>
  </tr>
  <tr><td colspan="2">Missing kanji keys</td></tr>
  <tr>
    <td><img src="images/keyboard-2021.png" width="320" alt="A kanji keyboard page where the letters of the word Round take up five keys"></td>
    <td><img src="images/keyboard-now.png" width="320" alt="The same page with every kanji in place"></td>
  </tr>
</table>

When two of the same monster appear, the game shortens the name to fit the letter after it.

## <a name="whats-fixed"></a>Changes from the 2021 English patch

### Bug fixes

- Fixed a crash in the cutscene after the Break Archdemon boss at The Core.
- Fixed five yes/no prompts that closed before you could answer. Two of them blocked the later Speed Road races.
- Restored missing names in battle. 408 of the 880 monster species showed no name at all.
- Restored the kanji page of the in-game keyboard, where English words had replaced some of the keys. You need it for codes with Japanese characters. I haven't tested a real code yet.

### Translation fixes

- Corrected a few thousand mistranslations after comparing the English text with the Japanese. For example, Sizz spells were described as Fire damage when they deal Light, and a hint described three doors with a key each when there's one door that needs all three keys.
- Corrected messages that said the opposite of the Japanese, such as a warning not to turn the system on while it was writing to the SD card.
- Made monster, skill, item and place names consistent across dialogue, menus and the Library.
- Translated leftover Japanese in dialogue, menus, signs and textures, and the racer names in the Great Riders Cup.
- Brought character dialogue closer to the Japanese. The Nochoros end their sentences with "cho", Chomach is always in a hurry, and Toto talks like an old gang boss.

### Display fixes

- Fixed text that ran outside its box or was cut off in the middle of a word.
- Fixed item, skill and monster names that were cut short in menus and the Library.
- The rename keyboard accepts 11 characters instead of 8, so fewer default monster names get cut short.

The [full list of fixes](FIXES.md) goes into more detail, and the [changelog](RELEASE_NOTES.md) covers each release.

## <a name="what-you-need"></a>Requirements

- A modded 3DS with GodMode9 and FBI. You have both if you followed the usual modding guide.
- The Japanese game (CTR-P-BDQJ) and its Ver.1.3 update (CTR-U-BDQJ), dumped from your 3DS as **encrypted** CIAs. A [cartridge](INSTALL.md#dumping-from-a-cartridge) works too.
- A Windows PC with about 2 GB of free RAM and at least 7 GB of free disk space. On Linux, follow [these steps](INSTALL.md#on-linux) instead.
- [Batch CIA 3DS Decryptor](https://gbatemp.net/download/batch-cia-3ds-decryptor.35098/download?version=35152).

> [!IMPORTANT]
> **Dump both as encrypted CIAs and decrypt them on the PC, not in GodMode9.** GodMode9's own decrypt gives you a file of the right size with different bytes in it, and the patch will refuse it. Nearly every "target window checksum mismatch" report has turned out to be this.

## <a name="install"></a><a name="applying-the-patches"></a><a name="step-by-step-if-youre-having-trouble"></a>Installation

Already playing an older version? Read [Updating](#updating-from-an-older-version) first.

1. In GodMode9, dump the game and the update to CIA with **no decrypt and no trim**. If it offers Build CIA (legit) and Build CIA (standard), pick **legit**. If you already have both as **encrypted** `.cia` files, skip this step, and don't install and dump them again first. [Where to find them in GodMode9](INSTALL.md#getting-the-right-dump)
2. Copy both to your PC and check their sizes. The game must be 1,591,612,416 bytes and the update 15,725,568 bytes (right click, Properties, the Size line). If either is different, stop and see [Why a patch gets refused](INSTALL.md#why-a-patch-gets-refused).
3. Extract Batch CIA 3DS Decryptor to a new folder with a short path, like `C:\dqm`, and put the two CIAs in it. Rename them to `game.cia` and `update.cia`.
4. Run `Batch CIA 3DS Decryptor.bat`. It takes a while on the game. You should end up with `game-decrypted.cci` and `update (Patch)-decrypted.cia`.
5. Download `DQMJ3P-english-fixed-patches-v2.25.zip`, listed under Assets on the [latest release](https://github.com/Akoi89/DQMJ3P-english-fixed/releases/latest), and extract it to another new folder with a short path, like `C:\dqm-patch`.
6. Copy the two decrypted files into that folder, select both, and drag them onto `apply_patches.bat`. It makes `DQMJ3P-base-fixed-0.1.0.cia` and `DQMJ3P-update-fixed-3.4.0.cia`, and the window says Done when both worked. To be sure, compare them with the [hashes](#file-sizes-and-hashes).
7. Copy both new CIAs to your SD card. With the installed game, that takes about 3.3 GB of free space.
8. Open FBI, go to SD, and install **the base first, then the update**. You need both; with only one you get a mix of old and new text.
9. Start the installed game (not the cartridge, if you have one) and look at the title menu. The box above Continue should say **EN 2.25** and the bottom right corner **base EN 2.25**. If either says something else, see [Verify both patches are installed](INSTALL.md#check-both-went-on).

Thanks to oho, who wrote the original steps out on Discord.

## <a name="why-it-usually-goes-wrong"></a><a name="if-something-goes-wrong"></a>Troubleshooting

- **"Checksum mismatch", or the patch is refused:** go back to how you dumped, then see [Why a patch gets refused](INSTALL.md#why-a-patch-gets-refused). There's a script there that checks your decrypted game file.
- **"File open failed":** the patcher can't find a file, usually because its folders and name add up to more than about 260 characters. Move everything to a folder with a short path, like `C:\dqm-patch`, and run it again. If it still fails, check that no file is missing. The window also tells you to check your dump, but you can ignore that for this error.
- **The menu says 2.25 in both places but the text or names still look old:** an old [mods or Luma folder](INSTALL.md#the-text-still-looks-old) is covering the new files.

The [installation guide](INSTALL.md) has the rest. If you're stuck, open an [issue](https://github.com/Akoi89/DQMJ3P-english-fixed/issues) and tell me where your files came from and what the window or FBI said.

## Updating from an older version

Back up your save first, with Checkpoint or JKSM. Redo both patches on your Japanese files and install both CIAs over the old ones, the base first. **Don't delete the game first,** since that can take your save with it.

v2.25 changes the base CIA too, so don't skip it. If you made a Luma folder with an older version, delete it and build a new one. [More on updating](INSTALL.md#updating-and-backing-up-your-save)

## Other ways to install and play

- <a name="playing-on-the-cartridge-itself-luma"></a>**Cartridge with Luma3DS:** the patches install an English copy next to your cartridge. Start that copy, not the cartridge, because the cartridge can show a mix of Japanese and English once the English update is installed. If you'd rather play from the cartridge, a script (`DQMJ3P_luma_pack.ps1`) can build a folder that Luma3DS loads from your SD card. Nothing gets written to the cartridge. [Steps are here](INSTALL.md#playing-on-the-cartridge-itself-luma).
- <a name="on-linux"></a>**Linux:** the patches work there too, with [these steps](INSTALL.md#on-linux).
- **Azahar emulator:** install the same two CIAs, the base first.
- **Running xdelta3 yourself:** the commands are in [Patching by hand](INSTALL.md#patching-by-hand).
- **Online features:** these aren't part of this patch, but [two other projects](INSTALL.md#playing-online-and-other-mods) bring a lot of them back.

## <a name="not-fixed-known"></a><a name="known-problems"></a>Known issues

- **Long monster names get shortened.** The game keeps 11 characters of a name, and changing that would change the save format.
- **Long disc names can lose their last letters.** The game keeps 31 characters.
- **Monsters already in your save keep their old names.** Only monsters you get from now on use the corrected ones.
- **The local wireless battle counter might look cramped.** I haven't seen it on screen yet, so a screenshot would help.
- **Some lines may still run into a name or number the game fills in.** If you see one, please report it.

[More about each of these](RELEASE_NOTES.md#not-fixed-known)

## <a name="testing-and-reports"></a>Testing

I've tested v2.25 on an original 3DS and confirmed that it boots and starts a new game. I haven't loaded an existing save or played further on hardware yet.

In an emulator, I checked around 300 dialogue boxes, along with various menus, a battle and the Library. Most of the other text changes were only checked in the game files.

I haven't completed a full playthrough of v2.25. Its Luma folder for the cartridge is also untested on a real 3DS, and so is typing in a Japanese code. [TESTING.md](TESTING.md) lists the screens that still need checking.

If you find a bug or a translation mistake, please post it in [the reports thread](https://github.com/Akoi89/DQMJ3P-english-fixed/issues/3) with the exact text and where you saw it. Screenshots are always helpful. It's fine if someone has already reported it. I'd rather read the same report twice than miss one.

## <a name="what-you-get"></a>File sizes and hashes

These are the Japanese files you start from. The SHA-256 differs from one dump to the next, so only the size is listed, and a matching size alone doesn't prove the file is right.

| Source | Title ID | Version | Encrypted `.cia` | Once decrypted |
|---|---|---|---:|---:|
| Japanese base (CTR-P-BDQJ) | 00040000001ACB00 | 0.1.0 (16) | 1,591,612,416 | 1,591,599,104 (`.cci`) |
| Japanese Ver.1.3 update (CTR-U-BDQJ) | 0004000E001ACB00 | 3.4.0 (3136) | 15,725,568 | 15,725,568 (`.cia`) |

These are the patches and the CIAs they should produce. The CIAs aren't distributed; the hashes let you check yours.

| File | Size | SHA-256 |
|---|---:|---|
| `DQMJ3P-base-fixed-0.1.0.cia` | 1,596,019,712 | 7e0cc8d9f7f8868dafd186633eb9e0313399873e16e7ef571aa61e41c0135255 |
| `DQMJ3P-update-fixed-3.4.0.cia` | 24,728,576 | 9c8e5e0a12f990f86f6b498263c473cd5c459111cc71fd0297b90c8124adba71 |
| `patches/DQMJ3P-base-fixed-0.1.0.xdelta` | 13,632,377 | f3ed33bc62deee4b7e47a790af6acca4c345f92453ea3a3ba69cd32dc67220c8 |
| `patches/DQMJ3P-update-fixed-3.4.0.xdelta` | 4,654,777 | b82c765daea3f7018ad1c5ca9b1a0e665ecc3204394eaa7ce59f3b7951b6adb4 |

## <a name="all-the-documents"></a>Documentation

- [INSTALL.md](INSTALL.md): the full installation guide, with cartridges, Linux, Luma and troubleshooting
- [RELEASE_NOTES.md](RELEASE_NOTES.md): the changelog
- [FIXES.md](FIXES.md): the full list of fixes
- [TESTING.md](TESTING.md): what to check in the game, and which areas are still untested
- [BUILD_NOTES.md](BUILD_NOTES.md): the technical record of every version
- [CODE_PATCH_NOTES.md](CODE_PATCH_NOTES.md): addresses and notes for anyone porting the code patch to another language

## Credits

The original English translation is the work of the Joker 3 Translation Team, led by Z6n4 (the GBAtemp Joker 3 project). This version is based on the Professional patch posted on the woodus.com forum on 30 May 2021, which used the team's text without their full consent. Full credit for the original translation, including every line this version hasn't changed, belongs to the team.

- **Updated version:** Akoi89
- **Font fix:** Lurpigi
- **Original installation steps:** oho
- **Textures:** Fifteen UI textures are reused from Team Incarnus's French patch where they had already drawn English.
- **Cartridge testing:** Specter_Six
- **Bug reports:** are-gar, Bothenheim, famicom, GoblinGuide, hawkEyeDguY, isanthraxbayad, ProgramerGamer and everyone else who sent one in.

A number of these fixes began as Retho's reports on Discord, including Great Godbird's name and the skill set whose name sent me back to check every other one against the official releases.

### AI assistance

I used Claude Code to develop the patching tools, compare the English script with the Japanese, translate and rewrite lines, measure text against its boxes and run emulator tests. Gemini gave second opinions on wording, and GPT and Copilot on some of the names. I directed the work and approved each release. No Japanese speaker has reviewed the changed text, so corrections are welcome.

This is a free, unofficial fan project. It isn't affiliated with or endorsed by Square Enix or Nintendo, and the game itself isn't included. Dragon Quest is a trademark of Square Enix.
