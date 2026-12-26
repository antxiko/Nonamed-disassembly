#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Nonamed'
EDITOR = 'Dinamic'
ANIO = 1986
REPOSITORIO = 'https://github.com/antxiko/Nonamed-disassembly'
SHA1 = 'f278781fb668667c99186a4207a5bd05391bc051'
TAM = 45323
CODIGO = 6634
DATOS = 38689
RUTINAS = 369
INSTRUCCIONES = 3239
COMENTARIOS = 1740


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Nonamed</em> es un juego de Dinamic de 1986 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Nonamed</em> is a 1986 Dinamic game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Nonamed - desensamblado comentado',
        'claim': 'Veinte calaveras, un mago, un drag&oacute;n y una sola puerta. Aqu&iacute; est&aacute;n el castillo entero, '
                 'los cinco enemigos y la partida completa, <b>sin perder ning&uacute;n intento</b>. Y sus secretos: <b>el truco '
                 'del 0</b> para no perder vidas, por qu&eacute; deja de funcionar a los pocos minutos y unos enemigos que '
                 '<b>salen de leer la memoria del propio MSX</b>.',
        'ficha': ['Dinamic - <b>1986</b>',
                  'programado por <b>Nacho y Pedro</b>, gr&aacute;ficos de <b>Tom&aacute;s y Javier</b>',
                  'cinta de <b>46.024 bytes</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>f278781f...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro, y las partidas est&aacute;n jugadas con las teclas.'},
 'en': {'titulo': 'Nonamed - commented disassembly',
        'claim': 'Twenty skulls, a wizard, a dragon and a single door. Here are the whole castle, the five enemies and the '
                 'complete game, <b>without losing any attempt</b>. And its secrets: <b>the cheat with 0</b> for not losing '
                 "lives, why it stops working after a few minutes and enemies that <b>come from reading the MSX's own "
                 'memory</b>.',
        'ficha': ['Dinamic - <b>1986</b>',
                  'programmed by <b>Nacho and Pedro</b>, graphics by <b>Tom&aacute;s and Javier</b>',
                  '<b>46,024-byte</b> tape',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>f278781f...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours, and the games are played with the keys.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the controls, the fountain, the column, the wizard and the dragon',
   'los mandos, la fuente, la columna, el mago y el drag&oacute;n'),
  ('THE-CASTLE.html', 'EL-CASTILLO.html', 'The castle', 'El castillo', 'the map and the eight rooms', 'el mapa y las ocho salas'),
  ('THE-ENEMIES.html',
   'LOS-ENEMIGOS.html',
   'The enemies',
   'Los enemigos',
   'all five, and why they always come in the same order',
   'los cinco, y por qu&eacute; salen siempre en el mismo orden'),
  ('THE-SOLUTION.html',
   'LA-SOLUCION.html',
   'The solution',
   'La soluci&oacute;n',
   'the whole game, played',
   'la partida entera, jugada'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the hero, the book and the letters',
   'el h&eacute;roe, el libro y las letras'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'the music and twelve effects, in MP3',
   'la m&uacute;sica y doce efectos, en MP3'),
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
   'the cheat with 0, the lives that go two by two and the safe corner',
   'el truco del 0, las vidas de dos en dos y el rinc&oacute;n seguro')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the tape, the colours that are rules and the Spectrum inside',
   'la cinta, los colores que son reglas y el Spectrum de dentro')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_de_carga.png'
