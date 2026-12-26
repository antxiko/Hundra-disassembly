#!/usr/bin/env python3
"""Como se mueve Hundra, transcrito del listado, y un buscador de caminos sobre esas reglas. No sabe nada de enemigos: ellos quitan energia
pero no la mueven de sitio. tests/test_juego.py comprueba vuelta a vuelta que el juego ejecutado hace lo mismo.

Un estado es (fila, columna, x, y, paso del salto, en el aire, mira a la derecha, vueltas cayendo a tope, x de antes, y de antes, plataforma), y la
plataforma, (x, x de antes, hacia donde va): el juego la recuerda de una habitacion a otra.
"""
import os
import sys
from collections import deque

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pintor as P  # noqa: E402
from formatos import M, w  # noqa: E402

SALTO = [v - 256 if v > 127 else v for v in M[0x90F9:0x9112]]
PUERTA_1, PUERTA_2 = 0x753A, 0x7C8F                      # el byte de la pieza que hace de puerta
NADA, IZQ, DER, SALTA, SALTA_IZQ, SALTA_DER = range(6)
_CL = {}


class Muere(Exception):
    pass


def clases(f, c, puertas=0):
    """El mapa de clases de una habitacion (0xDB40) como una tira. puertas: 0, 1 (la primera abierta) o 2 (las dos)."""
    k = f, c, puertas
    if k not in _CL:
        p = F.habitacion(f, c)
        cam = {PUERTA_1: 0x02 if puertas > 0 else 0x62, PUERTA_2: 0x02 if puertas > 1 else 0x62}
        _CL[k] = bytes(P.Habitacion(p, cam).cl.reshape(-1)) + bytes(256) if p else None
    return _CL[k]


def con_plataforma(f, c):
    """Las habitaciones de agua: el enemigo 1 es la plataforma."""
    a = M[F.MAPA2 + 2 * (f * F.COLUMNAS + c)]
    return a & 0x88 == 0x80 and a & 0x30 == 0x10


def paso(e, tecla, puertas=0):
    """Una vuelta del juego (0x9783 y 0x99DB) con esas teclas."""
    f, c, x, y, j, aire, der, cae, xa, ya, pl = e
    cl = clases(f, c, puertas)
    if tecla >= SALTA:                                   # 0x98E0
        if cl[((y - 4 & 0xF8) << 2) + (x + 5 >> 3)] != 3:
            aire = 1
        tecla -= SALTA
    if tecla == DER:
        if der:
            x += 4
        der = 1
    elif tecla == IZQ:
        if not der:
            x -= 4
        der = 0
    if y < 7:                                            # 0x9DFC
        f, x, ya, y = f - 1, xa, y, 0x80
    if y >= 0x81:                                        # 0x9E45
        f, x, ya, y = f + 1, xa, y, 4
        pl = x, x, 4 if der else 0xFC
    if x < 8:                                            # 0x9EAC
        c, xa, ya, x = c - 1, x, y, 0xE4
        pl = 0xE8, 0xE8, pl[2]
    if x >= 0xE8:                                        # 0x9EF5
        c, xa, ya, x = c + 1, x, y, 8
        pl = 4, 4, pl[2]
    cl = clases(f, c, puertas)
    if cl is None:
        raise Muere("fuera del mapa")
    if aire:                                             # 0x9910
        if j == 0x18:
            cae += 1
            j -= 1
        j = j + 1 & 0xFF
        y += SALTO[j]
    if j < 0x0D and cl[((y & 0xF8) << 2) + (x + 8 >> 3)] == 3:   # 0xA00F
        y, aire, j = y + 6, 1, 0x0C
    q = ((y & 0xF8) << 2) + (x + (12 if der else 4) >> 3)        # 0xA03F
    if any(cl[q + 32 * k] == 3 for k in range(5)):
        x = xa
    golpe, montada, agua = 0, False, con_plataforma(f, c)
    if j >= 0x80 or j >= 0x0D:                           # 0x9F50
        s = cl[((y + 40 & 0xF8) << 2) + (x + 8 >> 3)]
        if s == 0 and agua and (y + 32 - 0x78 & 0xFF) >= 0xFA:    # 0x9FC1
            montada = (x + 15 & 0xFF) >= pl[0] and (x + 5 & 0xFF) < (pl[0] + 20 & 0xFF)
        if s >= 2 or montada:
            aire, j, y = 0, 0xFF, y & 0xF8 | 2
            golpe, cae = cae, 0
        elif s == 1:
            raise Muere("agua")
        elif not aire:
            aire, j = 1, 0x0C
    if agua:                                             # 0xA98B
        px, pxa, pd = pl
        if pxa < 6:
            pd = 4
        if px >= 0xEA:
            pd = 0xFC
        pl = px + pd & 0xFF, px + pd & 0xFF, pd
        if montada:
            x = x + pd & 0xFF
    if golpe >= 20:                                      # 0xA375
        j, aire = 6, 1
    return f, c, x, y, j, aire, der, cae, x, y, pl


