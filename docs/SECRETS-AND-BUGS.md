# Secrets and bugs

Found by reading the listing and checked by running the game, except where stated.

## The game breaks itself, and brings the spare part

To find out whether there is memory, the program copies 16 bytes of its own there (0x8A65 in `hundra.asm`). The thing is that **Hundra's first drawing is already in that place**, and it gets ruined.

Somebody noticed. Instead of mending the test, the tape **carries that drawing again at the end**, and the game puts it somewhere else on starting (0x95D9).

## The axe is not a weapon

![the axe](imagenes/coge_hacha.gif)

It looks like a prize and it is a punishment: for some fifteen seconds Hundra **cannot throw** (0xABD6). Something similar happens with the broken heart: it takes half the bar and stays there, waiting for you to come back.

## The doors are open

![the first door](imagenes/puerta_1_cerrada_y_abierta.png)

*At the top, closed; below, open. In blue, what is wall.*

On the tape, the two ways the keys open **come already open**. The game closes them at the start of each game (0x9636). And opening them does not change the drawing: the floor is still there, but it no longer holds.

![the second door](imagenes/puerta_2_cerrada_y_abierta.png)

## The light that dances

While the music plays, **the keyboard's caps light goes on and off with each note** of the melody (0x94DC): 440 times per turn of the song.

## The feet are a dot

The floor is looked for in a single cell, under a single dot of the drawing (0x9F6E). That is why Hundra can stand with almost her whole body in the air, or fall when she seems to be on firm ground.

## One line short

All the characters lack a line: the program paints the first two in the same place (0x8CF8). And the colour of the menu's title is shifted by another line (0x8B02).

## When they peep out at the top

If a character goes above the screen, its top lines are written **into the copy of the computer's system** (0x8B8B). Nothing happens because on the next pass what was there is put back. This we have only read.

## Left behind on the tape

- A purple piece of scenery, number 23, that no room uses.
- A stretch that works out on each pass a drawing for the weapon **that nobody looks at** (0xAD8C). We suppose it is from an earlier version, without sprites.
- A noise routine this song never reaches (0x9502).
- 122 bytes of pieces from ten rooms, which somebody left out by putting the end mark before them.

## The English edition

We compared it, without playing it. The game is identical and **only the words of failure and of the ending were translated**: the menu is still in Spanish.
