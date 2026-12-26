"""Lo que se comprueba solo con la cinta y los listados (sin numpy ni PIL). La cinta tiene que estar en la raiz: hundra.tsx."""
import hashlib
import os
import re
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402
from formatos import M, w  # noqa: E402

ORG = dict(portada=0x9F42, pagina1=0x4000, monta1=0xCCA0, pagina0=0x3200, monta0=0xD470, hundra=0x8383)


def asm(m):
    with open(os.path.join(RAIZ, "src", m + ".asm"), encoding="utf-8") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_la_cinta_es_la_que_es(self):
        with open(os.path.join(RAIZ, "hundra.tsx"), "rb") as f:
            self.assertEqual(hashlib.sha256(f.read()).hexdigest(), monta_cinta.SHA)

    def test_la_cinta_se_rehace_con_los_ficheros(self):
        t = monta_cinta.monta(os.path.join(RAIZ, "work", "monta"))
        self.assertEqual(hashlib.sha256(t).hexdigest(), monta_cinta.SHA)

    def test_lo_ensamblado_es_posterior_al_listado(self):
        for m in ORG:
            a, b = (os.path.join(RAIZ, *p) for p in (("src", m + ".asm"), ("work", "monta", m + ".bin")))
            self.assertGreaterEqual(os.path.getmtime(b), os.path.getmtime(a), "%s: falta un make verify" % m)


class Listado(unittest.TestCase):
    def test_las_notas_salen_de_las_notas_compactas(self):
        self.assertEqual(subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "notas.py"), "--mira", *ORG]).returncode, 0)

    def test_ninguna_rutina_llamada_sin_nombre(self):
        for m in ("portada", "monta1", "monta0", "hundra"):
            self.assertIsNone(re.search(r"\tcall [a-z,]*L_[0-9A-F]{4}", asm(m)), m)

    def test_mas_de_dos_mil_comentarios(self):
        n = c = 0
        for ln in asm("hundra").splitlines():
            k = re.match(r"^\t[a-z][^;]*;[0-9a-f]{4}\b(.*)$|^\t[a-z][^;]*;.*;([0-9a-f]{4})\b(.*)$", ln)
            if k and not re.match(r"^\tdef", ln):
                n += 1
                c += ";" in (k.group(1) or k.group(3) or "")
        self.assertGreater(n, 4000)
        self.assertGreater(c / n, 0.44)

    def test_los_unicos_saltos_indirectos_son_los_dos_de_las_tablas(self):
        s = [ln.split(";")[1][:4] for ln in asm("hundra").splitlines() if re.match(r"^\tjp \(", ln)]
        self.assertEqual(s, ["a6ae", "abc2"])


