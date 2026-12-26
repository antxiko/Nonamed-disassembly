# The game

![the loading screen](imagenes/pantalla_de_carga.png)

*The loading screen (0xA000 in `portada.asm`). It is signed J. Cubedo.*

A castle of four floors. The hero enters on the left of the ground floor and has to leave **by the same door**. To open it, four things have to be done, in this order:

1. **Collect the 20 skulls** in the castle.
2. **Take them to the wizard**, on the top floor. In exchange he gives a star.
3. **Go to the dragon** with the star: it disappears.
4. **Pick up the key** that falls where it stood, go back to the entrance and **kick the door open**.

There are six attempts, and no score or time.

![the menu](imagenes/menu.gif)

*The menu: the hero climbs up and kicks away the option chosen.*

## The controls

| | Keyboard | Joystick |
|---|---|---|
| Walk | O and P | left and right |
| Jump, climb the rope | Q | up |
| Crouch, drink, go down | A | down |
| Kick | space | button |

In the menu: 1 for the keyboard, 2 for the joystick and R to change the keys.

![the menu with joystick](imagenes/menu_joystick.gif)

![changing the keys](imagenes/redefinir.gif)

## Three things you do not see coming

**You have to drink.** The dragon is reached by a short rope, and an ordinary jump falls short of it. If the hero first crouches by the fountain in room 2, his jumps rise half as much again. The effect is lost on climbing any rope (0x9602), so you have to drink every time.

![the fountain](imagenes/fuente.gif)

![the high jump](imagenes/salto_alto.gif)

![the short rope](imagenes/cuerda_corta.gif)

*Drinking, taking the skull above the arch and reaching the short rope.*

**There is a column you can climb.** No rope goes to the top floor. In room 7 there is a stone column with two squares of a slightly brighter white, the white of the ropes: by that colour the game knows there is something to hold on to (0x9483).

![the column](imagenes/columna.gif)

**The dragon burns whoever comes without the star.**

![the dragon without the star](imagenes/dragon_sin_estrella.gif)

## Up and down

![up](imagenes/cuerda.gif)

![down](imagenes/hueco.gif)

*You go up by the ropes and down by the holes in the floor.*

## The wizard, the dragon and the key

![taking a skull](imagenes/calavera.gif)

![the wizard](imagenes/mago.gif)

![the dragon](imagenes/dragon.gif)

![the key](imagenes/llave.gif)

## The ending

![the ending](imagenes/final.gif)

![the message](imagenes/mensaje_final.png)

*The message of congratulation is just that: **DE PUTI...** (0x8817), a vulgar Spanish way of saying "bloody brilliant", cut short. The dots are the authors' own.*

![losing an attempt](imagenes/muere.gif)

![the last one](imagenes/fin_de_partida.gif)

*Losing an attempt, and losing the last one.*
