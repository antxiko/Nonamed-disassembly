# The sound

The MP3s come from running the game and synthesising what it writes to the sound chip (`tools/sonidos.py`): they are not recorded from an MSX.

| | |
|---|---|
| The music (0xE4BF) | <audio controls src="audio/musica.mp3"></audio> |
| The menu appears (0x8831) | <audio controls src="audio/telon_del_menu.mp3"></audio> |
| The option flies off (0x86C0) | <audio controls src="audio/letrero.mp3"></audio> |
| A step (0x93AB) | <audio controls src="audio/pisada.mp3"></audio> |
| Kicking the skeleton (0x5F42) | <audio controls src="audio/golpe.mp3"></audio> |
| The demon, beaten (0x5F65) | <audio controls src="audio/demonio_vencido.mp3"></audio> |
| Letting go of the rope (0x95CF) | <audio controls src="audio/suelta_la_cuerda.mp3"></audio> |
| Drinking (0x9528) | <audio controls src="audio/bebe.mp3"></audio> |
| The wizard's star (0x6249) | <audio controls src="audio/estrella.mp3"></audio> |
| The dragon (0x61DA) | <audio controls src="audio/llamarada.mp3"></audio> |
| The key comes down (0x629B) | <audio controls src="audio/llave_bajando.mp3"></audio> |
| The door (0x6467) | <audio controls src="audio/puerta.mp3"></audio> |
| One life less (0x613D) | <audio controls src="audio/una_vida_menos.mp3"></audio> |

The music has three voices and lasts 46 seconds. It plays in the menu and at the ending: **there is no music during the game** (0xEB04). Many effects are clicks of less than a tenth of a second, so we have added a little silence after them.

The second voice is missing its end: it stays stuck on one note for the last seven seconds (0xE907).
