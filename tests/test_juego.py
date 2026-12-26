"""Lo que se comprueba ejecutando el juego (tools/maquina.py) y dibujando desde la cinta (tools/pintor.py). Hacen falta numpy, PIL y la BIOS de un
MSX1 (MSX_BIOS): sin ella, falla."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja as C  # noqa: E402
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import modelo as N  # noqa: E402
import sonidos as S  # noqa: E402
from maquina import CUADRO, HZ, Maquina, bios  # noqa: E402
from partida import BUCLE, FINAL, FRACASO, HUNDIDA, MENU, TECLAS, Partida  # noqa: E402


class Carga(unittest.TestCase):
    def test_la_cinta_entera_deja_el_juego_en_su_sitio(self):
        g = Maquina().carga()
        self.assertEqual(g.leidos, 48765)
        self.assertEqual([a for a in range(0x4000, 0x7DB2) if g.mem[a] != F.M[a]], list(range(0x4000, 0x4010)))
        self.assertEqual([a for a in (*range(0x3200, 0x38A4), *range(0x8383, 0xDE0A)) if g.mem[a] != F.M[a]], [])

    def test_la_prueba_de_ram_pisa_la_bios_y_el_primer_dibujo(self):
        g, rom = Maquina().carga(), bios()
        dif = lambda: [a for a in range(0x4000) if g.mem[a] != rom[a] and not 0x3200 <= a < 0x38A4]
        self.assertEqual(dif(), [])
        g.hasta_pc(0x86AF)
        self.assertEqual(dif(), list(range(16)))
        self.assertEqual(bytes(g.mem[0:16]), bytes(F.M[0x8A0C:0x8A1C]))
        self.assertEqual(bytes(g.mem[0x4000:0x4010]), bytes(F.M[0x8A0C:0x8A1C]))
        self.assertEqual(bytes(g.mem[0x8200:0x82F2]), bytes(F.raw("pagina1")[:0xF2]))


class Dibujo(unittest.TestCase):
    def test_pantallas(self):
        r = C.pantallas()
        self.assertEqual(len(r), 5)
        self.assertEqual({n: d for n, d in r.items() if d}, {})

    def test_las_117_habitaciones(self):
        r = C.habitaciones()
        self.assertEqual(len(r), 117)
        self.assertEqual({k: v for k, v in r.items() if sum(v)}, {})


class PartidaEntera(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.n, cls.cuadros, cls.mal, cls.pis, cls.g = C.partida()
        cls.final = C.distintos(C.P.letrero_final().pixeles(), cls.g)

    def test_se_acaba_con_las_teclas(self):
        self.assertEqual((self.g.fin, self.g.reliquias, self.g.puertas, self.n), (FINAL, 3, 2, 6473))

    def test_todos_los_cuadros_salen_de_la_cinta(self):
        self.assertEqual((self.cuadros, self.mal), (6472, []))

    def test_el_letrero_del_final(self):
        self.assertEqual(self.final, 0)

    def test_habitaciones_pisadas(self):
        self.assertEqual(len(self.pis), 82)


class Movimiento(unittest.TestCase):
    def test_el_modelo_hace_lo_mismo_que_el_juego(self):
        g, n = Partida(), 0
        for t in E.todas()[:-1]:
            q = N.paso(g.estado(), t % 6, g.puertas) if not g.mem[0x8FC7] else None
            g.vuelta(*TECLAS[t])
            if q:
                n += 1
                self.assertEqual(N.limpia(q), N.limpia(g.estado()), "vuelta %d" % n)
        self.assertGreater(n, 4500)

    def test_vueltas_por_segundo(self):
        g = Partida()
        t0 = g.ciclos
        for t in E.todas()[:1000]:
            g.vuelta(*TECLAS[t])
        self.assertAlmostEqual((g.ciclos - t0) / CUADRO / 1000, 3.0, delta=0.3)

    def test_la_plataforma_la_lleva(self):
        g = E.hasta_vuelta(948)
        self.assertEqual(g.mem[0x9056], 1)
        x = g.x
        for _ in range(5):
            g.vuelta()
        self.assertEqual(g.x - x, 20)

    def test_con_el_mando(self):
        c = E.con_mando()
        self.assertGreater(len(c.im), 40)

    def test_las_dos_direcciones_a_la_vez_no_hacen_nada(self):
        g = Partida()
        x = g.x
        for _ in range(5):
            g.vuelta("o", "p")
        self.assertEqual(g.x, x)


class Reglas(unittest.TestCase):
    def test_donde_se_vuelve_a_salir(self):
        r = {n: E.se_hunde(n) for n in ("agua_6_10",)}
        self.assertEqual(r["agua_6_10"][1][:4], (6, 10, 96, 68))
        for n, donde in (("agua_7_13", (7, 13, 64, 56)), ("agua_7_14", (7, 14, 112, 56)), ("agua_pozo", (6, 22, 32, 60)), ("agua_foso", (4, 21, 180, 80)),
                         ("agua_6_31", (6, 31, 40, 60))):
            self.assertEqual(E.se_hunde(n)[1][:4], donde, n)

    def test_hundirse_cuesta_una_vida(self):
        g = Partida()                                                      # al agua de la primera habitacion
        while g.vuelta("o"):
            pass
        self.assertEqual((g.fin, g.vidas), (HUNDIDA, 4))
        g.hasta_pc(BUCLE)
        self.assertEqual((g.vidas, g.estado()[:4]), (3, (6, 0, 168, 60)))

    def test_el_racimo_paga_el_agua(self):
        E.racimo_salva()                                                   # lleva dentro sus comprobaciones

    def test_el_hacha_desarma(self):
        E.coge_hacha()

    def test_el_corazon_roto_se_queda_y_quita_cincuenta(self):
        g = E.hasta_objeto(4, 21)
        a = g.mem[0x8FFA]
        for _ in range(3):
            g.vuelta()
        self.assertEqual(g.mem[0x8FFA], a)
        self.assertTrue(g.mem[F.MAPA2 + 2 * (4 * 40 + 21)] & 8)
        for t in [2] * 25:                                                 # se aparta y espera a que acabe de cobrar
            g.vuelta(*TECLAS[t])
        self.assertLess(g.mem[0x8FF0], 50)

    def test_la_segunda_llave_no_se_coge_sin_la_primera(self):
        g = Partida()
        te, _e = N.busca(g.estado(), N.junto_a(5, 2, 0), 0)
        for t in te + [0] * 40:
            g.vuelta(*TECLAS[t])
        self.assertEqual((g.celda, g.puertas), ((5, 2), 0))
        self.assertTrue(any(o for _x, _y, _t, o in g.enemigos()))

    def test_tras_coger_un_objeto_sale_un_enemigo(self):
        g = E.hasta_vuelta(1507)
        self.assertGreater(g.mem[0x8FF9], 0)
        for _ in range(30):
            g.vuelta()
        self.assertEqual([o for _x, _y, _t, o in g.enemigos()], [0, 0, 0])

    def test_la_musica_y_los_efectos_se_turnan(self):
        g = Partida()
        r = []
        for _ in range(2):
            g.pulsa("2")
            g.hasta_pc(0x98AD)
            g.pulsa()
            g.hasta_pc(BUCLE)
            r.append(g.w(0x8384))
        self.assertEqual(r, [0x9481, 0x8939])

    def test_la_luz_de_mayusculas_sigue_a_la_musica(self):
        g = Partida(nueva=False)
        g.hasta_pc(0x940A)
        n = {}
        while True:
            p = g.hasta_pc(0x94E9, 0x940A, tope=2_000_000_000)
            n[p] = n.get(p, 0) + 1
            if p == 0x940A:
                break
        self.assertEqual(n[0x94E9], 45 + 1 + 45 + 1 + 173 + 173 + 2)

    def test_una_tecla_repetida_se_pide_otra_vez(self):
        g = Partida(nueva=False)
        g.pulsa("3")
        g.hasta_pc(0x85CE)
        g.pulsa()
        g.hasta_pc(0x8630)
        g.pulsa("z")
        g.hasta_pc(0x868C)
        g.pulsa()
        self.assertEqual(g.hasta_pc(0x8644, 0x8648), 0x8648)
        g.hasta_pc(0x8630)
        g.pulsa("z")
        g.hasta_pc(0x868C)
        g.pulsa()
        self.assertEqual(g.hasta_pc(0x8644, 0x8648), 0x8644)

    def test_se_sale_de_la_pausa_con_stop(self):
        g = Partida()
        g.pulsa("1")
        g.hasta_pc(0x985B)
        g.pulsa()
        g.hasta_pc(0x985E)
        g.pulsa("stop")
        g.hasta_pc(0x9871)
        g.pulsa()
        self.assertEqual(g.hasta_pc(MENU), MENU)

    def test_el_fracaso(self):
        g, n = Partida(), 0
        while g.vuelta("o") or g.fin != FRACASO:
            n += g.fin != BUCLE
        self.assertEqual(n, 5)


class Sonido(unittest.TestCase):
    def test_la_cancion_dura_78_segundos(self):
        ev, a, b = S.musica()
        self.assertAlmostEqual((b - a) / HZ, 78.29, delta=0.05)
        self.assertTrue(all(any(v & 15 for _t, r, v in ev if r == q) for q in (8, 9, 10)))

    def test_los_siete_efectos_suenan(self):
        for n, (li, pu) in S.EFECTOS.items():
            ev, _a, _b = S.efecto(li, pu)
            self.assertTrue(any(8 <= r <= 10 and v for _t, r, v in ev), n)

    def test_en_la_partida_no_hay_musica_de_salida(self):
        g = Partida()
        self.assertEqual(g.w(0x8384), 0x8939)


if __name__ == "__main__":
    unittest.main()
