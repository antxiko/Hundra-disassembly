#!/usr/bin/env python3
"""Pasa las notas compactas de src/notas/X*.txt a src/X.notes (las que lee tools/mkasm.py).

  =8890 nombre texto            una etiqueta
  #8890 texto                   una linea de cabecera
  :5ce9 6000 nombre 16 texto    un bloque de datos: principio, fin, nombre, bytes por fila (o wN) y que es
  88eb.2 texto                  el comentario de la tercera instruccion a partir de 0x88EB (88eb a secas, la primera)
"""
import glob
import json
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import z80trace  # noqa: E402

ORG = dict(portada=0x9F42, pagina1=0x4000, monta1=0xCCA0, pagina0=0x3200, monta0=0xD470, hundra=0x8383)


def campos():
    """src/notas/campos.txt: que es cada campo de IX e IY y cada variable, por tramos del listado."""
    tr, de = [], {}
    for ln in open(os.path.join(RAIZ, "src", "notas", "campos.txt"), encoding="utf-8"):
        ln = ln.rstrip()
        if not ln or ln[0] == ";":
            continue
        k, r = ln.split(None, 1)
        if k in ("ix", "iy", "var"):
            a, b = (int(x, 16) for x in r.split())
            tr.append((k, a, b, {}))
            de.setdefault(a, tr[-1][3])
        elif k == "=":
            tr[-1][3].update(de[int(r, 16)])
        else:
            tr[-1][3][int(k, 16)] = r
    return tr


CAMPOS = campos()
MIRA = False


def solo(d, org, a, n):
    """El comentario de un ld con un campo de IX o IY o con una variable, si se sabe que es."""
    o = d[a - org:a - org + n]
    if o[0] in (0xDD, 0xFD) and n >= 3 and (0x40 <= o[1] < 0x80 or o[1] in (0x34, 0x35, 0x36, 0x86, 0x8E, 0x96, 0x9E, 0xA6, 0xAE, 0xB6, 0xBE)):
        k, v = "ix" if o[0] == 0xDD else "iy", o[2]
    elif o[0] in (0x21, 0x22, 0x2A, 0x32, 0x3A):
        k, v = "var", o[1] | o[2] << 8
    elif n == 4 and o[0] in (0xED, 0xDD, 0xFD) and o[1] in (0x21, 0x22, 0x2A, 0x43, 0x4B, 0x53, 0x5B, 0x73, 0x7B):
        k, v = "var", o[2] | o[3] << 8
    else:
        return None
    for q, x, y, t in CAMPOS:
        if q == k and x <= a < y and v in t:
            return t[v]


REGISTRO = {0x80: "registro 0", 0x81: "registro 1", 0x87: "registro 7"}


def bloques():
    """direccion: nombre de todos los bloques de datos de src/notas"""
    r = {}
    for f in glob.glob(os.path.join(RAIZ, "src", "notas", "*.txt")):
        for ln in open(f, encoding="utf-8"):
            if ln[0] == ":" and "portada" not in f and "monta" not in f:
                a, _b, nom = ln[1:].split(None, 3)[:3]
                r[int(a, 16)] = nom
    return r


BLOQUES = bloques()


# lo que hay en la RAM que no viene en la cinta, y dos tamanos
MEM = {0xD744: "el fondo de Hundra", 0xD6B4: "el fondo del enemigo 1", 0xD6E4: "el fondo del enemigo 2", 0xD714: "el fondo del enemigo 3",
       0x7DB2: "el trozo nuevo de Hundra", 0x7F1A: "el trozo viejo de Hundra", 0x7E42: "el trozo nuevo del enemigo 1", 0x7E8A: "el trozo nuevo del enemigo 2",
       0x7ED2: "el trozo nuevo del enemigo 3", 0x7FAA: "el trozo viejo del enemigo 1", 0x7FF2: "el trozo viejo del enemigo 2", 0x803A: "el trozo viejo del enemigo 3",
       0x0078: "120 bytes: 40 lineas de tres", 0x0030: "48 bytes: 16 lineas de tres", 0x5800: "la tabla de nombres, para escribir", 0xE200: "el dibujo de la pantalla de trabajo",
       0xE000: "los colores de la pantalla de trabajo", 0xD9B4: "la tabla de lineas", 0xDE00: "la copia de la pieza", 0xDFE0: "una linea de trabajo", 0x9239: "el enemigo 1",
       0x924C: "el enemigo 2", 0x925F: "el enemigo 3", 0x9346: "el arma 1", 0x9351: "el arma 2", 0x8FB6: "Hundra", 0x8200: "la copia del primer dibujo",
       0x9481: "la musica", 0x8939: "los efectos", 0x8506: "la musica y las franjas del menu"}


