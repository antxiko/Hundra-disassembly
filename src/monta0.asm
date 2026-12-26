; ==========================================================================
; HUNDRA - MSX (Dinamic) - copia la BIOS a la RAM de la pagina 0, con el sonido dentro
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d470


; ======================================================================
; CODIGO 0xd470..0xd571  (257 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== UNA COPIA DE LA BIOS, CON LOS DATOS DENTRO =====
; El fichero h6 de la cinta, que se ejecuta nada mas cargarse. Copia los 16 K de la BIOS a 0x9470, pone encima, en 0x3200, el fichero h5
; (los mapas y los textos) y lleva el resultado a la RAM de la pagina 0. El juego la deja puesta y sigue llamando a la BIOS como si nada.
; ----------------------------------------------------------------------
monta0:		; Arranque del fichero h6: pone la BIOS en la RAM de la pagina 0, con el fichero h5 dentro
	di			;d470
	ld hl,00000h		;d471   ; la BIOS de la ROM
	ld de,09470h		;d474
	ld bc,04000h		;d477   ; 16 K
	ldir		;d47a
	ld hl,08ca0h		;d47c   ; el fichero h5
	ld de,0c670h		;d47f   ; 0x9470 + 0x3200
	ld bc,006a4h		;d482   ; 1700 bytes
	ldir		;d485
	ld b,000h		;d487   ; la ranura de la pagina 0
	call ranura_de		;d489
	ld (0f931h),a		;d48c   ; para volver
	ld b,001h		;d48f   ; y la de la pagina 1
	call ranura_de		;d491
	ld (0f933h),a		;d494   ; para volver
	xor a			;d497   ; busca RAM para la pagina 0
	ld (0d571h),a		;d498
	call busca_ram		;d49b
	ld a,(0f934h)		;d49e   ; donde la ha encontrado
	ld (0f932h),a		;d4a1   ; la de la pagina 0
	ld a,040h		;d4a4   ; y para la 1: para que la copia no se corte
	ld (0d571h),a		;d4a6
	call busca_ram		;d4a9
	call baja_bios		;d4ac   ; de 0x9470 a su sitio
	ld a,(0f931h)		;d4af   ; las ranuras de antes, para que el BASIC siga cargando
	ld hl,00000h		;d4b2
	call pon_ranura		;d4b5   ; la pagina 0
	ld hl,04000h		;d4b8
	ld a,(0f933h)		;d4bb
	call pon_ranura		;d4be   ; y la 1
	ei			;d4c1
	ret			;d4c2
baja_bios:
	ld hl,09470h		;d4c3
	ld de,00000h		;d4c6
	ld bc,04000h		;d4c9
	ldir		;d4cc
	ret			;d4ce
ranura_de:		; A = la ranura que hay puesta en la pagina B, con la forma que pide la BIOS
	in a,(0a8h)		;d4cf   ; el registro de ranuras del PPI
	inc b			;d4d1   ; uno mas: el bucle resta antes de mirar
	push bc			;d4d2
ranura_corre:
	dec b			;d4d3
	jr z,ranura_mira		;d4d4
	rrca			;d4d6   ; dos bits por pagina
	rrca			;d4d7
	jr ranura_corre		;d4d8
ranura_mira:
	and 003h		;d4da
	ld e,a			;d4dc
	ld d,000h		;d4dd
	ld hl,0fcc1h		;d4df   ; EXPTBL: esta ampliada?
	add hl,de			;d4e2
	ld e,a			;d4e3
	ld a,(hl)			;d4e4   ; el bit 7 de EXPTBL
	and 080h		;d4e5
	or e			;d4e7   ; 0x80 + ranura, o la ranura sola
	ld e,a			;d4e8
	inc hl			;d4e9   ; cuatro mas alla, SLTTBL: que parte tiene puesta
	inc hl			;d4ea
	inc hl			;d4eb
	inc hl			;d4ec
	ld a,(hl)			;d4ed
	pop bc			;d4ee   ; la pagina, otra vez
parte_corre:
	dec b			;d4ef
	jr z,parte_mira		;d4f0
	rrca			;d4f2   ; dos bits por pagina
	rrca			;d4f3
	jr parte_corre		;d4f4
parte_mira:
	rlca			;d4f6
	rlca			;d4f7
	and 00ch		;d4f8   ; la parte, a los bits 2 y 3
	or e			;d4fa
	ret			;d4fb
busca_ram:		; Prueba las cuatro ranuras, de la 3 a la 0
	ld a,003h		;d4fc
busca_ranura:
	ld (0d572h),a		;d4fe
	ld e,a			;d501   ; la ranura
	ld d,000h		;d502
	ld hl,0fcc1h		;d504   ; EXPTBL
	add hl,de			;d507
	bit 7,(hl)		;d508
	jr nz,busca_ampliada		;d50a
	ld a,(0d571h)		;d50c
	ld h,a			;d50f   ; la direccion: la pagina y ceros
	ld l,000h		;d510
	ld a,(0d572h)		;d512
	ld (0f934h),a		;d515   ; la ultima que se ha puesto
	call pon_ranura		;d518   ; con la copia propia de ENASLT
	call prueba_ram		;d51b   ; Z si es RAM
	ret z			;d51e   ; Z: es RAM, y se queda puesta
busca_otra:
	ld a,(0d572h)		;d51f
	sub 001h		;d522   ; la ranura siguiente hacia abajo
	jr nc,busca_ranura		;d524
	ld (0f934h),a		;d526   ; no ha encontrado RAM: queda 0xFF
	ret			;d529
busca_ampliada:
	xor a			;d52a
busca_parte:
	ld (0d573h),a		;d52b   ; la parte, de 0 a 3
	rlca			;d52e
	rlca			;d52f
	and 00ch		;d530   ; a los bits 2 y 3
	set 7,a		;d532   ; el bit 7: ranura ampliada
	ld e,a			;d534
	ld a,(0d572h)		;d535   ; y la ranura
	or e			;d538
	ld e,a			;d539
	ld a,(0d571h)		;d53a
	ld h,a			;d53d
	ld l,000h		;d53e
	ld a,e			;d540
	ld (0f934h),a		;d541   ; la ultima que se ha puesto
	call pon_ranura		;d544
	call prueba_ram		;d547   ; Z si es RAM
	ret z			;d54a
	ld a,(0d573h)		;d54b
	inc a			;d54e
	cp 004h		;d54f   ; la ultima parte
	jr c,busca_parte		;d551
	jr busca_otra		;d553
prueba_ram:		; Copia los 16 bytes de 0xD4FC al principio de la pagina y mira si se quedan. Z si es RAM
	ld a,(0d571h)		;d555
	ld d,a			;d558
	ld e,000h		;d559
	ld hl,busca_ram		;d55b   ; en la pagina 1 pisa los 16 primeros bytes de lo que bajo h4: el primer dibujo de Hundra
	ld bc,00010h		;d55e
	push hl			;d561   ; el origen y el destino, para comparar
	push de			;d562
	ldir		;d563   ; escribe
	pop de			;d565
	pop hl			;d566
	ld b,010h		;d567   ; los dieciseis
prueba_byte:
	ld a,(de)			;d569
	cp (hl)			;d56a   ; se ha quedado?
	ret nz			;d56b   ; no es RAM
	inc hl			;d56c
	inc de			;d56d
	djnz prueba_byte		;d56e
	ret			;d570

; ----------------------------------------------------------------------
; DATOS variables: La pagina, la ranura y la parte que se estan probando
;   0xd571..0xd574  (3 bytes)
DATA_variables:
	defb 040h	; d571
	defb 003h	; d572
	defb 002h	; d573

; ======================================================================
; CODIGO 0xd574..0xd5ed  (121 bytes)
; ======================================================================


pon_ranura:		; La ENASLT de la BIOS, copiada: aqui la BIOS cambia de sitio
	call saca_mascaras		;d574
	jp m,pon_ampliada		;d577   ; ranura ampliada: primero la parte
	in a,(0a8h)		;d57a   ; el registro de ranuras del PPI
	and c			;d57c   ; los bits que se quedan
	or b			;d57d   ; y los nuevos
	out (0a8h),a		;d57e
	ret			;d580
pon_ampliada:
	push hl			;d581
	call pon_parte		;d582
	ld c,a			;d585
	ld b,000h		;d586
	ld a,l			;d588   ; lo que tenia el registro, menos esa pagina
	and h			;d589
	or d			;d58a
	ld hl,0fcc5h		;d58b   ; SLTTBL
	add hl,bc			;d58e
	ld (hl),a			;d58f
	pop hl			;d590
	ld a,c			;d591   ; y ahora la ranura, con el bit 7 quitado
	jr pon_ranura		;d592
saca_mascaras:		; C, los bits que se quedan; B, los nuevos
	di			;d594
	push af			;d595
	ld a,h			;d596   ; los dos bits altos de la direccion: la pagina
	rlca			;d597
	rlca			;d598
	and 003h		;d599   ; 0 a 3
	ld e,a			;d59b
	ld a,0c0h		;d59c   ; dos unos arriba, que el bucle lleva a la pagina
mascara_pagina:
	rlca			;d59e
	rlca			;d59f
	dec e			;d5a0
	jp p,mascara_pagina		;d5a1
	ld e,a			;d5a4
	cpl			;d5a5   ; al reves: lo que no es de la pagina
	ld c,a			;d5a6
	pop af			;d5a7
	push af			;d5a8
	and 003h		;d5a9   ; la ranura repetida en las cuatro paginas
	inc a			;d5ab   ; una vuelta mas que la ranura
	ld b,a			;d5ac
	ld a,0abh		;d5ad
mascara_ranura:
	add a,055h		;d5af   ; 0x00, 0x55, 0xAA o 0xFF
	djnz mascara_ranura		;d5b1
	ld d,a			;d5b3
	and e			;d5b4   ; solo los bits de esa pagina
	ld b,a			;d5b5
	pop af			;d5b6
	and a			;d5b7   ; el signo: el bit 7 es ranura ampliada
	ret			;d5b8
pon_parte:		; Escribe la parte en 0xFFFF, con esa ranura puesta un momento en la pagina 3
	push af			;d5b9
	ld a,d			;d5ba   ; la ranura, a los bits de la pagina 3
	and 0c0h		;d5bb
	ld c,a			;d5bd
	pop af			;d5be
	push af			;d5bf
	ld d,a			;d5c0
	in a,(0a8h)		;d5c1   ; se guarda lo que habia
	ld b,a			;d5c3
	and 03fh		;d5c4
	or c			;d5c6
	out (0a8h),a		;d5c7   ; esa ranura en la pagina 3 un momento
	ld a,d			;d5c9
	rrca			;d5ca   ; la parte, bits 2 y 3
	rrca			;d5cb
	and 003h		;d5cc
	ld d,a			;d5ce
	ld a,0abh		;d5cf
parte_repite:
	add a,055h		;d5d1   ; la parte repetida en las cuatro paginas
	dec d			;d5d3
	jp p,parte_repite		;d5d4
	and e			;d5d7   ; solo los bits de esa pagina
	ld d,a			;d5d8
	ld a,e			;d5d9
	cpl			;d5da
	ld h,a			;d5db
	ld a,(0ffffh)		;d5dc   ; el registro se lee al reves
	cpl			;d5df
	ld l,a			;d5e0
	and h			;d5e1
	or d			;d5e2
	ld (0ffffh),a		;d5e3   ; escribe la parte
	ld a,b			;d5e6   ; la pagina 3, como estaba
	out (0a8h),a		;d5e7
	pop af			;d5e9
	and 003h		;d5ea
	ret			;d5ec

; ----------------------------------------------------------------------
; DATOS resto: Un byte suelto detras de la ultima rutina
;   0xd5ed..0xd5ee  (1 bytes)
DATA_resto:
	defb 08fh	; d5ed
