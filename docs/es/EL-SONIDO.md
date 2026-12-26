# El sonido

Los MP3 salen de ejecutar el juego y sintetizar lo que escribe en el chip de sonido (`tools/sonidos.py`): no están grabados de un MSX.

| La música | |
|---|---|
| Una vuelta entera (0xADD4 de `hundra.asm`) | <audio controls src="../audio/musica.mp3"></audio> |

Suena en el menú y en el final. **Jugando hay que elegir**: la tecla 2 cambia los efectos por la música, porque las dos cosas a la vez no pueden ser (0x9878).

| Los efectos | |
|---|---|
| Tirar el arma (0xD38E) | <audio controls src="../audio/efecto_tirar.mp3"></audio> |
| Un enemigo que revienta (0xD3AF) | <audio controls src="../audio/efecto_revienta.mp3"></audio> |
| Otro que aparece (0xD354) | <audio controls src="../audio/efecto_aparece.mp3"></audio> |
| Coger un objeto (0xD3D6) | <audio controls src="../audio/efecto_coger.mp3"></audio> |
| Un paso (0xD415) | <audio controls src="../audio/efecto_pisoton.mp3"></audio> |
| Caer de muy alto (0xD36D) | <audio controls src="../audio/efecto_golpe.mp3"></audio> |
| Caer al agua (0xD321) | <audio controls src="../audio/efecto_hundirse.mp3"></audio> |
| La barra que baja, por el altavoz del teclado (0xA44A) | <audio controls src="../audio/efecto_energia.mp3"></audio> |
