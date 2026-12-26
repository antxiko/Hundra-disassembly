#!/usr/bin/env python3
"""Los GIF jugados de Hundra: el juego ejecutado (tools/maquina.py) con las teclas, una imagen por vuelta y con el tiempo que marcan los ciclos.
No se cambia nada en la memoria: a cada sitio se llega jugando, con la partida de tests/ruta.json y los desvios de tests/desvios.json.

Uso: escenas.py <carpeta> [escena ...]
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import modelo as N  # noqa: E402
import ruta as R  # noqa: E402
from maquina import CUADRO, HZ  # noqa: E402
from pantalla import a_imagen  # noqa: E402
from partida import BUCLE, BUCLE_MANDO, FINAL, FRACASO, HUNDIDA, MENU, TECLAS, Partida  # noqa: E402

DESVIOS = os.path.join(os.path.dirname(AQUI), "tests", "desvios.json")
# donde se retrata: tras dibujar la vuelta, la habitacion recien puesta, el temblor (dos), el cambio de color, la pausa, el final (tres)
FOTOS = (0x9CA8, 0x88F8, 0xA3AE, 0xA3CD, 0xA0FE, 0x985E, 0xA337, 0xA36F, 0xA12C)
# lo que se saca aparte: objeto, vueltas de la partida que van delante
APARTE = {"hacha": ((6, 22), 1548), "racimo": ((6, 8), 564), "corazon_roto": ((4, 21), 1548)}
# donde caer al agua, para ver donde se vuelve a salir: casilla, vueltas de la partida que van delante
AGUAS = {"agua_6_8": ((6, 8), 564), "agua_6_9": ((6, 9), 626), "agua_6_10": ((6, 10), 690), "agua_6_11": ((6, 11), 751), "agua_7_13": ((7, 13), 864), "agua_7_14": ((7, 14), 920),
         "agua_7_18": ((7, 18), 1110), "agua_pozo": ((7, 22), 1548), "agua_foso": ((5, 21), 1548), "agua_6_31": ((6, 31), 6392)}


class Camara:
    def __init__(self, escala=2):
        self.im, self.t, self.escala = [], [], escala

    def __call__(self, g):
        self.im.append(g.indices())
        self.t.append(g.ciclos)

    def corta(self, a, b=None):
        self.im, self.t = self.im[a:b], self.t[a:b]
        return self

    def guarda(self, ruta, cola=1.5, recorte=None):
        """Cada imagen dura hasta la siguiente; las iguales seguidas se juntan. El GIF cuenta en centesimas: se redondea el acumulado."""
        t0 = self.t[0]
        t = [(x - t0) * 100 / HZ for x in self.t] + [(self.t[-1] - t0) * 100 / HZ + cola * 100]
        ims, ini = [], []
        for k, p in enumerate(self.im):
            if recorte:
                x0, y0, x1, y1 = recorte
                p = p[y0:y1, x0:x1]
            if not ims or (p != ims[-1]).any():
                ims.append(p)
                ini.append(round(t[k]))
        ini.append(round(t[-1]))
        ok_i, ok_t = [], []                            # menos de dos centesimas no lo respetan los navegadores
        for k, p in enumerate(ims):
            if ini[k + 1] - ini[k] >= 2:
                ok_i.append(a_imagen(p, self.escala))
                ok_t.append(ini[k])
        ok_t.append(ini[-1])
        ok_i[0].save(ruta, save_all=True, append_images=ok_i[1:], duration=[10 * (b - a) for a, b in zip(ok_t, ok_t[1:])], loop=0,
                     disposal=1, optimize=False)
        print("%-28s %4d imagenes %6.1f s %5d KB" % (os.path.basename(ruta), len(ok_i), ok_t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


def corre(g, c, *paradas):
    """Hasta una de esas direcciones, con una foto en cada sitio de FOTOS."""
    while True:
        pc = g.hasta_pc(*paradas, *FOTOS)
        if pc in FOTOS:
            c(g)
        if pc in paradas:
            return pc


def teclea(g, c, teclas):
    """Una vuelta por cada codigo de tools/modelo.py. Para si no se vuelve al bucle."""
    for t in teclas:
        g.pulsa(*TECLAS[t])
        pc = corre(g, c, BUCLE, FINAL, FRACASO)
        if pc != BUCLE:
            return pc
    return BUCLE


_TODO = None


def todas():
    global _TODO
    if _TODO is None:
        _TODO = [t for _n, te in R.lee() for t in te]
    return _TODO


def hasta_vuelta(n):
    g = Partida()
    for t in todas()[:n]:
        g.vuelta(*TECLAS[t])
    return g


def tramo(a, b, escala=2):
    """De la vuelta a a la b de la partida entera."""
    g, c = hasta_vuelta(a), Camara(escala)
    c.fin, c.g = teclea(g, c, todas()[a:b]), g
    return c


# ------------------------------------------------------------------ los desvios
def busca_desvios():
    r = {}
    for n, (donde, k) in APARTE.items():
        g = hasta_vuelta(k)
        te, _e = N.busca(g.estado(), N.junto_a(*donde, g.puertas), g.puertas, 9_000_000)
        r[n] = R.aprieta(te)
        print(n, len(te), flush=True)
    for n, (donde, k) in AGUAS.items():
        g = hasta_vuelta(k)
        r[n] = R.aprieta(N.busca_agua(g.estado(), donde, g.puertas))
        print(n, sum(q for _t, q in r[n]), flush=True)
    with open(DESVIOS, "w", encoding="utf-8", newline="\n") as f:
        json.dump(r, f)


def desvio(n):
    """(juego en el sitio de salida, teclas hasta tocar el objeto)"""
    with open(DESVIOS, encoding="utf-8") as f:
        return hasta_vuelta({**APARTE, **AGUAS}[n][1]), R.suelta(json.load(f)[n])


def se_hunde(n):
    """Cae al agua en un sitio de AGUAS y vuelve a salir: (casilla donde cayo, estado al salir, juego)"""
    g, te = desvio(n)
    for t in te:
        antes = g.celda
        if not g.vuelta(*TECLAS[t]):
            break
    assert g.fin == HUNDIDA, n
    g.hasta_pc(BUCLE)
    return antes, g.estado(), g


def espera_a_cogerlo(g, c, tope=90):
    """El objeto cae y da saltitos: quieta hasta que lo toque."""
    a = g.mem[0x8FFA]
    while g.mem[0x8FFA] == a and tope:
        teclea(g, c, [0])
        tope -= 1


def coge_aparte(n, antes=30, despues=30):
    g, te = desvio(n)
    for t in te[:-antes]:
        g.vuelta(*TECLAS[t])
    c = Camara()
    teclea(g, c, te[-antes:] + [0] * despues)
    c.g = g
    return c


def hasta_objeto(f, c):
    n = next(k for k, v in APARTE.items() if v[0] == (f, c))
    g, te = desvio(n)
    for t in te:
        g.vuelta(*TECLAS[t])
    return g


# ------------------------------------------------------------------ menus
def cuadros(g, c, n):
    """n cuadros del menu, uno de cada cuatro: es cuando corren las franjas."""
    fin = g.ciclos + n * CUADRO
    while g.ciclos < fin:
        g.hasta_pc(0x853D)
        c(g)


def menu():
    g, c = Partida(nueva=False), Camara()
    cuadros(g, c, 80)
    for t in "21":
        g.pulsa(t)
        cuadros(g, c, 12)
        g.pulsa()
        cuadros(g, c, 60)
    return c


def definir():
    """Opcion 3 y seis teclas: Z, X, espacio, M, 1 y 2."""
    g, c = Partida(nueva=False), Camara()
    cuadros(g, c, 30)
    g.pulsa("3")
    g.hasta_pc(0x85CE)
    g.pulsa()
    g.hasta_pc(0x8630)
    for t in ("z", "x", "espacio", "m", "1", "2"):
        cuadros(g, c, 24)
        g.pulsa(t)
        cuadros(g, c, 8)
        g.pulsa()
    cuadros(g, c, 60)
    g.hasta_pc(MENU)                                    # vuelve sola al menu
    cuadros(g, c, 30)
    return c


def entrada():
    g, c = Partida(nueva=False), Camara()
    cuadros(g, c, 20)
    g.pulsa("0")
    g.hasta_pc(0x85B3)
    g.pulsa()
    corre(g, c, BUCLE)
    teclea(g, c, [0] * 40)
    return c


def con_mando():
    """Con la opcion 2 y el mando 1: derecha, saltar en diagonal y tirar."""
    g, c = Partida(nueva=False), Camara()
    g.pulsa("2")
    g.hasta_pc(0x85C3)
    g.pulsa()
    g.hasta_pc(MENU)
    g.pulsa("0")
    g.hasta_pc(0x85B3)
    g.pulsa()
    g.hasta_pc(BUCLE_MANDO)
    d, a, i, b = "joy_derecha", "joy_arriba", "joy_izquierda", "joy_boton"
    for tt in [(d,)] * 6 + [(d, a)] * 14 + [(i,)] * 8 + [(b,)] * 12 + [()] * 12:
        g.pulsa(*tt)
        corre(g, c, BUCLE_MANDO)
    return c


# ------------------------------------------------------------------ jugando
def pausa():
    g, c = hasta_vuelta(30), Camara()
    teclea(g, c, todas()[30:40])
    g.pulsa("1")
    g.hasta_pc(0x985B)
    c(g)
    g.pulsa()
    fin = g.ciclos + int(1.6 * HZ)
    while g.ciclos < fin:
        g.hasta_pc(0x985E)
    g.pulsa("shift")
    g.hasta_pc(0x986E)
    g.pulsa()
    corre(g, c, BUCLE)
    teclea(g, c, todas()[40:56])
    return c


def hundirse():
    """Al agua de la primera habitacion."""
    g, c = Partida(), Camara()
    te = [1] * 40
    for t in te:
        if teclea(g, c, [t]) != BUCLE or g.vidas < 4:
            break
    teclea(g, c, [0] * 15)
    return c


def fracaso():
    g, c = Partida(), Camara()
    while g.vidas:
        g.vuelta("o")
    while teclea(g, c, [1]) == BUCLE:
        pass
    corre(g, c, 0xA12C)
    return c.corta(-95)


def racimo_salva():
    """Coge el racimo de la fila 6, columna 8, y se tira al agua: no pierde la vida."""
    g, te = desvio("racimo")
    for t in te[:-20]:
        g.vuelta(*TECLAS[t])
    c = Camara()
    teclea(g, c, te[-20:])
    espera_a_cogerlo(g, c)
    teclea(g, c, [0] * 14)
    v = g.vidas
    assert g.mem[0x8FF6] == 1
    for t in [2] * 90:
        n = len(c.im)
        teclea(g, c, [t])
        if len(c.im) - n > 6:                          # se ha hundido: han pasado muchas fotos en una vuelta
            break
    teclea(g, c, [0] * 12)
    assert g.vidas == v and g.mem[0x8FF6] == 0
    return c


def final():
    n = len(todas())
    c = tramo(n - 45, n)
    c(c.g)
    return c


def coge_hacha():
    """La coge y sigue apretando el disparo: ni gesto ni arma."""
    g, te = desvio("hacha")
    c = Camara()
    c(g)
    teclea(g, c, te)
    espera_a_cogerlo(g, c)
    assert g.mem[0x8FF8]
    for t in [0] * 8 + [6, 6, 6, 0] * 6:
        teclea(g, c, [t])
        assert not g.mem[0x8FC7] and not g.mem[0x934D] and not g.mem[0x9358]
    return c


# las vueltas de la partida entera, elegidas mirando que hay en cada una
VENTANAS = {
    "salta_y_tira": (84, 130), "cambia_de_habitacion": (20, 60), "enemigo_tipo_1_y_plataforma": (1088, 1131), "monta_en_la_plataforma": (920, 1000),
    "enemigo_tipo_2": (5095, 5135), "enemigo_tipo_3": (4615, 4655), "enemigo_tipo_4": (1744, 1784), "enemigo_tipo_5": (3208, 3248), "enemigo_tipo_6": (1928, 1968),
    "enemigo_tipo_7": (2749, 2789), "enemigo_tipo_8": (3103, 3143), "enemigo_tipo_9": (6160, 6200), "coge_corazon_con_alas": (1140, 1180), "coge_reliquia": (1262, 1305),
    "coge_calavera": (1480, 1545), "coge_llave_1": (2215, 2255), "coge_llave_2": (3575, 3612), "puerta_1": (3914, 3965), "puerta_2": (5988, 6050),
    "caida_larga": (2470, 2500), "pierde_vida_por_energia": (2145, 2190)}

ESCENAS = {
    "menu": menu, "definir": definir, "entrada": entrada, "con_mando": con_mando, "pausa": pausa, "hundirse": hundirse, "fracaso": fracaso, "final": final,
    "coge_hacha": coge_hacha, "coge_corazon_roto": lambda: coge_aparte("corazon_roto", 25, 70), "coge_racimo": racimo_salva,
    **{n: (lambda v=v: tramo(*v)) for n, v in VENTANAS.items()},
}


def main():
    if sys.argv[1:2] == ["desvios"]:
        return busca_desvios()
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/gif"
    os.makedirs(d, exist_ok=True)
    for n in sys.argv[2:] or [*ESCENAS, "partida"]:
        if n == "partida":                             # la partida entera, por objetos, a tamano real y sin las columnas negras
            k = 0
            for i, (_nombre, te) in enumerate(R.lee(), 1):
                tramo(k, k + len(te), 1).guarda(os.path.join(d, "partida_%02d.gif" % i), 2, (16, 0, 240, 192))
                k += len(te)
            continue
        ESCENAS[n]().guarda(os.path.join(d, n + ".gif"), {"final": 5, "fracaso": 3}.get(n, 1))


if __name__ == "__main__":
    main()
