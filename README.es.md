# Nonamed - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Nonamed** (Dinamic, 1986) para MSX, una cinta con un cargador en BASIC, una pantalla de carga y el juego en dos ficheros.

- **100 %** del binario explicado: 6.634 bytes de código y 38.689 de datos con nombre; ni un byte sin asignar.
- **53,7 %** de las instrucciones comentadas, 369 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- El mapa del castillo y sus ocho salas: [EL CASTILLO](docs/es/EL-CASTILLO.md). La partida entera: [LA SOLUCIÓN](docs/es/LA-SOLUCION.md).
- El truco del 0, por qué deja de funcionar y otros hallazgos: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Cada imagen y cada sonido sale de leer la cinta o de ejecutarla en nuestro propio emulador.

La web: <https://antxiko.github.io/Nonamed-disassembly/es/>
(en inglés: <https://antxiko.github.io/Nonamed-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `nonamed.tsx` (sha1 `f278781f...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
