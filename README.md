# Nonamed - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Nonamed** (Dinamic, 1986) for the MSX, a tape with a BASIC loader, a loading screen and the game in two files.

- **100 %** of the binary explained: 6,634 bytes of code and 38,689 of named data; not one byte unassigned.
- **53.7 %** of the instructions commented, 369 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The map of the castle and its eight rooms: [THE CASTLE](docs/THE-CASTLE.md). The whole game: [THE SOLUTION](docs/THE-SOLUTION.md).
- The cheat with 0, why it stops working and other finds: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the tape or running it on our own emulator.

The site: <https://antxiko.github.io/Nonamed-disassembly/>
(in Spanish: <https://antxiko.github.io/Nonamed-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `nonamed.tsx` (sha1 `f278781f...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
