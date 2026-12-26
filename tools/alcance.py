#!/usr/bin/env python3
"""A que habitaciones y a que objetos se llega con las reglas de tools/modelo.py, sin llaves, con la primera y con las dos. Tarda unos minutos.

Uso: alcance.py
"""
import os
import sys
from collections import deque

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import modelo as N  # noqa: E402

SALIDA = (6, 0, 0x84, 0x62, 0xFF, 0, 1, 0, 0x84, 0x62, (0, 0, 0))


def alcance(puertas):
    metas = {x: N.junto_a(*x, puertas) for x in F.usadas() if F.contenido(*x)["objeto"] is not None}
    vistos, cola, hab, obj, agua = {N.limpia(SALIDA)}, deque([SALIDA]), set(), set(), set()
    while cola:
        a = cola.popleft()
        hab.add(a[:2])
        m = metas.get(a[:2])
        if m and m(a):
            obj.add(a[:2])
        for t in range(3 if a[5] else 6):
            try:
                b = N.paso(a, t, puertas)
            except N.Muere:
                agua.add(a[:2])
                continue
            k = N.limpia(b)
            if k not in vistos:
                vistos.add(k)
                cola.append(b)
    return hab, obj, agua, len(vistos)


if __name__ == "__main__":
    for p in range(3):
        h, o, g, n = alcance(p)
        print("%s: %d habitaciones de %d (%d estados); no se llega a %s" % (
            ("sin llaves", "con la primera", "con las dos")[p], len(h), len(F.usadas()), n, sorted(set(F.usadas()) - h)))
        print("   objetos a los que no se llega: %s" % sorted(x for x in F.usadas() if F.contenido(*x)["objeto"] is not None and x not in o))
        print("   donde se puede caer al agua: %s" % sorted(g), flush=True)
