# Hundra - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Hundra** (Zeus y Dinamic, 1988) para MSX, una cinta con la pantalla de carga, los datos y el juego.

- **100 %** del binario explicado: 10.239 bytes de código y 38.122 de datos con nombre; ni un byte sin asignar.
- **45,8 %** de las instrucciones comentadas, 457 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Las 117 habitaciones y la partida entera: [EL MAPA](docs/es/EL-MAPA.md). Qué hace cada cosa: [OBJETOS Y ENEMIGOS](docs/es/OBJETOS-Y-ENEMIGOS.md).
- El dibujo que el juego rompe y repone, el hacha que desarma y otros hallazgos: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Cada imagen y cada sonido sale de leer la cinta o de ejecutarla en nuestro propio emulador.

La web: <https://antxiko.github.io/Hundra-disassembly/es/>
(en inglés: <https://antxiko.github.io/Hundra-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `hundra.tsx` (sha1 `63e6847b...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
