"""Lo que solo se ve ejecutando el juego. Hace falta la BIOS de un MSX1 (MSX_BIOS); sin ella, fallan."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja  # noqa: E402
import formatos as F  # noqa: E402
import pintor as P  # noqa: E402
from maquina import BUCLE, HZ, Maquina  # noqa: E402
from partida import DER, FIN, FINAL, IZQ, MUERE, PATADA, Partida  # noqa: E402


def en(hito):
    teclado, hitos = coteja.ruta()
    n = next(k for h, k in hitos if h == hito)
    return Partida().repite(teclado[:n])


def muertes(g, n):
    """Quieto, las n primeras veces que lo matan: (vidas antes, vidas despues)."""
    r = []
    while len(r) < n:
        if g.vuelta():
            continue
        v = g.vidas
        g.pulsa(PATADA)
        pc = g.hasta_pc(BUCLE, FIN)
        g.pulsa()
        r.append((v, g.vidas))
        if pc == FIN:
            break
    return r


class Carga(unittest.TestCase):
    def test_la_memoria_queda_como_dice_formatos(self):
        g = Maquina().carga()
        g.hasta_pc(0x851A)
        dif = [hex(a) for a in range(0x5D8E, 0xECF0) if g.mem[a] != F.M[a] and not F.HUECO(a) and not 0xE9FD <= a < 0xEA3D]
        self.assertEqual(dif, [])
        self.assertEqual(g.mem[0x84CF], 3)                                  # la ranura de la RAM en esta maquina
        self.assertEqual(bytes(g.mem[0xE9FD:0xEA3D]), bytes(F.M[0x5000 + 32 * i] for i in range(64)))


class Dibujos(unittest.TestCase):
    def test_pantallas(self):
        for n, (k, d) in coteja.pantallas().items():
            self.assertEqual(d, 0, n)
            self.assertGreaterEqual(k, 1)

    def test_la_partida_entera(self):
        """Cada vuelta de la partida de tests/ruta.json, dibujada desde la cinta: ni un pixel distinto."""
        n, d = coteja.jugando()
        self.assertEqual(d, 0, coteja.jugando.peores[:5])
        self.assertGreater(n, 3000)

    def test_las_llamaradas(self):
        import imagenes
        g = en("calavera 330")
        while g.pos < 0x13F:
            g.vuelta(DER)
        g.pulsa(DER)
        for k, cual in ((0x61DA, 1), (0x6206, 2)):
            g.hasta_pc(k)
            v = g.indices()
            self.assertIn(True, [bool((v[:128] == x.pixeles()[:128]).all()) for x in llamaradas(imagenes, cual)], cual)


def llamaradas(imagenes, cual):
    """La cabeza del dragon puede estar en cualquiera de sus dos posiciones, y las llamas del candelabro tambien."""
    for a in range(2):
        for b in range(2):
            cas = P.Casillas()
            cas.calaveras.discard((330, 13))
            if a:
                cas.anima_dragon()
            if b:
                cas._da(cas.lista)
            yield imagenes.llamarada(cual, cas)


class Reglas(unittest.TestCase):
    def test_partida_ganada(self):
        """Las 20 calaveras, la estrella, el dragon, la llave y la puerta, solo con las teclas y sin perder una vida."""
        g = Partida().repite(coteja.ruta()[0])
        self.assertEqual((g.fin, g.calaveras, g.vidas, g.mem[0x5B20], g.mem[0x5B23]), (FINAL, 20, 5, 1, 1))
        g.pulsa()
        g.hasta_pc(FIN)
        self.assertEqual(g.mem[0x5B25], 1)

    def test_seis_intentos(self):
        self.assertEqual(muertes(Partida(), 9), [(5, 4), (4, 3), (3, 2), (2, 1), (1, 0), (0, 0)])

    def test_truco_del_cero(self):
        """Con el 0 pulsado al elegir mando, morir no cuesta vidas... hasta que el azar ha dado 256 numeros."""
        g = Partida(nueva=False)
        g.empieza("0", "1")
        r = muertes(g, 30)
        self.assertEqual(set(r), {(5, 5)})
        g.mem[0x5B27] = 0xF8                           # solo para no esperar: el puntero, a punto de pasar de 0x00FF
        r = muertes(g, 12)
        self.assertIn((5, 4), r)

    def test_morir_quita_dos_vidas(self):
        """Al dar el azar 256 numeros, unos diez minutos de partida, 0x5B28 pasa de 1 a 2: cada muerte quita dos, y de 1 se pasa a 255."""
        g = en("hueco 215")
        g.intenta(lambda s: s.hasta(lambda q: q.x == 0x10 and q.postura == 0, IZQ))
        g.vuelta(DER)
        g.intenta(lambda s: s.hasta(lambda q: q.mem[0x5B28] == 2, tope=3000))
        self.assertGreater(g.ciclos / HZ, 600)
        g.intenta(lambda s: s.hasta(lambda q: q.pos == 8, DER))              # fuera del rincon, que ahi dejan de salir enemigos
        g.sin_morir = False
        self.assertEqual(muertes(g, 4), [(5, 3), (3, 1), (1, 255), (255, 253)])

    def test_rincon_seguro(self):
        """Pegado a una pared, 0x9745 rechaza a los que salen de ese lado sin apuntar el cambio de lado: al final no sale ninguno."""
        g = Partida()
        g.intenta(lambda s: s.hasta(lambda q: q.x == 0x10 and q.postura == 0, IZQ))
        g.vuelta(DER)
        g.vuelta()
        g.intenta(lambda s: s.hasta(lambda q: all(q.mem[0x9A0A + t] == 0 for t in range(1, 6)) and not q.enemigo, tope=3000))
        a = g.w(0x5B27)
        self.assertTrue(all(g.vuelta() and not g.enemigo for _ in range(600)))
        self.assertEqual(g.w(0x5B27) - a, 600)         # y el azar corre a uno por vuelta

    def test_la_tecla_del_volumen_es_la_coma(self):
        for t, sube in (("m", False), ("coma", True)):
            g = Partida(nueva=False)
            g.pulsa(t)
            for _ in range(5):
                g.hasta_pc(0xE4D3)
            self.assertEqual(g.mem[0xE449] > 6, sube, t)

    def test_salto_y_fuente(self):
        def alto(g):
            y = 0x50
            g.pulsa("q")
            for _ in range(10):
                g.hasta_pc(BUCLE)
                g.pulsa()
                y = min(y, g.y)
            return 0x50 - y
        g = en("hueco 270")
        self.assertEqual(alto(Partida()), 24)
        g = en("la fuente")
        self.assertEqual(alto(g), 36)

    def test_mago_sin_las_20(self):
        """Con 19 calaveras el mago no hace nada: el heroe se queda en la X 0xC0."""
        g = en("calavera 611")
        self.assertEqual(g.calaveras, 19)
        g.mem[0x5BE1] = 10                             # la de la columna 753 esta en el camino: con la cuenta cambiada no hace la 20
        g.sin_morir = True
        g.intenta(lambda s: s.hasta(lambda q: q.x == 0xC0 and q.postura == 0, DER))
        for _ in range(10):
            g.vuelta(DER)
        self.assertEqual((g.pos, g.x, g.mem[0x5B1E]), (0x2E0, 0xC0, 0))

    def test_el_dragon_mata_sin_estrella(self):
        g = en("calavera 330")
        while g.vuelta(DER):
            pass
        self.assertEqual((g.fin, g.pos), (MUERE, 0x13F))
        g.hasta_pc(0x6165)
        self.assertEqual(g.vidas, 4)

    def test_ritmo(self):
        """Andando, unas 5,6 vueltas por segundo."""
        g = Partida()
        t = []
        for _ in range(40):
            a = g.ciclos
            if not g.vuelta(DER):
                break
            t.append((g.ciclos - a) / HZ)
        t.sort()
        self.assertAlmostEqual(t[len(t) // 2], 0.178, delta=0.01)

    def test_en_la_partida_no_hay_musica(self):
        g = Partida()
        self.assertEqual(g.mem[0xFD9F], 0xC9)
        g.al_psg()
        for _ in range(5):
            g.vuelta()
        self.assertEqual({r for _t, r, _v in g.al_psg()} - {6, 7, 9}, set())   # solo la voz B, y de ruido

    def test_la_segunda_voz_se_queda_puesta(self):
        """El ultimo 15 % de la cancion, la voz 2 no cambia de nota."""
        import sonidos
        ev, t0, t1 = sonidos.musica()
        ultima = max(t for t, r, _v in ev if r == 2)
        self.assertAlmostEqual((t1 - ultima) * 50 / HZ / 2, 168, delta=3)

    def test_el_lamento_dura_una_centesima(self):
        """0x613D: sesenta tonos sin esperar entre uno y otro, porque la duracion que trae (DE) aqui no la usa nadie."""
        g = Partida()
        g.hasta_pc(0x6135)
        g.al_psg()
        t = g.ciclos
        g.hasta_pc(0x614C)
        self.assertLess((g.ciclos - t) / HZ, 0.02)
        self.assertEqual(sum(r == 2 for _t, r, _v in g.al_psg()), 60)

    def test_enemigos_de_la_bios(self):
        """El azar son los bytes de la ROM: el primer enemigo que sale en cada partida es siempre el mismo."""
        def primeros(g, n):
            r = []
            while len(r) < n:
                a = g.enemigo
                if not g.vuelta():
                    g.pulsa(PATADA)
                    g.hasta_pc(BUCLE)
                    g.pulsa()
                if g.enemigo and g.enemigo != a:
                    r.append(g.enemigo)
            return r
        a = primeros(Partida(), 4)
        self.assertEqual(a, primeros(Partida(), 4))
        sale = [x & 7 for x in g_rom()[0x100:0x120]]
        it = iter(sale)
        self.assertTrue(all(x in it for x in a), (a, sale))

    def test_lo_muerto_no_se_ejecuta(self):
        """En la partida entera, el menu y la redefinicion: ni un paso por las rutinas que se dan por muertas, ni una lectura de los restos."""
        g = Partida(nueva=False)
        import ctypes
        for t in (g.fue, g.leida):
            ctypes.memset(ctypes.addressof(t), 0, len(t))
        g.empieza("1")
        g.repite(coteja.ruta()[0])
        g.pulsa()
        g.hasta_pc(FIN)
        for a, b in ((0xE5D2, 0xE65D), (0x9857, 0x986C), (0x665F, 0x66B0), (0x84D3, 0x84D6)):
            self.assertEqual(sum(g.fue[a:b]), 0, hex(a))
        for a, b in ((0x89F7, 0x8A00), (0x9808, 0x9857), (0x9A61, 0x9A70), (0xEBF2, 0xECF0), (0xE908, 0xE937), (0x7FF9, 0x7FFD)):
            self.assertEqual(sum(g.leida[a:b]), 0, hex(a))


def g_rom():
    from maquina import bios
    return bios()


if __name__ == "__main__":
    unittest.main()
