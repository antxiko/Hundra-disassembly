#!/usr/bin/env python3
"""La pantalla del TMS9918 en SCREEN 2, pintada con numpy: patrones, nombres, colores y los sprites de 8 x 8 de las armas."""
import numpy as np
from vdp import PALETA

_P = []
for _c in PALETA:
    _P += list(_c)
_P += [0] * (768 - len(_P))


def indices(vram, regs, sprites=True):
    v = np.frombuffer(bytes(vram), np.uint8)
    fondo = regs[7] & 15 or 1
    if not regs[1] & 0x40:
        return np.full((192, 256), fondo, np.uint8)
    assert regs[0] & 2 and not regs[1] & 0x18, "no es SCREEN 2"
    nom = v[(regs[2] & 15) * 0x400:][:768].astype(int)
    idx = (np.arange(768) // 256) * 256 + nom
    pat = v[((regs[4] & 4) << 11) + (idx & ((regs[4] & 3) << 8 | 255))[:, None] * 8 + np.arange(8)]
    col = v[((regs[3] & 0x80) << 6) + (idx & ((regs[3] & 0x7F) << 3 | 7))[:, None] * 8 + np.arange(8)]
    bits = np.unpackbits(pat[:, :, None], axis=2)
    pix = np.where(bits, (col >> 4)[:, :, None], (col & 15)[:, :, None])
    pix = np.where(pix == 0, fondo, pix).astype(np.uint8)
    pix = pix.reshape(24, 32, 8, 8).transpose(0, 2, 1, 3).reshape(192, 256)
    if sprites:
        at, dib, puestos = (regs[5] & 0x7F) * 0x80, (regs[6] & 7) * 0x800, []
        lado = 16 if regs[1] & 2 else 8
        for k in range(32):
            y, x, n, c = (int(q) for q in v[at + 4 * k:at + 4 * k + 4])
            if y == 0xD0:
                break
            puestos.append(((y + 1) & 0xFF, x - (32 if c & 0x80 else 0), n, c & 15))
        for y, x, n, c in reversed(puestos):
            if y >= 192 or not c or lado != 8:               # el juego solo los usa de 8 x 8
                continue
            b = np.unpackbits(v[dib + 8 * n:dib + 8 * n + 8][:, None], axis=1)
            for j in range(8):
                for i in range(8):
                    if b[j, i] and y + j < 192 and 0 <= x + i < 256:
                        pix[y + j, x + i] = c
    return pix


def a_imagen(pix, escala=1):
    from PIL import Image
    im = Image.fromarray(np.asarray(pix, np.uint8), "P")
    im.putpalette(_P)
    return im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala > 1 else im
