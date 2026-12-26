# El mapa y la solución

[![el mapa entero](../imagenes/mapa_peq.png)](../imagenes/mapa.png)

*Las 117 habitaciones; al pinchar, a tamaño real. El montaje es nuestro. Los enemigos de la esquina de cada una son los que pueden salir en ella.*

Las habitaciones se nombran con su fila y su columna, contando desde el cero. Se pasa de una a otra por el borde.

## Lo que hace falta

- **La primera llave**, en la azotea del castillo (0, 23). Abre la entrada a las cuevas del oeste (6, 6).
- **La segunda llave**, en una repisa por fuera de esas cuevas (5, 2). Abre el suelo de la (6, 30).
- **Las tres reliquias**: en la (7, 19), por debajo de los puentes; en la (6, 5), detrás de la primera puerta; y en la (7, 28), detrás de la segunda.
- **La figura del árbol**, en la (6, 32).

La segunda llave está a mano desde el principio, pero **no se deja coger sin la primera** (0xABEB de `hundra.asm`).

![la primera llave](../imagenes/coge_llave_1.gif)

![la primera puerta](../imagenes/puerta_1.gif)

![la segunda llave](../imagenes/coge_llave_2.gif)

![la segunda puerta](../imagenes/puerta_2.gif)

![una reliquia](../imagenes/coge_reliquia.gif)

## La partida entera

Siete minutos, **con las teclas y sin tocar la memoria**. El camino lo ha buscado un programa (`tools/ruta.py`): llega con la última vida, así que no es la mejor manera de jugar, sino una que acaba.

Hasta el corazón con alas de la (7, 18), por la costa y las plataformas.

![parte 1](../imagenes/partida_01.gif)

La reliquia de la (7, 19).

![parte 2](../imagenes/partida_02.gif)

La calavera de la (6, 21).

![parte 3](../imagenes/partida_03.gif)

La **primera llave**, en lo alto del castillo.

![parte 4](../imagenes/partida_04.gif)

De vuelta al oeste, a por la **segunda llave**.

![parte 5](../imagenes/partida_05.gif)

El corazón con alas de la (7, 5), por el paso abierto.

![parte 6](../imagenes/partida_06.gif)

La reliquia de la (6, 5).

![parte 7](../imagenes/partida_07.gif)

La reliquia de la (7, 28), en la otra punta.

![parte 8](../imagenes/partida_08.gif)

El final.

![parte 9](../imagenes/partida_09.gif)

## Por zonas

[![el oeste](../imagenes/zona_cuevas_oeste_peq.png)](../imagenes/zona_cuevas_oeste.png)

*La salida y las cuevas del oeste.*

[![la costa](../imagenes/zona_costa_peq.png)](../imagenes/zona_costa.png)

*La costa.*

[![los puentes](../imagenes/zona_puentes_peq.png)](../imagenes/zona_puentes.png)

![la plataforma](../imagenes/monta_en_la_plataforma.gif)

*Los puentes. Por debajo se cruza montada en las plataformas, que la llevan de una habitación a otra.*

[![el castillo](../imagenes/zona_castillo_peq.png)](../imagenes/zona_castillo.png)

*El castillo.*

[![el este](../imagenes/zona_este_peq.png)](../imagenes/zona_este.png)

*Las cabezas de piedra, la cueva del este y el final.*

![de una a otra](../imagenes/cambia_de_habitacion.gif)
