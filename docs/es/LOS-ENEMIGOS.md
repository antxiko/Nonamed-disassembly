# Los enemigos

Sale uno cada vez, en cualquier sala menos junto al dragón y al mago. Los nombres son nuestros.

| | Qué hay que hacer |
|---|---|
| ![pájaro](../imagenes/dib_pajaro.gif) pájaro | agacharse |
| ![hacha](../imagenes/dib_hacha.gif) hacha | agacharse |
| ![demonio](../imagenes/dib_demonio.gif) demonio | patada, de frente |
| ![esqueleto](../imagenes/dib_esqueleto.gif) esqueleto | patada, de frente |
| ![rueda](../imagenes/dib_rueda.gif) rueda | saltarla |

![el pájaro](../imagenes/pajaro.gif)

![el hacha](../imagenes/hacha.gif)

![el demonio](../imagenes/demonio.gif)

![el esqueleto](../imagenes/esqueleto.gif)

![la rueda](../imagenes/rueda.gif)

![la rueda y el hueco](../imagenes/rueda_al_hueco.gif)

*La rueda también se cae por los huecos.*

![al desaparecer](../imagenes/enemigos_al_desaparecer.png)

*Si pasa mucho rato, el enemigo encoge y se va.*

## El azar es el propio MSX

Para saber qué enemigo toca, el juego no echa nada a suertes: **va leyendo, uno detrás de otro, los bytes de la BIOS del ordenador** (0x9114). Por eso todas las partidas empiezan con los mismos enemigos. En la BIOS que usamos nosotros salen esqueleto, rueda, esqueleto, hacha...

Al principio hay muchos esqueletos por una razón curiosa: la lectura empieza en la lista de saltos de la BIOS, y uno de cada tres bytes es la instrucción de saltar, que para el juego quiere decir «esqueleto».

En un MSX con otra BIOS la lista cambia. Lo hemos comparado con la de un NMS 8250, sin jugarlo.
