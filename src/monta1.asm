; ==========================================================================
; HUNDRA - MSX (Dinamic) - busca RAM en la pagina 1 y baja los datos
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0cca0


; ======================================================================
; CODIGO 0xcca0..0xcd6d  (205 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== BAJA LOS DATOS A LA PAGINA 1 =====
; El fichero h4 de la cinta, que se ejecuta nada mas cargarse. Busca RAM en la pagina 1 y copia alli el fichero h3, que esta en 0x8CA0.
; Luego deja puesta otra vez la ranura de antes: el BASIC tiene que seguir leyendo la cinta.
; ----------------------------------------------------------------------
monta1:		; Arranque del fichero h4: baja a la RAM de la pagina 1 lo que se ha cargado en 0x8CA0
	di			;cca0   ; sin interrupciones mientras se cambian ranuras
	ld b,001h		;cca1   ; la pagina 1
	call ranura_de		;cca3
	ld (0f933h),a		;cca6   ; la ranura del BASIC, para volver
	ld a,040h		;cca9   ; 0x4000, el byte alto
	ld (0cd6dh),a		;ccab   ; los que prueban la pagina la leen de aqui
	call busca_ram		;ccae
	call baja_datos		;ccb1
	ld hl,04000h		;ccb4
	ld a,(0f933h)		;ccb7   ; la ranura del BASIC
	call 00024h		;ccba   ; BIOS ENASLT - Switches to specified slot and page definitively | BIOS ENASLT
	ei			;ccbd
	ret			;ccbe
baja_datos:
	ld hl,08c3ch		;ccbf   ; 0x64 bytes antes de los datos y del destino: los 100 primeros caen en la ROM de la pagina 0 y se pierden
	ld de,03f9ch		;ccc2   ; 0x64 bytes por debajo de 0x4000
	ld bc,04000h		;ccc5   ; un banco entero, mas de lo que ocupan
	ldir		;ccc8
	ret			;ccca
ranura_de:		; A = la ranura que hay puesta en la pagina B, con la forma que pide la BIOS
	in a,(0a8h)		;cccb   ; el registro de ranuras del PPI
	inc b			;cccd   ; uno mas: el bucle resta antes de mirar
	push bc			;ccce
ranura_corre:
	dec b			;cccf
	jr z,ranura_mira		;ccd0
	rrca			;ccd2   ; dos bits por pagina
	rrca			;ccd3
	jr ranura_corre		;ccd4
ranura_mira:
	and 003h		;ccd6
	ld e,a			;ccd8
	ld d,000h		;ccd9
	ld hl,0fcc1h		;ccdb   ; EXPTBL: esta ampliada?
	add hl,de			;ccde
	ld e,a			;ccdf
	ld a,(hl)			;cce0   ; el bit 7 de EXPTBL
	and 080h		;cce1
	or e			;cce3   ; 0x80 + ranura, o la ranura sola
	ld e,a			;cce4
	inc hl			;cce5   ; cuatro mas alla, SLTTBL: que parte tiene puesta
	inc hl			;cce6
	inc hl			;cce7
	inc hl			;cce8
	ld a,(hl)			;cce9
	pop bc			;ccea   ; la pagina, otra vez
parte_corre:
	dec b			;cceb
	jr z,parte_mira		;ccec
	rrca			;ccee   ; dos bits por pagina
	rrca			;ccef
	jr parte_corre		;ccf0
parte_mira:
	rlca			;ccf2
	rlca			;ccf3
	and 00ch		;ccf4   ; la parte, a los bits 2 y 3
	or e			;ccf6
	ret			;ccf7
busca_ram:		; Prueba las cuatro ranuras, de la 3 a la 0
	ld a,003h		;ccf8
busca_ranura:
	ld (0cd6eh),a		;ccfa
	ld e,a			;ccfd   ; la ranura
	ld d,000h		;ccfe
	ld hl,0fcc1h		;cd00   ; EXPTBL
	add hl,de			;cd03
	bit 7,(hl)		;cd04
	jr nz,busca_ampliada		;cd06
	ld a,(0cd6dh)		;cd08
	ld h,a			;cd0b   ; la direccion: la pagina y ceros
	ld l,000h		;cd0c
	ld a,(0cd6eh)		;cd0e
	ld (0f934h),a		;cd11   ; la ultima que se ha puesto
	call 00024h		;cd14   ; BIOS ENASLT - Switches to specified slot and page definitively | BIOS ENASLT
	call prueba_ram		;cd17   ; Z si es RAM
	ret z			;cd1a   ; Z: es RAM, y se queda puesta
busca_otra:
	ld a,(0cd6eh)		;cd1b
	sub 001h		;cd1e   ; la ranura siguiente hacia abajo
	jr nc,busca_ranura		;cd20
	ld (0f934h),a		;cd22   ; no ha encontrado RAM: queda 0xFF
	ret			;cd25
busca_ampliada:
	xor a			;cd26
busca_parte:
	ld (0cd6fh),a		;cd27   ; la parte, de 0 a 3
	rlca			;cd2a
	rlca			;cd2b
	and 00ch		;cd2c   ; a los bits 2 y 3
	set 7,a		;cd2e   ; el bit 7: ranura ampliada
	ld e,a			;cd30
	ld a,(0cd6eh)		;cd31   ; y la ranura
	or e			;cd34
	ld e,a			;cd35
	ld a,(0cd6dh)		;cd36
	ld h,a			;cd39
	ld l,000h		;cd3a
	ld a,e			;cd3c
	ld (0f934h),a		;cd3d   ; la ultima que se ha puesto
	call 00024h		;cd40   ; BIOS ENASLT - Switches to specified slot and page definitively | BIOS ENASLT
	call prueba_ram		;cd43   ; Z si es RAM
	ret z			;cd46
	ld a,(0cd6fh)		;cd47
	inc a			;cd4a
	cp 004h		;cd4b   ; la ultima parte
	jr c,busca_parte		;cd4d
	jr busca_otra		;cd4f
prueba_ram:		; Copia los 16 bytes de 0xCCF8 al principio de la pagina y mira si se quedan. Z si es RAM
	ld a,(0cd6dh)		;cd51
	ld d,a			;cd54
	ld e,000h		;cd55
	ld hl,busca_ram		;cd57   ; sirven cualesquiera: los de la propia busqueda
	ld bc,00010h		;cd5a
	push hl			;cd5d   ; el origen y el destino, para comparar
	push de			;cd5e
	ldir		;cd5f   ; escribe
	pop de			;cd61
	pop hl			;cd62
	ld b,010h		;cd63   ; los dieciseis
prueba_byte:
	ld a,(de)			;cd65
	cp (hl)			;cd66   ; se ha quedado?
	ret nz			;cd67   ; no es RAM
	inc hl			;cd68
	inc de			;cd69
	djnz prueba_byte		;cd6a
	ret			;cd6c

; ----------------------------------------------------------------------
; DATOS variables: La pagina, la ranura y la parte que se estan probando
;   0xcd6d..0xcd70  (3 bytes)
DATA_variables:
	defb 000h	; cd6d
	defb 000h	; cd6e
	defb 000h	; cd6f
