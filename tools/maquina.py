#!/usr/bin/env python3
"""Nonamed ejecutado entero en un MSX1 pequeno escrito en C (tools/z80msx.c), que se compila solo la primera vez con gcc.

carga() hace lo mismo que el cargador en BASIC de la cinta: ejecuta la pantalla de carga (0x9E98), el segundo fichero (0x9BDC, que
busca RAM debajo del BASIC y reparte los datos) y salta al tercero (0x84D0). La BIOS es la ROM de un MSX1 (variable MSX_BIOS): el juego la
usa para leer teclado y mando y para el PSG, y sus primeros 8 KB son ademas sus numeros al azar.

El juego no espera al barrido: el tiempo son ciclos, a 3.579.545 por segundo, contados por el emulador (con la interrupcion a 50 Hz).
"""
import ctypes
import os
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

HZ = 3579545
BUCLE, MENU, PARTIDA = 0x9021, 0x88CF, 0x86F6
# tecla: fila y bit del teclado
TECLA = {"0": (0, 0), "1": (0, 1), "2": (0, 2), "3": (0, 3), "espacio": (8, 0), "q": (4, 6), "a": (2, 6), "p": (4, 5), "o": (4, 4), "esc": (7, 2),
         "h": (3, 5), "l": (4, 1), "z": (5, 7), "x": (5, 5), "n": (4, 3), "m": (4, 2), "k": (4, 0), "g": (3, 4), "s": (5, 0),
         "r": (4, 7), "coma": (2, 2)}
MANDO = {"arriba": 0, "abajo": 1, "izquierda": 2, "derecha": 3, "boton": 4}


class _Z(ctypes.Structure):
    _fields_ = [(n, ctypes.c_uint16) for n in ("pc", "sp", "ix", "iy")] + \
               [(n, ctypes.c_uint8) for n in "a f b c d e h l a2 f2 b2 c2 d2 e2 h2 l2 iff im halt r".split()]


def bios():
    r = os.environ.get("MSX_BIOS") or "C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom"
    if not os.path.exists(r):
        raise SystemExit("falta la BIOS de un MSX1: pon su ruta en MSX_BIOS")
    with open(r, "rb") as f:
        return f.read()[:0x8000]


def _dll():
    c, o = os.path.join(AQUI, "z80msx.c"), os.path.join(RAIZ, "work", "z80msx.dll" if os.name == "nt" else "z80msx.so")
    if not os.path.exists(o) or os.path.getmtime(o) < os.path.getmtime(c):
        gcc = next((g for g in ("C:/msys64/mingw64/bin/gcc.exe",) if os.path.exists(g)), "gcc")
        env = dict(os.environ, PATH=os.path.dirname(gcc) + os.pathsep + os.environ["PATH"], TMP=os.path.dirname(o), TEMP=os.path.dirname(o))
        subprocess.run([gcc, "-O2", "-shared", "-static-libgcc", "-o", o, c], check=True, env=env)
    return ctypes.CDLL(o)


L = _dll()
L.corre.argtypes, L.corre.restype = [ctypes.c_int64], ctypes.c_int64


def _tira(n, tam, tipo=ctypes.c_uint8):
    return (tipo * tam).in_dll(L, n)


