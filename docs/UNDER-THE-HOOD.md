# Under the hood

## Rebuilding the tape

The tape is not distributed. With yours in the root as `hundra.tsx` (49,203 bytes, sha1 `63e6847bc683fbe26fd56e5cae589c9989e0441e`):

    make              # trace, listings, the tape put together byte by byte and checks
    make test         # the tests of the listing
    make test_juego   # the tests of the game (they need gcc and an MSX BIOS)
    make imagenes     # the pictures (needs PIL)
    make gif          # the game played and the GIFs
    make sonidos      # the MP3s (needs lameenc)
    make coteja       # what is drawn against what is run
    make web          # the pages, with Jekyll

`make verify` reassembles the six listings, puts the tape back together with them and compares all of it with the original.

## The figures

| | |
|---|---|
| bytes in the six listings | 48,361 |
| of which, code | 10,239 |
| and data, all named | 38,122 |
| unidentified bytes | 0 |
| instructions | 4,828 |
| commented instructions | 2,209 (45.8%) |
| routines and labels | 457 |

The pace comes from counting cycles on our emulator, at 50 Hz: it has not been compared with an MSX.

## The tape

| On the tape | Listing | What it is |
|---|---|---|
| hundra | `cargador.bas` | the loader |
| h0 | `portada.asm` | the loading screen |
| h3 and h4 | `pagina1.asm` and `monta1.asm` | the drawings and the rooms, and what takes them down to 0x4000 |
| h5 and h6 | `pagina0.asm` and `monta0.asm` | the maps and the texts, and what tucks them into the copy of the BIOS |
| h7 | `hundra.asm` | the game |

## A BIOS with the game inside

The game needs more memory than the MSX leaves free, but wants to go on using the computer's routines. The solution: **it copies the 16 K of the system into memory and puts its maps and its texts on top of a stretch it is not going to use** (0xD470 in `monta0.asm`). From there it calls the system as usual, for the keyboard or the sound, and reads its maps from next door.

## The program

| | |
|---|---|
| `principio` (0x958D) | prepares the memory and goes to the menu |
| `partida` (0x95F6) | starts a game |
| `bucle_teclado` (0x9783) | one pass, some seventeen per second |
| `vuelta` (0x99DB) | changing room, falling, colliding, moving and drawing |
| `pinta_habitacion` (0x86BC) | puts a room together |
| `mira_suelo` (0x9F50) | whether there is floor below |
| `mueve_enemigo` (0xA695) | each kind, in its own way |
| `toca_hundra` (0xAB64) | the damage and the objects |
| `toca` (0x9499) | the music |
| `int_efectos` (0x8939) | the effects |

## Rooms of three bytes

- **A room is a list of pieces**, three bytes each: which one, where and how many times it repeats (0x86EA). All 117 take 2,594 bytes.
- **The same piece can be a wall in one room and an ornament in another.** One of those three bytes says so, and it is precisely the one the keys change.
- **The enemies have no place**: the map says their class and chance does the rest.
- **The colours come from a Spectrum**, ink, paper and brightness in one byte, and are translated when the room is put together (0x88F9).
