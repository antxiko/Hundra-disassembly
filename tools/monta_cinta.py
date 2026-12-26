#!/usr/bin/env python3
"""La cinta, en las dos direcciones.

  prepara   de los bloques que saca tools/tsx_parse.py (work/cinta) a los binarios que se desensamblan, uno por fichero:
              portada.raw   0x9F42-0xBAFF  la pantalla de carga
              pagina1.raw   0x4000-0x7DB1  datos; se carga en 0x8CA0 y monta1 lo baja a la RAM de la pagina 1
              monta1.raw    0xCCA0-0xCD6F  busca RAM en la pagina 1 y baja lo anterior
              pagina0.raw   0x3200-0x38A3  sonido; se carga en 0x8CA0 y monta0 lo mete dentro de una copia de la BIOS
              monta0.raw    0xD470-0xD5ED  copia la BIOS a la RAM de la pagina 0, con lo anterior encima
              hundra.raw    0x8383-0xDE09  el juego
  monta     de lo ensamblado (work/monta/*.bin) y src/cargador.bas a la cinta entera, y mira que su sha256 es el de la original
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = "1ea43f8dadc7eb8b35f63eafe9f40944e605cc72994d92512f8ea04409e3c37b"
# (listado, fichero de work/cinta, nombre en la cinta, direccion de carga, arranque)
FICHEROS = [("portada", "07_h0.bin", 0x9F42, 0x9F42), ("pagina1", "09_h3.bin", 0x8CA0, 0x8CA0),
            ("monta1", "11_h4.bin", 0xCCA0, 0xCCA0), ("pagina0", "13_h5.bin", 0x8CA0, 0x8CA0),
            ("monta0", "15_h6.bin", 0xD470, 0xD470), ("hundra", "17_h7.bin", 0x8383, 0x8383)]


def _lee(*r):
    with open(os.path.join(*r), "rb") as f:
        return f.read()


def prepara():
    for n, f, carga, arranque in FICHEROS:
        d = _lee(W, "cinta", f)
        assert struct.unpack("<HHH", d[:6]) == (carga, carga + len(d) - 7, arranque), n
        with open(os.path.join(W, n + ".raw"), "wb") as s:
            s.write(d[6:])


def monta(d):
    """La cinta entera con los ficheros de la carpeta d."""
    man = json.loads(_lee(RAIZ, "src", "cinta.json"))
    datos = [bytes([0xEA] * 10) + b"hundra", _lee(RAIZ, "src", "cargador.bas")]
    for n, f, carga, arranque in FICHEROS:
        b = _lee(d, n + ".bin")
        datos += [bytes([0xD0] * 10) + f[3:5].encode().ljust(6), struct.pack("<HHH", carga, carga + len(b) - 1, arranque) + b]
    out, q = bytearray(b"ZXTape!\x1a" + bytes(man["version"])), iter(datos)
    for b in man["blocks"]:
        head = bytes.fromhex(b["head"])
        out.append(b["id"])
        if b["id"] == 0x4B:
            pay = next(q)
            out += struct.pack("<I", len(head) + len(pay)) + head + pay
        else:
            out += head
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    t = monta(sys.argv[2])
    h = hashlib.sha256(t).hexdigest()
    print("  cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    return h != SHA


if __name__ == "__main__":
    sys.exit(main())
