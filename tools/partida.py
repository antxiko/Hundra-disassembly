#!/usr/bin/env python3
"""Jugar a Hundra con las teclas. Lo usan escenas.py, coteja.py, sonidos.py y los tests.

Partida() es una partida recien empezada con el teclado (O, P, Q, espacio, 1 y 2, las que trae la cinta), con la cinta cargada y el menu pasado con las teclas.
vuelta(...) da una vuelta del bucle del juego (0x9783).
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
from maquina import CUADRO, HZ, Maquina  # noqa: E402,F401

BUCLE, BUCLE_MANDO, MENU, FINAL, FRACASO = 0x9783, 0x96DD, 0x859C, 0xA36F, 0xA129
HUNDIDA, SIN_ENERGIA = 0xA0CA, 0xA496
TECLAS = {0: (), 1: ("o",), 2: ("p",), 3: ("q",), 4: ("q", "o"), 5: ("q", "p")}      # las de tools/modelo.py
TECLAS.update({k + 6: v + ("espacio",) for k, v in tuple(TECLAS.items())})             # y lo mismo tirando
_CARGADA = _MENU = _NUEVA = None


class Partida(Maquina):
    def __init__(self, nueva=True):
        global _MENU, _NUEVA
        super().__init__()
        self.camara, self.fin = None, None
        if _MENU is None:
            self.carga()
            self.al_menu()
            _MENU = self.guarda()
        self.vuelve(_MENU)
        if not nueva:
            return
        if _NUEVA is None:
            self.pulsa("0")
            self.hasta_pc(0x85B3)
            self.pulsa()
            self.hasta_pc(BUCLE)
            _NUEVA = self.guarda()
        self.vuelve(_NUEVA)

    def al_menu(self):
        """Quita la pantalla de carga con una tecla."""
        self.hasta_pc(0x86AF)
        self.pulsa("espacio")
        self.hasta_pc(0x8576)
        self.pulsa()
        self.hasta_pc(MENU)
        return self

    celda = property(lambda s: F.celda(s.w(0x8FE8)))
    x = property(lambda s: s.mem[0x8FB6])
    y = property(lambda s: s.mem[0x8FB7])
    vidas = property(lambda s: s.mem[0x8FC5])
    energia = property(lambda s: s.mem[0x8FEE] - 0x82)
    reliquias = property(lambda s: s.mem[0x8FF7])
    puertas = property(lambda s: (s.mem[0x753A] == 2) + (s.mem[0x7C8F] == 2))

    def estado(self):
        """El estado que usa tools/modelo.py."""
        m = self.mem
        return (*self.celda, m[0x8FB6], m[0x8FB7], m[0x8FBA], m[0x8FBB], m[0x8FBC], m[0x8FC3], m[0x8FB8], m[0x8FB9],
                (m[0x8FF3], m[0x923B] if m[0x9243] and not m[0x9245] else m[0x8FF3], m[0x8FF4]))

    def enemigos(self):
        """[(x, y, tipo, objeto?)] de los que estan."""
        r = []
        for k in range(3):
            q = self.mem[0x9239 + 19 * k:0x9239 + 19 * k + 19]
            if q[10]:
                r.append((q[0], q[1], q[12], q[11]))
        return r

    def vuelta(self, *teclas):
        """Una vuelta con esas teclas. False si no ha vuelto al bucle como siempre: self.fin dice donde se ha parado."""
        self.pulsa(*teclas)
        while True:
            self.fin = self.hasta_pc(BUCLE, FINAL, FRACASO, HUNDIDA, *((0x9CA8,) if self.camara else ()))
            if self.fin != 0x9CA8:
                break
            self.camara(self)
        return self.fin == BUCLE
