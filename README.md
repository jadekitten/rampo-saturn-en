# Rampo (Sega Saturn): English translation (v1.2)

English fan translation patch for **Rampo** (Sega, Saturn, 1995, `GS-9011`, 2 discs), a mystery adventure told through filmed scenes, in which you play the writer Edogawa Rampo.

**This is an AI translation.** It was made with Claude and has not been checked by a human translator.

There are no game files here: you need your own copy of the Japanese discs.

| | | |
|---|---|---|
| ![Title screen](screenshots/title.png) | ![Opening](screenshots/intro.png) | ![Speech with subtitles](screenshots/subtitle.png) |
| ![Town shop signs](screenshots/town.png) | ![Card](screenshots/card.png) | ![Letter](screenshots/letter.png) |

**[Download the patch](https://github.com/jadekitten/rampo-saturn-en/releases/latest)**

## What is translated
- **Videos:** English subtitles in all 505 videos with speech, plus the opening, date cards and ending credits.
- **Speech without a video:** 579 sound-only clips now have timed subtitles, drawn by a small routine added to the game.
- **Pictures:** save and load screens, letters, notes, keys, film can labels and the town's shop signs.
- **Puzzles:** those that needed Japanese are remade in English. The pink note's number code uses 1=A, 2=E, 3=I, 4=O, 5=U, and the symbol chart has its answer written beside it.

## New in v1.2
- Fixed a freeze near the end of disc 1, during the talk with Osei: the picture stopped while the music kept playing. The same fault could also happen at other points on both discs, when a subtitle ended at the same moment as its voice clip.
- Only disc 1 has changed. Disc 2 is the same as in v1.1, so if you already have it you only need to patch disc 1 again, from the Japanese disc.

## New in v1.1
- Subtitles for the sound-only speech, which v1.0.0 left unsubtitled.
- Shop signs, letters, the pink number note and other pictures that were still in Japanese.
- Corrected labels, address and lines, and full text for the save and load prompts.

`Rampo_Audio_Only_Script_EN.txt` is the companion script from v1.0.0. It is no longer needed to play, and its wording differs from the subtitles.

## Known limits
- The sound-only speech was translated from an automatic transcript, so some lines may be misheard. A few screams and sounds have no text.
- Readings of the family names on the shop signs are best guesses.
- A few small signs, notices and a curtain in the town are too blurred in the original to read, so they are unchanged.

## Applying the patch
You need the Japanese discs as `.cue` and `.bin` files: one `.bin` per disc, or one per track. If yours are `.chd`, unpack them first with `chdman extractcd -i "disc.chd" -o "disc.cue" -ob "disc.bin"`.

1. Unpack the zip from the [latest release](https://github.com/jadekitten/rampo-saturn-en/releases/latest).
2. Put `xdelta3.exe` ([download](https://github.com/jmacd/xdelta-gpl/releases), version 3.1.0) next to `apply.ps1`.
3. In that folder, run this with the folder that holds your Japanese discs:

```powershell
powershell -ExecutionPolicy Bypass -File apply.ps1 -Source "D:\games\Rampo"
```

It checks the files before and after and does not change your originals. The English discs appear in the `English` folder; start with `Rampo_Disc1_EN.cue`.

**Use both English discs together.** Disc 1 holds the subtitles for disc 2's sound-only speech.

**By hand** (one `.bin` per disc; if yours has one per track, join them in order first):

```sh
xdelta3 -d -B 700000000 -s "Rampo disc 1 (Japanese).bin" Rampo-EN-v1.2-Disc1.xdelta Rampo_Disc1_EN.bin
xdelta3 -d -B 700000000 -s "Rampo disc 2 (Japanese).bin" Rampo-EN-v1.2-Disc2.xdelta Rampo_Disc2_EN.bin
```

### Checksums (SHA-256, one `.bin` per disc)
| Disc | Size | Japanese | English |
|---|---|---|---|
| 1 | 514010784 | `7ef358c20dbf9582e767bd534b7e56287852248720193dbff291947a56731689` | `82f96006bd7132592d610b548dd1860600f7f938a760d51825cfcd01cf280e61` |
| 2 | 650090448 | `565bc8448cf1e396f62dfdbb4348454e0d5606c54d0bcc90a1136a98078f40b6` | `9645e864a56c5081f5c2244293a6f53884b745e3ba372a688035c6625f32edaa` |

## Debug menu and codes
None was found in this game, so there are no codes.

## Testing
Checked in the MAME Saturn emulator: both discs start, the opening of the game plays with subtitles, a selection of the new pictures and sound-only clips from both discs was shown inside the game, and the end of disc 1 plays through to the save screen. Every file on both patched discs was compared with what it should be.

The freeze was reproduced and its fix checked in Mednafen, with the scene itself and with all 153 sound-only lines that have the same timing.

**Not tested:** a complete game, changing discs during play, saves made with v1.1, a real Saturn, and other emulators.
