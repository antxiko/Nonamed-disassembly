#!/usr/bin/env python3
"""Jugar a Nonamed con las teclas. Lo usan escenas.py, coteja.py y los tests.

Partida() sale de una partida nueva con el teclado. paso(teclas) da una vuelta del bucle del juego (0x9021). ruta() lleva al heroe por el
castillo: mira la memoria (posicion, enemigo) y, antes de pulsar, prueba en una copia de la maquina que no lo mate en las vueltas siguientes;
lo que hace el juego no se toca.
"""
import os
import random
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
from maquina import BUCLE, HZ, MENU, PARTIDA, Maquina  # noqa: E402,F401

DER, IZQ, ABAJO, SALTA, PATADA = "p", "o", "a", "q", "espacio"
MUERE, FIN, FINAL, DRAGON_VENCIDO = 0x6115, 0x8735, 0x636A, 0x6251
VOLCADO = (0xEA79, 0xEAD5, 0xEAF2)                      # los ret de los volcados al VDP: la pantalla, el marcador y el icono del libro
_MENU = _NUEVA = None


class Muerte(RuntimeError):
    pass


class Partida(Maquina):
    def __init__(self, nueva=True, mando="1"):
        global _MENU, _NUEVA
        super().__init__()
        self.fin, self.camara, self.caer, self.plan, self.teclado, self.azar, self.sin_morir, self.sube_ahora = None, None, False, [], [], None, False, False
        if _MENU is None:
            self.carga()
            self.al_menu()
            _MENU = self.guarda()
        self.vuelve(_MENU)
        if not nueva:
            return
        if mando == "1" and _NUEVA:
            self.vuelve(_NUEVA)
            return
        self.empieza(mando)
        if mando == "1":
            _NUEVA = self.guarda()

    def empieza(self, *teclas):
        self.pulsa(*teclas)
        self.hasta_pc(0x8669)
        self.pulsa()
        self.hasta_pc(BUCLE)

    x = property(lambda s: s.mem[0x5B00])
    y = property(lambda s: s.mem[0x5B01])
    postura = property(lambda s: s.mem[0x5B02])
    izquierda = property(lambda s: s.mem[0x5B08])
    pos = property(lambda s: s.w(0x5B13))
    col = property(lambda s: s.w(0x5B13) + (s.mem[0x5B00] >> 3) + 1)      # la que mira 0x9037
    vidas = property(lambda s: s.mem[0x5B18])
    enemigo = property(lambda s: s.mem[0x5B0C])
    calaveras = property(lambda s: s.mem[0x5BE1])

    def vuelta(self, *teclas):
        """Una vuelta con esas teclas. False si no ha vuelto al bucle como siempre: self.fin dice donde se ha parado."""
        self.pulsa(*teclas)
        while True:
            self.fin = self.hasta_pc(BUCLE, MUERE, FIN, FINAL, *(VOLCADO if self.camara else ()))
            if self.fin not in VOLCADO:
                break
            self.camara(self)
        return self.fin == BUCLE

    def paso(self, *teclas):
        r = self.vuelta(*teclas)
        self.teclado.append(teclas)
        if self.sin_morir and self.fin == MUERE:
            raise Muerte("pos=%03X x=%02X enemigo=%d" % (self.pos, self.x, self.enemigo))
        return r

    # ------------------------------------------------------------------ jugar solo
    def _clave(self):
        m = self.mem
        return bytes(m[0x5B00:0x5B10]) + bytes(m[0x5B11:0x5B1F]) + bytes(m[0x5B20:0x5B29]) + bytes(m[0x9233:0x9234])

    def _opciones(self, politica):
        """Las teclas que pueden cambiar algo ahora, primero las que se quieren."""
        t = politica(self)
        if self.postura == 4:
            o = [t, (SALTA,), (ABAJO,), ()]
        elif self.postura:
            return [()]                                # agachado, saltando o dando la patada no mira los mandos
        else:
            lado, otro = (IZQ, DER) if self.izquierda else (DER, IZQ)
            o = [(PATADA,), (ABAJO,), (SALTA,), (SALTA, lado), (), (otro,), (lado,), (SALTA, otro)]
            if self.azar:
                self.azar.shuffle(o)
            o.insert(0, t)
        return [k for n, k in enumerate(o) if k not in o[:n]]

    def _busca(self, politica, vueltas=36, tope=6000):
        """Un camino de teclas que no lo mate en esas vueltas, en una copia de la maquina: en profundidad y sin repetir situaciones."""
        ini, c, p, visto = self.guarda(), self.camara, self.pos, set()
        self.camara = None
        pila = [(ini, [], iter(self._opciones(politica)))]
        sale, mejor = None, []
        while pila and tope:
            f, camino, ops = pila[-1]
            t = next(ops, None)
            if t is None:
                pila.pop()
                continue
            self.vuelve(f)
            tope -= 1
            if not self.vuelta(*t):
                if self.fin == FINAL:
                    sale = camino + [t]
                    break
                continue
            if self.pos > p + 0x60 and self.sube_ahora:
                sale = camino + [t]
                break
            if not self.caer and self.pos < p - 0x60:
                continue                               # se ha ido por un hueco que no tocaba
            k = self._clave()
            if k in visto:
                continue
            visto.add(k)
            if len(camino) + 1 > len(mejor):
                mejor = camino + [t]
            if len(camino) + 1 >= vueltas:
                sale = camino + [t]
                break
            pila.append((self.guarda(), camino + [t], iter(self._opciones(politica))))
        self.vuelve(ini)
        self.camara = c
        return sale

    def con_cuidado(self, politica):
        """Una vuelta con las teclas que dice la politica, si no mata; si mata, por el camino que encuentre _busca."""
        if not self.plan:
            self.plan = self._busca(politica)
            if not self.plan:
                raise Muerte("sin salida: pos=%03X x=%02X enemigo=%d" % (self.pos, self.x, self.enemigo))
            if len(self.plan) > 12:
                del self.plan[12:]
        return self.paso(*self.plan.pop(0))

    def hasta(self, cond, *teclas, tope=400):
        """Con cuidado, con esas teclas, hasta que se cumpla la condicion."""
        for _ in range(tope):
            if cond(self):
                return self
            if not self.con_cuidado(lambda g: teclas):
                raise Muerte("fin en %04X: pos=%03X x=%02X enemigo=%d" % (self.fin, self.pos, self.x, self.enemigo))
        raise Muerte("no llega: pos=%03X x=%02X y=%02X postura=%d col=%d" % (self.pos, self.x, self.y, self.postura, self.col))

    def quieto(self):
        """Hasta estar de pie en el suelo."""
        for _ in range(40):
            if self.postura == 0 and self.y == 0x50:
                return self
            self.con_cuidado(lambda g: ())
        raise Muerte("no se queda quieto: %d %02X" % (self.postura, self.y))

    # ------------------------------------------------------------------ por el castillo
    HUECOS = [215, 270, 303, 375, 457, 564, 719]       # la primera de las tres columnas sin suelo
    CUERDAS = [24, 79, 112, 184, 266, 373, 528]

    def hacia(self, col, cae=False):
        """Las teclas para ir a esa columna, saltando los huecos."""
        if self.postura == 4:
            return (ABAJO,)                            # se ha agarrado a una cuerda al saltar
        d = col - self.col
        if self.postura or d == 0:
            return ()
        lado, s = (DER, 1) if d > 0 else (IZQ, -1)
        borde = any(self.col + s * k in (h, h + 1, h + 2) for h in self.HUECOS for k in (1, 2)) and not (cae and abs(d) < 5)
        return (SALTA, lado) if borde and self.izquierda == (s < 0) else (lado,)

    def ir(self, col, cae=False):
        """Andando hasta esa columna. Con cae, el destino es un hueco."""
        for _ in range(900):
            if self.postura == 4 and cae or self.postura == 0 and self.col == col:
                return self
            if not self.con_cuidado(lambda g: g.hacia(col, cae)):
                raise Muerte("fin en %04X: pos=%03X x=%02X enemigo=%d" % (self.fin, self.pos, self.x, self.enemigo))
        raise Muerte("ir(%d) no llega: col=%d pos=%03X x=%02X" % (col, self.col, self.pos, self.x))

    def coge(self, col):
        """La calavera de esa columna, saltando si esta alta."""
        a = next(q + 1 for q, _f, at, _g in F.mapa()[col] if at == F.CALAVERA)
        for _ in range(400):
            if self.mem[a] != F.CALAVERA:              # tambien vale si la cogio de paso
                return self.quieto()
            self.con_cuidado(lambda g: g.hacia(col) if g.postura or g.col != col else (SALTA,))
        raise Muerte("no coge la de la columna %d" % col)

    def sube(self, col):
        """Por la cuerda de esa columna, hasta la planta de arriba."""
        p, self.sube_ahora = self.pos, True
        for _ in range(400):
            if self.pos > p + 0x60:
                self.sube_ahora = False
                return self.quieto()
            self.con_cuidado(lambda g: (SALTA,) if g.postura == 4 or g.postura == 0 and g.col == col else g.hacia(col))
        raise Muerte("no sube por la %d" % col)

    def baja(self, col):
        """Por el hueco que empieza en esa columna y por la cuerda de debajo, hasta el suelo."""
        p = self.pos
        self.caer = True
        self.ir(col + 1, cae=True)
        self.hasta(lambda s: s.pos < p - 0x60)
        self.caer = False
        self.hasta(lambda s: s.postura != 4, ABAJO)
        if self.pos > p - 0x60:
            raise Muerte("ha vuelto a subir")
        return self.quieto()

    def bebe(self):
        self.hasta(lambda s: s.pos == 0x40 and s.x == 0x10 and s.postura == 0, IZQ)
        self.hasta(lambda s: s.mem[0x5B09], ABAJO)
        return self.quieto()

    def intenta(self, f, veces=60):
        """Un objetivo. Si acaba mal, vuelve al punto de salida y lo intenta esperando un poco antes: los enemigos salen de otra manera."""
        a, k, azar = self.guarda(), len(self.teclado), random.Random(1)
        self.sin_morir = True
        for i in range(veces):
            try:
                self.azar = azar if i else None
                for _ in range(azar.randrange(0, 20 * i + 1)):
                    self.con_cuidado(lambda g: ())
                f(self)
                return self
            except Muerte:
                self.vuelve(a)
                self.plan, self.caer, self.sube_ahora = [], False, False
                del self.teclado[k:]
        raise RuntimeError("no sale")

    def repite(self, teclado):
        """La misma partida, vuelta a vuelta, con las teclas ya sabidas."""
        for t in teclado:
            self.paso(*t)
        return self

    def ruta(self, aviso=None, sabido=None):
        """El juego entero, de la entrada a la puerta."""
        G = Partida

        def puerta(g):
            g.hasta(lambda s: s.pos == 6 and s.postura == 0 and s.izquierda, IZQ)
            g.paso(PATADA)
            assert g.fin == FINAL
        c, sube, baja = (lambda n: ("calavera %d" % n, lambda g: G.coge(g, n))), (lambda n: ("cuerda %d" % n, lambda g: G.sube(g, n))), \
            (lambda n: ("hueco %d" % n, lambda g: G.baja(g, n)))
        bebe = ("la fuente", G.bebe)
        T = [c(56), sube(24), c(196), c(240), baja(270), bebe, c(91), c(124), sube(112), c(299), c(330), baja(303), sube(79), sube(266), c(432),
             c(387), c(468), c(502), c(535), c(569), baja(564), c(358), baja(375), c(171), c(134), sube(184), sube(373), sube(528), c(709),
             c(664), c(611), c(753), ("el mago", lambda g: g.hasta(lambda s: s.mem[0x5B1E], DER)), baja(719), baja(457), baja(270), bebe,
             sube(112), ("el dragon", lambda g: g.hasta(lambda s: s.mem[0x5B23], DER)),
             ("la llave", lambda g: g.hasta(lambda s: s.mem[0x5B20], DER)), baja(303), sube(79), baja(215), ("la puerta", puerta)]
        self.hitos = []
        if sabido:                                     # lo que ya estaba resuelto se repite
            self.repite(sabido[0])
            self.hitos = [tuple(h) for h in sabido[1]]
        for n, f in T[len(self.hitos):]:
            self.intenta(f)
            self.hitos.append((n, len(self.teclado)))
            if aviso:
                aviso(self, n)
        return self


if __name__ == "__main__":
    import json
    import time
    R = os.path.join(F.RAIZ, "tests", "ruta.json")
    t0 = time.time()

    def aviso(g, n):
        print("%-14s vuelta %5d  pos=%03X x=%02X calaveras=%2d vidas=%d azar=%04X  %4.0f s de juego (%.0f s)" % (
            n, len(g.teclado), g.pos, g.x, g.calaveras, g.vidas, g.w(0x5B27), g.ciclos / HZ, time.time() - t0), flush=True)
        with open(R, "w", encoding="utf-8", newline="\n") as f:
            json.dump([g.teclado, g.hitos], f)
    s = None
    if os.path.exists(R):
        with open(R, encoding="utf-8") as f:
            s = json.load(f)
    Partida().ruta(aviso, s)
