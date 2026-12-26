# Hundra (Dinamic, MSX, cinta) - desensamblado
#
# Una cinta con siete ficheros: el cargador en BASIC ("hundra"), la pantalla de carga (h0), los datos de la RAM de la pagina 1 (h3)
# y quien los baja (h4), el sonido que va en la pagina 0 (h5) y quien lo mete en una copia de la BIOS (h6), y el juego (h7).
# Cada listado va en las direcciones donde se ejecuta; tools/monta_cinta.py dice que fichero de la cinta es cada uno.
#
# El orden: sacar los ficheros -> trazar y generar los listados -> reensamblar, volver a montar la cinta y comprobar que sale
# byte a byte -> lo que el reensamblado NO cubre.
# La cinta no se distribuye: hace falta en la raiz, hundra.tsx.

TSX  = hundra.tsx
SHA  = 1ea43f8dadc7eb8b35f63eafe9f40944e605cc72994d92512f8ea04409e3c37b
SRC  = src
W    = work
WORK = work
PY  ?= python3
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
MSX_BIOS ?= C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom
SALIDA ?= work/web
export MSX_BIOS W

MODS = portada pagina1 monta1 pagina0 monta0 hundra
ORG_portada = 0x9F42
ORG_pagina1 = 0x4000
ORG_monta1  = 0xCCA0
ORG_pagina0 = 0x3200
ORG_monta0  = 0xD470
ORG_hundra  = 0x8383
SYM_portada = tools/msx.sym
SYM_pagina1 = tools/msx.sym
SYM_monta1  = tools/msx.sym
SYM_pagina0 = tools/msx.sym
SYM_monta0  = tools/msx.sym
SYM_hundra  = tools/msx.sym
TIT_portada = HUNDRA - MSX (Dinamic) - la pantalla de carga
TIT_pagina1 = HUNDRA - MSX (Dinamic) - los datos que van en la RAM de la pagina 1
TIT_monta1  = HUNDRA - MSX (Dinamic) - busca RAM en la pagina 1 y baja los datos
TIT_pagina0 = HUNDRA - MSX (Dinamic) - el sonido, dentro de la copia de la BIOS
TIT_monta0  = HUNDRA - MSX (Dinamic) - copia la BIOS a la RAM de la pagina 0, con el sonido dentro
TIT_hundra  = HUNDRA - MSX (Dinamic) - el juego

.PHONY: all cinta trace listado verify sanity densidad test test_juego imagenes gif sonidos coteja

all: listado verify sanity

$(TSX):
	@echo " Falta $@, y este repositorio NO la distribuye. Es Hundra (Dinamic) para MSX, en cinta."
	@echo "     sha256: $(SHA)"
	@false

cinta: $(W)/.cinta
$(W)/.cinta: $(TSX) tools/tsx_parse.py tools/monta_cinta.py
	@echo "$(SHA)  $(TSX)" | shasum -a 256 -c -
	@$(PY) tools/tsx_parse.py $(TSX) $(W)/cinta --manifest >/dev/null
	@$(PY) tools/monta_cinta.py prepara
	@touch $@

$(W)/%.trace.json: $(W)/.cinta $(SRC)/%.entries $(SRC)/%.nocode tools/z80trace.py
	$(PY) tools/z80trace.py $(W)/$*.raw $(ORG_$*) $(SRC)/$*.entries $(W)/$* $(SRC)/$*.nocode

trace: $(MODS:%=$(W)/%.trace.json)

# Las notas se escriben en src/notas/*.txt, en corto; tools/notas.py las pasa al formato de tools/mkasm.py.
$(SRC)/%.notes: $(W)/%.trace.json $(wildcard $(SRC)/notas/*.txt) tools/notas.py
	$(PY) tools/notas.py $*

$(SRC)/%.asm: $(W)/%.trace.json $(SRC)/%.notes tools/mkasm.py
	$(PY) tools/mkasm.py $(W)/$*.raw $(ORG_$*) $(W)/$*.trace.json $(SRC)/$*.notes $(SYM_$*) $@ "$(TIT_$*)"

.PRECIOUS: $(W)/%.trace.json

listado: $(MODS:%=$(SRC)/%.asm)

# La prueba que decide si el desensamblado es fiable: los listados dan los ficheros, y la cinta entera.
verify: listado
	@mkdir -p $(W)/monta
	@for m in $(MODS); do sh tools/verify_build.sh $(SRC)/$$m.asm $(W)/$$m.raw - sin $(W)/monta || exit 1; done
	@echo "== la cinta, montada con lo reensamblado =="
	@$(PY) tools/monta_cinta.py monta $(W)/monta

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo, o que un byte no este explicado.
sanity: listado
	@for m in $(MODS); do echo "================ $$m"; \
	  $(PY) tools/check_trace.py $(W)/$$m.trace.json $(SRC)/$$m.nocode && \
	  JUEGO=$$m $(PY) tools/check_datos_como_codigo.py $(W) $(SRC) && \
	  $(PY) tools/check_entradas.py $(SRC)/$$m.entries $(SRC)/$$m.notes $(SRC)/$$m.nocode && \
	  $(PY) tools/check_notas.py $(SRC)/$$m.notes $(SRC)/$$m.asm && \
	  $(PY) tools/valida_c.py $(SRC)/$$m.asm $(SRC)/$$m.notes && \
	  $(PY) tools/presupuesto.py $(W) $(SRC) $$m || exit 1; done

densidad:
	@for m in $(MODS); do echo "== $$m"; $(PY) tools/densidad.py $(SRC)/$$m.asm; done

test:
	@$(PY) -m unittest tests.test_listado -v

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar la cinta. Necesitan PIL, numpy y lameenc (PYIMG) y, menos las imagenes, la BIOS de un MSX1.
# ---------------------------------------------------------------------------
test_juego:
	$(PYIMG) -m unittest tests.test_juego -v

imagenes:
	$(PYIMG) tools/imagenes.py $(SALIDA)/imagenes

gif:
	$(PYIMG) tools/escenas.py $(SALIDA)/gif

sonidos:
	$(PYIMG) tools/sonidos.py $(SALIDA)/audio

coteja:
	$(PYIMG) tools/coteja.py

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
