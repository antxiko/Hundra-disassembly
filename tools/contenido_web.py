#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Hundra'
EDITOR = 'Dinamic'
ANIO = 1988
REPOSITORIO = 'https://github.com/antxiko/Hundra-disassembly'
SHA1 = '63e6847bc683fbe26fd56e5cae589c9989e0441e'
TAM = 48361
CODIGO = 10239
DATOS = 38122
RUTINAS = 457
INSTRUCCIONES = 4828
COMENTARIOS = 2209


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Hundra</em> es un juego de Dinamic de 1988 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Hundra</em> is a 1988 Dinamic game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Hundra - desensamblado comentado',
        'claim': 'Tres reliquias, dos llaves y un rey vikingo preso. Aqu&iacute; est&aacute;n <b>las 117 habitaciones</b>, '
                 'qu&eacute; hace cada objeto y <b>la partida entera</b>. Y sus secretos: un juego que <b>rompe su propio dibujo '
                 'y trae el recambio</b>, un hacha que desarma y una luz del teclado que <b>baila con la m&uacute;sica</b>.',
        'ficha': ['Zeus Software y Dinamic Soft. - <b>(c) 1988</b>',
                  'programa de <b>Ricardo Puerto</b>',
                  'gr&aacute;ficos de <b>Raul Lopez</b>',
                  'cinta de <b>49.203 bytes</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>63e6847b...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro, y la partida est&aacute; jugada con las teclas.'},
 'en': {'titulo': 'Hundra - commented disassembly',
        'claim': 'Three relics, two keys and an imprisoned Viking king. Here are <b>the 117 rooms</b>, what each object does and '
                 '<b>the whole game played</b>. And its secrets: a game that <b>breaks its own drawing and brings the spare</b>, '
                 'an axe that disarms and a keyboard light that <b>dances to the music</b>.',
        'ficha': ['Zeus Software and Dinamic Soft. - <b>(c) 1988</b>',
                  'program by <b>Ricardo Puerto</b>',
                  'graphics by <b>Raul Lopez</b>',
                  '<b>49,203-byte</b> tape',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>63e6847b...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours, and the game is played with the keys.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the keys, the energy and the ending',
   'las teclas, la energ&iacute;a y el final'),
  ('THE-MAP.html',
   'EL-MAPA.html',
   'The map',
   'El mapa',
   'the 117 rooms, the two keys and the whole game',
   'las 117 habitaciones, las dos llaves y la partida entera'),
  ('OBJECTS-AND-ENEMIES.html',
   'OBJETOS-Y-ENEMIGOS.html',
   'Objects and enemies',
   'Objetos y enemigos',
   'what each thing does, and who is a trap',
   'qu&eacute; hace cada cosa, y cu&aacute;l es una trampa'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'Hundra, the pieces of the scenery and the screens',
   'Hundra, las piezas del decorado y las pantallas'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'the music and eight effects, in MP3',
   'la m&uacute;sica y ocho efectos, en MP3'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'everything it writes, translated, and who signs it',
   'todo lo que escribe, traducido, y qui&eacute;n lo firma')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the broken drawing, the open doors and the light that dances',
   'el dibujo roto, las puertas abiertas y la luz que baila')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the tape, a BIOS with the game inside and rooms of three bytes',
   'la cinta, una BIOS con el juego dentro y habitaciones de tres bytes')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_menu.png'