class Datos(unittest.TestCase):
    def test_las_piezas_cubren_su_zona_sin_huecos(self):
        t = sorted((w(F.PIEZAS + 2 * n) + 0x6003, F.fin_pieza(n)) for n in range(F.BLOQUES))
        self.assertEqual((t[0][0], t[-1][1]), (0xBB03, 0xD321))
        self.assertEqual([(a, b) for (_x, a), (b, _y) in zip(t, t[1:]) if a != b], [(0xBEAC, 0xBECE)])

    def test_el_mapa(self):
        u = F.usadas()
        self.assertEqual(len(u), 117)
        self.assertEqual(len({F.habitacion(*x) for x in u}), 78)
        self.assertEqual((min(f for f, _c in u), max(f for f, _c in u), min(c for _f, c in u), max(c for _f, c in u)), (0, 7, 0, 33))
        self.assertEqual(F.celda(0x344E), (6, 0))
        self.assertEqual(F.celda(0x348E), (6, 32))

    def test_los_objetos(self):
        o = {}
        for f, c in F.usadas():
            q = F.contenido(f, c)
            if q["objeto"] is not None:
                o.setdefault(q["objeto"], []).append((f, c))
        self.assertEqual(o, {0: [(3, 4), (6, 21), (7, 29)], 1: [(7, 5), (7, 18)], 2: [(6, 22), (6, 27)], 3: [(6, 8), (6, 31), (7, 13)], 4: [(5, 2)], 5: [(0, 23)],
                             6: [(6, 5), (7, 19), (7, 28)], 7: [(2, 22), (4, 3), (4, 21), (6, 11)]})

    def test_la_pieza_23_no_la_pone_ninguna_habitacion(self):
        n = {p[0] for x in F.usadas() for p in F.piezas_de(F.habitacion(*x))[0]}
        self.assertEqual(set(range(55)) - n, {23})

    def test_el_dibujo_repetido(self):
        self.assertEqual(M[0xDD18:0xDE0A], M[0x4000:0x40F2])

    def test_las_puertas_son_el_tercer_byte_de_dos_piezas(self):
        for d, casilla in ((0x753A, (6, 6)), (0x7C8F, (6, 30))):
            p = F.habitacion(*casilla)
            fin = F.piezas_de(p)[1]
            self.assertTrue(p < d < fin)
            self.assertEqual((d - p) % 3, 2)
            self.assertEqual(M[d] & 0xE0, 0)                 # en la cinta vienen abiertas: 0x9636 las cierra con 0x62

    def test_los_efectos(self):
        for a, n in ((0xD321, 25), (0xD354, 12), (0xD36D, 16), (0xD38E, 11), (0xD3AF, 19), (0xD3D6, 31), (0xD415, 1)):
            k = 0
            while M[a + 2 * k] != 0xFF:
                k += 1
            self.assertEqual(k, n, hex(a))

    def test_la_cancion(self):
        q, n = 0xADD4, 0
        while w(q) != 0xFFFF:
            q, n = q + 8, n + 1
        self.assertEqual(n, 7)

    def test_los_textos(self):
        def texto(a):
            s = ""
            while True:
                a += 1
                s += chr(M[a] & 127)
                if M[a] & 128:
                    return s
        self.assertEqual(texto(0x3795), "Programa: Ricardo Puerto")
        self.assertEqual(texto(0x37AE), "Graficos: Raul Lopez")
        self.assertEqual(texto(0x37C3), "\x7f Zeus Software 1988")
        self.assertEqual(texto(0x37D8), "\x7f Dinamic Soft. 1988")
        self.assertIn("Jorund,rey de los Vikingos", texto(0x9138))


class Barrido(unittest.TestCase):
    def test_no_queda_nada_de_otro_juego(self):
        otros = ("dustin", "nonamed", "highway", "freddy", "phantis", "phantomas", "army moves", "armymoves", "aspar", "basket", "trueno", "sevilla", "game over", "gameover",
                 "namcot", "konami", "karateka")
        mal = []
        for d in ("src", "tools", "tests", "."):
            for f in sorted(os.listdir(os.path.join(RAIZ, d))):
                p = os.path.join(RAIZ, d, f)
                if not os.path.isfile(p) or not f.endswith((".py", ".c", ".sh", ".asm", ".notes", ".txt", ".entries", ".json", "Makefile")):
                    continue
                if f in ("test_web.py", "test_listado.py"):
                    continue
                with open(p, encoding="utf-8", errors="replace") as h:
                    t = h.read().lower()
                mal += ["%s: %s" % (f, o) for o in otros if o in t]
        self.assertEqual(mal, [])

    def test_el_material_de_la_web(self):
        w_ = os.path.join(RAIZ, "work", "web")
        n = [f for d in ("imagenes", "gif") for f in os.listdir(os.path.join(w_, d))]
        self.assertEqual(len(n), len(set(n)))
        with open(os.path.join(RAIZ, "work", "INFORME-WEB.md"), encoding="utf-8") as f:
            t = f.read()
        for f in n + os.listdir(os.path.join(w_, "audio")):
            self.assertIn(f, t, f)
        for f in re.findall(r"`([\w]+\.(?:png|gif|mp3))`", t):
            self.assertTrue(any(os.path.exists(os.path.join(w_, d, f)) for d in ("imagenes", "gif", "audio")), f)


if __name__ == "__main__":
    unittest.main()
