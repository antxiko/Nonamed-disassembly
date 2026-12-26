# Under the hood

## Rebuilding the tape

The tape is not distributed. With yours in the root as `nonamed.tsx` (46,024 bytes, sha1 `f278781fb668667c99186a4207a5bd05391bc051`):

    make              # trace, listings, the tape put together byte by byte and checks
    make test         # the tests of the listing
    make test_juego   # the tests of the game (they need gcc and an MSX BIOS)
    make imagenes     # the pictures (needs PIL)
    make gif          # the games played and the GIFs
    make sonidos      # the MP3s (needs lameenc)
    make coteja       # what is drawn against what is run
    make web          # the pages, with Jekyll

`make verify` reassembles the three listings, puts the tape back together with them and compares all of it with the original.

## The figures

| | |
|---|---|
| bytes in the three listings | 45,323 |
| of which, code | 6,634 |
| and data, all named | 38,689 |
| unidentified bytes | 0 |
| instructions | 3,239 |
| commented instructions | 1,740 (53.7%) |
| routines and labels | 369 |

The pace comes from counting cycles on our emulator, with the BIOS of a Philips VG-8020: it has not been compared with an MSX. With the joystick only the menu was tried.

## The tape

Four files, all called `noname`: the loader and three binaries. The loader is two lines:

| | |
|---|---|
| `10 CLEAR13,33998!:COLOR 1,1,1` | reserves the memory and turns everything black |
| `20 BLOAD"cas:",R:GOTO 20` | loads and runs a file, and round again: at the third, the game is in |

The second file looks for RAM underneath BASIC and keeps half the game there (`traslado.asm`). The third puts it back in place and starts at 0x84D0.

## Colour is the rule

The game keeps no list of what is in the castle: **it looks at the colour of each square**. A skull is whatever has one particular colour (0x9090); a rope, whatever has bright white (0x9483), and a hole, a black floor (0x9048). That is why two squares of a column can act as a rope.

The whole map is 768 columns, each with 1 to 16 squares.

## The main routines

| | |
|---|---|
| `bucle` (0x9021) | controls, background, enemy, hero and screen |
| `mueve_heroe` (0x932F) | walking, jumping, climbing, kicking and crouching |
| `pinta_sala` (0x92A6) | the 32 columns in view |
| `mueve_enemigo` (0x5DB1) | brings it out, moves it and checks for contact |
| `dibuja` (0x9162) | a drawing with its outline |
| `espeja` (0x9270) | turns a drawing round |
| `anima` (0x909B) | what moves in the castle |
| `azar` (0x9114) | the next byte of the BIOS |
| `vuelca` (0xEA5B) | passes the working screen to the MSX's |
| `paso_de_musica` (0xE4BF) | the music |

Each pass redoes the whole screen and lasts 18 hundredths of a second: some five and a half per second.

## The memory

| Area | What is there |
|---|---|
| 0x0000-0x3FFF | the MSX BIOS, which also serves as chance |
| 0x4000-0x5AFF | the working screen |
| 0x5D8E-0x7D9F | enemies, dragon, wizard, ending, hero and squares |
| 0x84D0-0x8FFF | the menu, the controls and the letters |
| 0x9000-0x9807 | the loop and the movement |
| 0x9A70-0xAFAF | the drawings of the enemies and the door |
| 0xAFB0-0xE43B | the map |
| 0xE43E-0xE9F9 | the music |
| 0xEA3D-0xEBF1 | the MSX's own part: screen and sound |

## Made as on a Spectrum

- Everything is drawn at 0x4000, with the Spectrum's order of lines and colours, and a routine passes it to the MSX screen (0xEB7B).
- There are three unused Spectrum sound routines; one calls its ROM (0x665F).
- The notes still carry the length that ROM asked for.

The loading screen program and the routine that passes the screen are the same as in another game from the house, Highway Encounter.