def limpia(e):
    """Lo que distingue un estado de otro para buscar: mas de veinte vueltas cayendo dan lo mismo."""
    return (*e[:7], min(e[7], 20), e[10] if con_plataforma(*e[:2]) else e[10][2])


def busca(e, meta, puertas=0, tope=3_000_000):
    """El camino de menos vueltas desde e hasta un estado que cumpla meta(e): la lista de teclas y el estado final."""
    vistos, cola = {limpia(e): None}, deque([e])
    while cola:
        a = cola.popleft()
        # en el aire, saltar no cambia nada
        for t in ((NADA, IZQ, DER) if a[5] else (NADA, IZQ, DER, SALTA, SALTA_IZQ, SALTA_DER)):
            try:
                b = paso(a, t, puertas)
            except Muere:
                continue
            k = limpia(b)
            if k in vistos:
                continue
            vistos[k] = limpia(a), t
            if meta(b):
                te = []
                while vistos[k]:
                    k, t = vistos[k]
                    te.append(t)
                return te[::-1], b
            cola.append(b)
            if len(vistos) > tope:
                raise RuntimeError("demasiados estados")
    return None


def busca_agua(e, celda, puertas=0, tope=3_000_000):
    """Las teclas de menos vueltas para caer al agua en esa casilla del mapa."""
    vistos, cola = {limpia(e): None}, deque([e])
    while cola and len(vistos) < tope:
        a = cola.popleft()
        for t in ((NADA, IZQ, DER) if a[5] else range(6)):
            try:
                b = paso(a, t, puertas)
            except Muere as m:
                if a[:2] == celda and str(m) == "agua":
                    te, k = [t], limpia(a)
                    while vistos[k]:
                        k, q = vistos[k]
                        te.append(q)
                    return te[::-1]
                continue
            k = limpia(b)
            if k not in vistos:
                vistos[k] = limpia(a), t
                cola.append(b)
    return None


def objeto(f, c, puertas=0):
    """Donde queda el objeto de esa casilla: (x, la y mas alta, la mas baja) cuando ya ha caido (0xA604)."""
    o, cl = F.contenido(f, c), clases(f, c, puertas)
    x, y, j, ys = o["x"], o["y"], 0x0C, []
    for k in range(200):
        y += SALTO[j]
        q = ((y + 0x16 & 0xF8) << 2) + (x >> 3)
        if cl[q] | cl[q + 1] | cl[q + 2]:
            j = 6
        if j != 0x17:
            j += 1
        if k > 120:
            ys.append(y)
    return x, min(ys), max(ys)


def junto_a(f, c, puertas=0):
    x, y0, _y1 = objeto(f, c, puertas)
    return lambda e: e[0] == f and e[1] == c and x - 8 < e[2] <= x + 8 and y0 - 36 < e[3] <= y0 + 8
