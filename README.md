# Hundra - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Hundra** (Zeus y Dinamic, 1988) for the MSX, a tape with the loading screen, the data and the game.

- **100 %** of the binary explained: 10,239 bytes of code and 38,122 of named data; not one byte unassigned.
- **45.8 %** of the instructions commented, 457 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The 117 rooms and the whole game: [THE MAP](docs/THE-MAP.md). What each thing does: [OBJECTS AND ENEMIES](docs/OBJECTS-AND-ENEMIES.md).
- The drawing the game breaks and replaces, the axe that disarms and other finds: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the tape or running it on our own emulator.

The site: <https://antxiko.github.io/Hundra-disassembly/>
(in Spanish: <https://antxiko.github.io/Hundra-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `hundra.tsx` (sha1 `63e6847b...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
