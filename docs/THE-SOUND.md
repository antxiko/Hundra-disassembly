# The sound

The MP3s come from running the game and synthesising what it writes to the sound chip (`tools/sonidos.py`): they are not recorded from an MSX.

| The music | |
|---|---|
| One whole turn (0xADD4 in `hundra.asm`) | <audio controls src="audio/musica.mp3"></audio> |

It plays on the menu and at the ending. **While playing you have to choose**: key 2 swaps the effects for the music, because both at once is not possible (0x9878).

| The effects | |
|---|---|
| Throwing the weapon (0xD38E) | <audio controls src="audio/efecto_tirar.mp3"></audio> |
| An enemy bursting (0xD3AF) | <audio controls src="audio/efecto_revienta.mp3"></audio> |
| Another appearing (0xD354) | <audio controls src="audio/efecto_aparece.mp3"></audio> |
| Picking up an object (0xD3D6) | <audio controls src="audio/efecto_coger.mp3"></audio> |
| A footstep (0xD415) | <audio controls src="audio/efecto_pisoton.mp3"></audio> |
| Falling from very high (0xD36D) | <audio controls src="audio/efecto_golpe.mp3"></audio> |
| Falling into the water (0xD321) | <audio controls src="audio/efecto_hundirse.mp3"></audio> |
| The bar going down, through the keyboard's speaker (0xA44A) | <audio controls src="audio/efecto_energia.mp3"></audio> |
