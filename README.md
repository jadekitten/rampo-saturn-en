# Rampo (Sega Saturn) - English Translation Patch

**This is an AI translation (AI + MTL).**

Game: *Rampo* (江戸川乱歩), product code GS-9011, Sega Saturn, 1995, Japan, 2 discs.

This package contains binary patches and documentation only. It does not contain the game.
You need your own legally obtained copy of the original Japanese discs.

## Files in this package

| File | Purpose |
|---|---|
| `Rampo_Disc1_EN.xdelta` | xdelta3 patch for the Disc 1 BIN image |
| `Rampo_Disc2_EN.xdelta` | xdelta3 patch for the Disc 2 BIN image |
| `README.md` | This file |
| `CHECKSUMS.txt` | MD5, SHA-1, SHA-256 and byte sizes of the original and patched images and of the patches |
| `Rampo_Audio_Only_Script_EN.txt` | English companion script for the 584 audio-only spoken clips |

## What is translated

575 Sega FILM files were replaced: 302 on Disc 1 and 273 on Disc 2.

- 23 menu and system screens (new game / continue, backup memory, save and load slots, error messages, disc-swap prompts, and the other system screens). The PRESS START BUTTON screen and the SEGA logo screen were already free of Japanese text and are unchanged.
- Opening epigraph and title copyright fade-in (Disc 1 `A01.0`), which also carries English narration subtitles.
- Title screen copyright line (Disc 1 `A01.1`).
- 14 date cards.
- Items, envelopes, stamp cards and name cards.
- Puzzle-safe color-code labels (shown as Red / Blu / Yel / Grn).
- All 41 ending credits cards (Disc 1 `Z01.667` and the following credits files).
- Timed English subtitles burned into all 505 voiced videos (251 on Disc 1, 254 on Disc 2).

The original audio track of every replaced file is preserved byte-for-byte.

## What was not changed

- The original Japanese voice acting is preserved throughout. Subtitles and translated graphics are added on top of it; no audio was replaced.
- 584 audio-only spoken clips (287 on Disc 1, 297 on Disc 2) have no picture to subtitle. They are unchanged, and their English translation is in `Rampo_Audio_Only_Script_EN.txt`.
- 6 symbol / alphanumeric cipher graphics were left untouched so the puzzles stay solvable.
- 7 illegible cursive handwritten letters were left untouched. Their content is spoken in the game, so it is covered by the voiced script and subtitles.
- 15 rapid, motion-blurred street pans over tiny shop signs were left untouched.
- Textless photos, the blank notebook, and items already in English (for example POISON and STOMACH MEDICINE) needed no change.
- Game code, save data format and disc layout structure are unchanged, apart from updated ISO 9660 file locations and sizes (see notes below).

## Debug menu

Static SH-2 disassembly of `A.BIN` on both discs, together with inspection of the disc files and UI graphics, confirmed that **no hidden debug or test menu exists**. No debug Action Replay code is included, because there is nothing to enable.

## Patching instructions

The patches apply to the raw BIN images extracted from the original discs, not to CHD files.

1. Get the original discs as Redump BIN/CUE, or as CHD. Check them against `CHECKSUMS.txt`.
2. If you have CHD files, extract each one to BIN/CUE with chdman (from MAME):

   ```
   chdman extractcd -i "Rampo (Japan) (Disc 1).chd" -o disc1.cue -ob disc1.bin
   chdman extractcd -i "Rampo (Japan) (Disc 2).chd" -o disc2.cue -ob disc2.bin
   ```

   If you have Redump BIN/CUE files, use the BIN file directly. If a Redump dump is split into several BIN tracks, merge it into a single BIN first, or convert it to CHD and extract it as above.
3. Check that the extracted BIN files match the "Original Disc 1 BIN" and "Original Disc 2 BIN" hashes in `CHECKSUMS.txt`.
4. Apply the patches with xdelta3 (xdelta UI on Windows also works):

   ```
   xdelta3 -d -s disc1.bin Rampo_Disc1_EN.xdelta Rampo_Disc1_EN.bin
   xdelta3 -d -s disc2.bin Rampo_Disc2_EN.xdelta Rampo_Disc2_EN.bin
   ```

