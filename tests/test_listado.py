"""Lo que se puede comprobar con los listados y la cinta, sin ejecutar el juego. Solo la biblioteca de Python."""
import hashlib
import json
import os
import re
import shutil
import struct
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cinta as MC  # noqa: E402

MODS = ("portada", "traslado", "nonamed")
HUERFANAS = [0xE5D2, 0x9857, 0x665F, 0x6675, 0x6693]


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def asm(m):
    return lee("src", m + ".asm")


def instrucciones(m):
    """(direccion, texto, comentario) de cada linea de codigo."""
    r = []
    for ln in asm(m).splitlines():
        x = re.match(r"^\t([^;]*?)\s*(?:;ld [a-z]+,[a-z]+\s+|;[a-z]+ [a-z,]+\s+)?;([0-9a-f]{4})\b\s*(;.*)?$", ln)
        if x and not x.group(1).startswith("def"):
            r.append((int(x.group(2), 16), x.group(1), x.group(3) or ""))
    return r


class Cinta(unittest.TestCase):
    def test_sha_de_la_cinta(self):
        with open(F.TSX, "rb") as f:
            self.assertEqual(hashlib.sha256(f.read()).hexdigest(), MC.SHA)

    def test_los_listados_rehacen_la_cinta(self):
        d = os.path.join(RAIZ, "work", "prueba")
        os.makedirs(d, exist_ok=True)
        pasmo = shutil.which("pasmo") or os.path.expanduser("~/AppData/Local/Programs/pasmo/pasmo.exe")
        for m in MODS:
            subprocess.run([pasmo, "--bin", os.path.join(RAIZ, "src", m + ".asm"), os.path.join(d, m + ".bin")], check=True,
                           capture_output=True)
        self.assertEqual(hashlib.sha256(MC.monta(d)).hexdigest(), MC.SHA)

    def test_cabeceras(self):
        self.assertEqual([b[:3] for b in F.BINES], [(0x9E98, 0xBAFF, 0x9E98), (0x9BDC, 0xD6D8, 0x9BDC), (0x84D0, 0xDE76, 0x84D0)])

    def test_el_cargador(self):
        self.assertEqual(F.BASIC.rstrip(b"\x1a\0").decode("ascii"),
                         '10 CLEAR13,33998!:COLOR 1,1,1\r\n20 BLOAD"cas:",R:GOTO 20\r\n')

    def test_ni_ano_ni_firma_de_la_casa(self):
        """La cinta no dice el ano ni Dinamic en ningun fichero; solo los metadatos del TSX."""
        todo = F.BASIC + b"".join(b[3] for b in F.BINES)
        for t in (b"DINAMIC", b"Dinamic", b"1986", b"1987"):
            self.assertNotIn(t, todo)
        textos = "".join(F.texto(a, n) for a, n in F.TEXTOS)
        self.assertNotIn("DINAMIC", textos)


class Listado(unittest.TestCase):
    def test_medio_listado_comentado(self):
        for m in MODS:
            i = instrucciones(m)
            self.assertGreaterEqual(sum(1 for x in i if x[2]) / len(i), 0.5, m)

    def test_rutinas_llamadas_con_nombre(self):
        for m in MODS:
            sin = set(re.findall(r"^\tcall (?:\w+,)?(L_[0-9A-F]{4})", asm(m), re.M))
            # las dos entradas a mitad de un salto de la tabla de 0xEA3D
            self.assertEqual(sin, {"L_EA54", "L_EA56"} if m == "nonamed" else set(), m)

    def test_ni_un_byte_sin_explicar(self):
        for m in MODS:
            self.assertNotIn("sin identificar", asm(m), m)

    def test_nadie_llega_a_lo_que_se_da_por_muerto(self):
        """Ni una palabra ni un salto relativo del codigo trazado lleva a esas rutinas, salvo las que son de ellas mismas."""
        propio = set(range(0xE5D2, 0xE65D)) | set(range(0x9857, 0x986C)) | set(range(0x665F, 0x66B0))
        for a, t, _c in instrucciones("nonamed"):
            if a in propio:
                continue
            for h in HUERFANAS:
                self.assertNotIn("0%04xh" % h, t)
        for h in HUERFANAS:
            sitios = [a for a in range(0x5000, 0xECEF) if F.w(a) == h and a not in propio]
            self.assertEqual(sitios, [], hex(h))


