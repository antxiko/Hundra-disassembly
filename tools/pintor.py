#!/usr/bin/env python3
"""Las pantallas de Hundra dibujadas desde la cinta, con las cuentas del juego. tools/coteja.py compara lo que sale de aqui con la VRAM del
juego ejecutado.

Una habitacion son 28 x 16 casillas de 8 x 8. El juego la monta en RAM (0x86BC): el dibujo en 0xE200, 32 bytes por linea, y los atributos
en 0xE000. Los atributos de la cinta van con el formato del Spectrum (tinta, papel, brillo) y el bit 7 para las casillas que no estorban;
0x88F9 los cambia por colores del MSX al montar la habitacion.
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
import formatos as F  # noqa: E402
from formatos import M, w  # noqa: E402
from vdp import PALETA  # noqa: E402

VACIO = 0xE0                                             # el color de fondo (0x86D8): gris sobre transparente, que es negro


def color(a):
    """0x88F9: del atributo del Spectrum al byte de color del VDP."""
    t = 0x8F87 if a & 0x40 else 0x8F7F
    return M[t + (a & 7)] << 4 | M[t + (a >> 3 & 7)]


COL = np.array([color(a & 0x7F) for a in range(256)], np.uint8)


def a_color(dib, co):
    """dib [lineas][columnas] y co [filas][columnas] (bytes de color del VDP) -> pixeles con el numero de color"""
    c = np.asarray(co, np.uint8).repeat(8, 0)[:len(dib)]
    b = np.unpackbits(np.asarray(dib, np.uint8), axis=1)
    p = np.where(b, (c >> 4).repeat(8, 1), (c & 15).repeat(8, 1))
    return np.where(p == 0, 1, p).astype(np.uint8)


class Habitacion:
    def __init__(self, p, cambios=()):
        """p: donde empiezan sus piezas. cambios: {direccion: byte} de lo que el juego cambia en marcha (las puertas)."""
        cambios = dict(cambios)
        self.dib = np.zeros((128, 32), np.uint8)
        self.co = np.full((16, 32), VACIO, np.uint8)
        self.cl = np.zeros((22, 32), np.uint8)               # 0xDB40: tres filas de aire por encima
        viejo = {a: M[a] for a in cambios}
        for a, v in cambios.items():
            M[a] = v
        self.piezas, _ = F.piezas_de(p)
        for a, v in viejo.items():
            M[a] = v
        for n, vuelta, col, fila, clase, baja, veces in self.piezas:
            al, an, dib, at = F.pieza(n)
            dib, at = np.array(dib, np.uint8), np.array(at, np.uint8)
            if vuelta:                                       # 0x8765
                dib = np.packbits(np.unpackbits(dib, axis=1)[:, ::-1], axis=1)
                at = at[:, ::-1]
            y, x = fila * 8, col
            for _ in range(veces or 256):
                self._pon(dib, at, y, x, clase)
                if baja:
                    y += al
                else:
                    x += an

    def _pon(self, dib, at, y, x, clase):
        for k in range(len(dib)):
            for j in range(dib.shape[1]):
                yy, xx = divmod((y + k) * 32 + x + j, 32)     # la memoria sigue: lo que se sale por la derecha entra una linea mas abajo
                if 0 <= yy < 128:
                    self.dib[yy, xx] = dib[k, j]
                if k % 8 == 0 and yy // 8 < 16:
                    self.co[yy // 8, xx] = COL[at[k // 8, j]]
                    if not at[k // 8, j] & 0x80:
                        self.cl[yy // 8 + 3, xx] = clase

    def pixeles(self):
        """Las 28 columnas que se ven, 224 x 128."""
        return a_color(self.dib, self.co)[:, 16:240]


def imagen(pix, escala=1):
    from PIL import Image
    im = Image.fromarray(np.asarray(pix, np.uint8), "P")
    pal = []
    for c in PALETA:
        pal += list(c)
    im.putpalette(pal + [0] * (768 - len(pal)))
    return im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala > 1 else im


# ---------------------------------------------------------------- los munecos
def _bits(a, an, al):
    return np.unpackbits(np.frombuffer(bytes(M[a:a + an * al]), np.uint8).reshape(al, an), axis=1)


def hundra(n, derecha=True):
    """0x9DDF y 0x8BE6: (dibujo, mascara), 40 x 24, del dibujo n de la tabla."""
    p = w((0x90BD if derecha else 0x9081) + 2 * n)
    return _bits(p + 1, 3, 40), _bits(p + 122, 3, 40)


def pequeno(p):
    """0x8D34: (dibujo, mascara), 16 x 24, de un enemigo o un objeto."""
    d = _bits(p, 6, 16).reshape(16, 3, 2, 8)
    return d[:, :, 1].reshape(16, 24), d[:, :, 0].reshape(16, 24)


def dibujo_enemigo(tipo, derecha, x):
    """0xA6AF"""
    return w((0x92C2 if derecha else 0x9272) + 8 * tipo + (x & 6))


def dibujo_objeto(n):
    return 0x7050 + 96 * n


def pega(bits, dib, mas, x, y, lineas=None):
    """0x8CEB y 0x8D34: el fondo pasa por la mascara y encima va el dibujo. bits es la pantalla de 256 x 128, en unos y ceros.
    La pila empieza en la entrada de la primera linea y no en la de la segunda: las dos primeras lineas del dibujo caen en el mismo sitio."""
    for k in range(lineas or len(dib)):
        yy = y + max(k - 1, 0) - 24
        if 0 <= yy < 128:
            xx = np.arange(x, x + dib.shape[1])
            ok = xx < min(256, (x & 0xF8) + 24)              # solo tres bytes: corrido cuatro pixeles, pierde los cuatro de la derecha
            bits[yy, xx[ok]] = bits[yy, xx[ok]] & mas[k][ok] | dib[k][ok]


def arma(n):
    return np.unpackbits(np.frombuffer(bytes(M[0x7030 + 8 * n:0x7038 + 8 * n]), np.uint8)[:, None], axis=1)


# ---------------------------------------------------------------- letras, panel y menu
def letra(cod):
    p = 0xB703 + 8 * (cod & 0x7F)
    return np.unpackbits(np.frombuffer(bytes(M[p:p + 8]), np.uint8)[:, None], axis=1)


class Pantalla:
    """Las 32 x 24 casillas del VDP: patrones y un color por linea."""

    def __init__(self):
        self.pat = np.zeros((192, 32), np.uint8)
        self.col = np.zeros((192, 32), np.uint8)

    def pixeles(self):
        b = np.unpackbits(self.pat, axis=1)
        p = np.where(b, (self.col >> 4).repeat(8, 1), (self.col & 15).repeat(8, 1))
        return np.where(p == 0, 1, p).astype(np.uint8)

    def texto(self, a, fila, col):
        """0x83EE: el texto de la direccion a. Al pasar de la columna 31 sigue en la fila de abajo."""
        gr = np.frombuffer(bytes(M[0x3861 + 8 * (M[a] - 1):][:8]), np.uint8)
        q = fila * 32 + col
        while True:
            a += 1
            y, x = divmod(q, 32)
            self.pat[y * 8:y * 8 + 8, x] = np.packbits(letra(M[a]), axis=1)[:, 0]
            self.col[y * 8:y * 8 + 8, x] = gr
            q += 1
            if M[a] & 0x80:
                return

    def rotulo(self):
        """0x8AE8: HUNDRA, fila 3, columna 12. El color va corrido una linea: 0x8B02 ya ha sumado uno a la direccion cuando 0x8B27 la usa."""
        for f in range(3):
            b = np.frombuffer(bytes(M[0xB5BE + 72 * f:][:72]), np.uint8).reshape(9, 8)
            y = 24 + 8 * f
            self.pat[y:y + 8, 12:20] = np.vstack([b[:1], b[2:]])
            self.col[y + 1:y + 8, 12:20] = COL[b[1]]
            self.col[y, 13:21] = COL[b[1]]

    def franjas(self, vueltas=0):
        """0x8506: las filas 0, 1, 22 y 23, corridas tantas lineas."""
        c = np.roll(np.frombuffer(bytes(M[0x3881:0x3891]), np.uint8), -vueltas)
        for f in (0, 1, 22, 23):
            self.col[f * 8:f * 8 + 8] = c[8 * (f & 1):8 * (f & 1) + 8][:, None]

    def panel(self, vidas=4, energia=99, reliquias=0, escudo=0):
        """0x8A81 y lo que se pinta encima."""
        d = np.frombuffer(bytes(M[0xD418:0xDC18]), np.uint8).reshape(8, 32, 8)
        self.pat[128:] = d.transpose(0, 2, 1).reshape(64, 32)
        self.col[128:] = np.frombuffer(bytes(M[0xDC18:0xDD18]), np.uint8).reshape(8, 32).repeat(8, 0)
        self.pat[144:168, 5:8] = np.frombuffer(bytes(M[0xB64E + 73 * (vidas + 1):][:72]), np.uint8).reshape(24, 3)
        for y in (131, 132):                                 # la barra: 103 puntos, y 0xA43A quita el de la x 0x82 + energia
            q = np.unpackbits(self.pat[y:y + 1, 16:32].copy())
            q[:104] = [k < 103 and not 2 + energia <= k < 101 for k in range(104)]
            self.pat[y, 16:32] = np.packbits(q)
        for k in range(3):
            t = np.frombuffer(bytes(M[0x939E if k < reliquias else 0x93A7:][:9]), np.uint8).reshape(3, 3)
            self.col[144:168, 17 + 4 * k:20 + 4 * k] = COL[t].repeat(8, 0)
        t = np.frombuffer(bytes(M[0x938C if escudo & 1 else 0x9395:][:9]), np.uint8).reshape(3, 3)
        self.col[168:192, 21:24] = COL[t].repeat(8, 0)

    def habitacion(self, h, munecos=()):
        """munecos: [(dibujo, mascara, x, y, lineas)] en el orden en que los pinta el juego."""
        bits = np.unpackbits(h.dib, axis=1)
        bits[:, :16] = bits[:, 240:] = 0
        for m in munecos:
            pega(bits, *m)
        self.pat[:128] = np.packbits(bits, axis=1)
        self.col[:128] = h.co.repeat(8, 0)
        self.col[:128, :2] = self.col[:128, 30:] = 0


def menu(mando=False, vueltas=0):
    p = Pantalla()
    for a, f, c in ((0x376E, 8, 12), (0x3778, 10, 12), (0x3783, 12, 12), (0x378D, 14, 12), (0x3795, 16, 4), (0x37AE, 17, 6), (0x37C3, 19, 6),
                    (0x37D8, 20, 6), (0x37ED, 10 if mando else 8, 10)):
        p.texto(a, f, c)
    p.rotulo()
    p.franjas(vueltas)
    return p


def definir(vueltas=0, teclas=()):
    p = Pantalla()
    for a, f, c in ((0x37EF, 7, 7), (0x3802, 9, 7), (0x3815, 11, 7), (0x3828, 13, 7), (0x383B, 15, 7), (0x384E, 17, 7), (0x37C3, 19, 6), (0x37D8, 20, 6)):
        p.texto(a, f, c)
    gr = np.frombuffer(bytes(M[0x3861 + 24:][:8]), np.uint8)
    for k, t in enumerate(teclas):
        for j in range(2):
            y = 56 + 16 * k
            p.pat[y:y + 8, 23 + j] = np.packbits(letra(M[0x8EEF + 2 * t + j]), axis=1)[:, 0]
            p.col[y:y + 8, 23 + j] = gr
    p.rotulo()
    p.franjas(vueltas)
    return p


def fracaso(energia=99, reliquias=0):
    p = Pantalla()
    p.panel(0, energia, reliquias)
    p.texto(0x9112, 9, 3)
    p.texto(0x912D, 11, 11)
    p.rotulo()
    return p


def letrero_final():
    p = Pantalla()
    p.habitacion(Habitacion(F.habitacion(6, 33)))
    p.texto(0x9138, 16, 0)
    return p


def portada():
    """0x9F42: la pantalla de carga entera."""
    d = F.raw("portada")
    pat = np.frombuffer(d[0xA000 - 0x9F42:][:6144], np.uint8).reshape(24, 32, 8).transpose(0, 2, 1).reshape(192, 32)
    at = np.frombuffer(d[0xB800 - 0x9F42:][:768], np.uint8).reshape(24, 32)
    t = d[0x9FF0 - 0x9F42:][:16]
    co = np.array([t[(a >> 6 & 1) * 8 + (a & 7)] << 4 | t[(a >> 6 & 1) * 8 + (a >> 3 & 7)] for a in range(256)], np.uint8)
    return a_color(pat, co[at])