5. Check the patched BIN files against the "Patched Disc 1 EN BIN" and "Patched Disc 2 EN BIN" hashes in `CHECKSUMS.txt`.
6. Create a CUE sheet for each patched BIN, saved next to it.

   `Rampo_Disc1_EN.cue`:
   ```
   FILE "Rampo_Disc1_EN.bin" BINARY
     TRACK 01 MODE1/2352
       INDEX 01 00:00:00
     TRACK 02 AUDIO
       INDEX 00 48:23:67
       INDEX 01 48:25:67
   ```

   `Rampo_Disc2_EN.cue`:
   ```
   FILE "Rampo_Disc2_EN.bin" BINARY
     TRACK 01 MODE1/2352
       INDEX 01 00:00:00
     TRACK 02 AUDIO
       INDEX 00 61:15:24
       INDEX 01 61:17:24
   ```

   The patched discs keep the original track layout and size, so the original CUE sheets also work if you edit their FILE line to name the patched BIN.
7. Load the CUE file in a Sega Saturn emulator or burn it to a CD-R.

## Technical notes

- Both discs are a MODE1/2352 data track followed by an audio track (150-sector pregap). The patched images keep the original sector counts, so the audio track and CUE timings are unchanged, and the audio track data is byte-identical to the original.
- Many replacement videos are larger than the space the original file occupied, so files were relocated within the data track and the ISO 9660 directory records were updated. The game looks files up by name through the ISO 9660 file system, and the total data size went down, so both discs still fit their original size.
- Sector EDC/ECC was regenerated for the data track. Regenerating the unmodified original discs reproduces their sectors exactly, which confirms the error-correction code is correct.
- Every replaced Sega FILM file keeps 4-byte alignment across all STAB sample offsets/sizes and all Cinepak strips and chunks (matching the original discs for SH-2 CPU compatibility), with STAB keyframe flags matched to each frame's Cinepak strip header.

## Testing status

Verified so far:

- Headless, muted emulator boot tests in Yabause 0.9.15 (built-in HLE BIOS, software video core, offscreen framebuffer, sound disabled):
  - `Rampo_Disc1_EN.cue` booted cleanly, played the entire `A01.0` opening movie (translated English epigraph, timed English subtitles, and translated English copyright fade-in), transitioned cleanly to the `A01.1` `PRESS START BUTTON` title screen, and looped back into the attract demo without hanging.
  - `Rampo_Disc2_EN.cue` booted cleanly and displayed the translated `Please remove Disc 2 and insert Disc 1.` screen.
- `isovfy` reports no errors on the ISO 9660 file system of both patched discs.
- Every replaced file (302 on Disc 1, 273 on Disc 2) reads back from the rebuilt BIN byte-for-byte identical to the replacement file, and every untouched file (671 on Disc 1, 734 on Disc 2) reads back identical to the original.
- Every data-track sector of both patched BINs has valid regenerated MODE1/2352 EDC/ECC, and the CD-DA audio track is byte-identical to the original.
- All 575 replaced FILM files passed an `ffmpeg` decode check, byte-identical audio check, and 4-byte SH-2 Cinepak/STAB alignment check with zero errors, and all 505 subtitled videos passed a subtitle-transition ghosting check with zero breakup artifacts.
- Both `xdelta3` patches were applied back to the original BINs and verified byte-for-byte identical (`cmp`) to the patched BINs.
- Headless, muted boot tests in Mednafen 1.32.1 on Windows with the real Japanese Sega Saturn BIOS (`sega_101.bin`), software framebuffer video, sound disabled, and the expansion cart set to none (`-ss.cart none`):
  - The patches were transferred to the PC, applied with xdelta3 3.0.9 to BIN images extracted from the original CHDs, and the patched BINs matched the SHA-256 values above.
  - `Rampo_Disc1_EN.cue` booted through the BIOS startup and the SEGA license screen, played the opening movie with the English epigraph ("The waking world is a dream; only the dreams of the night are real.") and English subtitles, and reached the title screen showing `PRESS START BUTTON` with the English copyright lines "© SEGA 1995" and "© Shochiku / RAMPO Production Committee". No crash was seen.
  - `Rampo_Disc2_EN.cue` booted through the BIOS startup and the SEGA license screen and displayed the English prompt "Please remove Disc 2 and insert Disc 1.", which stayed on screen for the rest of the run. No crash was seen.
  - With Mednafen's default automatic cart setting, Disc 1 stopped at the BIOS screen "Please select the backup memory to use." because Mednafen inserted a backup-memory cartridge. That is an emulator setting, not a disc fault; the runs above used no cartridge.

Not yet tested:

- Real Sega Saturn hardware.
- Audio playback (all emulator tests were run muted).
- Gameplay past the title screen: interactive menus, in-game item/prop graphics, full playthrough, saving and loading, and swapping from Disc 1 to Disc 2. The Mednafen runs sent no controller input, so they cover only the boot sequence up to the title screen (Disc 1) and the disc-swap prompt (Disc 2).