def frases(d, org, t, cod, mod):
    """Lo que se puede decir de una instruccion por las que tiene al lado: direcciones del VDP, cuentas de casillas y preguntas sobre un campo."""
    r, b = {}, [bytes(d[a - org:a - org + t.ilen(a)]) for a in cod]
    seg = lambda i, k: b[i + k] if 0 <= i + k < len(b) else b""
    for i, a in enumerate(cod):
        o = b[i]
        campo = solo(d, org, a, len(o)) if mod == "hundra" else None
        if campo:
            r[a] = campo
            # carga, and a y salto o vuelta: la pregunta es por ese campo
            if seg(i, 1) == b"\xA7" and o[0] in (0x3A, 0xDD, 0xFD):
                q = seg(i, 2)
                cero = {0xC8: "vuelve", 0xCA: "salta", 0x28: "salta", 0xCC: "llama"}
                uno = {0xC0: "vuelve", 0xC2: "salta", 0x20: "salta", 0xC4: "llama"}
                if q and q[0] in cero:
                    r[cod[i + 2]] = "%s si es cero: %s" % (cero[q[0]], campo)
                elif q and q[0] in uno:
                    r[cod[i + 2]] = "%s si no es cero: %s" % (uno[q[0]], campo)
        elif mod == "hundra" and o[0] == 1 and b"\xCD\xEE\x83" in (seg(i, 1), seg(i, 2)):
            r[a] = "fila %d, columna %d" % (o[1], o[2])
        elif mod == "hundra" and len(o) in (3, 4) and o[-3] & 0xCF == 1 and (len(o) == 3 or o[0] in (0xDD, 0xFD)) and o[-2] | o[-1] << 8 in MEM:
            r[a] = MEM[o[-2] | o[-1] << 8]
        elif mod == "hundra" and len(o) in (3, 4) and o[-3] & 0xCF == 1 and (len(o) == 3 or o[0] in (0xDD, 0xFD)) and o[-2] | o[-1] << 8 in BLOQUES:
            r[a] = "son los datos de " + BLOQUES[o[-2] | o[-1] << 8]
        if o in (b"\x78", b"\x7A") and seg(i, 1) in (b"\xB1", b"\xB3") and seg(i, -1) in (b"\x0B", b"\x1B", b"\x23", b"\x13", b"\x2C", b"\x1C"):
            r[a] = "queda algo por hacer?"
        if o == b"\xD3\x99" or o == b"\xED\x79" and mod == "hundra":
            p, pp = seg(i, -1), seg(i, -2)
            if p and p[0] == 0x3E and p[1] in REGISTRO:
                r[a] = REGISTRO[p[1]] + " del VDP"
            elif p in (b"\x7D", b"\x7B"):
                r[a] = "VDP: el byte bajo de la direccion"
            elif p in (b"\x7C", b"\x7A") or pp in (b"\x7C", b"\x7A") or p == b"\x3E\x58":
                r[a] = "VDP: el byte alto"
            elif seg(i, 1)[:1] == b"\x3E" and seg(i, 1)[1:] and seg(i, 1)[1] in REGISTRO:
                r[a] = "VDP: el valor de un registro"
        if o == b"\xE6\xF8" and seg(i, 1) == b"\x6F" and seg(i, 2) == b"\x26\x00":
            r[a] = "fuera los tres bits bajos: la fila de casillas por ocho"
            r[cod[i + 3]] = "por cuatro mas: 32 casillas por fila"
        if o == b"\x11\x40\xDB":
            r[a] = "el mapa de clases"
        if o == b"\xCB\x3F" and seg(i, 1) == o and seg(i, 2) == o and seg(i, -1) != o and seg(i, 3) != o:
            r[a] = "entre ocho: la columna de casillas"
        if o == b"\xF3" and seg(i, 1)[:1] in (b"\xCD", b"\xC4"):
            r[a] = "que no entre una interrupcion: la pila va a estar en una tabla"
            if seg(i, 2) == b"\xFB":
                r[cod[i + 2]] = "la pila, otra vez en su sitio"
        if o == b"\xFB" and seg(i, 1) == b"\x76":
            r[a] = "espera al cuadro siguiente"
    return r


def pasa(mod):
    d = open(os.path.join(RAIZ, "work", mod + ".raw"), "rb").read()
    org = ORG[mod]
    t = z80trace.Tracer(d, org)
    bl = json.load(open(os.path.join(RAIZ, "work", mod + ".trace.json")))["blocks"]
    codigo = set()
    for k, a, b in bl:
        while k == "c" and a < b:
            codigo.add(a)
            a += t.ilen(a)
    out, vistos, mal = ["# Generado por tools/notas.py a partir de src/notas/%s*.txt" % mod], {}, 0
    for f in sorted(glob.glob(os.path.join(RAIZ, "src", "notas", mod + "*.txt"))):
        for n, ln in enumerate(open(f, encoding="utf-8"), 1):
            ln = ln.rstrip()
            if not ln or ln[0] == ";":
                continue
            k = ln[0]
            if k == "=":
                out.append("L 0x" + ln[1:])
            elif k == "#":
                out.append("B 0x" + ln[1:])
            elif k == ":":
                a, b, nom, an, txt = ln[1:].split(None, 4)
                out += ["D 0x%s 0x%s %s %s" % (a, b, nom, txt), "F 0x%s %s" % (a, an)]
            else:
                donde, txt = ln.split(None, 1)
                a, _p, i = donde.partition(".")
                a = int(a, 16)
                for _ in range(int(i or 0)):
                    a += t.ilen(a)
                if a not in codigo or a in vistos:
                    print("%s:%d %s -> %04X %s" % (os.path.basename(f), n, donde, a, "ya tiene" if a in vistos else "no es una instruccion"))
                    mal += 1
                vistos[a] = 1
                out.append("C 0x%04x %s" % (a, txt))
    for a, x in sorted(frases(d, org, t, sorted(codigo), mod).items()):
        if a not in vistos:
            out.append("C 0x%04x %s" % (a, x))
    t, ruta = "\n".join(out) + "\n", os.path.join(RAIZ, "src", mod + ".notes")
    if MIRA:
        with open(ruta, encoding="utf-8") as f:
            return mal + (f.read() != t)
    with open(ruta, "w", encoding="utf-8", newline="\n") as f:
        f.write(t)
    return mal


if __name__ == "__main__":
    MIRA = "--mira" in sys.argv                             # solo comprobar que src/*.notes esta al dia
    sys.exit(sum(pasa(m) for m in sys.argv[1:] if m != "--mira") > 0)
