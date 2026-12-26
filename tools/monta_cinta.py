#!/usr/bin/env python3
"""La cinta, en las dos direcciones.

  prepara   de los bloques que saca tools/tsx_parse.py (work/cinta) a los binarios que se desensamblan:
              portada.raw   el primer BIN, 0x9E98-0xBAFF
              traslado.raw  el principio del segundo BIN, 0x9BDC-0x9CEF: el programa que reparte el resto
              nonamed.raw   el juego en las direcciones donde se ejecuta, 0x5000-0xECEF. Los tres huecos (0x5800-0x59FF,
                            0x5B00-0x5D8D y 0x7FFD-0x84CF) no vienen en la cinta y salen a cero
  monta     de lo ensamblado (work/monta/*.bin) y src/cargador.bas a la cinta entera, y mira que su sha256 es el de la original

El segundo BIN, 0x9BDC-0xD6D8, por trozos (0x9BF6 y 0x84FC hacen los traslados):
  0x9BDC-0x9CEF  el programa
  0x9CF0-0xA4EF  a 0x5000-0x57FF
  0xA4F0-0xA5EF  a 0x5A00-0x5AFF
  0xA5F0-0xABB7  a 0x4000-0x45C7 y de ahi a 0xDE77-0xE43E
  0xABB8-0xCE26  a 0x5D8E-0x7FFC
  0xCE27-0xD6D8  a 0x45C7-0x4E78 y de ahi a 0xE43E-0xECEF: pisa el ultimo byte del tercer trozo (PISADO)
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = "b6db654aa5cb9c09f472d9884fd3182383e01756e6ff71f2ee8bd3247eec2ce2"
ORG = 0x5000
DOS = 0x9BDC
TRES = 0x84D0
# (principio en el BIN, principio en la memoria, largo)
TROZOS = [(0x9CF0, 0x5000, 0x800), (0xA4F0, 0x5A00, 0x100), (0xA5F0, 0xDE77, 0x5C7), (0xABB8, 0x5D8E, 0x226F),
          (0xCE27, 0xE43E, 0x8B2)]
PISADO = 0xABB7
FIN = 0xECF0


def cabecera(carga, fin, arranque):
    return struct.pack("<HHH", carga, fin, arranque)


def juego(dos, tres):
    j = bytearray(FIN - ORG)
    for a, d, n in TROZOS:
        j[d - ORG:d - ORG + n] = dos[a - DOS:a - DOS + n]
    j[TRES - ORG:TRES - ORG + len(tres)] = tres
    return bytes(j)


def prepara():
    lee = lambda f: open(os.path.join(W, "cinta", f), "rb").read()
    uno, dos, tres = (lee(f)[6:] for f in ("07_noname.bin", "09_noname.bin", "11_noname.bin"))
    for n, d in (("portada", uno), ("traslado", dos[:0x9CF0 - DOS]), ("nonamed", juego(dos, tres))):
        open(os.path.join(W, n + ".raw"), "wb").write(d)


def ficheros(d):
    """Los cuatro ficheros de la cinta: (tipo, contenido por bloques), desde la carpeta de lo ensamblado."""
    lee = lambda f: open(os.path.join(d, f + ".bin"), "rb").read()
    bas = open(os.path.join(RAIZ, "src", "cargador.bas"), "rb").read()
    uno, tr, j = lee("portada"), lee("traslado"), lee("nonamed")
    dos = bytearray(tr)
    for a, m, n in TROZOS:
        if len(dos) == PISADO - DOS:
            dos.append(PISADO_VALE)
        assert len(dos) == a - DOS
        dos += j[m - ORG:m - ORG + n]
    return [(0xEA, bas), (0xD0, cabecera(0x9E98, 0xBAFF, 0x9E98) + uno), (0xD0, cabecera(DOS, 0xD6D8, DOS) + bytes(dos)),
            (0xD0, cabecera(TRES, 0xDE76, TRES) + j[TRES - ORG:0xDE77 - ORG])]


PISADO_VALE = 0xC3            # 0xABB7: se copia a 0x45C7 y el trozo siguiente lo tapa


def monta(d):
    datos = []
    for tipo, cont in ficheros(d):
        datos += [bytes([tipo] * 10) + b"noname", cont]
    man = json.load(open(os.path.join(RAIZ, "src", "cinta.json"), encoding="utf-8"))
    out, q = bytearray(b"ZXTape!\x1a" + bytes(man["version"])), iter(datos)
    for b in man["blocks"]:
        head = bytes.fromhex(b["head"])
        out.append(b["id"])
        if b["id"] == 0x4B:
            pay = next(q)
            out += struct.pack("<I", len(head) + len(pay)) + head + pay
        else:
            out += head
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    t = monta(sys.argv[2])
    h = hashlib.sha256(t).hexdigest()
    print("  cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    return h != SHA


if __name__ == "__main__":
    sys.exit(main())
