#!/usr/bin/env python3
"""Busca la partida entera con las reglas de tools/modelo.py y la guarda en tests/ruta.json: por tramos, las teclas de cada vuelta.
Cada tramo va hasta un objeto; el estado de salida del siguiente es el que da el juego ejecutado, no el del modelo.

La de tests/ruta.json se busco pidiendo ademas pasar por (3, 4) y por (7, 29), que caen de camino: otra busqueda da otras teclas.

Uso: ruta.py [sigue]
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import modelo as N  # noqa: E402
from partida import TECLAS, Partida  # noqa: E402

RUTA = os.path.join(os.path.dirname(AQUI), "tests", "ruta.json")
META = [("el corazon con alas del agua", (7, 18)), ("la reliquia de la cueva del puente", (7, 19)), ("la calavera del castillo", (6, 21)),
        ("la primera llave", (0, 23)), ("la segunda llave", (5, 2)), ("el corazon con alas de la cueva", (7, 5)),
        ("la reliquia de la cueva de la puerta", (6, 5)), ("la reliquia de la segunda puerta", (7, 28)), ("el final", None)]


def apunta(g, plan, k):
    """Si puede tirar sin que se note en el camino (en el aire y con ocho vueltas de aire por delante) y hay alguien a tiro."""
    m = g.mem
    if m[0x8FC7] or m[0x8FF8] or m[0x9057] or m[0x934D] and m[0x9358]:
        return False
    if len(plan) < k + 10 or not all(q[5] and q[:2] == g.celda for q in plan[k - 1:k + 10]):
        return False
    s = g.y + 16 & 0xF8
    for x, y, tipo, obj in g.enemigos():
        d = x - g.x if m[0x8FBC] else g.x - x
        if tipo and not obj and -8 < d < 110 and abs(y - s) < 24:
            return True
    return False


def aprieta(t):
    """[1, 1, 1, 2] -> [[1, 3], [2, 1]]"""
    r = []
    for x in t:
        if r and r[-1][0] == x:
            r[-1][1] += 1
        else:
            r.append([x, 1])
    return r


def suelta(r):
    return [t for t, n in r for _ in range(n)]


def lee():
    with open(RUTA, encoding="utf-8") as f:
        return [(n, suelta(r)) for n, r in json.load(f)]


def main():
    g, out = Partida(), []
    if os.path.exists(RUTA) and "sigue" in sys.argv[1:]:   # repite los tramos que ya estan y busca los que faltan
        for nombre, te in lee():
            for t in te:
                g.vuelta(*TECLAS[t])
            out.append((nombre, aprieta(te)))
    for nombre, donde in META[len(out):]:
        e = g.estado()
        if donde:
            meta = N.junto_a(*donde, g.puertas)
        else:
            def meta(q):
                return q[:2] == (6, 32) and q[2] == 0x68 and q[6] and not q[5]
        te, _fin = N.busca(e, meta, g.puertas, 9_000_000)
        antes = g.mem[0x8FFA]
        n = 0
        plan = [e]
        for t in te:
            plan.append(N.paso(plan[-1], t, g.puertas))
        for t in list(te):
            q = N.paso(g.estado(), t, g.puertas)
            if apunta(g, plan, n + 1):
                te[n] = t = t + 6
            ok = g.vuelta(*TECLAS[t])
            n += 1
            if not ok:
                break
            if N.limpia(q) != N.limpia(g.estado()):
                print("  el modelo se separa en la vuelta %d: %s / %s" % (n, q, g.estado()))
                return 1
        te = te[:n]
        while donde and g.fin == 0x9783 and g.mem[0x8FFA] == antes and len(te) < n + 40:      # el objeto da saltitos: a que baje
            g.vuelta()
            te.append(0)
        if not donde:                                    # 0x9A0F ve la x 0x6C antes de que la pared la devuelva a 0x68
            g.vuelta("p")
            te.append(2)
        out.append((nombre, aprieta(te)))
        print("%-40s %4d vueltas, hasta %s, vidas %d, energia %d, reliquias %d, puertas %d, fin %04X" % (
            nombre, len(te), g.celda, g.vidas, g.energia, g.reliquias, g.puertas, g.fin), flush=True)
        with open(RUTA, "w", encoding="utf-8", newline="\n") as f:
            json.dump(out, f, ensure_ascii=False)
        if g.fin != 0x9783:
            break
    return 0


if __name__ == "__main__":
    sys.exit(main())
