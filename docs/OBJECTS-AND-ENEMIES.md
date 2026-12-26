# Objects and enemies

## The objects

![the eight objects](imagenes/dibujos_objetos.png)

*In the order of the table. The game does not name them: the names are ours.*

| | What it does | Where |
|---|---|---|
| Skull | some fifteen seconds with nothing able to hurt her; it does not save her from the water | (3, 4), (6, 21), (7, 29) |
| Winged heart | fills the bar | (7, 5), (7, 18) |
| **Axe** | **it disarms her**: some fifteen seconds unable to throw | (6, 22), (6, 27) |
| Bunch of grapes | the next fall into the water does not cost a life | (6, 8), (6, 31), (7, 13) |
| Second key | opens the floor of (6, 30) | (5, 2) |
| First key | opens the way in at (6, 6) | (0, 23) |
| Relic | all three are needed | (6, 5), (7, 19), (7, 28) |
| **Broken heart** | **it is a trap**: takes half the bar, and does not go away | (2, 22), (4, 3), (4, 21), (6, 11) |

![the skull](imagenes/coge_calavera.gif)

![the winged heart](imagenes/coge_corazon_con_alas.gif)

![the axe](imagenes/coge_hacha.gif)

![the grapes](imagenes/coge_racimo.gif)

*The grapes, and a fall into the water that costs nothing.*

![the broken heart](imagenes/coge_corazon_roto.gif)

**When you pick up an object, an enemy appears in its place** (0xAC30 in `hundra.asm`).

## The enemies

![the ten kinds](imagenes/dibujos_enemigos.png)

*One per row, from 0 to 9.*

The map only says what class they are; which one comes out **is drawn by lot every time you go in** (0xA7B4). When one bursts another takes its place: they never run out.

| Where | Kinds |
|---|---|
| In the open air | 2, 5, 7 and 8 |
| Under the bridges | 0, the platform, and 1, the fish |
| The castle | 4 and 6 |
| The caves | 3 and 9 |

![the fish and the platform](imagenes/enemigo_tipo_1_y_plataforma.gif)

*The platform counts as one more enemy, but does no harm.*

![kind 2](imagenes/enemigo_tipo_2.gif)

![kind 3](imagenes/enemigo_tipo_3.gif)

![kind 4](imagenes/enemigo_tipo_4.gif)

![kind 5](imagenes/enemigo_tipo_5.gif)

![kind 6](imagenes/enemigo_tipo_6.gif)

![kind 7](imagenes/enemigo_tipo_7.gif)

![kind 8](imagenes/enemigo_tipo_8.gif)

![kind 9](imagenes/enemigo_tipo_9.gif)

*From 2 to 9, in order.*

Kinds 7 and 8 go in a straight line, bobbing. Of the rest, the first of the three does the same and **the other two chase her**, one faster than the other.
