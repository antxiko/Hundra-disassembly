#!/usr/bin/env python3
"""La musica y los ruidos de Hundra: se ejecuta el juego, se apunta cada escritura en el PSG y cada golpe del altavoz de las teclas con su
ciclo, y se sintetiza.

La musica es una vuelta entera de la cancion en el menu. Los efectos salen de poner su lista en el puntero de su canal, con la partida
parada: es lo que hace el juego en cada sitio. El clic de la energia, de una partida jugada: el corazon roto quita cincuenta puntos.

Uso: sonidos.py <carpeta_mp3>
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
from maquina import CUADRO, HZ  # noqa: E402
from partida import BUCLE, Partida  # noqa: E402
from psg_sintesis import MUESTREO, a_mp3, sintetiza  # noqa: E402

# nombre: (lista, puntero de su canal, de donde sale)
EFECTOS = {"hundirse": (0xD321, 0x8FA7), "aparece": (0xD354, 0x8FA3), "golpe": (0xD36D, 0x8FA7), "tirar": (0xD38E, 0x8FA3), "revienta": (0xD3AF, 0x8FA3),
           "coger": (0xD3D6, 0x8FA5), "pisoton": (0xD415, 0x8FA7)}


def en_cuadros(ev, t0, t1, paso):
    out = [[] for _ in range(max(1, int((t1 - t0) // paso) + 1))]
    for t, r, v in ev:
        if r < 14:
            out[min(len(out) - 1, max(0, int((t - t0) // paso)))].append((r, v))
    return out


def musica():
    """(escrituras, principio, final): una vuelta entera, de 0x940A a 0x940A."""
    g = Partida(nueva=False)
    g.hasta_pc(0x940A)
    g.sonido()
    t0 = g.ciclos
    g.hasta_pc(0x940A, tope=2_000_000_000)
    return g.sonido(), t0, g.ciclos


def efecto(lista, puntero):
    g = Partida()
    for _ in range(12):
        g.vuelta()
    g.hasta_pc(0x89DB)
    g.sonido()
    g.mem[puntero], g.mem[puntero + 1] = lista & 255, lista >> 8
    t0 = g.ciclos
    while g.mem[g.w(puntero)] != 0xFF:
        g.hasta_pc(0x89DB)
    g.hasta_pc(0x89DB)
    return g.sonido(), t0, g.ciclos


def clics(ev):
    """La onda del altavoz de las teclas: un escalon cada vez que cambia."""
    ev = [(t, v) for t, r, v in ev if r == 16]
    t0 = ev[0][0]
    n = int((ev[-1][0] - t0) / HZ * MUESTREO) + 2000
    o = np.zeros(n)
    for (a, v), (b, _w) in zip(ev, ev[1:] + [(ev[-1][0] + 1000, 0)]):
        if v:
            o[int((a - t0) / HZ * MUESTREO):int((b - t0) / HZ * MUESTREO) + 1] = 1
    o = o - np.convolve(o, np.ones(441) / 441, mode="same")
    return (o / np.abs(o).max() * 0.9 * 32767).astype(np.int16)


def alarga(w):
    """Un MP3 de menos de un cuarto de segundo no suena en algunos navegadores: silencio hasta el tercio."""
    n = int(0.35 * MUESTREO)
    return w if len(w) >= n else np.concatenate([w, np.zeros(n - len(w), np.int16)])


def energia():
    import escenas
    g = escenas.hasta_objeto(4, 21)
    g.sonido()
    for _ in range(60):
        g.vuelta()
    return clics(g.sonido())


def main(d):
    os.makedirs(d, exist_ok=True)
    ev, t0, t1 = musica()
    a_mp3(sintetiza(en_cuadros(ev, t0, t1, CUADRO)[:-1], hz=HZ / CUADRO), os.path.join(d, "musica.mp3"))
    print("%-12s %6.2f s" % ("musica", (t1 - t0) / HZ))
    for n, (li, pu) in EFECTOS.items():
        ev, t0, t1 = efecto(li, pu)
        w = alarga(sintetiza(en_cuadros(ev, t0, t1, CUADRO) + [[(8, 0), (9, 0), (10, 0)]] * 5, hz=HZ / CUADRO, psg0={7: 0xBF, 8: 0, 9: 0, 10: 0}))
        a_mp3(w, os.path.join(d, "efecto_%s.mp3" % n))
        print("%-12s %6.2f s" % (n, (t1 - t0) / HZ), flush=True)
    w = energia()
    a_mp3(alarga(w), os.path.join(d, "efecto_energia.mp3"))
    print("%-12s %6.2f s" % ("energia", len(w) / MUESTREO))


if __name__ == "__main__":
    assert BUCLE
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/audio")
