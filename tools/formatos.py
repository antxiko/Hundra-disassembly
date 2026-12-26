#!/usr/bin/env python3
"""Los datos de Hundra leidos de la cinta, sin ejecutar nada. M es la memoria tal como la deja la carga: los ficheros de src/ en las
direcciones donde se usan. Las direcciones de los comentarios son las rutinas del listado que leen cada tabla.
"""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ORG = dict(portada=0x9F42, pagina1=0x4000, pagina0=0x3200, hundra=0x8383)


def raw(n):
    with open(os.path.join(RAIZ, "work", n + ".raw"), "rb") as f:
        return f.read()


M = bytearray(65536)
for _n in ("pagina1", "pagina0", "hundra"):
    _d = raw(_n)
    M[ORG[_n]:ORG[_n] + len(_d)] = _d
M[0x8200:0x82F2] = M[0xDD18:0xDE0A]                     # 0x95D9: el primer dibujo de Hundra, otra vez


def w(a):
    return M[a] | M[a + 1] << 8


PIEZAS, BLOQUES, MAPA, MAPA2, FILAS, COLUMNAS = 0x3200, 55, 0x326E, 0x34EE, 8, 40
NADA, MORTAL, SUELO, PARED = range(4)                    # la clase de cada casilla (0x8846)
VACIA = 0x0060                                           # los tres bytes con los que empieza una habitacion sin usar


def pieza(n):
    """0x86EA y 0x95A9: (lineas, columnas, dibujo [lineas][columnas], atributos [filas][columnas])"""
    p = w(PIEZAS + 2 * n) + 0x6003
    al, an = M[p], M[p + 1]
    p += 2
    dib, at = [], []
    for y in range(al):
        dib.append(list(M[p:p + an]))
        p += an
        if y % 8 == 0:
            at.append(list(M[p:p + an]))
            p += an
    return al, an, dib, at


def fin_pieza(n):
    al, an, _d, _a = pieza(n)
    return w(PIEZAS + 2 * n) + 0x6003 + 2 + al * an + (al + 7) // 8 * an


def dir_celda(f, c):
    return MAPA + 2 * (f * COLUMNAS + c)


def celda(a):
    """La fila y la columna de la direccion que guarda 0x8FE8."""
    return divmod((a - MAPA) // 2, COLUMNAS)


def habitacion(f, c):
    """Donde empiezan sus piezas (0x86BC), o None si la casilla del mapa esta a cero."""
    p = w(dir_celda(f, c))
    return p + 0x32 if p else None


def piezas_de(p):
    """0x86EA: [(numero, vuelta del reves, columna, fila, clase, hacia abajo, veces)] y donde acaba."""
    out = []
    while True:
        a, b, c = M[p:p + 3]
        out.append((a & 0x3F, a >> 6 & 1, (b & 15) << 1 | a >> 7, b >> 4, c >> 5 & 3, c >> 7, c & 31))
        p += 3
        if M[p] == 0xFF:
            return out, p + 1


def contenido(f, c):
    """Los dos bytes de 0x34EE para esa casilla: (enemigos?, clase de enemigos 0-3, objeto o None, x, y)"""
    q = MAPA2 + 2 * (f * COLUMNAS + c)
    a, b = M[q], M[q + 1]
    return dict(enemigos=a >> 7, clase=a >> 4 & 3, objeto=a & 7 if a & 8 else None, x=b & 0xF0, y=(b & 15) << 3, byte=a, pos=b)


def usadas():
    return [(f, c) for f in range(FILAS) for c in range(COLUMNAS) if w(dir_celda(f, c))]


if __name__ == "__main__":
    import collections
    pt = collections.Counter(habitacion(*x) for x in usadas())
    print("casillas usadas %d, habitaciones distintas %d" % (len(usadas()), len(pt)))
    q = 0x7350
    lis = []
    while q < 0x7D90:
        _p, fin = piezas_de(q)
        lis.append(q)
        q = fin
    print("habitaciones seguidas desde 0x7350: %d, hasta %04X; que nadie apunta: %s; mal apuntadas: %s" % (
        len(lis), q, [hex(x) for x in lis if x not in pt], [hex(x) for x in pt if x not in lis]))
    for f in range(FILAS):
        print(f, " ".join("%04x" % habitacion(f, c) if habitacion(f, c) else "...." for c in range(COLUMNAS)))
    for f in range(FILAS):
        print(f, " ".join("%02x%02x" % tuple(M[MAPA2 + 2 * (f * COLUMNAS + c):][:2]) if habitacion(f, c) else "...." for c in range(COLUMNAS)))
    print([hex(fin_pieza(n)) for n in range(BLOQUES)])
    print([hex(w(PIEZAS + 2 * n) + 0x6003) for n in range(BLOQUES)])
