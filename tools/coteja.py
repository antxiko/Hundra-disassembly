#!/usr/bin/env python3
"""Lo que dibuja tools/pintor.py desde la cinta contra lo que hay en la VRAM cuando lo pinta el juego ejecutado (tools/maquina.py).

  habitaciones  las del mapa, una a una: el dibujo, los colores y el mapa de clases
  pantallas     la de carga, el menu, la de elegir teclas, el letrero de fracaso y el del final
  partida       la partida entera de tests/ruta.json, una vez por vuelta, con Hundra, los enemigos, las armas y el panel

Uso: coteja.py
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
import formatos as F  # noqa: E402
import modelo as N  # noqa: E402
import pintor as P  # noqa: E402
from maquina import Maquina  # noqa: E402
from partida import BUCLE, FRACASO, TECLAS, Partida  # noqa: E402

_HAB = {}


def hab(f, c, puertas=0):
    k = F.habitacion(f, c), puertas
    if k not in _HAB:
        _HAB[k] = P.Habitacion(k[0], {N.PUERTA_1: 2 if puertas > 0 else 0x62, N.PUERTA_2: 2 if puertas > 1 else 0x62})
    return _HAB[k]


def distintos(pix, g):
    return int((np.asarray(pix) != g.indices()).sum())


def habitaciones():
    """{(fila, columna): (puntos distintos, clases distintas)}. Se cambia 0x8FE8 y se llama a 0x86BC."""
    g, r = Partida(), {}
    f0 = g.guarda()
    for f, c in F.usadas():
        g.vuelve(f0)
        a = F.dir_celda(f, c)
        g.mem[0x8FE8], g.mem[0x8FE9] = a & 255, a >> 8
        g.llama(0x86BC)
        h = hab(f, c)
        r[f, c] = int((h.pixeles() != g.indices()[:128, 16:240]).sum()), int((h.cl.reshape(-1) != np.array(g.mem[0xDB40:0xDE00])).sum())
    return r


def cuadro(g):
    """La pantalla de esta vuelta, dibujada desde la cinta con lo que hay en las variables del juego: posiciones, dibujos y contadores."""
    m = g.mem
    p = P.Pantalla()
    ver = 40 if m[0x9058] == 0x28 else m[0x9058]
    mun = [(*P.hundra(m[0x8FBD], bool(m[0x8FBC])), m[0x8FB6], m[0x8FB7], ver)]
    for k in range(3):
        q = 0x9239 + 19 * k
        if m[q + 10]:
            mun.append((*P.pequeno(dibujo_de(m, q)), m[q] & 0xF8, m[q + 1], 16))     # el dibujo ya viene corrido
    f, c = g.celda
    p.panel(max(0, g.vidas), g.energia, g.reliquias, m[0x8FF9])
    p.habitacion(hab(f, c, g.puertas), mun)
    pix = p.pixeles()
    for k in (1, 0):
        q = 0x9346 + 11 * k
        if m[q + 7]:
            y, x, d, col = m[q + 1] - 23, m[q], m[q] >> 3 & 3, m[0x8FC2] & 15 | 2
            b = P.arma(d)
            for j in range(8):
                for i in range(8):
                    if b[j, i] and 0 <= y + j < 192 and x + i < 256:
                        pix[y + j, x + i] = col
    return pix


def dibujo_de(m, q):
    """El dibujo del enemigo que empieza en q: por su tipo y su x, o el paso de reventar o de aparecer (los contadores ya han subido uno)."""
    if m[q + 11]:
        return P.dibujo_objeto(m[m[0x8FF1] | m[0x8FF2] << 8] & 7)
    if m[q + 14] and m[q + 15]:                          # si no ha contado aun, le acaban de dar: esta vuelta sale como siempre
        return F.w(0x9326 + (m[q + 15] - 1 & 0xFE))
    a = m[q + 8] | m[q + 9] << 8
    if m[q + 16]:
        # al pasar de reventar a aparecer se queda una vuelta el ultimo dibujo de reventar
        return F.w(0x9332 + (m[q + 17] - 1 & 0xFE)) if m[q + 17] else F.w(0x9326 + 10)
    if a in (F.w(0x9326 + 10), F.w(0x9332 + 10)):            # y otra al acabar
        return a
    return P.dibujo_enemigo(m[q + 12], bool(m[q + 6] & 1), m[q])


def ruta():
    import ruta as R
    return R.lee()


def partida(cada=1):
    """(vueltas, cuadros mirados, [(vuelta, casilla, puntos distintos)], habitaciones pisadas, g al final)"""
    g, n, mal, pis = Partida(), 0, [], set()
    st = [0]

    def mira(q):
        st[0] += 1
        if st[0] % cada == 0:
            d = distintos(cuadro(q), q)
            if d:
                mal.append((n, q.celda, d))
    g.camara = mira
    for _nombre, te in ruta():
        for t in te:
            ok = g.vuelta(*TECLAS[t])
            n += 1
            pis.add(g.celda)
            if not ok:
                break
    g.camara = None
    return n, st[0], mal, pis, g


def pantallas():
    r = {}
    m = Maquina().carga(0x86AF)
    r["la pantalla de carga"] = distintos(P.portada(), m)
    g = Partida(nueva=False)
    vuelta = lambda: next(k for k in range(16) if bytes(g.mem[0x3881:0x3891]) == bytes(np.roll(np.array(F.M[0x3881:0x3891], np.uint8), -k)))
    g.hasta_pc(0x853D)
    r["el menu, con el teclado"] = distintos(P.menu(False, vuelta() - 1).pixeles(), g)
    g.pulsa("2")
    g.hasta_pc(0x85C3)
    g.pulsa()
    g.hasta_pc(0x853D)
    r["el menu, con el mando"] = distintos(P.menu(True, vuelta() - 1).pixeles(), g)
    g.pulsa("3")
    g.hasta_pc(0x85CE)
    g.pulsa()
    g.hasta_pc(0x8630)
    g.hasta_pc(0x853D)
    r["elegir teclas"] = distintos(P.definir(vuelta() - 1).pixeles(), g)
    g = Partida()                                        # al agua de la primera habitacion, una y otra vez
    while g.vuelta("o") or g.fin != FRACASO:
        pass
    g.hasta_pc(0xA12C)
    r["el letrero de fracaso"] = distintos(P.fracaso().pixeles(), g)
    return r


def main():
    r = pantallas()
    for n, d in r.items():
        print("%-34s %5d puntos distintos" % (n, d))
    h = habitaciones()
    print("habitaciones: %d; con puntos distintos %d; con clases distintas %d" % (len(h), sum(v[0] > 0 for v in h.values()), sum(v[1] > 0 for v in h.values())))
    n, q, mal, pis, _g = partida()
    print("partida: %d vueltas, %d cuadros mirados, %d con puntos distintos, %d habitaciones" % (n, q, len(mal), len(pis)))
    print(mal[:10])
    d = distintos(P.letrero_final().pixeles(), _g)
    print("el letrero del final: %d puntos distintos" % d)
    mal += [d] * bool(d)
    return bool(mal or any(r.values()) or any(sum(v) for v in h.values()))


if __name__ == "__main__":
    sys.exit(main())
