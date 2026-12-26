# The enemies

They come out one at a time, in any room except beside the dragon and the wizard. The names are ours.

| | What to do |
|---|---|
| ![bird](imagenes/dib_pajaro.gif) bird | crouch |
| ![axe](imagenes/dib_hacha.gif) axe | crouch |
| ![demon](imagenes/dib_demonio.gif) demon | kick, head-on |
| ![skeleton](imagenes/dib_esqueleto.gif) skeleton | kick, head-on |
| ![wheel](imagenes/dib_rueda.gif) wheel | jump over it |

![the bird](imagenes/pajaro.gif)

![the axe](imagenes/hacha.gif)

![the demon](imagenes/demonio.gif)

![the skeleton](imagenes/esqueleto.gif)

![the wheel](imagenes/rueda.gif)

![the wheel and the hole](imagenes/rueda_al_hueco.gif)

*The wheel falls down the holes too.*

![vanishing](imagenes/enemigos_al_desaparecer.png)

*After a long while, the enemy shrinks and goes away.*

## Chance is the MSX itself

To know which enemy comes next, the game draws no lots: **it reads, one after another, the bytes of the computer's BIOS** (0x9114). That is why every game starts with the same enemies. With the BIOS we use, they are skeleton, wheel, skeleton, axe...

There are many skeletons at the beginning for a curious reason: the reading starts at the BIOS's list of jumps, and one byte in three is the jump instruction, which to the game means "skeleton".

On an MSX with another BIOS the list changes. We compared it with that of an NMS 8250, without playing it.
