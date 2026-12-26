#!/usr/bin/env python3
"""Las pantallas de Nonamed dibujadas desde la cinta, con las cuentas del juego: el mapa, los dibujos con mascara, las letras y el marcador.
tools/coteja.py compara lo que sale de aqui con la VRAM del juego ejecutado.

Un Lienzo es la pantalla en RAM del juego: 6.144 bytes de dibujo y 768 atributos del Spectrum, que se guardan ya por lineas y casillas.
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
import formatos as F  # noqa: E402
from formatos import M, w  # noqa: E402

COL = np.frombuffer(bytes(M[F.COLORES:F.COLORES + 128]), np.uint8)


class Lienzo:
    def __init__(self, filas=24, columnas=32, atributo=0):
        self.bits = np.zeros((filas * 8, columnas), np.uint8)
        self.attr = np.full((filas, columnas), atributo, np.uint8)

    def pixeles(self):
        c = COL[self.attr].repeat(8, 0)
        b = np.unpackbits(self.bits, axis=1)
        pix = np.where(b, (c >> 4).repeat(8, 1), (c & 15).repeat(8, 1)).astype(np.uint8)
        return np.where(pix == 0, 1, pix).astype(np.uint8)              # el color 0 deja ver el fondo, que es negro (COLOR 1,1,1)

    def bytes_en(self, x, y, datos, ancho):
        """Un bloque sin mascara, en la columna x y la linea y."""
        d = np.frombuffer(bytes(datos), np.uint8).reshape(-1, ancho)
        self.bits[y:y + len(d), x:x + ancho] = d[:len(self.bits) - y]

    def colorea(self, x, fila, ancho, alto, at):
        self.attr[fila:fila + alto, x:x + ancho] = at


def espejo(a, ancho, filas, m=M):
    d = np.unpackbits(np.frombuffer(bytes(m[a:a + ancho * filas]), np.uint8).reshape(filas, ancho), axis=1)
    return np.packbits(d[:, ::-1], axis=1)


def _trozo(a, ancho, filas):
    return np.frombuffer(bytes(M[a:a + ancho * filas]), np.uint8).reshape(filas, ancho)


def piezas(a, ancho, alto, vuelto=False):
    """El dibujo y la mascara, tal como quedan en la memoria al darse la vuelta (0x9235).
    La mascara del ultimo dibujo de andar (0x6C60) no se espeja: 0x9246 se queda corto."""
    n = ancho * alto
    if not vuelto:
        return _trozo(a, ancho, alto), _trozo(a + n, ancho, alto)
    return espejo(a, ancho, alto), _trozo(a + n, ancho, alto) if a == 0x6C00 else espejo(a + n, ancho, alto)


def direccion(x, y):
    """La direccion de una columna y una linea en la pantalla del Spectrum, sin el 0x4000."""
    return (y & 0xC0) << 5 | (y & 7) << 8 | (y & 0x38) << 2 | x


def sitio(d):
    return (d >> 5 & 0xC0) | (d >> 8 & 7) | (d >> 2 & 0x38), d & 31


def borra_dragon(li, pos):
    """0x62D4: 88 lineas a cero, tantas columnas como se ven del dragon, desde el borde derecho."""
    k = (pos & 0xFF) - 0x36 + 1
    if k > 0:
        li.bits[24:112, 32 - k:] = 0


def dibuja(li, a, x, y, ancho, alto, color, vuelto=False, ejex=8):
    """0x9162. x en pixeles (el juego la redondea a columnas)."""
    if y + alto > 0x80:
        return
    d, ma = piezas(a, ancho, alto, vuelto)
    c = x // ejex
    for k in range(alto):
        for j in range(ancho):
            yy, xx = sitio(direccion(c, y + k) + j)
            if yy < len(li.bits):
                li.bits[yy, xx] = li.bits[yy, xx] & ~ma[k, j] | d[k, j]
    f0, nf = y // 8, (y + alto - 1) // 8 - y // 8 + 1
    for f in range(f0, f0 + nf):
        for j in range(ancho):
            q = f * 32 + c + j
            li.attr[q // 32, q % 32] = color


class Casillas:
    """El mapa con sus casillas animadas: 0x909B cambia el bit 0 del numero de las de la lista; las del dragon, una vez si y otra no."""

    def __init__(self, mago=False):
        self.mapa, self.cambia, self.par, self.calaveras = F.mapa(), {}, 0, set(F.calaveras())
        self.mago(mago)

    def mago(self, con):
        self.lista = F.ANIMADAS + (F.MAGO_1 if con else F.MAGO_0)

    def _da(self, l):
        for a in l:
            self.cambia[a - 2] = self.cambia.get(a - 2, 0) ^ 1

    def anima(self):
        self._da(self.lista)
        self.par ^= 1
        if self.par:
            self._da(F.DRAGON)

    def anima_dragon(self):
        self._da(F.DRAGON)

    def casilla(self, col, a, fila, at, g):
        if at == F.CALAVERA and (col, fila) not in self.calaveras:
            return 0, 0x7000
        return at, ((g >> 3 ^ self.cambia.get(a, 0)) << 3)

    def pinta(self, li, col0, x0=0, y0=0, ancho=32):
        for x in range(ancho):
            if col0 + x >= F.COLUMNAS:
                break
            for a, fila, at, g in self.mapa[col0 + x]:
                at, g = self.casilla(col0 + x, a, fila, at, g)
                if g >= 0:
                    li.bits[(y0 + fila) * 8:(y0 + fila) * 8 + 8, x0 + x] = np.frombuffer(bytes(M[g:g + 8]), np.uint8)
                li.attr[y0 + fila, x0 + x] = at


def letra(li, c, x, y, at=None):
    """0x60BB: x en columnas. Devuelve la columna siguiente."""
    if c < 0x45:
        li.bytes_en(x, y, M[0x8720 + 32 * c:0x8740 + 32 * c], 2)
        n = 2
    else:
        li.bytes_en(x, y, M[0x8FC0 + 16 * (c - 0x45):0x8FD0 + 16 * (c - 0x45)], 1)
        n = 1
    if at is not None:
        li.colorea(x, y // 8, n, 2, at)
    return x + n


def texto(li, a, n, dir_pantalla):
    """n letras de a en una direccion de la pantalla del Spectrum (0x5D91)."""
    x, y = dir_pantalla & 31, (dir_pantalla >> 5 & 7 | dir_pantalla >> 8 & 0x18) * 8
    for c in M[a:a + n]:
        x = letra(li, c, x, y)


def marcador(li, vidas=5, icono=0x20, fila0=16):
    """El tercio de abajo (0x5000 y 0x5A00). La cifra y el icono los pone 0x5DA0."""
    for y in range(64):
        o = 0x5000 | (y & 7) << 8 | (y & 0x38) << 2
        li.bits[fila0 * 8 + y] = np.frombuffer(bytes(M[o:o + 32]), np.uint8)
    li.attr[fila0:fila0 + 8] = np.frombuffer(bytes(M[0x5A00:0x5B00]), np.uint8).reshape(8, 32)
    letra(li, icono, 15, fila0 * 8 + 32)
    letra(li, 0x21 + vidas, 18, fila0 * 8 + 32)


def heroe(li, x, y, postura=0, dibujo=8, izquierda=False):
    """0x9126"""
    if postura & 1:
        a, an, al = 0x6E80, 3, 24
    elif postura & 4:
        a, an, al = w(0x992F + 2 * dibujo), 2, 32
    elif postura & 8:
        a, an, al = 0x6D80, 4, 32
    else:
        a, an, al = w(0x98EE + 2 * dibujo), 3, 32
    dibuja(li, a, x, y, an, al, 7, izquierda)


def portada():
    li = Lienzo()
    d = F.PORTADA
    b = 0xA000 - 0x9E98
    for y in range(192):
        o = b + ((y & 0xC0) << 5 | (y & 7) << 8 | (y & 0x38) << 2)
        li.bits[y] = np.frombuffer(d[o:o + 32], np.uint8)
    li.attr[:] = np.frombuffer(d[b + 0x1800:b + 0x1B00], np.uint8).reshape(24, 32)
    return li


def letreros(li):
    """Los tres de arriba del menu, las tres opciones y los creditos de abajo (0x8535-0x858D)."""
    creditos = Lienzo()
    for a, n, d in ((0x8789, 15, 0x4000), (0x87AE, 12, 0x4064), (0x87C6, 16, 0x40A0)):
        texto(creditos, a, n, d)
    li.bits[128:] = creditos.bits[:64]
    for a, n, d in ((0x8770, 11, 0x4009), (0x877B, 14, 0x48C1), (0x8798, 11, 0x408A), (0x87A3, 11, 0x484A), (0x87BA, 12, 0x40EA)):
        texto(li, a, n, d)
    li.attr[:] = np.frombuffer(bytes(M[0x874C:0x8764]), np.uint8)[:, None]


def casilla(li, a, x, fila, at=None):
    li.bits[fila * 8:fila * 8 + 8, x] = np.frombuffer(bytes(M[a:a + 8]), np.uint8)
    if at is not None:
        li.attr[fila, x] = at


def menu(x=0, y=0x40, postura=4, dibujo=0, cuerda=True, borra=True):
    """El menu con el heroe donde se diga (0x85BE)."""
    li = Lienzo()
    letreros(li)
    if borra:
        li.bits[16:96, 0:10] = 0
    if cuerda:
        casilla(li, 0x73B8, 5, 1, 5)
        for f in range(2, 11):
            casilla(li, 0x73C0, 5, f, 0x47)
        casilla(li, 0x73C8, 5, 11, 0x47)
        for k in range(5):
            casilla(li, 0x71C0 + 8 * k, 7 + k, 6, 6)
            casilla(li, 0x71C0 + 8 * k, k, 12)
            casilla(li, 0x71C0 + 8 * k, 5 + k, 12)
        li.attr[12, 0:10] = 6
    heroe(li, x, y, postura, dibujo)
    return li


def pide_tecla(k):
    """Uno de los cinco letreros de la redefinicion (0x897D). Los colores, uno por fila, los reparte el telon."""
    li = Lienzo()
    for a, n, d in ((0x87D6, 14, 0x40A2), (0x87E4, 5, 0x480C), (w(0x895F + 4 * k), 10 if k == 1 else 9, 0x48C8)):
        texto(li, a, n, d)
    for f, at in ((5, 5), (6, 3), (8, 5), (9, 3), (14, 7), (15, 4)):
        li.attr[f] = at
    return li


def fuera(rota=False):
    """La puerta del final (0x64CA)."""
    li = Lienzo(16)
    li.attr[:16] = 6
    li.bytes_en(0, 48, M[0x7DA0:0x7FA0], 8)
    li.attr[8:14, 2:6] = 2
    li.attr[8, 2] = li.attr[8, 5] = 6
    if rota:
        li.bytes_en(2, 64, M[0x6F10:0x6FD0], 4)
    return li


def suelo_de_fuera(li):
    li.attr[15, 0:30] = 0x10
    for k in range(30):
        casilla(li, 0x71C0 + 8 * (k % 5), k, 14)
    for k in range(15):
        for j in range(2):
            casilla(li, 0x71F8 + 8 * j, 2 * k + j, 15)
