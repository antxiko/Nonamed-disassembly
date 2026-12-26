# Secrets and bugs

Found by reading the listing and checked by running the game, except where stated.

## The cheat with 0

If the **0** key is held down when choosing the controls in the menu, **dying takes no lives** (0xEB04). It was put there on purpose: the game looks at that key, and only at that one.

## And why it stops working

The game keeps at address 0x5B28 how many lives each death takes: one, or none with the cheat. But that same place is **half of another number**: the one that says how far it has got reading the BIOS to bring out enemies (0x9120). Every 256 readings, it goes up by one.

- **Without the cheat**, after ten minutes or so each death starts taking **two lives**. And as the game only ends if exactly zero are left, five becomes three, one... and 255.
- **With the cheat**, there comes a time when it starts taking one.

The first was played in full. To test the second we moved that number forward in memory.

## A safe corner

Right against a wall, the game lets no enemies out on that side. But on turning them away it forgets to switch them to the other side (0x9745), and that enemy does not come out again as long as you stay put. After a while **none come at all**: we waited 600 passes.

## The death that hardly sounds

On dying, sixty notes should be heard, each lower than the last (0x613D). They all come out **in a hundredth of a second**. Each note carries how long it should last, but that was understood by the Spectrum's routine: the MSX one does not look at it.

## Half a shadow turned wrong

When the hero turns round, the game turns his drawings round. It leaves one unturned: the outline of the last step (0x9235). Walking left, on that step it cuts the background wrongly.

## The volume key

While the music plays, the **comma** turns the volume up and down. It was probably meant to be M: just before the keyboard is read there are two bytes, 00 04, which with a 3E instead of the 00 would choose the row where that key is (0xE47F). That it was so is a guess.

## The dragon looks in the wrong place

Before breathing fire, the dragon checks whether its mouth is already open (0x61B1). The address it looks at is now the flame of a lamp on the top floor, so the answer is always no.

## Left behind on the tape

- A piece of the program **as it was written**: `070`, a line break, `LD` and `(232` (0x9A61).
- Three Spectrum sound routines that are of no use on the MSX (0x665F).
- Another music player, for a single voice (0xE5D2), and remains of an older map (0xE9FD).

## Not tested

If the computer does not have 64 KB, the program knows and does nothing: it carries on. We read this, we did not run it.

## The other tapes

We compared two other tapes of the same game (`tools/ediciones.py`), without playing them.

- **The one a collector marks as the first edition**: the game is the same. The loader changes, and does check the memory, warning with INSUFICIENTE MEMORIA (not enough memory). Nothing on the tape says which of the two came first.
- **Another copy**, with its files numbered, has six bytes of the map wiped on the top floor. It looks damaged or tampered with; that is a guess.
