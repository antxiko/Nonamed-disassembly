# Secretos y fallos

Encontrados leyendo el listado y comprobados ejecutando el juego, salvo donde se dice.

## El truco del 0

Dejando apretada la tecla **0** al elegir el mando en el menú, **morir no quita vidas** (0xEB04). Está puesto a propósito: el juego mira esa tecla, y solo esa.

## Y por qué deja de funcionar

El juego guarda en la dirección 0x5B28 cuántas vidas quita cada muerte: una, o ninguna con el truco. Pero ese mismo sitio es **la mitad de otro número**: el que dice por dónde va leyendo la BIOS para sacar enemigos (0x9120). Cada 256 lecturas, sube uno.

- **Sin el truco**, a los diez minutos más o menos cada muerte empieza a quitar **dos vidas**. Y como la partida solo se acaba si quedan cero exactas, de cinco se pasa a tres, a una... y a 255.
- **Con el truco**, llega un momento en que empieza a quitar una.

Lo primero está jugado entero. Para probar lo segundo hemos adelantado ese número en la memoria.

## Un rincón seguro

Pegado a una pared, el juego no deja salir enemigos por ese lado. Pero al rechazarlos se le olvida cambiarlos de lado (0x9745), y ese enemigo ya no vuelve a salir mientras no te muevas. Al cabo de un rato **no sale ninguno**: hemos esperado 600 vueltas.

## La muerte que casi no suena

Al morir deberían oírse sesenta notas cada vez más graves (0x613D). Salen todas **en una centésima de segundo**. Cada nota lleva apuntado lo que debe durar, pero eso lo entendía la rutina del Spectrum: la del MSX no lo mira.

## Media sombra mal girada

Cuando el héroe se da la vuelta, el juego da la vuelta a sus dibujos. Se deja uno sin girar: la silueta del último paso (0x9235). Al andar hacia la izquierda, en ese paso recorta mal el fondo.

## La tecla del volumen

Durante la música, la **coma** sube y baja el volumen. Seguramente tenía que ser la M: justo delante de la lectura del teclado hay dos bytes, 00 04, que con un 3E en vez del 00 elegirían la fila donde está esa tecla (0xE47F). Que fuera así es una suposición.

## El dragón mira donde no es

Antes de echar fuego, el dragón comprueba si ya tiene la boca abierta (0x61B1). La dirección que mira es ahora la llama de una lámpara de la última planta, así que la respuesta siempre es que no.

## Lo que se quedó por la cinta

- Un trozo del programa **tal como se escribió**: `070`, un salto de línea, `LD` y `(232` (0x9A61).
- Tres rutinas de sonido del Spectrum que en el MSX no sirven para nada (0x665F).
- Otro reproductor de música, de una sola voz (0xE5D2), y restos de un mapa más viejo (0xE9FD).

## Sin probar

Si el ordenador no tiene 64 KB, el programa lo sabe y no hace nada: sigue adelante. Lo hemos leído, no ejecutado.

## Las otras cintas

Hemos comparado otras dos cintas del mismo juego (`tools/ediciones.py`), sin jugarlas.

- **La que un coleccionista marca como primera edición**: el juego es el mismo. Cambia el cargador, que sí comprueba la memoria y avisa con INSUFICIENTE MEMORIA. En la cinta no hay nada que diga cuál de las dos es anterior.
- **Otra copia**, con los ficheros numerados, lleva seis bytes del mapa borrados en la última planta. Parece dañada o retocada; es una suposición.