class Datos(unittest.TestCase):
    def test_mapa(self):
        m = F.mapa()                                   # comprueba el fin en 0xE43C y que los bits que sobran del sitio son cero
        self.assertEqual(len(m), 768)
        self.assertEqual(F.SALAS, [(0, 63), (64, 127), (128, 191), (192, 287), (288, 351), (352, 383), (384, 575), (576, 767)])

    def test_las_escaleras_son_192_columnas(self):
        """Todas las subidas y bajadas llevan a la columna que esta justo encima o debajo."""
        ini, a = {}, F.MAPA
        for c in range(768):
            ini[a] = c
            while F.M[a] != 0xFF:
                a += 3
            a += 1
        for t, d in ((0x99B3, (192,)), (0x99CB, (192,)), (0x99E3, (-192, -191))):   # al caer puede dar antes un paso (0x97AD)
            for i in range(6):
                self.assertIn(ini[F.w(t + 4 * i + 2)] - F.w(t + 4 * i), d)
        self.assertEqual((ini[0xC507], ini[0xB784], ini[0xC724]), (0x120, 0x60, 0x13F))

    def test_calaveras(self):
        c = F.calaveras()
        self.assertEqual(len(set(c)), 20)
        m = F.mapa()
        todas = sorted((k, f) for k, l in enumerate(m) for _a, f, at, _g in l if at == F.CALAVERA)
        self.assertEqual(todas, c)
        por_sala = [sum(a <= k <= b for k, _f in c) for a, b in F.SALAS]
        self.assertEqual(por_sala, [1, 2, 2, 2, 2, 1, 6, 4])

    def test_huecos_y_cuerdas(self):
        m = F.mapa()
        huecos = [c for c, l in enumerate(m) if not any(f == F.SUELO for _a, f, _t, _g in l)]
        self.assertEqual(huecos, [x + k for x in (215, 270, 303, 375, 457, 564, 719) for k in range(3)])
        cuerdas = {c: sorted(f for _a, f, at, _g in l if at == 0x47) for c, l in enumerate(m)}
        cuerdas = {c: f for c, f in cuerdas.items() if f}
        self.assertEqual(sorted(cuerdas), [24, 79, 112, 184, 266, 373, 528])
        self.assertEqual(cuerdas[112], [1, 2, 3, 4, 5, 6])                  # la corta
        self.assertEqual(cuerdas[528], [7, 8])                              # la columna de la sala 7
        self.assertEqual(cuerdas[24], list(range(1, 13)))

    def test_mascara_sin_espejar(self):
        """0x9235 espeja dos veces 240 filas de 3 bytes: 1.440 bytes, y los ocho dibujos de andar con su mascara son 1.536."""
        self.assertEqual(0x66C0 + 2 * 240 * 3, 0x6C60)
        self.assertEqual(0x66C0 + 8 * 192, 0x6CC0)

    def test_puntero_del_dragon(self):
        """0x61B1 mira una casilla que vale 0x30 y no es del dragon."""
        donde = {a + 2: (c, f) for c, l in enumerate(F.mapa()) for a, f, _t, _g in l}
        self.assertEqual((donde[0xDCEE], F.M[0xDCEE]), ((633, 5), 0x30))

    def test_restos(self):
        self.assertIn(bytes.fromhex("cdb503c9"), bytes(F.M[0x665F:0x66B0]))   # call 0x03B5
        self.assertEqual(bytes(F.M[0x665F:0x66B0]).count(b"\xd3\xfe"), 2)      # out (0xFE),a
        self.assertEqual(bytes(F.M[0x9A61:0x9A70]), b"\x00070\r\x9c\t\tLD\t(232")
        self.assertEqual(bytes(F.M[0xE47F:0xE481]), b"\x00\x04")

    def test_colores_iguales_en_los_dos_sitios(self):
        p = F.PORTADA[0x9F80 - 0x9E98:0xA000 - 0x9E98]
        self.assertEqual(p, bytes(F.M[0x986D:0x98ED]))

    def test_textos(self):
        t = [F.texto(a, n).strip() for a, n in F.TEXTOS]
        self.assertEqual(t, ["UNA VIDA MENOS", "- NONAMED -", "PROGRAMADO POR", "NACHO Y PEDRO", "1.-TECLADO", "2.-JOYSTICK", "GRAFICOS POR",
                             "R.-REDEFINIR", "TOMAS Y JAVIER", "PULSA LA TECLA", "PARA:", "DERECHA", "IZQUIERDA", "AGACHARSE", "SALTAR", "GOLPEAR",
                             "DE PUTI..."])

    def test_musica(self):
        """Las voces 1 y 3 duran 1.152 pasos de dos interrupciones; a la 2 le faltan 168: su ultima nota lleva un 0 y se queda puesta."""
        def suma(a, n):
            return sum(F.M[a + 3 * i + 2] for i in range(n))
        self.assertEqual((suma(0xE65D, 142), suma(0xE937, 65)), (1152, 1152))
        self.assertEqual(F.M[0xE8FF + 3 + 3 + 2], 0)
        self.assertEqual(suma(0xE809, 85), 1152 - 168)


class Manifiesto(unittest.TestCase):
    def test_cinta_json(self):
        m = json.loads(lee("src", "cinta.json"))
        self.assertEqual([b["id"] for b in m["blocks"]], [0x35, 0x35, 0x35, 0x32] + [0x4B] * 8)
        self.assertEqual(struct.pack("<HHH", 0x84D0, 0xDE76, 0x84D0), MC.cabecera(0x84D0, 0xDE76, 0x84D0))


if __name__ == "__main__":
    unittest.main()
