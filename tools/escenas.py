#!/usr/bin/env python3
"""Los GIF jugados de Nonamed: el juego ejecutado (tools/maquina.py) con las teclas, una imagen cada vez que pasa la pantalla al VDP y con el
tiempo que marcan los ciclos. No se cambia nada en la memoria: a cada sitio se llega jugando, con las teclas de tests/ruta.json.

Uso: escenas.py <carpeta> [escena ...]
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import coteja  # noqa: E402
from maquina import BUCLE, HZ, MENU, Maquina  # noqa: E402
from pantalla import a_imagen  # noqa: E402
from partida import DER, FIN, FINAL, MUERE, PATADA, VOLCADO, Partida  # noqa: E402

COLUMNA_DEL_TELON = 0x8878


class Camara:
    def __init__(self, escala=2):
        self.im, self.t, self.escala = [], [], escala

    def __call__(self, g):
        self.im.append(g.indices().copy())
        self.t.append(g.ciclos)

    def corta(self, a, b=None):
        self.im, self.t = self.im[a:b], self.t[a:b]
        return self

    def guarda(self, ruta, cola=1.5):
        """Cada imagen dura hasta la siguiente; las iguales seguidas se juntan. El GIF cuenta en centesimas: se redondea el acumulado."""
        t0 = self.t[0]
        t = [(x - t0) * 100 / HZ for x in self.t] + [(self.t[-1] - t0) * 100 / HZ + cola * 100]
        ims, ini = [], []
        for k, p in enumerate(self.im):
            if not ims or (p != ims[-1]).any():
                ims.append(p)
                ini.append(round(t[k]))
        ini.append(round(t[-1]))
        ok_i, ok_t = [], []                            # menos de dos centesimas no lo respetan los navegadores
        for k, p in enumerate(ims):
            if ini[k + 1] - ini[k] >= 2:
                ok_i.append(a_imagen(p, self.escala))
                ok_t.append(ini[k])
        ok_t.append(ini[-1])
        ok_i[0].save(ruta, save_all=True, append_images=ok_i[1:], duration=[10 * (b - a) for a, b in zip(ok_t, ok_t[1:])], loop=0,
                     disposal=1, optimize=False)
        print("%-28s %4d imagenes %6.1f s %5d KB" % (os.path.basename(ruta), len(ok_i), ok_t[-1] / 100, os.path.getsize(ruta) // 1024),
              flush=True)


def corre(g, c, *paradas):
    """Hasta una de esas direcciones, con una imagen en cada volcado y en cada columna del telon."""
    while True:
        pc = g.hasta_pc(*paradas, *VOLCADO, COLUMNA_DEL_TELON)
        if pc in paradas:
            return pc
        c(g)


# ------------------------------------------------------------------ el menu
def menu():
    c, g = Camara(), Maquina().carga()
    corre(g, c, MENU)
    c(g)
    g._reloj.value += int(1.5 * HZ)
    g._prox.value = g._reloj.value
    c(g)
    g.pulsa("1")
    corre(g, c, 0x8669)
    g.pulsa()
    corre(g, c, BUCLE)
    return c


def menu_joystick():
    c, g = Camara(), Partida(nueva=False)
    c(g)
    g.pulsa("2")
    corre(g, c, 0x8669)
    g.pulsa()
    corre(g, c, BUCLE)
    return c


def redefinir():
    """La R y cinco teclas nuevas: X, Z, M, K y N."""
    c, g = Camara(), Partida(nueva=False)
    c(g)
    g.pulsa("r")
    corre(g, c, 0x8973)
    for t in "xzmkn":
        g.pulsa()
        corre(g, c, 0x89CF)
        c(g)
        g._reloj.value += int(0.7 * HZ)
        g._prox.value = g._reloj.value
        g.pulsa(t)
        g.hasta_pc(0x89D2)
    g.pulsa()
    corre(g, c, MENU)
    c(g)
    return c


# ------------------------------------------------------------------ los enemigos
_DIARIO = None


def diario():
    """La partida entera, vuelta a vuelta: (enemigo, su columna, hacia donde va, columna del heroe en la pantalla, postura, lo que ha caido)."""
    global _DIARIO
    if _DIARIO is None:
        g, d = Partida(), []
        for t in coteja.ruta()[0]:
            g.pulsa(*t)
            cae = 0
            while g.hasta_pc(BUCLE, MUERE, FINAL, 0x5F42, 0x5F5D) in (0x5F42, 0x5F5D):
                cae = g.pc
            m = g.mem
            d.append((m[0x5B0C], m[0x5B0D], m[0x5B0B], m[0x5B00] >> 3, m[0x5B02], cae, m[0x5B24]))
        _DIARIO = d
    return _DIARIO


def del_natural(a, b):
    """Las vueltas de la a a la b de la partida entera."""
    te = coteja.ruta()[0]
    g = Partida().repite(te[:a])
    c = g.camara = Camara()
    c(g)
    g.repite(te[a:b])
    g.camara = None
    return c if a else c.corta(1)                      # la primera imagen de la partida es aun la del menu


def vencido(tipo):
    """La primera vez que cae uno de una patada, desde que sale."""
    d = diario()
    n = next(i for i, x in enumerate(d) if x[5] == {3: 0x5F42, 2: 0x5F5D}[tipo])
    a = n
    while a and d[a - 1][0] == tipo:
        a -= 1
    return del_natural(max(0, a - 2, n - 25), n + 6)


def esquivado(tipo, postura):
    """La primera vez que uno pasa por encima o por debajo del heroe con esa postura."""
    d = diario()
    n = next(i for i, x in enumerate(d) if x[0] == tipo and x[4] == postura and x[3] <= x[1] <= x[3] + 2 and not x[6])
    a = b = n
    while a and d[a - 1][0] == tipo:
        a -= 1
    while b < len(d) - 1 and d[b][0] == tipo:
        b += 1
    return del_natural(max(0, a - 1, n - 22), min(b + 2, n + 18))


def pajaro():
    return esquivado(1, 1)


def demonio():
    return vencido(2)


def esqueleto():
    return vencido(3)


def hacha():
    return esquivado(4, 1)


def rueda():
    return esquivado(5, 2)


def en(hito):
    """La partida de tests/ruta.json hasta el final de ese hito, y las teclas que quedan con sus hitos."""
    teclado, hitos = coteja.ruta()
    n = next(k for h, k in hitos if h == hito)
    return Partida().repite(teclado[:n])


def tramo(desde, hasta, escala=2, cola=1.0):
    """Lo que hay entre dos hitos de la partida entera."""
    teclado, hitos = coteja.ruta()
    ks = [0] + [k for _h, k in hitos]
    nombres = ["principio"] + [h for h, _k in hitos]
    a = ks[nombres.index(desde)] if isinstance(desde, str) else ks[desde]
    b = ks[nombres.index(hasta)] if isinstance(hasta, str) else ks[hasta]
    g = Partida().repite(teclado[:a])
    c = g.camara = Camara(escala)
    c(g)
    g.repite(teclado[a:b])
    g.camara = None
    c.g = g
    return c


def rueda_al_hueco():
    """La primera rueda que se cae por un hueco."""
    d = diario()
    n = next(i for i, x in enumerate(d) if x[6])
    a = n
    while a and d[a - 1][0] == 5:
        a -= 1
    return del_natural(max(0, a - 1, n - 25), n + 12)


# ------------------------------------------------------------------ morir
def muere():
    c, g = Camara(), Partida()
    g.camara = c
    while g.vuelta():
        pass
    corre(g, c, 0x8923)
    g._reloj.value += int(0.8 * HZ)
    g._prox.value = g._reloj.value
    g.pulsa(PATADA)
    corre(g, c, BUCLE)
    for _ in range(4):
        g.vuelta()
    return c.corta(max(0, len(c.im) - 90))


def fin_de_partida():
    """Las seis muertes sin tocar nada; se ve la ultima."""
    c, g = Camara(), Partida()
    while g.vidas or g.fin != MUERE:
        if not g.vuelta() and g.vidas:
            g.pulsa(PATADA)
            g.hasta_pc(0x618A)
            g.pulsa()
            g.fin = None
    f = g.guarda()
    c(g)
    corre(g, c, 0x851A)
    corre(g, c, MENU)
    g.vuelve(f)
    return c


def dragon_sin_estrella():
    g = en("calavera 330")
    c = g.camara = Camara()
    c(g)
    while g.vuelta(DER):
        pass
    corre(g, c, 0x8923)
    return c


# ------------------------------------------------------------------ el final
def final():
    c = tramo("hueco 215", "la puerta")
    g = c.g
    n = len(c.im)
    corre(g, c, 0x88B9)
    return c.corta(max(0, n - 12))


ESCENAS = {
    "menu": menu, "menu_joystick": menu_joystick, "redefinir": redefinir, "pajaro": pajaro, "demonio": demonio, "esqueleto": esqueleto,
    "hacha": hacha, "rueda": rueda, "rueda_al_hueco": rueda_al_hueco, "muere": muere, "fin_de_partida": fin_de_partida,
    "calavera": lambda: tramo("principio", "calavera 56").corta(1), "cuerda": lambda: tramo("calavera 56", "cuerda 24").corta(-60),
    "hueco": lambda: tramo("calavera 240", "hueco 270").corta(-45), "fuente": lambda: tramo("hueco 270", "la fuente").corta(-22),
    "salto_alto": lambda: tramo("la fuente", "calavera 91").corta(-28),
    "cuerda_corta": lambda: tramo("calavera 124", "cuerda 112").corta(-40), "columna": lambda: tramo("cuerda 373", "cuerda 528").corta(-45),
    "dragon_sin_estrella": dragon_sin_estrella, "mago": lambda: tramo("calavera 753", "el mago"),
    "dragon": lambda: tramo(37, "la llave").corta(-80, -42), "llave": lambda: tramo("el dragon", "la llave"), "final": final,
}
TRAMOS = [(0, 6), (6, 12), (12, 14), (14, 21), (21, 25), (25, 31), (31, 37), (37, 44)]   # la solucion, por hitos
COLA = {"final": 4, "menu": 0.5}


def main():
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/gif"
    os.makedirs(d, exist_ok=True)
    pide = sys.argv[2:] or list(ESCENAS) + ["solucion"]
    for n in pide:
        if n == "solucion":
            for i, (a, b) in enumerate(TRAMOS, 1):
                tramo(a, b, 1).guarda(os.path.join(d, "solucion_%d.gif" % i))
        else:
            ESCENAS[n]().guarda(os.path.join(d, n + ".gif"), COLA.get(n, 1.5))


if __name__ == "__main__":
    main()
