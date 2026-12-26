#!/usr/bin/env python3
"""Lo que dibuja tools/pintor.py desde la cinta contra la VRAM del juego ejecutado. Cada funcion devuelve (imagenes, pixeles distintos).

Uso: coteja.py
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
import formatos as F  # noqa: E402
import pintor as P  # noqa: E402
from maquina import Maquina  # noqa: E402
from partida import Partida  # noqa: E402

RUTA = os.path.join(F.RAIZ, "tests", "ruta.json")      # las teclas de la partida entera (tools/partida.py ruta)


def dif(li, g, desde=0, hasta=192):
    return int((li.pixeles()[desde:hasta] != g.indices()[desde:hasta]).sum())


def ruta():
    with open(RUTA, encoding="utf-8") as f:
        return json.load(f)


def pantallas():
    r = {"pantalla de carga": (1, dif(P.portada(), Maquina().portada()))}
    g = Maquina().carga()
    g.hasta_pc(0x85AA)
    li = P.Lienzo()
    P.letreros(li)
    r["menu, los letreros"] = 1, dif(li, g)
    g.hasta_pc(0x8666)
    r["menu, esperando"] = 1, dif(P.menu(g.mem[0x5B00], g.mem[0x5B01], g.mem[0x5B02], g.mem[0x5B03]), g)
    g = Partida()
    li = P.Lienzo()
    P.marcador(li)
    r["marcador"] = 1, dif(li, g, 128)
    r["redefinir"] = teclas()
    r["la puerta del final"] = final()
    return r


def final():
    """La escena de la puerta: la caida, la hoja, el paso por ella y el mensaje."""
    g = Partida().repite(ruta()[0])
    g.pulsa()
    n = malas = 0
    li = None
    while True:
        pc = g.hasta_pc(0x64CA, 0x645A, 0xEA79, 0x889B)
        m = g.mem
        if pc == 0x64CA:
            li = P.fuera(g.z.a != 0)
            P.suelo_de_fuera(li)
            P.heroe(li, m[0x5B00], m[0x5B01], m[0x5B02], m[0x5B03], bool(m[0x5B08]))
        elif pc == 0x645A:
            de = g.z.d << 8 | g.z.e
            li.bytes_en(2, 64, F.M[de:de + 192], 4)
        elif pc == 0x889B:
            break
        elif li is not None:
            n += 1
            malas += dif(li, g, 0, 128)
    P.texto(li, 0x8817, 10, 0x406C)
    li.attr[3, 12:29], li.attr[4, 12:29] = 7, 4
    g.hasta_pc(0x88B9)
    return n + 1, malas + dif(li, g, 0, 128)


def teclas():
    """Los cinco letreros de la redefinicion."""
    g = Partida(nueva=False)
    g.pulsa("r")
    malas = 0
    for k in range(5):
        g.hasta_pc(0x89CF)
        malas += dif(P.pide_tecla(k), g)
        g.pulsa("xzmkn"[k])
        g.hasta_pc(0x89D2)
    return 5, malas


def jugando(teclado=None):
    """La partida entera con las teclas de tests/ruta.json: cada vuelta, los dos tercios de arriba."""
    teclado = teclado or ruta()[0]
    g = Partida()
    cas, n, malas, peores = P.Casillas(), 0, 0, []
    vuelto = {}
    PC = (0x9021, 0x909B, 0x900F, 0x90E4, 0x9106, 0x9162, 0x9270, 0x9030, 0x6115, 0x636A, 0x92BF, 0x62D4)
    li = P.Lienzo()
    for t in teclado:
        g.pulsa(*t)
        while True:
            pc = g.hasta_pc(*PC)
            m = g.mem
            if pc == 0x909B:
                cas.anima()
            elif pc == 0x900F:
                cas.anima_dragon()
            elif pc == 0x90E4:
                a = g.z.h << 8 | g.z.l
                cas.calaveras.discard(next((c, f) for c, l in enumerate(cas.mapa) for q, f, _a, _g in l if q == a - 1))
            elif pc == 0x9106:
                cas.mago(True)
            elif pc == 0x92BF:
                li = P.Lienzo()
                cas.pinta(li, g.pos)
            elif pc == 0x9270:                         # espeja: apunta que dibujos estan del reves
                a, k = g.z.h << 8 | g.z.l, g.z.b or 256
                if not 0x66C0 <= a < 0x6F10 and a != 0x9C40:
                    vuelto[a] = not vuelto.get(a, False)
                    vuelto[(a, "fin")] = a + k * g.z.c
            elif pc == 0x9162:
                a = g.z.h << 8 | g.z.l
                heroe = 0x66C0 <= a < 0x6F10 or 0x9C40 <= a < 0x9DC0
                v = bool(m[0x5B08]) if heroe else any(vuelto[b] for b in vuelto if isinstance(b, int) and b <= a < vuelto[(b, "fin")])
                P.dibuja(li, a, g.z.e, g.z.d, g.z.c, g.z.b, g.z.a, v)
            elif pc == 0x62D4:
                P.borra_dragon(li, g.pos)
            elif pc == 0x9030:
                n += 1
                d = dif(li, g, 0, 128)
                malas += d
                if d:
                    peores.append((n, d, g.pos, g.x, g.y, g.postura, g.enemigo))
            if pc in (0x9021, 0x6115, 0x636A):
                break
    jugando.peores = peores
    return n, malas


if __name__ == "__main__":
    for k, v in pantallas().items():
        print("%-22s %5d imagenes, %d pixeles distintos" % ((k,) + v))
    print("%-22s %5d imagenes, %d pixeles distintos" % (("la partida entera",) + jugando()))
