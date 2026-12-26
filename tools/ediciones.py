#!/usr/bin/env python3
"""Compara la cinta con otras ediciones (.cas o .tsx): los ficheros de cada una y en que bytes no coinciden.

Uso: ediciones.py <otra> [otra ...]
"""
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def tsx(d):
    i, out = 10, []
    while i < len(d):
        t = d[i]
        if t == 0x4B:
            n = struct.unpack_from("<I", d, i + 1)[0]
            out.append(d[i + 17:i + 5 + n])
            i += 5 + n
        elif t == 0x35:
            i += 21 + struct.unpack_from("<I", d, i + 17)[0]
        elif t in (0x30, 0x32):
            i += 2 + d[i + 1] if t == 0x30 else 3 + struct.unpack_from("<H", d, i + 1)[0]
        else:
            raise SystemExit("bloque %02X" % t)
    return out


def cas(d):
    s = bytes.fromhex("1fa6debacc137d74")
    i = [k for k in range(0, len(d), 8) if d[k:k + 8] == s] + [len(d)]
    return [d[a + 8:b] for a, b in zip(i, i[1:])]


def lee(p):
    with open(p, "rb") as f:
        d = f.read()
    return tsx(d) if d[:7] == b"ZXTape!" else cas(d)


def tramos(x, y, org):
    r = []
    for k in range(min(len(x), len(y))):
        if x[k] != y[k]:
            if r and k - r[-1][1] <= 4:
                r[-1][1] = k
            else:
                r.append([k, k])
    return [(org + a, x[a:b + 1], y[a:b + 1]) for a, b in r]


def bines(b):
    """[(nombre, principio, fin, arranque, datos)] de los ficheros BIN"""
    r = []
    for k in range(len(b) - 1):
        if len(b[k]) <= 24 and b[k][:10] == b"\xD0" * 10:
            n = struct.unpack("<HHH", b[k + 1][:6])
            r.append((b[k][10:16].decode("latin1").strip(), *n, b[k + 1][6:6 + n[1] - n[0] + 1]))
    return r


def main():
    o = bines(lee(os.path.join(RAIZ, "hundra.tsx")))
    for p in sys.argv[1:]:
        t = lee(p)
        print("==", os.path.basename(p))
        for x in t:
            if x[:3] == b"10 " or x[:4] in (b"110 ", b"BLOA"):
                print("   cargador:", x.rstrip(b"\x1a\0").replace(b"\r\n", b" / "))
        for n, a, z, e, d in bines(t):
            print("   %-8s %04X-%04X, arranca en %04X" % (n, a, z, e))
            for n2, a2, z2, _e2, d2 in o:
                lo, hi = max(a, a2), min(z, z2)
                if hi - lo > 0.6 * (z2 - a2):
                    tr = tramos(d2[lo - a2:hi - a2 + 1], d[lo - a:hi - a + 1], lo)
                    n_ = sum(sum(p_ != q_ for p_, q_ in zip(u, v)) for _o, u, v in tr)
                    if n_ > (hi - lo) / 2:
                        continue
                    print("      como %s en %04X-%04X, menos %d bytes en %d tramos" % (n2, lo, hi, n_, len(tr)))
                    for q, u, v in tr[:14]:
                        print("         %04X  %s | %s" % (q, u[:24].hex(" "), v[:24].hex(" ")))


if __name__ == "__main__":
    main()
