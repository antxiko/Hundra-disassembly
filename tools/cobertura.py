#!/usr/bin/env python3
"""Que instrucciones del listado se han ejecutado jugando: la carga, los menus, la partida entera y los desvios. Y que datos no lee nadie.

Uso: cobertura.py
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import escenas as E  # noqa: E402
import z80trace  # noqa: E402
from formatos import raw  # noqa: E402

W = os.path.join(os.path.dirname(AQUI), "work")


def mide():
    """(ejecutadas, leidas): direcciones de RAM vistas en todas las escenas"""
    fue, lee = bytearray(65536), bytearray(65536)

    def suma(g):
        for t, d in ((fue, bytes(g.fue)), (lee, bytes(g.leida))):
            for a, v in enumerate(d):
                if v:
                    t[a] = 1
    for f in (E.menu, E.definir, E.con_mando, E.pausa, E.fracaso, E.coge_hacha, E.racimo_salva):
        f()
        suma(_ult())
    g = E.hasta_objeto(4, 21)
    suma(g)
    for x in E.AGUAS:
        suma(E.se_hunde(x)[2])
    g = E.Partida(nueva=False)                             # la cancion hasta que vuelve a empezar, y una tecla repetida al elegirlas
    for _ in range(2):
        g.hasta_pc(0x940A, tope=2_000_000_000)
    g.pulsa("3")
    g.hasta_pc(0x85CE)
    for x in "zzxnmkl":
        g.pulsa()
        for _ in range(3):
            g.hasta_pc(0x853D)
        g.pulsa(x)
        for _ in range(3):
            g.hasta_pc(0x853D)
    g.pulsa()
    g.hasta_pc(E.MENU)
    suma(g)
    n = len(E.todas())
    g = E.tramo(n - 5, n).g
    g.pulsa()
    g.hasta_pc(0x86AF)
    g.pulsa("espacio")
    g.hasta_pc(0x8576)
    suma(g)
    g = E.Partida()
    g.pulsa("2")                                           # la tecla de la musica, dos veces
    for _ in range(2):
        g.hasta_pc(0x98AD)
        g.pulsa()
        g.hasta_pc(E.BUCLE)
        for _ in range(30):
            g.vuelta()
        g.pulsa("2")
    g.pulsa()
    g.vuelta()
    g.pulsa("1")                                           # y la pausa, para dejar la partida con STOP
    g.hasta_pc(0x985B)
    g.pulsa()
    g.hasta_pc(0x985E)
    g.pulsa("stop")
    g.hasta_pc(0x9871)
    g.pulsa()
    g.hasta_pc(E.MENU)
    suma(g)
    return fue, lee


def _ult():
    """La maquina de C es una sola: sus marcas son las de la ultima escena."""
    import ctypes
    import maquina

    class G:
        fue = (ctypes.c_uint8 * 65536).in_dll(maquina.L, "fue")
        leida = (ctypes.c_uint8 * 65536).in_dll(maquina.L, "leida")
    return G


def tramos(v, junta=0):
    r = []
    for a in v:
        if r and a <= r[-1][1] + 1 + junta:
            r[-1][1] = a
        else:
            r.append([a, a])
    return r


def main():
    fue, lee = mide()
    t = z80trace.Tracer(raw("hundra"), 0x8383)
    with open(os.path.join(W, "hundra.trace.json"), encoding="utf-8") as f:
        bl = json.load(f)["blocks"]
    cod, no = 0, []
    for k, a, b in bl:
        while k == "c" and a < b:
            n = t.ilen(a)
            cod += 1
            if not fue[a]:
                no += range(a, a + n)
            a += n
    r = tramos(no)
    sin = sum(1 for k, a, b in bl if k == "c" for x in range(a, b) if x in set(no))
    print("instrucciones de hundra: %d; bytes de codigo sin ejecutar: %d, en %d tramos" % (cod, sin, len(r)))
    for a, b in r:
        print("  %04X-%04X" % (a, b))
    for n, a, b in (("los datos del juego", 0x8EE9, 0x9403), ("sonido, letras, piezas y efectos", 0xADA8, 0xD418), ("la pagina 1", 0x4000, 0x7D90), ("la pagina 0", 0x3200, 0x3891)):
        print("sin leer en %s:" % n, " ".join("%04X-%04X" % tuple(q) for q in tramos([x for x in range(a, b) if not lee[x]], 1)))


if __name__ == "__main__":
    main()
