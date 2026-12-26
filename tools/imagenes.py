#!/usr/bin/env python3
"""Las imagenes de Hundra, dibujadas desde la cinta con tools/pintor.py. No hace falta la BIOS ni ejecutar nada.

La pantalla de carga no se publica entera: solo la firma. `imagenes.py portada <fichero>` la dibuja para quien quiera verla.

Uso: imagenes.py <carpeta>
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
from PIL import Image, ImageDraw, ImageFont  # noqa: E402
import formatos as F  # noqa: E402
import modelo as N  # noqa: E402
import pintor as P  # noqa: E402

AN, AL, MAR = 224, 128, 28                               # una habitacion, y el margen del mapa
COLS = 34
FONDO = (24, 24, 32)
TIPOS = {0: (2, 5, 7, 8), 1: (), 2: (6, 4), 3: (9, 3)}   # 0xA7B4: que tipos salen con cada clase; la 1 es la del agua


def fuente(t):
    for f in ("C:/Windows/Fonts/arialbd.ttf", "DejaVuSans-Bold.ttf"):
        try:
            return ImageFont.truetype(f, t)
        except OSError:
            continue
    return ImageFont.load_default()


def suelto(dib, mas, tinta=15, fondo=None):
    """Un muneco solo, en RGBA: lo que tapa la mascara, en negro."""
    a = np.zeros((*dib.shape, 4), np.uint8)
    a[mas == 0] = (0, 0, 0, 255)
    a[dib == 1] = (*P.PALETA[tinta], 255)
    im = Image.fromarray(a, "RGBA")
    if fondo:
        b = Image.new("RGBA", im.size, fondo)
        b.alpha_composite(im)
        return b
    return im


def hoja(ims, cols, escala, sep=4, fondo=(72, 72, 160)):
    w, h = max(i.width for i in ims), max(i.height for i in ims)
    filas = -(-len(ims) // cols)
    s = Image.new("RGB", (cols * (w + sep) + sep, filas * (h + sep) + sep), fondo)
    for k, i in enumerate(ims):
        y, x = divmod(k, cols)
        s.paste(i, (sep + x * (w + sep), sep + y * (h + sep)), i if i.mode == "RGBA" else None)
    return s.resize((s.width * escala, s.height * escala), Image.NEAREST)


def habitacion(f, c, puertas=0, cosas=True):
    """La habitacion con su objeto en el sitio de donde cae, y los enemigos que le tocan: los del agua en su sitio y los demas, que salen al
    azar, uno de cada tipo en fila por arriba."""
    h, m = P.Habitacion(F.habitacion(f, c), {N.PUERTA_1: 2 if puertas else 0x62, N.PUERTA_2: 2 if puertas > 1 else 0x62}), []
    q = F.contenido(f, c)
    if cosas and q["enemigos"]:
        for k, t in enumerate(TIPOS[q["clase"]]):
            m.append((*P.pequeno(P.dibujo_enemigo(t, True, 0)), 24 + 24 * k, 28, 16))
        if q["clase"] == 1:
            m += [(*P.pequeno(P.dibujo_enemigo(0, True, 0)), 104, 0x78, 16), (*P.pequeno(P.dibujo_enemigo(1, True, 0)), 56, 80, 16),
                  (*P.pequeno(P.dibujo_enemigo(1, False, 0)), 160, 72, 16)]
    if cosas and q["objeto"] is not None:
        x, y0, _y1 = N.objeto(f, c, puertas)
        m.append((*P.pequeno(P.dibujo_objeto(q["objeto"])), x & 0xF8, y0, 16))
    p = P.Pantalla()
    p.habitacion(h, m)
    return P.imagen(p.pixeles()[:AL, 16:240]).convert("RGB")


TEXTOS = {"es": {"sale": "EMPIEZA", "fin": "FINAL", "isla": "PANTALLA DEL FINAL", 0: "calavera", 1: "corazón con alas", 2: "hacha", 3: "racimo", 4: "llave 2", 5: "llave 1",
                 6: "RELIQUIA", 7: "corazón roto", "p1": "PUERTA 1", "p2": "PUERTA 2", "agua": "plataforma"},
          "en": {"sale": "START", "fin": "THE END", "isla": "ENDING SCREEN", 0: "skull", 1: "winged heart", 2: "axe", 3: "bunch", 4: "key 2", 5: "key 1",
                 6: "RELIC", 7: "broken heart", "p1": "GATE 1", "p2": "GATE 2", "agua": "platform"}}
_BASE = None


def base():
    global _BASE
    if _BASE is None:
        s = Image.new("RGB", (MAR + COLS * AN, MAR + F.FILAS * AL), FONDO)
        for f, c in F.usadas():
            s.paste(habitacion(f, c), (MAR + c * AN, MAR + f * AL))
        d = ImageDraw.Draw(s)
        for f, c in F.usadas():
            x, y = MAR + c * AN, MAR + f * AL
            for i in range(0, AN, 8):
                d.point((x + i, y), (90, 90, 110))
            for i in range(0, AL, 8):
                d.point((x, y + i), (90, 90, 110))
        _BASE = s
    return _BASE


def rotulos(t):
    r = []
    for f, c in F.usadas():
        o = F.contenido(f, c)["objeto"]
        if o is not None:
            x, y0, _ = N.objeto(f, c)
            r.append((c * AN + (x & 0xF8) - 16 + 12, f * AL + y0 - 24 - 4, t[o], (255, 236, 120) if o == 6 else (255, 255, 255)))
    r += [(116, 6 * AL + 60, t["sale"], (120, 255, 140)), (32 * AN + 100, 6 * AL + 52, t["fin"], (120, 255, 140)), (33 * AN + 112, 6 * AL + 20, t["isla"], (120, 255, 140)),
          (6 * AN + 180, 6 * AL + 104, t["p1"], (255, 150, 120)), (30 * AN + 108, 6 * AL + 104, t["p2"], (255, 150, 120)), (15 * AN + 112, 7 * AL + 88, t["agua"], (160, 200, 255))]
    return r


def mapa(leng, escala=1):
    s = base().copy()
    if escala > 1:
        s = s.resize((s.width // escala, s.height // escala), Image.BOX)
    d = ImageDraw.Draw(s)
    fu, fn = fuente(15 if escala == 1 else 11), fuente(14 if escala == 1 else 9)
    for c in range(COLS):
        d.text(((MAR + c * AN + AN / 2) / escala, MAR / 2 / escala), str(c), (170, 170, 190), fn, "mm")
    for f in range(F.FILAS):
        d.text((MAR / 2 / escala, (MAR + f * AL + AL / 2) / escala), str(f), (170, 170, 190), fn, "mm")
    for x, y, tx, col in rotulos(TEXTOS[leng]):
        if escala > 1 and (col == (255, 255, 255) or tx == TEXTOS[leng]["isla"]):
            continue                                       # en la reducida, solo lo que hace falta para acabar
        q = (min((MAR + x) / escala, s.width - 60), (MAR + y) / escala)
        d.text(q, tx, col, fu, "mb", stroke_width=2, stroke_fill=(0, 0, 0))
    return s


def clases(f, c, puertas, escala=2):
    """Una habitacion con la clase de cada casilla: roja, mata; amarilla, suelo; azul, suelo y pared."""
    im = habitacion(f, c, puertas, False).resize((AN * escala, AL * escala), Image.NEAREST)
    cl = np.frombuffer(N.clases(f, c, puertas), np.uint8)[:704].reshape(22, 32)[3:19, 2:30]
    v = Image.new("RGBA", im.size)
    d = ImageDraw.Draw(v)
    for y in range(16):
        for x in range(28):
            if cl[y, x]:
                k = {1: (255, 60, 60), 2: (255, 230, 60), 3: (80, 190, 255)}[cl[y, x]]
                d.rectangle((x * 8 * escala + 1, y * 8 * escala + 1, x * 8 * escala + 8 * escala - 2, y * 8 * escala + 8 * escala - 2), (*k, 70), (*k, 255))
    im = im.convert("RGBA")
    im.alpha_composite(v)
    return im.convert("RGB")


def en_fila(ims, sep=8):
    s = Image.new("RGB", (max(i.width for i in ims), sum(i.height for i in ims) + sep * (len(ims) - 1)), FONDO)
    y = 0
    for i in ims:
        s.paste(i, (0, y))
        y += i.height + sep
    return s


def piezas():
    s = Image.new("RGB", (1000, 2000), FONDO)
    d, fu = ImageDraw.Draw(s), fuente(12)
    x = y = 6
    alto = 0
    for n in range(F.BLOQUES):
        _al, _an, dib, at = F.pieza(n)
        i = P.imagen(P.a_color(dib, P.COL[np.array(at, np.uint8)]), 2).convert("RGB")
        w = max(i.width, 22)
        if x + w > 994:
            x, y, alto = 6, y + alto + 22, 0
        d.text((x, y), str(n), (200, 200, 220), fu)
        s.paste(i, (x, y + 15))
        x, alto = x + w + 10, max(alto, i.height)
    return s.crop((0, 0, 1000, y + alto + 22))


def dibuja():
    """{nombre: imagen}"""
    r = {}
    for leng, suf in (("es", ""), ("en", "_en")):
        r["mapa" + suf], r["mapa" + suf + "_peq"] = mapa(leng), mapa(leng, 4)
    for n, (f0, f1, c0, c1) in {"zona_cuevas_oeste": (3, 7, 0, 6), "zona_costa": (6, 7, 7, 12), "zona_puentes": (6, 7, 12, 19), "zona_castillo": (0, 7, 20, 24),
                                "zona_este": (6, 7, 25, 33)}.items():
        i = base().crop((MAR + c0 * AN, MAR + f0 * AL, MAR + (c1 + 1) * AN, MAR + (f1 + 1) * AL))
        r[n] = i
        r[n + "_peq"] = i.resize((i.width // 2, i.height // 2), Image.BOX)
    r["dibujos_hundra"] = hoja([suelto(*P.hundra(n, d)) for d in (True, False) for n in sorted({min(k for k in range(30) if F.w(t + 2 * k) == F.w(t + 2 * j))
                                for t in ((0x90BD if d else 0x9081),) for j in range(30)})], 12, 3)
    r["dibujos_enemigos"] = hoja([suelto(*P.pequeno(P.dibujo_enemigo(t, d, x))) for t in range(10) for d in (True, False) for x in (0, 2, 4, 6)], 8, 4)
    r["dibujos_revienta"] = hoja([suelto(*P.pequeno(F.w(0x9326 + 2 * k))) for k in range(12)], 6, 4)
    r["dibujos_objetos"] = hoja([suelto(*P.pequeno(P.dibujo_objeto(k))) for k in range(8)], 4, 6)
    r["dibujos_arma"] = hoja([suelto(P.arma(k), P.arma(k) ^ 1) for k in range(4)], 4, 8)
    r["piezas"] = piezas()
    blanco = [Image.fromarray(np.where(P.letra(k)[:, :, None], 255, 0).astype(np.uint8).repeat(3, 2)) for k in range(32, 128)]
    r["letras"] = hoja(blanco, 16, 4, 2)
    r["pantalla_menu"] = P.imagen(P.menu().pixeles(), 2)
    r["pantalla_definir"] = P.imagen(P.definir(0, (36, 37, 38, 64, 1, 2)).pixeles(), 2)
    r["pantalla_fracaso"] = P.imagen(P.fracaso().pixeles(), 2)
    r["pantalla_final"] = P.imagen(P.letrero_final().pixeles(), 2)
    for n, k in (("panel_al_empezar", {}), ("panel_con_todo", dict(vidas=2, energia=40, reliquias=3, escudo=1))):
        p = P.Pantalla()
        p.panel(**k)
        r[n] = P.imagen(p.pixeles()[128:], 3)
    v = []
    for k in range(5):
        p = P.Pantalla()
        p.panel(vidas=k)
        v.append(P.imagen(p.pixeles()[144:168, 40:64]).convert("RGB"))
    r["numeros_vidas"] = hoja(v, 5, 5)
    r["choques"] = clases(7, 19, 0)
    r["puerta_1_cerrada_y_abierta"] = en_fila([clases(6, 6, 0), clases(6, 6, 1)])
    r["puerta_2_cerrada_y_abierta"] = en_fila([clases(6, 30, 0), clases(6, 30, 2)])
    r["firma_lopez"] = P.imagen(P.portada()[144:192, 212:256], 6)
    return r


def main():
    if sys.argv[1:2] == ["portada"]:
        P.imagen(P.portada(), 2).save(sys.argv[2])
        return
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes"
    os.makedirs(d, exist_ok=True)
    for n, i in dibuja().items():
        i.save(os.path.join(d, n + ".png"), optimize=True)
        print("%-32s %5d x %4d" % (n + ".png", i.width, i.height))


if __name__ == "__main__":
    main()
