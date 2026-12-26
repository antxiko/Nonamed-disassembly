#!/usr/bin/env python3
"""La musica y los sonidos de Nonamed: se ejecuta el juego, se apunta cada escritura en el PSG con su ciclo y se sintetiza.

Uso: sonidos.py <carpeta_mp3>
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import coteja  # noqa: E402
from maquina import BUCLE, HZ, Maquina  # noqa: E402
from partida import Partida  # noqa: E402
from psg_sintesis import a_mp3, sintetiza  # noqa: E402

CUADRO = 71364
# los ruidos: 0xEA7A con B, y quien lo pide
RUIDOS = {"pisada": 0x03, "llave_bajando": 0x0A, "estrella": 0x14, "suelta_la_cuerda": 0x19, "golpe": 0x28, "puerta": 0x32, "bebe": 0x64,
          "llamarada": 0xFF}


def en_cuadros(ev, t0, t1, paso):
    """Las escrituras repartidas en tramos de `paso` ciclos."""
    out = [[] for _ in range(max(1, int((t1 - t0) // paso) + 1))]
    for t, r, v in ev:
        out[min(len(out) - 1, max(0, int((t - t0) // paso)))].append((r, v))
    return out


def musica():
    """(escrituras, ciclo de salida, ciclo de la vuelta): una vuelta entera de la cancion, desde que se enciende en el menu."""
    g = Maquina().carga()
    g.hasta_pc(0xE43E)
    g.al_psg()
    t0 = g.ciclos
    g.hasta_pc(0xE44E)
    g.hasta_pc(0xE44E, tope=2_000_000_000)              # la primera voz ha llegado al final (0xE4FD)
    return g.al_psg(), t0, g.ciclos


def entre(g, a, b):
    g.hasta_pc(a)
    g.al_psg()
    t0, regs = g.ciclos, dict(enumerate(g.psg[:14]))
    g.hasta_pc(b)
    return g.al_psg(), t0, g.ciclos, regs


def efectos():
    r = {}
    g = Partida()
    for n, b in RUIDOS.items():
        g.al_psg()
        t0, regs = g.ciclos, dict(enumerate(g.psg[:14]))
        g.llama(0xEA7A, bc=b << 8)
        r[n] = g.al_psg(), t0, g.ciclos, regs
    g = Maquina().carga()
    g.hasta_pc(0x8938)
    r["telon_del_menu"] = entre(g, 0x8831, 0x887E)
    g = Partida(nueva=False)
    g.pulsa("1")
    g.hasta_pc(0x8669)
    g.pulsa()
    r["letrero"] = entre(g, 0x86C0, 0x86F6)
    g = Partida()
    r["una_vida_menos"] = entre(g, 0x6135, 0x614F)
    r["demonio_vencido"] = demonio_vencido()
    return r


def demonio_vencido():
    """El primero que cae en la partida entera."""
    g = Partida()
    for t in coteja.ruta()[0]:
        g.pulsa(*t)
        if g.hasta_pc(BUCLE, 0x5F5D) == 0x5F5D:
            return entre(g, 0x5F63, 0x5FA8)
    raise RuntimeError("no cae ninguno")


def main(d):
    os.makedirs(d, exist_ok=True)
    ev, t0, t1 = musica()
    w = sintetiza(en_cuadros(ev, t0, t1, CUADRO)[:-1], hz=HZ / CUADRO)
    a_mp3(w, os.path.join(d, "musica.mp3"))
    print("%-22s %6.2f s" % ("musica", (t1 - t0) / HZ))
    paso = HZ / 1000
    for n, (ev, t0, t1, regs) in efectos().items():
        assert ev, n
        w = sintetiza(en_cuadros(ev, t0, t1, paso) + [[(9, 0)]] + [[]] * 250, hz=1000, psg0=regs)
        a_mp3(w, os.path.join(d, n + ".mp3"))
        print("%-22s %6.2f s  %d escrituras" % (n, (t1 - t0) / HZ, len(ev)), flush=True)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/audio")
