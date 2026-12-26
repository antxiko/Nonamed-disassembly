# Por dentro

## Rehacer la cinta

La cinta no se distribuye. Con la tuya en la raíz como `nonamed.tsx` (46.024 bytes, sha1 `f278781fb668667c99186a4207a5bd05391bc051`):

    make              # trazado, listados, la cinta montada byte a byte y comprobaciones
    make test         # las pruebas del listado
    make test_juego   # las pruebas del juego (necesitan gcc y una BIOS de MSX)
    make imagenes     # las imágenes (necesita PIL)
    make gif          # las partidas y los GIF
    make sonidos      # los MP3 (necesita lameenc)
    make coteja       # lo dibujado contra lo ejecutado
    make web          # las páginas, con Jekyll

`make verify` reensambla los tres listados, vuelve a montar la cinta con ellos y la compara entera con la original.

## Las cifras

| | |
|---|---|
| bytes en los tres listados | 45.323 |
| de ellos, código | 6.634 |
| y datos, con nombre | 38.689 |
| bytes sin identificar | 0 |
| instrucciones | 3.239 |
| instrucciones comentadas | 1.740 (53,7 %) |
| rutinas y etiquetas | 369 |

El ritmo sale de contar ciclos en nuestro emulador, con la BIOS de un Philips VG-8020: no está comparado con un MSX. Con el joystick solo se ha probado el menú.

## La cinta

Cuatro ficheros, todos llamados `noname`: el cargador y tres binarios. El cargador son dos líneas:

| | |
|---|---|
| `10 CLEAR13,33998!:COLOR 1,1,1` | reserva la memoria y lo pone todo negro |
| `20 BLOAD"cas:",R:GOTO 20` | carga y ejecuta un fichero, y vuelta a empezar: a la tercera está el juego |

El segundo fichero busca RAM debajo del BASIC y guarda ahí la mitad del juego (`traslado.asm`). El tercero la vuelve a poner y arranca en 0x84D0.

## El color es la regla

El juego no lleva una lista de lo que hay en el castillo: **mira de qué color es cada casilla**. Una calavera es lo que tiene un color concreto (0x9090); una cuerda, lo que tiene el blanco vivo (0x9483), y un hueco, un suelo negro (0x9048). Por eso dos casillas de una columna pueden hacer de cuerda.

El mapa entero son 768 columnas, cada una con entre 1 y 16 casillas.

## Las rutinas principales

| | |
|---|---|
| `bucle` (0x9021) | mandos, fondo, enemigo, héroe y pantalla |
| `mueve_heroe` (0x932F) | andar, saltar, trepar, patada y agacharse |
| `pinta_sala` (0x92A6) | las 32 columnas que se ven |
| `mueve_enemigo` (0x5DB1) | lo saca, lo mueve y mira si choca |
| `dibuja` (0x9162) | un dibujo con su silueta |
| `espeja` (0x9270) | da la vuelta a un dibujo |
| `anima` (0x909B) | lo que se mueve en el castillo |
| `azar` (0x9114) | el siguiente byte de la BIOS |
| `vuelca` (0xEA5B) | pasa la pantalla de trabajo a la del MSX |
| `paso_de_musica` (0xE4BF) | la música |

Cada vuelta rehace la pantalla entera y dura 18 centésimas: unas cinco y media por segundo.

## La memoria

| Zona | Qué hay |
|---|---|
| 0x0000-0x3FFF | la BIOS del MSX, que hace también de azar |
| 0x4000-0x5AFF | la pantalla de trabajo |
| 0x5D8E-0x7D9F | enemigos, dragón, mago, final, héroe y casillas |
| 0x84D0-0x8FFF | el menú, los mandos y las letras |
| 0x9000-0x9807 | el bucle y el movimiento |
| 0x9A70-0xAFAF | los dibujos de los enemigos y la puerta |
| 0xAFB0-0xE43B | el mapa |
| 0xE43E-0xE9F9 | la música |
| 0xEA3D-0xEBF1 | lo propio del MSX: pantalla y sonido |

## Hecho como en un Spectrum

- Todo se dibuja en 0x4000, con el orden de líneas y los colores del Spectrum, y una rutina lo pasa a la pantalla del MSX (0xEB7B).
- Quedan tres rutinas de sonido del Spectrum sin usar; una llama a su ROM (0x665F).
- Las notas siguen llevando la duración que aquella ROM pedía.

La pantalla de carga y la rutina que pasa la pantalla son las mismas que en otro juego de la casa, Highway Encounter.
