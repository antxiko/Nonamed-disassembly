#!/usr/bin/env python3
"""Las imagenes fijas y los dibujos sueltos de Nonamed, desde la cinta (tools/pintor.py). No ejecuta nada.

Uso: imagenes.py <carpeta de imagenes> [carpeta de gif]
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
from PIL import Image, ImageDraw, ImageFont  # noqa: E402
import formatos as F  # noqa: E402
import pintor as P  # noqa: E402
from pantalla import a_imagen  # noqa: E402

VUELTA = 0.18                                          # lo que dura una vuelta del juego andando (tests: test_ritmo)
MAGO_POS, DRAGON_POS = 0x2E0, 0x140


def guarda(li, ruta, escala=1):
    im = a_imagen(li.pixeles() if hasattr(li, "pixeles") else li, escala)
    im.save(ruta, optimize=True)
    print("%-32s %d x %d" % ((os.path.basename(ruta),) + im.size), flush=True)
    return im


def sala(n, cas=None):
    """La sala n (de 1 a 8) entera."""
    a, b = F.SALAS[n - 1]
    li = P.Lienzo(16, b - a + 1)
    (cas or P.Casillas()).pinta(li, a, ancho=b - a + 1)
    return li


# ------------------------------------------------------------------ el mapa
BANDA, MARGEN = 52, 12
CUERDA_DE = {215: 24, 270: 79, 303: 112, 375: 184, 457: 266, 564: 373, 719: 528}      # hueco -> cuerda: 192 menos (0x97B7)
ROTULOS = {"es": dict(sala="Sala %d", planta=["Planta baja", "Primera planta", "Segunda planta", "Tercera planta"], entrada="entrada y salida",
                      fuente="fuente", dragon="dragón", mago="mago", tesoro="tesoro", calavera="calavera", baja="baja a la sala %d", sube="sube a la sala %d",
                      corta="cuerda corta: antes hay que beber"),
           "en": dict(sala="Room %d", planta=["Ground floor", "First floor", "Second floor", "Third floor"], entrada="way in and out", fuente="fountain",
                      dragon="dragon", mago="wizard", tesoro="treasure", calavera="skull", baja="down to room %d", sube="up to room %d",
                      corta="short rope: drink first")}


def _letra(t):
    for f in ("C:/Windows/Fonts/verdana.ttf", "DejaVuSans.ttf"):
        try:
            return ImageFont.truetype(f, t)
        except OSError:
            pass
    return ImageFont.load_default()


def sala_de(col):
    return next(i for i, (a, b) in enumerate(F.SALAS, 1) if a <= col <= b)


def mapa(idioma):
    """Las cuatro plantas una encima de otra, como las pone la cuenta del juego: subir es sumar 192 columnas y bajar, restarlas."""
    r, cas = ROTULOS[idioma], P.Casillas()
    ancho, alto = 192 * 8 + 2 * MARGEN, 4 * (128 + BANDA) + 8
    im = Image.new("RGB", (ancho, alto), (24, 24, 32))
    d, fu, fp = ImageDraw.Draw(im), _letra(12), _letra(10)

    def sitio(col, y=0):
        """La esquina de una columna en la imagen: la planta 0, abajo."""
        return MARGEN + (col % 192) * 8, (3 - col // 192) * (128 + BANDA) + BANDA + y

    def pon(x, y, t, color, f=fp, centro=True):
        w = d.textlength(t, font=f)
        x = max(2, min(ancho - w - 2, x - w / 2 if centro else x))
        d.text((x, y), t, fill=color, font=f)
    for p in range(4):
        li = P.Lienzo(16, 192)
        cas.pinta(li, 192 * p, ancho=192)
        im.paste(a_imagen(li.pixeles()).convert("RGB"), sitio(192 * p))
    for i, (a, b) in enumerate(F.SALAS, 1):
        x, y = sitio(a)
        t = (r["planta"][a // 192] + "  -  " if a % 192 == 0 else "") + r["sala"] % i
        d.rectangle((x, y - 1, x + (b - a + 1) * 8 - 1, y + 128), outline=(110, 110, 140))
        pon(x + 3, y - BANDA + 2, t, (255, 255, 255), fu, False)
    for h, c in CUERDA_DE.items():
        x0, y0 = sitio(h, 128)
        x1, y1 = sitio(c)
        xm = (x0 + 12 + x1 + 4) // 2
        d.line((xm, y0 + 2, xm, y1 - 3), fill=(255, 220, 90), width=2)
        for q, s in ((y0 + 2, 1), (y1 - 3, -1)):
            d.line((xm - 4, q + 5 * s, xm, q, xm + 4, q + 5 * s), fill=(255, 220, 90), width=2)
        t = r["baja"] % sala_de(c) + " / " + r["sube"] % sala_de(h)
        pon(xm + 8 if xm < ancho - 200 else xm - 8 - d.textlength(t, font=fp), y1 - 31, t, (255, 220, 90), fp, False)
    pon(*sitio(112 + 2, -14), r["corta"], (255, 170, 120), fp, False)
    for col, y, k in ((0, -14, "entrada"), (65, -14, "fuente"), (288, -14, "tesoro"), (344, -14, "dragon"), (763, -14, "mago")):
        x, y = sitio(col, y)
        pon(x + (0 if col == 0 else 8), y, r[k], (130, 230, 150), fp, col != 0)
    for n, (c, f) in enumerate(F.calaveras(), 1):
        x, y = sitio(c, f * 8)
        d.rectangle((x - 3, y - 3, x + 10, y + 10), outline=(120, 220, 255))
        pon(x + 4, y - 15, str(n), (120, 220, 255))
    return im


# ------------------------------------------------------------------ dibujos sueltos
def suelto(dib, vuelto=False, margen=1, fondo=None):
    """Un dibujo con su mascara, sobre negro."""
    a, an, al, _m, c = dib
    li = P.Lienzo((al + 7) // 8 + 2 * margen, an + 2 * margen)
    d, _ = P.piezas(a, an, al, vuelto)
    li.bits[margen * 8:margen * 8 + al, margen:margen + an] = d
    li.attr[:] = c
    return li.pixeles()


def tira(cuadros):
    """Varios dibujos seguidos."""
    alto = max(c.shape[0] for c in cuadros)
    return np.concatenate([np.pad(c, ((alto - c.shape[0], 0), (0, 0)), constant_values=1) for c in cuadros], 1)


def gif(ruta, cuadros, segundos, escala=4):
    """Bucle de cuadros con lo que dura cada uno; el redondeo a centesimas, sobre el acumulado."""
    t, dur = 0.0, []
    for s in segundos:
        dur.append(10 * (round((t + s) * 100) - round(t * 100)))
        t += s
    ims = [a_imagen(c, escala) for c in cuadros]
    ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=dur, loop=0, disposal=1, optimize=False)
    print("%-32s %3d cuadros %.2f s" % (os.path.basename(ruta), len(ims), t), flush=True)


def letras():
    cs = list(range(0x21, 0x49))
    li = P.Lienzo(9, 34, 7)
    x, y = 1, 4
    for c in cs:
        n = 2 if c < 0x45 else 1
        if x + n > 33:
            x, y = 1, y + 24
        x = P.letra(li, c, x, y) + (0 if n == 2 else 1)
    return li


def recorte(cas, col, fila, ancho, alto):
    li = P.Lienzo(16, ancho)
    cas.pinta(li, col, ancho=ancho)
    return li.pixeles()[fila * 8:(fila + alto) * 8]


def animacion_del_mapa(col, fila, ancho, alto, mago=False, vueltas=2):
    cas, out = P.Casillas(mago), []
    for _ in range(vueltas):
        out.append(recorte(cas, col, fila, ancho, alto))
        cas.anima()
    return out


def llamarada(cual, cas=None):
    """El fogonazo del dragon: el fondo, el heroe y la llama con la mascara que no es suya (0x61BF, 0x61E8)."""
    li = P.Lienzo()
    if not cas:
        cas = P.Casillas()
        if cual == 1:
            cas.anima_dragon()
    cas.pinta(li, DRAGON_POS)
    P.heroe(li, 0x70, 0x50)
    if cual == 1:
        P.dibuja(li, 0x8A00, 0x88, 0x50, 5, 24, 2)
        li.attr[11, 0x15], li.attr[11, 0x12] = 4, 0x32
    else:
        P.dibuja(li, 0x8A78, 0x78, 0x50, 7, 24, 2)
        li.attr[11, 0x15], li.attr[11, 0x10], li.attr[11, 0x11] = 4, 0x32, 0x32
    return li


def main(d, dg):
    os.makedirs(d, exist_ok=True)
    os.makedirs(dg, exist_ok=True)
    j = lambda n: os.path.join(d, n)
    k = lambda n: os.path.join(dg, n)
    guarda(P.portada(), j("pantalla_de_carga.png"), 2)
    guarda(P.menu(0x20), j("menu.png"), 2)
    guarda(P.pide_tecla(0), j("redefinir.png"), 2)
    for n, rota in (("puerta_final", False), ("mensaje_final", True)):
        li = P.fuera(rota)
        P.suelo_de_fuera(li)
        P.heroe(li, 0x18 if rota else 0x58, 0x50, 0, 5 if rota else 8)
        if rota:
            P.texto(li, 0x8817, 10, 0x406C)
            li.attr[3, 12:29], li.attr[4, 12:29] = 7, 4
        guarda(li, j(n + ".png"), 2)
    li = P.Lienzo()
    P.marcador(li)
    guarda(li.pixeles()[128:], j("marcador.png"), 4)
    cs = []
    for ic in (0x3B, 0x3C, 0x3D, 0x3E, 0x3F, 0x41):
        li = P.Lienzo()
        P.marcador(li, 5, ic)
        cs.append(li.pixeles()[152:192, 104:176])
    guarda(tira([cs[0], cs[5]]), j("libro_calavera_y_llave.png"), 4)
    gif(k("libro_estrella.gif"), cs[1:5], [VUELTA] * 4)
    guarda(letras(), j("letras.png"), 3)
    for n in range(1, 9):
        guarda(sala(n), j("sala_%d.png" % n))
    for idi, suf in (("es", ""), ("en", "_en")):
        im = mapa(idi)
        im.save(j("mapa%s.png" % suf), optimize=True)
        im.resize((im.width // 2, im.height // 2), Image.BOX).save(j("mapa%s_peq.png" % suf), optimize=True)
        print("mapa%s.png" % suf, im.size)
    # personajes
    D = F.DIBUJOS
    guarda(tira([suelto(D[x][0]) for x in ("de_pie", "patada", "agachado")]), j("heroe_posturas.png"), 4)
    guarda(tira([suelto(D[x][0]) for x in ("pajaro_se_va", "esqueleto_se_va", "hacha_se_va", "rueda_se_va")]), j("enemigos_al_desaparecer.png"), 4)
    guarda(tira([suelto(D["resto"][0])]), j("resto_del_demonio.png"), 8)
    gif(k("dib_heroe_anda.gif"), [suelto(x) for x in D["anda"]], [VUELTA] * 8)
    gif(k("dib_heroe_trepa.gif"), [suelto(x) for x in D["cuerda"]], [VUELTA] * 4)
    for n in ("pajaro", "demonio", "esqueleto", "hacha", "rueda"):
        gif(k("dib_%s.gif" % n), [suelto(x, vuelto=n != "rueda") for x in D[n]], [VUELTA] * len(D[n]))
    li = P.Lienzo(3, 3, 4)
    P.casilla(li, 0x7960, 1, 1)
    guarda(li, j("llave.png"), 8)
    # el mapa que se mueve
    gif(k("mapa_dragon.gif"), animacion_del_mapa(340, 1, 12, 14, vueltas=4), [VUELTA] * 4)
    gif(k("mapa_mago.gif"), animacion_del_mapa(758, 4, 10, 11), [VUELTA] * 2)
    gif(k("mapa_mago_con_calaveras.gif"), animacion_del_mapa(758, 4, 10, 11, True), [VUELTA] * 2)
    gif(k("mapa_fuente.gif"), animacion_del_mapa(64, 9, 8, 6), [VUELTA] * 2)
    gif(k("mapa_lampara.gif"), animacion_del_mapa(208, 3, 5, 6), [VUELTA] * 2)
    gif(k("mapa_candelabro.gif"), animacion_del_mapa(551, 0, 9, 6), [VUELTA] * 2)
    guarda(llamarada(1), j("llamarada_1.png"), 2)
    guarda(llamarada(2), j("llamarada_2.png"), 2)
    # lo que queda de la mascara sin espejar (0x9246)
    a, b = P.piezas(0x6C00, 3, 32, True), P.espejo(0x6C60, 3, 32)
    print("mascara de 0x6C60 al reves: %d pixeles distintos" % int((np.unpackbits(a[1]) != np.unpackbits(b)).sum()))


if __name__ == "__main__":
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes"
    main(d, sys.argv[2] if len(sys.argv) > 2 else os.path.join(os.path.dirname(d), "gif"))
