# El juego

![la pantalla de carga](../imagenes/pantalla_de_carga.png)

*La pantalla de carga (0xA000 de `portada.asm`). La firma J. Cubedo.*

Un castillo de cuatro plantas. El héroe entra por la izquierda de la planta baja y tiene que volver a salir **por la misma puerta**. Para abrirla hay que hacer cuatro cosas, en este orden:

1. **Coger las 20 calaveras** del castillo.
2. **Llevárselas al mago**, en la última planta. A cambio da una estrella.
3. **Ir al dragón** con la estrella: desaparece.
4. **Coger la llave** que cae donde estaba, volver a la entrada y **abrir la puerta de una patada**.

Hay seis intentos, y no hay puntos ni tiempo.

![el menú](../imagenes/menu.gif)

*El menú: el héroe trepa y se lleva de una patada la opción elegida.*

## Los mandos

| | Teclado | Joystick |
|---|---|---|
| Andar | O y P | izquierda y derecha |
| Saltar, subir por la cuerda | Q | arriba |
| Agacharse, beber, bajar | A | abajo |
| Patada | espacio | botón |

En el menú: 1 para el teclado, 2 para el joystick y R para cambiar las teclas.

![el menú con joystick](../imagenes/menu_joystick.gif)

![cambiar las teclas](../imagenes/redefinir.gif)

## Las tres cosas que no se ven venir

**Hay que beber.** Al dragón se sube por una cuerda corta, y un salto normal no la alcanza. Si antes el héroe se agacha junto a la fuente de la sala 2, sus saltos suben la mitad más. El efecto se pierde al subir por cualquier cuerda (0x9602), así que hay que beber cada vez.

![la fuente](../imagenes/fuente.gif)

![el salto alto](../imagenes/salto_alto.gif)

![la cuerda corta](../imagenes/cuerda_corta.gif)

*Beber, coger la calavera de encima del arco y llegar a la cuerda corta.*

**Hay una columna por la que se sube.** A la última planta no llega ninguna cuerda. En la sala 7 hay una columna de piedra con dos casillas de un blanco un poco más vivo, el blanco de las cuerdas: por ese color sabe el juego que ahí se puede agarrar (0x9483).

![la columna](../imagenes/columna.gif)

**El dragón quema a quien va sin la estrella.**

![el dragón sin la estrella](../imagenes/dragon_sin_estrella.gif)

## Subir y bajar

![subir](../imagenes/cuerda.gif)

![bajar](../imagenes/hueco.gif)

*Se sube por las cuerdas y se baja por los huecos del suelo.*

## El mago, el dragón y la llave

![coger una calavera](../imagenes/calavera.gif)

![el mago](../imagenes/mago.gif)

![el dragón](../imagenes/dragon.gif)

![la llave](../imagenes/llave.gif)

## El final

![el final](../imagenes/final.gif)

![el mensaje](../imagenes/mensaje_final.png)

*El mensaje de felicitación es ese, tal cual: **DE PUTI...** (0x8817). Los puntos suspensivos son de los autores.*

![perder un intento](../imagenes/muere.gif)

![el último](../imagenes/fin_de_partida.gif)

*Perder un intento, y perder el último.*
