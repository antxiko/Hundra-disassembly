# Secretos y fallos

Encontrados leyendo el listado y comprobados ejecutando el juego, salvo donde se dice.

## El juego se rompe a sí mismo, y trae el recambio

Para saber si hay memoria, el programa copia ahí 16 bytes suyos (0x8A65 de `hundra.asm`). El caso es que en ese sitio **ya está el primer dibujo de Hundra**, y se lo carga.

Alguien lo vio. En vez de arreglar la prueba, la cinta **trae ese dibujo otra vez al final**, y el juego lo pone en otro sitio al arrancar (0x95D9).

## El hacha no es un arma

![el hacha](../imagenes/coge_hacha.gif)

Parece un premio y es un castigo: durante unos quince segundos Hundra **no puede tirar** (0xABD6). Con el corazón roto pasa algo parecido: quita media barra y se queda ahí, esperando a que vuelvas.

## Las puertas están abiertas

![la primera puerta](../imagenes/puerta_1_cerrada_y_abierta.png)

*Arriba, cerrada; debajo, abierta. En azul, lo que es pared.*

En la cinta, los dos pasos que abren las llaves **vienen abiertos**. El juego los cierra al empezar cada partida (0x9636). Y al abrirlos no cambia el dibujo: el suelo sigue ahí, pero ya no sujeta.

![la segunda puerta](../imagenes/puerta_2_cerrada_y_abierta.png)

## La luz que baila

Mientras suena la música, **la luz de las mayúsculas del teclado se enciende y se apaga con cada nota** de la melodía (0x94DC): 440 veces por vuelta de la canción.

## Los pies son un punto

El suelo se mira en una sola casilla, debajo de un solo punto del dibujo (0x9F6E). Por eso Hundra puede quedarse de pie con casi todo el cuerpo en el aire, o caerse cuando parece que pisa.

## Una línea de menos

A todos los muñecos les falta una línea: el programa pinta las dos primeras en el mismo sitio (0x8CF8). Y el color del rótulo del menú va corrido otra línea (0x8B02).

## Cuando asoman por arriba

Si un muñeco sale por encima de la pantalla, sus líneas de arriba se escriben **en la copia del sistema del ordenador** (0x8B8B). No pasa nada porque en la vuelta siguiente se devuelve lo que había. Esto solo lo hemos leído.

## Lo que se quedó por la cinta

- Una pieza de decorado violeta, la 23, que no pone ninguna habitación.
- Un trozo que calcula en cada vuelta un dibujo para el arma **que nadie mira** (0xAD8C). Suponemos que es de una versión anterior, sin sprites.
- Una rutina de ruidos a la que esta canción no llega (0x9502).
- 122 bytes de piezas de diez habitaciones, que alguien dejó fuera poniendo antes la marca del final.

## La edición inglesa

La hemos comparado, sin jugarla. El juego es idéntico y **solo se tradujeron los letreros del fracaso y del final**: el menú sigue en español.
