# El sonido

Los MP3 salen de ejecutar el juego y sintetizar lo que escribe en el chip de sonido (`tools/sonidos.py`): no están grabados de un MSX.

| | |
|---|---|
| La música (0xE4BF) | <audio controls src="../audio/musica.mp3"></audio> |
| El menú aparece (0x8831) | <audio controls src="../audio/telon_del_menu.mp3"></audio> |
| La opción sale volando (0x86C0) | <audio controls src="../audio/letrero.mp3"></audio> |
| Un paso (0x93AB) | <audio controls src="../audio/pisada.mp3"></audio> |
| Patada al esqueleto (0x5F42) | <audio controls src="../audio/golpe.mp3"></audio> |
| El demonio, vencido (0x5F65) | <audio controls src="../audio/demonio_vencido.mp3"></audio> |
| Soltar la cuerda (0x95CF) | <audio controls src="../audio/suelta_la_cuerda.mp3"></audio> |
| Beber (0x9528) | <audio controls src="../audio/bebe.mp3"></audio> |
| La estrella del mago (0x6249) | <audio controls src="../audio/estrella.mp3"></audio> |
| El dragón (0x61DA) | <audio controls src="../audio/llamarada.mp3"></audio> |
| La llave baja (0x629B) | <audio controls src="../audio/llave_bajando.mp3"></audio> |
| La puerta (0x6467) | <audio controls src="../audio/puerta.mp3"></audio> |
| Una vida menos (0x613D) | <audio controls src="../audio/una_vida_menos.mp3"></audio> |

La música tiene tres voces y dura 46 segundos. Suena en el menú y en el final: **durante la partida no hay música** (0xEB04). Muchos efectos son chasquidos de menos de una décima, así que les hemos añadido un poco de silencio detrás.

A la segunda voz le falta el final: se queda clavada en una nota los últimos siete segundos (0xE907).
