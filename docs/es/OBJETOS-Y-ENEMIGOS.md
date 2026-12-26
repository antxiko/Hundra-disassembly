# Objetos y enemigos

## Los objetos

![los ocho objetos](../imagenes/dibujos_objetos.png)

*En el orden de la tabla. El juego no les pone nombre: son nuestros.*

| | Qué hace | Dónde |
|---|---|---|
| Calavera | unos quince segundos sin que nada la hiera; del agua no la salva | (3, 4), (6, 21), (7, 29) |
| Corazón con alas | llena la barra | (7, 5), (7, 18) |
| **Hacha** | **la desarma**: unos quince segundos sin poder tirar | (6, 22), (6, 27) |
| Racimo | la próxima caída al agua no cuesta una vida | (6, 8), (6, 31), (7, 13) |
| Segunda llave | abre el suelo de la (6, 30) | (5, 2) |
| Primera llave | abre la entrada de la (6, 6) | (0, 23) |
| Reliquia | hacen falta las tres | (6, 5), (7, 19), (7, 28) |
| **Corazón roto** | **es una trampa**: quita media barra, y no desaparece | (2, 22), (4, 3), (4, 21), (6, 11) |

![la calavera](../imagenes/coge_calavera.gif)

![el corazón con alas](../imagenes/coge_corazon_con_alas.gif)

![el hacha](../imagenes/coge_hacha.gif)

![el racimo](../imagenes/coge_racimo.gif)

*El racimo, y una caída al agua que no cuesta nada.*

![el corazón roto](../imagenes/coge_corazon_roto.gif)

**Al coger un objeto, en su sitio aparece un enemigo** (0xAC30 de `hundra.asm`).

## Los enemigos

![los diez tipos](../imagenes/dibujos_enemigos.png)

*Uno por fila, del 0 al 9.*

El mapa solo dice de qué clase son; cuál sale, **se sortea cada vez que se entra** (0xA7B4). Al reventar uno sale otro en su sitio: no se acaban nunca.

| Dónde | Tipos |
|---|---|
| Al aire libre | 2, 5, 7 y 8 |
| Debajo de los puentes | 0, la plataforma, y 1, los peces |
| El castillo | 4 y 6 |
| Las cuevas | 3 y 9 |

![los peces y la plataforma](../imagenes/enemigo_tipo_1_y_plataforma.gif)

*La plataforma cuenta como un enemigo más, pero no hace daño.*

![tipo 2](../imagenes/enemigo_tipo_2.gif)

![tipo 3](../imagenes/enemigo_tipo_3.gif)

![tipo 4](../imagenes/enemigo_tipo_4.gif)

![tipo 5](../imagenes/enemigo_tipo_5.gif)

![tipo 6](../imagenes/enemigo_tipo_6.gif)

![tipo 7](../imagenes/enemigo_tipo_7.gif)

![tipo 8](../imagenes/enemigo_tipo_8.gif)

![tipo 9](../imagenes/enemigo_tipo_9.gif)

*Del 2 al 9, en orden.*

Los tipos 7 y 8 van en línea recta haciendo ondas. De los demás, el primero de los tres hace lo mismo y **los otros dos la persiguen**, uno más deprisa que otro.
