# Por dentro

## Rehacer la cinta

La cinta no se distribuye. Con la tuya en la raíz como `hundra.tsx` (49.203 bytes, sha1 `63e6847bc683fbe26fd56e5cae589c9989e0441e`):

    make              # trazado, listados, la cinta montada byte a byte y comprobaciones
    make test         # las pruebas del listado
    make test_juego   # las pruebas del juego (necesitan gcc y una BIOS de MSX)
    make imagenes     # las imágenes (necesita PIL)
    make gif          # la partida y los GIF
    make sonidos      # los MP3 (necesita lameenc)
    make coteja       # lo dibujado contra lo ejecutado
    make web          # las páginas, con Jekyll

`make verify` reensambla los seis listados, vuelve a montar la cinta con ellos y la compara entera con la original.

## Las cifras

| | |
|---|---|
| bytes en los seis listados | 48.361 |
| de ellos, código | 10.239 |
| y datos, con nombre | 38.122 |
| bytes sin identificar | 0 |
| instrucciones | 4.828 |
| instrucciones comentadas | 2.209 (45,8 %) |
| rutinas y etiquetas | 457 |

El ritmo sale de contar ciclos en nuestro emulador, a 50 Hz: no está comparado con un MSX.

## La cinta

| En la cinta | Listado | Qué es |
|---|---|---|
| hundra | `cargador.bas` | el cargador |
| h0 | `portada.asm` | la pantalla de carga |
| h3 y h4 | `pagina1.asm` y `monta1.asm` | los dibujos y las habitaciones, y quien los baja a 0x4000 |
| h5 y h6 | `pagina0.asm` y `monta0.asm` | los mapas y los textos, y quien los mete en la copia de la BIOS |
| h7 | `hundra.asm` | el juego |

## Una BIOS con el juego dentro

El juego necesita más memoria de la que deja libre el MSX, pero quiere seguir usando las rutinas del ordenador. La solución: **copia los 16 K del sistema a la memoria y mete sus mapas y sus textos encima de un trozo que no va a usar** (0xD470 de `monta0.asm`). Desde ahí llama al sistema como siempre, para el teclado o el sonido, y lee sus mapas de al lado.

## El programa

| | |
|---|---|
| `principio` (0x958D) | prepara la memoria y va al menú |
| `partida` (0x95F6) | empieza una partida |
| `bucle_teclado` (0x9783) | una vuelta, unas diecisiete por segundo |
| `vuelta` (0x99DB) | cambiar de habitación, caer, chocar, mover y dibujar |
| `pinta_habitacion` (0x86BC) | monta una habitación |
| `mira_suelo` (0x9F50) | si hay suelo debajo |
| `mueve_enemigo` (0xA695) | cada tipo, a su manera |
| `toca_hundra` (0xAB64) | el daño y los objetos |
| `toca` (0x9499) | la música |
| `int_efectos` (0x8939) | los efectos |

## Habitaciones de tres bytes

- **Una habitación es una lista de piezas**, tres bytes cada una: cuál, dónde y cuántas veces se repite (0x86EA). Las 117 ocupan 2.594 bytes.
- **La misma pieza puede ser pared en una habitación y adorno en otra.** Lo dice uno de esos tres bytes, y es justo el que cambian las llaves.
- **Los enemigos no tienen sitio**: el mapa dice su clase y el resto lo pone el azar.
- **Los colores vienen de un Spectrum**, tinta, papel y brillo en un byte, y se traducen al montar la habitación (0x88F9).
