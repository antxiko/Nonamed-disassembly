#!/usr/bin/env python3
"""Nonamed (Dinamic, MSX, cinta): donde esta cada cosa y como se lee. Todo sale de los listados (src/) y de la cinta.

  BINES  los tres BIN de la cinta: (carga, fin, arranque, bytes)
  M      el juego en las direcciones donde se ejecuta (0x5000-0xECEF; ver tools/monta_cinta.py)
"""
import os
import struct
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import monta_cinta  # noqa: E402

TSX = os.path.join(RAIZ, "nonamed.tsx")


def bloques_kcs(ruta=TSX):
    """Los bloques de datos (KCS, 0x4B) del TSX, en orden."""
    with open(ruta, "rb") as f:
        d = f.read()
    assert d[:8] == b"ZXTape!\x1a", "no es un TSX"
    i, out = 10, []
    while i < len(d):
        t = d[i]
        if t == 0x4B:
            n = struct.unpack_from("<I", d, i + 1)[0]
            out.append(d[i + 17:i + 5 + n])
            i += 5 + n
        elif t == 0x35:
            i += 21 + struct.unpack_from("<I", d, i + 17)[0]
        elif t == 0x32:
            i += 3 + struct.unpack_from("<H", d, i + 1)[0]
        else:
            raise SystemExit("bloque 0x%02X" % t)
    return out


def ficheros():
    b = bloques_kcs()
    assert len(b) == 8 and all(b[i][10:16] == b"noname" for i in (0, 2, 4, 6))
    bins = []
    for p in (b[3], b[5], b[7]):
        ini, fin, arr = struct.unpack_from("<HHH", p)
        assert len(p) == fin - ini + 7
        bins.append((ini, fin, arr, p[6:]))
    return b[1], bins


BASIC, BINES = ficheros()
PORTADA = BINES[0][3]
M = bytearray(0x5000) + monta_cinta.juego(BINES[1][3], BINES[2][3])
M += bytes(0x10000 - len(M))


def HUECO(a):
    """Direcciones que la cinta no llena."""
    return a < 0x5000 or 0x5800 <= a < 0x5A00 or 0x5B00 <= a < 0x5D8E or 0x7FFD <= a < 0x84D0 or a >= 0xECF0


def w(a, m=M):
    return m[a] | m[a + 1] << 8


COLORES = 0x986D                                       # atributo del Spectrum -> color del MSX (0x8940, 0xEBD7)
MAPA, FIN_MAPA, COLUMNAS, PLANTA = 0xAFB0, 0xE43C, 768, 192
CASILLAS = (0x7000, 0x7800)
SUELO = 14                                             # la fila que mira 0x9037
CALAVERA = 0x38                                        # 0x9090

# sala: primera columna, ultima posicion de la pantalla, nombre
DERECHOS = [w(0x990F + 2 * i) for i in range(8)]
IZQUIERDOS = [w(0x991F + 2 * i) for i in range(8)]
SALAS = [(a, min(x for x in DERECHOS if x >= a) + 31) for a in sorted(IZQUIERDOS)]


def mapa(m=M):
    """768 columnas: [(direccion, fila, atributo sin el bit 7, direccion de los 8 bytes de la casilla)]"""
    a, out = MAPA, []
    for _ in range(COLUMNAS):
        c = []
        while m[a] != 0xFF:
            assert not m[a] & 0x17, "%04X" % a
            at, n = m[a + 1], m[a + 2]
            c.append((a, m[a] >> 5 | m[a] & 8, at & 0x7F, CASILLAS[at >> 7] + 8 * n))
            a += 3
        a += 1
        out.append(c)
    assert m is not M or a == FIN_MAPA
    return out


def calaveras():
    """(columna, fila) de las 20, por la tabla de 0x7FD1 (0x86FC)."""
    donde = {a + 1: (c, f) for c, l in enumerate(mapa()) for a, f, _at, _n in l}
    return sorted(donde[w(0x7FD1 + 2 * i) + 0xEBB0 & 0xFFFF] for i in range(20))


def animadas(tabla, n):
    return [x for x in (w(tabla + 2 * i) for i in range(n)) if x]


ANIMADAS = animadas(0x993F, 17) + animadas(0x9971, 24)  # las de todo el juego, menos las del mago (0x909B)
MAGO_0, MAGO_1 = animadas(0x66B0, 8), animadas(0x99FB, 7)  # sin las 20 calaveras y con ellas (0x8714, 0x9106)
DRAGON = animadas(0x99A1, 9)                           # a la mitad de velocidad (0x90B3)

# dibujo: direccion, bytes de ancho, lineas, con mascara detras, color
DIBUJOS = {
    "anda": [(0x66C0 + 0xC0 * i, 3, 32, 1, 7) for i in range(8)], "de_pie": [(0x6CC0, 3, 32, 1, 7)], "patada": [(0x6D80, 4, 32, 1, 7)],
    "agachado": [(0x6E80, 3, 24, 1, 7)], "cuerda": [(w(0x992F + 2 * i), 2, 32, 1, 7) for i in range(4)],
    "pajaro": [(w(0x9A25 + 2 * i), 3, 24, 1, 5) for i in range(8)], "pajaro_se_va": [(0x9AF0, 3, 24, 1, 5)],
    "demonio": [(w(0x9A1B + 2 * i), 5, 40, 1, 4) for i in range(2)], "demonio_encoge": [(w(0x9A1F + 2 * i), 5, 40, 1, 4) for i in range(3)],
    "resto": [(0xA860, 1, 8, 1, 4)],
    "esqueleto": [(w(0x9A11 + 2 * i), 3, 32, 1, 7) for i in range(4)], "esqueleto_se_va": [(0x9B80, 3, 32, 1, 7)],
    "hacha": [(w(0x9A37 + 2 * i), 2, 16, 1, 5) for i in range(4)], "hacha_se_va": [(0x9AB0, 2, 16, 1, 5)],
    "rueda": [(w(0x9A41 + 2 * i), 2, 16, 1, 6) for i in range(4)], "rueda_se_va": [(0x9A70, 2, 16, 1, 6)],
}
LETRAS = {0x20: " ", 0x3B: "{calavera}", 0x3C: "{1}", 0x3D: "{2}", 0x3E: "{3}", 0x3F: "{4}", 0x40: "J", 0x41: "{llave}", 0x42: "Q", 0x43: "Z",
          0x44: "W", 0x45: "I", 0x46: ":", 0x47: ".", 0x48: "-"}
LETRAS.update({0x21 + i: c for i, c in enumerate("012345")})
LETRAS.update({0x27 + i: c for i, c in enumerate("ABCDEFGHKLMNOPRSTUVY")})
TEXTOS = [(0x5DA3, 14), (0x8770, 11), (0x877B, 14), (0x8789, 15), (0x8798, 11), (0x87A3, 11), (0x87AE, 12), (0x87BA, 12), (0x87C6, 16),
          (0x87D6, 14), (0x87E4, 5), (0x87E9, 9), (0x87F2, 10), (0x87FC, 9), (0x8805, 9), (0x880E, 9), (0x8817, 10)]


def texto(a, n):
    return "".join(LETRAS[c] for c in M[a:a + n])


if __name__ == "__main__":
    print(SALAS, calaveras())
    for a, n in TEXTOS:
        print("%04X %r" % (a, texto(a, n)))
