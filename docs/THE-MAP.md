# The map and the solution

[![the whole map](imagenes/mapa_en_peq.png)](imagenes/mapa_en.png)

*The 117 rooms; click for full size. We put it together. The enemies in the corner of each are the ones that may come out in it.*

The rooms are named by their row and column, counting from zero. You go from one to another by the edge.

## What it takes

- **The first key**, on the roof of the castle (0, 23). It opens the way into the western caves (6, 6).
- **The second key**, on a ledge outside those caves (5, 2). It opens the floor of (6, 30).
- **The three relics**: in (7, 19), below the bridges; in (6, 5), behind the first door; and in (7, 28), behind the second.
- **The figure by the tree**, in (6, 32).

The second key is within reach from the beginning, but **it will not let itself be taken without the first** (0xABEB in `hundra.asm`).

![the first key](imagenes/coge_llave_1.gif)

![the first door](imagenes/puerta_1.gif)

![the second key](imagenes/coge_llave_2.gif)

![the second door](imagenes/puerta_2.gif)

![a relic](imagenes/coge_reliquia.gif)

## The whole game

Seven minutes, **with the keys and without touching the memory**. A program found the way (`tools/ruta.py`): it arrives on the last life, so it is not the best way to play, but one that gets to the end.

To the winged heart in (7, 18), along the coast and the platforms.

![part 1](imagenes/partida_01.gif)

The relic in (7, 19).

![part 2](imagenes/partida_02.gif)

The skull in (6, 21).

![part 3](imagenes/partida_03.gif)

The **first key**, at the top of the castle.

![part 4](imagenes/partida_04.gif)

Back to the west, for the **second key**.

![part 5](imagenes/partida_05.gif)

The winged heart in (7, 5), through the open way.

![part 6](imagenes/partida_06.gif)

The relic in (6, 5).

![part 7](imagenes/partida_07.gif)

The relic in (7, 28), at the other end.

![part 8](imagenes/partida_08.gif)

The ending.

![part 9](imagenes/partida_09.gif)

## By zones

[![the west](imagenes/zona_cuevas_oeste_peq.png)](imagenes/zona_cuevas_oeste.png)

*The start and the western caves.*

[![the coast](imagenes/zona_costa_peq.png)](imagenes/zona_costa.png)

*The coast.*

[![the bridges](imagenes/zona_puentes_peq.png)](imagenes/zona_puentes.png)

![the platform](imagenes/monta_en_la_plataforma.gif)

*The bridges. Underneath, she crosses riding the platforms, which carry her from one room to the next.*

[![the castle](imagenes/zona_castillo_peq.png)](imagenes/zona_castillo.png)

*The castle.*

[![the east](imagenes/zona_este_peq.png)](imagenes/zona_este.png)

*The stone heads, the eastern cave and the ending.*

![from one to another](imagenes/cambia_de_habitacion.gif)