class Maquina:
    """Solo puede haber una a la vez: la memoria es la de la DLL."""

    def __init__(self):
        L.prepara()
        self.mem, self.rom, self.vram, self.vr = _tira("ram", 65536), _tira("rom", 32768), _tira("vram", 16384), _tira("vr", 8)
        self.psg, self.teclas, self.para = _tira("psg", 16), _tira("teclas", 16), _tira("para", 65536)
        self.fue, self.leida, self.escrita = _tira("fue", 65536), _tira("leida", 65536), _tira("escrita", 65536)
        self._log = _tira("log_psg", 1 << 20, ctypes.c_int64)
        self._nlog, self._reloj = ctypes.c_int.in_dll(L, "n_psg"), ctypes.c_int64.in_dll(L, "reloj")
        self._prox = ctypes.c_int64.in_dll(L, "proxima")
        self._mando, self._a8 = ctypes.c_uint8.in_dll(L, "mando"), ctypes.c_uint8.in_dll(L, "a8")
        self._ref, self._mal, self._parado = (ctypes.c_int.in_dll(L, n) for n in ("refresco", "desconocida", "parado"))
        self.z = _Z.in_dll(L, "z")
        for t in (self.mem, self.vram, self.vr, self.psg, self.para, self.fue, self.leida, self.escrita, self.z):
            ctypes.memset(ctypes.addressof(t), 0, ctypes.sizeof(t))
        self.rom[:] = bios()
        self._a8.value, self._nlog.value, self._reloj.value, self._ref.value, self._mal.value = 0xF0, 0, 0, 0, -1
        self._prox.value = 71364
        L.mete(bytes(7))
        self.pulsa()
        # la memoria del sistema como la deja la BIOS al arrancar, hasta donde le hace falta a SCREEN 2, y COLOR 15,1,1
        self.mem[0xF380:0xF410] = self.rom[0x7F27:0x7F27 + 0x90]
        self.mem[0xFD9A:0xFFCA] = bytes([0xC9]) * (0xFFCA - 0xFD9A)
        self.mem[0xF3E9:0xF3EC] = bytes([15, 1, 1])
        self.mem[0xF3DF:0xF3E7] = bytes([0x00, 0xE0, 0, 0, 0, 0, 0, 0xF1])
        self.vr[1] = 0xE0
        self.z.sp = 0x84A0                               # CLEAR 13,33998 deja la pila debajo de 0x84CE
        self.z.iff, self.z.im = 1, 1

    ciclos = property(lambda s: s._reloj.value)
    pc = property(lambda s: s.z.pc)

    def _corre(self, tope=40_000_000_0):
        L.corre(tope)
        if not self._parado.value:
            raise RuntimeError("no llega: pc=%04X, opcode sin hacer %X" % (self.z.pc, self._mal.value & 0xFFFFF))

    def hasta_pc(self, *pcs, tope=400_000_000):
        """Hasta que toque ejecutar una de esas direcciones; si ya esta en ella, hasta la proxima vez."""
        for p in pcs:
            self.para[p] = 1
        try:
            self._corre(tope)
        finally:
            for p in pcs:
                self.para[p] = 0
        return self.z.pc

    def llama(self, d, a=None, bc=None, de=None, hl=None, ix=None):
        """call d con esos registros, hasta que vuelve."""
        z, pc = self.z, self.z.pc
        if a is not None:
            z.a = a
        for r, v in (("bc", bc), ("de", de), ("hl", hl)):
            if v is not None:
                setattr(z, r[0], v >> 8), setattr(z, r[1], v & 255)
        if ix is not None:
            z.ix = ix
        z.sp -= 2
        self.mem[z.sp], self.mem[z.sp + 1] = 0xF6, 0xFF
        z.pc = d
        self.hasta_pc(0xFFF6)
        z.pc = pc

    def pon(self, a, datos):
        self.mem[a:a + len(datos)] = bytes(datos)

    def portada(self):
        ini, _fin, arr, d = F.BINES[0]
        self.pon(ini, d)
        self.llama(arr)
        return self

    def carga(self, portada=True):
        """La cinta entera, hasta el primer paso del juego (0x84F4)."""
        if portada:
            self.portada()
        self.pon(F.BINES[1][0], F.BINES[1][3])
        self.llama(0x9BDC)
        assert self.mem[0x84CF] != 0xFF, "no hay RAM"
        self.pon(F.BINES[2][0], F.BINES[2][3])
        self.z.pc = 0x84D0
        self.hasta_pc(0x84F4)
        return self

    def al_menu(self):
        self.hasta_pc(MENU)
        return self

    def guarda(self):
        o = ctypes.create_string_buffer(7)
        L.saca(o)
        return (bytes(self.mem), bytes(self.vram), bytes(self.vr), bytes(self.psg), bytes(self.z), o.raw, self.ciclos, self._ref.value, self._a8.value,
                self._prox.value)

    def vuelve(self, f):
        for t, v in zip((self.mem, self.vram, self.vr, self.psg), f):
            ctypes.memmove(t, v, len(v))
        ctypes.memmove(ctypes.addressof(self.z), f[4], len(f[4]))
        L.mete(f[5])
        self._reloj.value, self._ref.value, self._a8.value, self._prox.value, self._nlog.value, self._mal.value = f[6], f[7], f[8], f[9], 0, -1
        return self

    def pulsa(self, *teclas):
        self.teclas[:] = bytes([0xFF]) * 16
        self._mando.value = 0xFF
        for t in teclas:
            if t in MANDO:
                self._mando.value &= ~(1 << MANDO[t]) & 0xFF
            else:
                f, b = TECLA[t]
                self.teclas[f] &= ~(1 << b) & 0xFF

    def al_psg(self, vacia=True):
        """[(ciclo, registro, valor)] desde la ultima vez."""
        v = [(x >> 12, x >> 8 & 15, x & 255) for x in self._log[:self._nlog.value]]
        if vacia:
            self._nlog.value = 0
        return v

    def w(self, a):
        return self.mem[a] | self.mem[a + 1] << 8

    def indices(self):
        import pantalla
        return pantalla.indices(self.vram, self.vr)

    def imagen(self, escala=1):
        import pantalla
        return pantalla.a_imagen(self.indices(), escala)


if __name__ == "__main__":
    import time
    t = time.time()
    g = Maquina().carga()
    g.hasta_pc(0x851A)
    dif = [hex(a) for a in range(0x5D8E, 0xECF0) if g.mem[a] != F.M[a] and not F.HUECO(a) and not 0xE9FD <= a < 0xEA3D]
    print("cargado, pc=%04X; distinto de lo que dice formatos.py: %s" % (g.pc, dif))
    g.al_menu()
    print("en el menu a los %.2f s; ha costado %.2f s" % (g.ciclos / HZ, time.time() - t))
