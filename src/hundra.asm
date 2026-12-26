; ==========================================================================
; HUNDRA - MSX (Dinamic) - el juego
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08383


; ======================================================================
; CODIGO 0x8383..0x8ee9  (2918 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== HUNDRA (DINAMIC): EL JUEGO =====
; Lo que hay fuera de este listado: el sonido, los mapas y los textos en 0x3200 (pagina0, dentro de una copia de la BIOS en RAM) y los
; dibujos y las habitaciones en 0x4000 (pagina1). La BIOS se sigue llamando: teclado, mando, PSG, luces y clic de las teclas.
; ----------------------------------------------------------------------
arranque:		; Aqui entra el USR(0) del cargador. Luego es la rutina de interrupcion: la tabla de IM 2 trae todas las interrupciones a este jp
	jp principio		;8383   ; el 0x8384 se cambia en marcha: es el gancho de la interrupcion (musica 0x9481, menu 0x8506, efectos 0x8939)
borra_pantalla:		; Apaga la pantalla, la deja en negro y pone los nombres en orden: las 768 casillas con su propio dibujo
	ei			;8386   ; espera al cuadro siguiente
	halt			;8387   ; espera al barrido para no ensuciar la imagen
	ld c,099h		;8388
	ld a,0a0h		;838a   ; registro 1: pantalla apagada, 16 K, interrupcion encendida, sprites de 8 x 8
	out (c),a		;838c   ; VDP: el valor de un registro
	ld a,081h		;838e
	out (c),a		;8390   ; registro 1 del VDP
	xor a			;8392
	out (c),a		;8393   ; registro 7: borde y fondo negros
	ld a,087h		;8395
	out (c),a		;8397   ; registro 7 del VDP
	ld hl,00000h		;8399   ; los patrones
	ld bc,01800h		;839c   ; los dos primeros tercios y el tercero: 6144 bytes
	ld e,000h		;839f
	call rellena_vram		;83a1
	ld hl,02000h		;83a4   ; los colores: a cero, todo transparente
	ld bc,01800h		;83a7
	ld e,000h		;83aa
	call rellena_vram		;83ac
	ld hl,05800h		;83af   ; 0x5800 es 0x1800 con el bit de escribir: la tabla de nombres
	ld b,003h		;83b2   ; bc = 768 nombres
	ld c,l			;83b4
	ld e,c			;83b5
	di			;83b6
	ld a,l			;83b7
	out (099h),a		;83b8   ; VDP: el byte bajo de la direccion
	ld a,h			;83ba
	out (099h),a		;83bb   ; VDP: el byte alto
L_83BD:
	ld a,e			;83bd   ; el nombre de cada casilla es su numero, 0-255 en cada tercio
	out (098h),a		;83be
	inc e			;83c0
	dec bc			;83c1
	ld a,b			;83c2   ; or de b y c: quedan?
	or c			;83c3
	jp nz,L_83BD		;83c4
	ei			;83c7   ; el di de 0x83B6 solo protege la direccion
	ret			;83c8
rellena_vram:		; Escribe BC veces el byte E en la VRAM a partir de HL
	ld a,l			;83c9
	out (099h),a		;83ca   ; VDP: el byte bajo de la direccion
	ld a,h			;83cc
	or 040h		;83cd   ; el bit 6: la direccion es para escribir
	out (099h),a		;83cf   ; VDP: el byte alto
L_83D1:
	ld a,e			;83d1
	out (098h),a		;83d2
	dec bc			;83d4
	ld a,b			;83d5   ; quedan?
	or c			;83d6
	jp nz,L_83D1		;83d7
	ret			;83da
copia_a_vram:		; Copia BC bytes de HL a la VRAM a partir de DE
	ld a,e			;83db
	out (099h),a		;83dc   ; VDP: el byte bajo de la direccion
	ld a,d			;83de
	or 040h		;83df   ; para escribir
	out (099h),a		;83e1   ; VDP: el byte alto
L_83E3:
	ld a,(hl)			;83e3
	out (098h),a		;83e4
	dec bc			;83e6
	inc hl			;83e7
	ld a,b			;83e8   ; quedan?
	or c			;83e9
	jp nz,L_83E3		;83ea
	ret			;83ed
escribe:		; Escribe un texto. C = fila, B = columna, DE = el texto: un byte de color y las letras, la ultima con el bit 7 puesto
	set 6,c		;83ee   ; la fila es el byte alto de la direccion: 256 bytes por fila de 32 casillas
	ld h,c			;83f0
	sla b		;83f1   ; la columna por 8, el byte bajo
	sla b		;83f3
	sla b		;83f5
	ld l,b			;83f7
	ld a,(de)			;83f8   ; el numero de color del texto
	ld c,a			;83f9
	inc de			;83fa
escribe_letra:
	push de			;83fb
	ld a,(de)			;83fc   ; la letra
	call pinta_letra		;83fd
	pop de			;8400
	ld a,l			;8401
	add a,008h		;8402   ; ocho bytes mas alla, la casilla siguiente
	ld l,a			;8404
	jp nc,escribe_sigue		;8405   ; al pasar de 256 no cambia de fila: suma uno al byte alto
	inc h			;8408
escribe_sigue:
	ld a,(de)			;8409   ; el bit 7: era la ultima
	and a			;840a
	ret m			;840b
	inc de			;840c
	jp escribe_letra		;840d
pinta_letra:		; Pinta la letra A en la direccion de VRAM HL con el color C
	push hl			;8410
	ld h,000h		;8411
	res 7,a		;8413   ; fuera la marca de ultima letra
	ld l,a			;8415
	add hl,hl			;8416   ; ocho bytes por letra
	add hl,hl			;8417
	add hl,hl			;8418
	ld de,0b703h		;8419   ; el tipo de letra; el codigo 0 caeria aqui y el espacio, en 0xB803
	add hl,de			;841c
	ex de,hl			;841d
	pop hl			;841e
	di			;841f
	ld a,l			;8420   ; la direccion, ya con el bit de escribir
	out (099h),a		;8421   ; VDP: el byte bajo de la direccion
	ld a,h			;8423
	out (099h),a		;8424   ; VDP: el byte alto
	call ocho_bytes		;8426   ; los ocho bytes del dibujo; deja B a cero
	ex de,hl			;8429
	push bc			;842a
	dec c			;842b   ; el color 1 es el primero
	rlc c		;842c   ; por ocho: cada color son ocho bytes, uno por linea de la letra
	rlc c		;842e
	rlc c		;8430
	ld hl,03861h		;8432   ; los degradados de las letras
	add hl,bc			;8435
	pop bc			;8436
	ex de,hl			;8437
	di			;8438
	ld a,l			;8439
	out (099h),a		;843a   ; VDP: el byte bajo de la direccion
	ld a,h			;843c
	or 020h		;843d   ; la misma casilla en la tabla de colores, 0x2000 mas alla
	out (099h),a		;843f   ; VDP: el byte alto
ocho_bytes:		; Manda ocho bytes de DE al VDP. pinta_letra entra aqui cayendo, para el color
	ld b,008h		;8441
ocho_bytes_otro:
	ld a,(de)			;8443
	out (098h),a		;8444
	inc de			;8446
	djnz ocho_bytes_otro		;8447
	ei			;8449
	ret			;844a
menu_textos:		; El menu: las cuatro opciones, los creditos y los dos avisos
	ld bc,00c08h		;844b   ; fila 8, columna 12
	ld de,0376eh		;844e   ; "1-TECLADO"
	call escribe		;8451
	ld bc,00c0ah		;8454   ; fila 10, columna 12
	ld de,03778h		;8457   ; "2-JOYSTICK"
	call escribe		;845a
	ld bc,00c0ch		;845d   ; fila 12, columna 12
	ld de,03783h		;8460   ; "3-DEFINIR"
	call escribe		;8463
	ld bc,00c0eh		;8466   ; fila 14, columna 12
	ld de,0378dh		;8469   ; "0-JUGAR"
	call escribe		;846c
	ld bc,00410h		;846f   ; fila 16, columna 4
	ld de,03795h		;8472   ; "Programa: Ricardo Puerto"
	call escribe		;8475
	ld bc,00611h		;8478   ; fila 17, columna 6
	ld de,037aeh		;847b   ; "Graficos: Raul Lopez"
	call escribe		;847e
	ld bc,00613h		;8481   ; fila 19, columna 6
	ld de,037c3h		;8484   ; "Zeus Software 1988"
	call escribe		;8487
	ld bc,00614h		;848a   ; fila 20, columna 6
	ld de,037d8h		;848d   ; el signo de copyright y "Dinamic Soft. 1988"
	call escribe		;8490
	ld bc,00a08h		;8493   ; fila 8, columna 10
	ld de,037edh		;8496   ; la flecha que senala TECLADO
	call escribe		;8499
	ld bc,00a0ah		;849c   ; fila 10, columna 10
	ld de,037edh		;849f   ; la misma flecha, en JOYSTICK
	call escribe		;84a2
	call pinta_rotulo		;84a5   ; el rotulo de arriba
	call marca_control		;84a8   ; deja a la vista solo la flecha del control elegido
enciende_pantalla:		; Registro 1: la pantalla otra vez a la vista
	ei			;84ab   ; espera al cuadro siguiente
	halt			;84ac
	di			;84ad
	ld a,0e0h		;84ae   ; pantalla encendida, 16 K, interrupcion, sprites de 8 x 8
	out (099h),a		;84b0   ; VDP: el valor de un registro
	ld a,081h		;84b2
	out (099h),a		;84b4   ; registro 1 del VDP
	ei			;84b6
	ret			;84b7
definir_textos:		; La pantalla de elegir teclas
	ld bc,00707h		;84b8   ; fila 7, columna 7
	ld de,037efh		;84bb   ; "Izquierda"
	call escribe		;84be
	ld bc,00709h		;84c1   ; fila 9, columna 7
	ld de,03802h		;84c4   ; "Derecha"
	call escribe		;84c7
	ld bc,0070bh		;84ca   ; fila 11, columna 7
	ld de,03815h		;84cd   ; "Salto"
	call escribe		;84d0
	ld bc,0070dh		;84d3   ; fila 13, columna 7
	ld de,03828h		;84d6   ; "Disparo"
	call escribe		;84d9
	ld bc,0070fh		;84dc   ; fila 15, columna 7
	ld de,0383bh		;84df   ; "Pausa/Reinicio"
	call escribe		;84e2
	ld bc,00711h		;84e5   ; fila 17, columna 7
	ld de,0384eh		;84e8   ; "Musica/Sonidos"
	call escribe		;84eb
	ld bc,00613h		;84ee   ; fila 19, columna 6
	ld de,037c3h		;84f1   ; "Zeus Software 1988"
	call escribe		;84f4
	ld bc,00614h		;84f7   ; fila 20, columna 6
	ld de,037d8h		;84fa   ; el signo de copyright y "Dinamic Soft. 1988"
	call escribe		;84fd
	call pinta_rotulo		;8500
	jp enciende_pantalla		;8503
int_menu:		; Interrupcion del menu: la musica, y cada cuatro cuadros hace correr los colores de las franjas de arriba y de abajo
	push af			;8506
	in a,(099h)		;8507   ; el estado del VDP: el bit 7 dice si es el fin de cuadro
	and a			;8509
	jp p,menu_fin		;850a
	push bc			;850d
	push de			;850e
	push hl			;850f
	push iy		;8510
	call toca		;8512
	pop iy		;8515
	ld a,(08fa0h)		;8517   ; el contador de cuadros del menu
	inc a			;851a
	and 003h		;851b   ; un cuadro de cada cuatro
	ld (08fa0h),a		;851d   ; el contador de cuadros del menu
	jp nz,menu_saca_registros		;8520
	ld hl,06000h		;8523   ; los colores de las dos primeras filas de la pantalla
	call pinta_franjas		;8526
	ld hl,07600h		;8529   ; y los de las dos ultimas
	call pinta_franjas		;852c
	ld hl,03882h		;852f   ; 0x3882 a 0x3881: corre la lista de colores un byte
	ld de,03881h		;8532   ; son los datos de franjas
	ld a,(de)			;8535   ; el primero vuelve a entrar por el final
	ld bc,0000fh		;8536
	ldir		;8539
	dec hl			;853b   ; el ultimo sitio, que ahora tiene hueco
	ld (hl),a			;853c
menu_saca_registros:
	pop hl			;853d
	pop de			;853e
	pop bc			;853f
menu_fin:
	pop af			;8540
	ei			;8541
	ret			;8542
pinta_franjas:		; Pinta 64 casillas seguidas de la tabla de colores HL: 32 con los ocho primeros colores y 32 con los ocho siguientes
	ld a,l			;8543
	out (099h),a		;8544   ; VDP: el byte bajo de la direccion
	ld a,h			;8546
	out (099h),a		;8547   ; VDP: el byte alto
	ld c,020h		;8549   ; una fila de 32 casillas
franja_1:
	ld de,03881h		;854b   ; los ocho primeros
	call ocho_bytes		;854e
	dec c			;8551
	jp nz,franja_1		;8552
	ld c,020h		;8555
franja_2:
	ld de,03889h		;8557   ; los otros ocho
	call ocho_bytes		;855a
	dec c			;855d
	jp nz,franja_2		;855e
	ret			;8561
pon_im2:		; Prepara IM 2: 257 bytes 0x83 en 0xF200, asi que cualquier interrupcion entra por 0x8383
	di			;8562
	im 2		;8563
	ld a,0f2h		;8565
	ld i,a		;8567   ; I = 0xF2: la tabla empieza en 0xF200
	ld bc,00100h		;8569
	ld h,a			;856c   ; h = d = 0xF2, l = 0 y e = 1
	ld l,c			;856d
	ld d,a			;856e
	ld e,b			;856f
	ld (hl),083h		;8570   ; el mismo byte dos veces: la direccion es 0x8383 sea cual sea el del bus
	ldir		;8572
	ei			;8574
	ret			;8575
menu:		; El menu. Sale cuando se pulsa 0
	ld a,001h		;8576   ; para que las franjas de color no arranquen a la vez que el dibujo
	ld (08fa0h),a		;8578   ; el contador de cuadros del menu
	ld hl,(08fadh)		;857b   ; lo que sonaba en la partida que se acaba de jugar
	ld de,09481h		;857e   ; la musica
	and a			;8581
	sbc hl,de		;8582
	call nz,empieza_musica		;8584   ; si no estaba sonando la musica, que empiece
menu_pinta:
	ld hl,09481h		;8587   ; mientras se borra la pantalla, solo la musica
	ld (08384h),hl		;858a   ; el gancho de la interrupcion
	call borra_pantalla		;858d
	ld hl,int_menu		;8590   ; y luego la musica y los colores que corren
	ld (08384h),hl		;8593   ; el gancho de la interrupcion
	call menu_textos		;8596
	call suelta_teclas		;8599   ; nada pulsado antes de empezar a mirar
menu_mira:		; Lee la fila 0 del teclado: 0, 1, 2 y 3
	xor a			;859c
	call 00141h		;859d   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | BIOS SNSMAT: un 0 es una tecla pulsada
	rrca			;85a0   ; la tecla 0
	jp nc,menu_juega		;85a1
	rrca			;85a4   ; la tecla 1
	jp nc,menu_teclado		;85a5
	rrca			;85a8   ; la tecla 2
	jp nc,menu_mando		;85a9
	rrca			;85ac   ; la tecla 3
	jp nc,menu_definir		;85ad
	jp menu_mira		;85b0
menu_juega:		; A jugar
	ld a,001h		;85b3
	call 00132h		;85b5   ; BIOS CHGCAP - Alternates the CAPS lamp status | BIOS CHGCAP: apaga la luz de mayusculas
	ret			;85b8
menu_teclado:		; Opcion 1, el teclado
	xor a			;85b9
	ld (08f9fh),a		;85ba   ; el control: 0 teclado, 1 mando
	call marca_control		;85bd
	jp menu_mira		;85c0
menu_mando:		; Opcion 2, el mando
	ld a,001h		;85c3
	ld (08f9fh),a		;85c5   ; el control: 0 teclado, 1 mando
	call marca_control		;85c8
	jp menu_mira		;85cb
menu_definir:		; Opcion 3: pantalla de elegir teclas y vuelta al menu
	ld hl,09481h		;85ce   ; la musica
	ld (08384h),hl		;85d1   ; el gancho de la interrupcion
	call borra_pantalla		;85d4
	ld hl,int_menu		;85d7   ; la musica y las franjas del menu
	ld (08384h),hl		;85da   ; el gancho de la interrupcion
	call definir_textos		;85dd
	call define_teclas		;85e0
	xor a			;85e3   ; despues de elegir teclas se juega con ellas
	ld (08f9fh),a		;85e4   ; el control: 0 teclado, 1 mando
	jp menu_pinta		;85e7
marca_control:		; Pone la flecha en TECLADO o en JOYSTICK cambiando dos nombres de la tabla
	ld a,(08f9fh)		;85ea   ; 0, teclado; 1, mando
	and a			;85ed
	jp nz,marca_mando		;85ee   ; salta si no es cero: el control: 0 teclado, 1 mando
	ld bc,00a00h		;85f1   ; teclado: el nombre 0x0A, la flecha, en la fila 8 y el 0x00, vacio, en la fila 10
	jp marca_pon		;85f4
marca_mando:
	ld bc,0404ah		;85f7   ; mando: 0x40, vacio, en la fila 8 y 0x4A, la flecha, en la 10
marca_pon:
	ld hl,0590ah		;85fa   ; 0x190A: fila 8, columna 10
	di			;85fd
	ld a,l			;85fe
	out (099h),a		;85ff   ; VDP: el byte bajo de la direccion
	ld a,h			;8601
	out (099h),a		;8602   ; VDP: el byte alto
	ld a,b			;8604   ; el nombre de la fila 8
	out (098h),a		;8605
	ld a,l			;8607
	add a,040h		;8608   ; dos filas mas abajo
	ld l,a			;860a
	ld a,l			;860b
	out (099h),a		;860c   ; VDP: el byte bajo de la direccion
	ld a,h			;860e
	out (099h),a		;860f   ; VDP: el byte alto
	ld a,c			;8611   ; y el de la fila 10
	out (098h),a		;8612
	ei			;8614
	ret			;8615
define_teclas:		; Pide seis teclas, sin dejar repetir, y las apunta en 0x8EE9
	call suelta_teclas		;8616
	ld hl,08ee9h		;8619   ; las teclas de ahora, fuera: 0xFF no es ninguna
	ld de,08eeah		;861c
	ld bc,00005h		;861f
	ld (hl),0ffh		;8622
	ldir		;8624
	ld hl,047b8h		;8626   ; fila 7, columna 23: junto a "Izquierda"
	ld de,08ee9h		;8629   ; son los datos de teclas
	ld b,006h		;862c   ; seis teclas
define_otra:
	push bc			;862e
	push de			;862f
define_pide:
	call lee_tecla		;8630
	push hl			;8633
	ld hl,08ee9h		;8634   ; ya esta entre las elegidas?
	ld b,006h		;8637
define_compara:
	cp (hl)			;8639
	inc hl			;863a
	jp z,define_repetida		;863b
	djnz define_compara		;863e
	pop hl			;8640
	jp define_apunta		;8641
define_repetida:		; Repetida: se pide otra
	pop hl			;8644
	jp define_pide		;8645
define_apunta:
	ld (de),a			;8648   ; en su sitio de 0x8EE9
	rlca			;8649   ; dos letras por tecla
	ld c,a			;864a
	ld b,000h		;864b
	push hl			;864d
	ld hl,08eefh		;864e   ; los nombres de las teclas
	add hl,bc			;8651
	ld a,(hl)			;8652
	inc hl			;8653   ; la segunda letra espera en A'
	ex af,af'			;8654
	ld a,(hl)			;8655
	ex af,af'			;8656
	ld c,004h		;8657   ; el color de los nombres
	pop hl			;8659
	push hl			;865a
	call pinta_letra		;865b
	pop hl			;865e
	ld a,l			;865f   ; la casilla de al lado
	add a,008h		;8660
	ld l,a			;8662
	ex af,af'			;8663
	push hl			;8664
	call pinta_letra		;8665
	pop hl			;8668
	ld de,001f8h		;8669   ; dos filas mas abajo, a la columna del principio
	add hl,de			;866c
	pop de			;866d   ; la tecla siguiente
	inc de			;866e
	pop bc			;866f
	djnz define_otra		;8670
	ld b,04bh		;8672   ; segundo y medio a 50 cuadros, para leer la ultima
define_espera:
	ei			;8674   ; espera al cuadro siguiente
	halt			;8675
	djnz define_espera		;8676
	ret			;8678
lee_tecla:		; Espera una tecla y devuelve en A su numero: fila x 8 + bit
	xor a			;8679
lee_fila:
	push af			;867a
	call 00141h		;867b   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | BIOS SNSMAT
	inc a			;867e   ; todo unos: en esta fila no hay nada
	jp nz,lee_bit		;867f
	pop af			;8682
	inc a			;8683
	cp 00ah		;8684   ; las filas 0 a 9
	jp nz,lee_fila		;8686
	jp lee_tecla		;8689
lee_bit:
	dec a			;868c
	ld c,0ffh		;868d
lee_cuenta:		; Cuenta que bit esta a cero
	inc c			;868f
	rrca			;8690
	jp c,lee_cuenta		;8691
	pop af			;8694   ; las filas que ya se han mirado
	rlca			;8695   ; la fila por ocho
	rlca			;8696
	rlca			;8697
	or c			;8698   ; fila x 8 + bit
	ex af,af'			;8699   ; el numero espera en A' a que se suelte
suelta_teclas:		; Espera a que no haya ninguna tecla pulsada
	ld c,009h		;869a
suelta_fila:
	ld a,c			;869c
	call 00141h		;869d   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	inc a			;86a0   ; algo pulsado: vuelta a empezar
	jp nz,suelta_teclas		;86a1
	dec c			;86a4
	jp p,suelta_fila		;86a5
	ex af,af'			;86a8   ; el numero de la tecla de lee_tecla
	ret			;86a9
espera_tecla:		; Espera a que se suelte todo y despues a que se pulse algo
	call suelta_teclas		;86aa
espera_vuelta:
	ld c,009h		;86ad
espera_fila:
	ld a,c			;86af
	call 00141h		;86b0   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	inc a			;86b3   ; todo unos: nada
	ret nz			;86b4
	dec c			;86b5
	jp p,espera_fila		;86b6
	jp espera_vuelta		;86b9

; ----------------------------------------------------------------------
; ===== LAS HABITACIONES =====
; Una casilla del mapa (0x326E) es la direccion de una lista de piezas menos 0x32. Cada pieza de la lista son tres bytes:
; numero (bits 0-5), del reves (bit 6) y columna impar (bit 7); fila y columna / 2; hacia abajo (bit 7), clase (bits 5-6) y veces.
; La clase es la de las casillas que no lleven el bit 7 en su atributo: 0 aire, 1 mata, 2 suelo, 3 suelo y pared.
; ----------------------------------------------------------------------
pinta_habitacion:		; Monta en RAM la habitacion que senala 0x8FE8, con sus colores y lo que se puede pisar, y la pasa al VDP
	ld hl,(08fe8h)		;86bc   ; la casilla del mapa
	ld e,(hl)			;86bf
	inc hl			;86c0
	ld d,(hl)			;86c1
	ex de,hl			;86c2
	ld de,00032h		;86c3   ; lo que se resta en el mapa
	add hl,de			;86c6
	ex de,hl			;86c7
	push de			;86c8
	ld hl,0db40h		;86c9   ; 0xDB40, la clase de cada casilla: 22 filas de 32, a cero
	ld de,0db41h		;86cc
	ld bc,002bfh		;86cf   ; 704 casillas menos una
	ld (hl),000h		;86d2
	ldir		;86d4
	ld hl,0e000h		;86d6   ; los colores, a 0xE0: tinta gris sobre transparente
	ld de,0e001h		;86d9
	ld bc,00200h		;86dc
	ld (hl),0e0h		;86df   ; 0xE000-0xE1FF, y uno mas
	ldir		;86e1
	ld bc,00fffh		;86e3   ; el dibujo, a cero
	ld (hl),l			;86e6   ; L vale cero
	ldir		;86e7
	pop de			;86e9
hab_pieza:		; La pieza siguiente de la lista
	ld a,(de)			;86ea
	and 03fh		;86eb   ; el numero de pieza
	rla			;86ed
	ld c,a			;86ee
	ld b,000h		;86ef
	ld hl,03200h		;86f1   ; la tabla de las 55 piezas
	add hl,bc			;86f4
	ld c,(hl)			;86f5
	inc hl			;86f6
	ld b,(hl)			;86f7
	push bc			;86f8   ; la direccion de la pieza, a la pila
	ld a,(de)			;86f9
	bit 6,a		;86fa   ; la quiere del reves?
	jp nz,pieza_del_reves		;86fc
hab_sitio:		; DE = donde va la pieza en el dibujo de 0xE200
	ld a,(de)			;86ff
	and 080h		;8700
	rlca			;8702   ; el bit 7 es el de abajo de la columna
	ld b,a			;8703   ; B = 0 o 1
	inc de			;8704
	ld a,(de)			;8705
	srl a		;8706   ; los cuatro bits altos, la fila
	srl a		;8708
	srl a		;870a
	srl a		;870c
	add a,0e2h		;870e   ; 256 bytes por fila de casillas
	ld h,a			;8710
	ld a,(de)			;8711
	and 00fh		;8712   ; y los bajos, la columna partida por dos
	rla			;8714
	or b			;8715   ; columna x 2 + el bit suelto
	ld l,a			;8716
	inc de			;8717
	push de			;8718
	ex de,hl			;8719
	pop bc			;871a   ; BC = el tercer byte de la pieza en la lista
	pop hl			;871b   ; HL = la pieza
	push bc			;871c
	ld a,(bc)			;871d
	and 060h		;871e   ; la clase, bits 5 y 6
	rla			;8720
	rlca			;8721   ; a los bits 0 y 1
	rlca			;8722
	ld (08fa2h),a		;8723   ; la clase de la pieza
	ld a,(bc)			;8726   ; el bit 7: se repite hacia abajo
	and a			;8727
	jp m,hab_abajo		;8728
	ld a,(bc)			;872b   ; el tercer byte
	and 01fh		;872c   ; las veces
	ld c,a			;872e
	inc hl			;872f   ; el ancho de la pieza
	ld b,(hl)			;8730
	dec hl			;8731
hab_derecha:		; Repite la pieza hacia la derecha
	push bc			;8732
	push de			;8733
	push hl			;8734
	call pinta_pieza		;8735
	pop hl			;8738
	pop de			;8739
	pop bc			;873a
	ld a,b			;873b   ; un ancho mas alla
	add a,e			;873c
	ld e,a			;873d
	dec c			;873e
	jp nz,hab_derecha		;873f
	pop de			;8742
	inc de			;8743   ; la pieza siguiente
	ld a,(de)			;8744
	inc a			;8745   ; un 0xFF acaba la lista
	jp nz,hab_pieza		;8746
	jp manda_habitacion		;8749
hab_abajo:		; Repite la pieza hacia abajo: 0x87F0 ya deja DE en la linea de despues
	ld a,(bc)			;874c
	and 01fh		;874d   ; las veces
	ld c,a			;874f
hab_abajo_otra:
	push bc			;8750
	push hl			;8751
	call pinta_pieza		;8752
	pop hl			;8755
	pop bc			;8756
	dec c			;8757
	jp nz,hab_abajo_otra		;8758
	pop de			;875b
	inc de			;875c   ; la pieza siguiente
	ld a,(de)			;875d
	inc a			;875e   ; un 0xFF acaba la lista
	jp nz,hab_pieza		;875f
	jp manda_habitacion		;8762
pieza_del_reves:		; Copia la pieza a 0xDE00 y le da la vuelta como en un espejo; luego sigue como una normal
	pop hl			;8765
	push de			;8766
	ld de,0de00h		;8767   ; la copia de la pieza
	ld bc,001f0h		;876a   ; la copia es siempre de 0x1F0 bytes, sea como sea la pieza
	ldir		;876d
	ld hl,0de00h		;876f   ; la copia de la pieza
	ld b,(hl)			;8772   ; lineas
	inc l			;8773
	ld a,(hl)			;8774   ; y columnas: el numero se escribe en el ld c,0 de abajo
	ld (reves_linea+1),a		;8775
	inc l			;8778
reves_linea:
	ld c,000h		;8779
reves_byte:		; Da la vuelta a los ocho bits
	ld e,008h		;877b
	ld d,(hl)			;877d
reves_bit:
	rr d		;877e   ; sale por la derecha y entra por la izquierda
	rla			;8780
	dec e			;8781
	jp nz,reves_bit		;8782
	ld (hl),a			;8785
	inc hl			;8786
	dec c			;8787
	jp nz,reves_byte		;8788
	ld a,b			;878b   ; tras la primera linea de cada casilla van los atributos: esos no se giran
	and 007h		;878c
	jp nz,reves_fin_linea		;878e
	ld a,(reves_linea+1)		;8791
	ld c,a			;8794
reves_salta:
	inc hl			;8795
	dec c			;8796
	jp nz,reves_salta		;8797
reves_fin_linea:
	djnz reves_linea		;879a
	ld hl,0de00h		;879c   ; segunda vuelta: ahora, el orden de los bytes de cada linea
	ld b,(hl)			;879f
	inc l			;87a0
	ld a,(hl)			;87a1
	ld (reves_orden+1),a		;87a2
	inc l			;87a5
reves_orden:
	ld c,000h		;87a6
	ld de,0dfe0h		;87a8   ; una linea de trabajo
	push hl			;87ab
reves_copia:
	ld a,(hl)			;87ac
	ld (de),a			;87ad
	inc hl			;87ae
	inc e			;87af
	dec c			;87b0
	jp nz,reves_copia		;87b1
	dec e			;87b4
	pop hl			;87b5
	ld a,(reves_orden+1)		;87b6   ; las columnas, del ld c,0 que se ha cambiado
	ld c,a			;87b9
reves_pone:
	ld a,(de)			;87ba
	ld (hl),a			;87bb
	inc hl			;87bc
	dec e			;87bd
	dec c			;87be
	jp nz,reves_pone		;87bf
	ld a,b			;87c2   ; y el orden de los atributos, cuando toca
	and 007h		;87c3
	jp nz,reves_fin		;87c5
	ld de,0dfe0h		;87c8   ; una linea de trabajo
	push hl			;87cb
	ld a,(reves_orden+1)		;87cc   ; y otra vez
	ld c,a			;87cf
reves_copia_at:
	ld a,(hl)			;87d0
	ld (de),a			;87d1
	inc hl			;87d2
	inc e			;87d3
	dec c			;87d4
	jp nz,reves_copia_at		;87d5
	dec e			;87d8
	pop hl			;87d9
	ld a,(reves_orden+1)		;87da
	ld c,a			;87dd
reves_pone_at:
	ld a,(de)			;87de
	ld (hl),a			;87df
	inc hl			;87e0
	dec e			;87e1
	dec c			;87e2
	jp nz,reves_pone_at		;87e3
reves_fin:
	djnz reves_orden		;87e6
	pop de			;87e8
	ld hl,0de00h		;87e9   ; a pintar la copia
	push hl			;87ec
	jp hab_sitio		;87ed
pinta_pieza:		; Pinta una vez la pieza HL en DE, dibujo y atributos
	ld b,(hl)			;87f0   ; lineas
	inc hl			;87f1
	ld a,(hl)			;87f2
	ld (08831h),a		;87f3   ; las columnas, para el ld c,0 de los atributos
	ld c,a			;87f6
	inc hl			;87f7
pieza_linea:
	push bc			;87f8
	push de			;87f9
pieza_byte:
	ld a,(hl)			;87fa
	ld (de),a			;87fb
	inc hl			;87fc
	inc e			;87fd
	dec c			;87fe
	jp nz,pieza_byte		;87ff
	pop de			;8802
	ld a,e			;8803   ; al principio de una fila de casillas los cinco bits bajos de linea son cero
	and 0e0h		;8804   ; primera linea de una fila de casillas: detras del dibujo vienen sus atributos
	call z,pinta_atributos		;8806
	ld a,020h		;8809   ; la linea de abajo
	add a,e			;880b
	ld e,a			;880c
	jp nc,pieza_otra		;880d   ; otra pagina de 256
	inc d			;8810
pieza_otra:
	pop bc			;8811
	djnz pieza_linea		;8812
	ret			;8814
pinta_atributos:		; Una fila de atributos: el color al bufer de colores y la clase, a 0xDB40
	push de			;8815
	ld c,e			;8816
	ld a,d			;8817
	sub 0e2h		;8818   ; la fila de casillas
	push hl			;881a
	ld h,000h		;881b
	ld l,a			;881d
	add hl,hl			;881e   ; por 32
	add hl,hl			;881f
	add hl,hl			;8820
	add hl,hl			;8821
	add hl,hl			;8822
	ld de,0e000h		;8823   ; los colores de la pantalla de trabajo
	add hl,de			;8826
	ld a,c			;8827
	and 01fh		;8828   ; la columna
	ld c,a			;882a
	ld b,000h		;882b
	add hl,bc			;882d
	ex de,hl			;882e
	pop hl			;882f
	ld c,000h		;8830   ; las columnas: el numero lo pone 0x87F3
atributo:
	ld a,(hl)			;8832
	and 07fh		;8833   ; sin el bit 7, que no es color
	call color_msx		;8835   ; el color ya va al bufer en el formato del VDP
	ld (de),a			;8838
	bit 7,(hl)		;8839   ; con el bit 7 puesto la casilla no estorba
	call z,apunta_clase		;883b
	inc hl			;883e
	inc e			;883f
	dec c			;8840
	jp nz,atributo		;8841
	pop de			;8844
	ret			;8845
apunta_clase:		; Apunta la clase de la casilla para los choques
	push de			;8846
	push hl			;8847
	ex de,hl			;8848
	ld de,00460h		;8849   ; de los colores de 0xE000 al mapa de choques, 0xDB40, que tiene tres filas mas por arriba
	sbc hl,de		;884c   ; el acarreo entra a cero: 0x8820 no deja ninguno
	ld a,(08fa2h)		;884e   ; la clase de la pieza
	ld (hl),a			;8851
	pop hl			;8852
	pop de			;8853
	ret			;8854
manda_habitacion:		; Pasa la habitacion de la RAM al VDP: 28 columnas por 16 filas
	ei			;8855   ; espera al cuadro siguiente
	halt			;8856
	ld hl,01800h		;8857   ; la esconde: los nombres de los dos primeros tercios, todos a la casilla 0, que esta vacia
	ld bc,00200h		;885a
	ld e,000h		;885d
	call rellena_vram		;885f
	ld hl,0e202h		;8862   ; la columna 2: las dos primeras no se ven
	ld de,04010h		;8865   ; patrones, fila 0, columna 2
	ld b,010h		;8868
manda_fila:
	ld c,01ch		;886a   ; 28 casillas
	ld a,e			;886c
	out (099h),a		;886d   ; VDP: el byte bajo de la direccion
	ld a,d			;886f
	out (099h),a		;8870   ; VDP: el byte alto
	push de			;8872
	ld de,00020h		;8873   ; 32 bytes por linea
manda_casilla:		; Las ocho lineas de una casilla
	push hl			;8876
	ld a,(hl)			;8877
	out (098h),a		;8878
	add hl,de			;887a
	ld a,(hl)			;887b
	out (098h),a		;887c
	add hl,de			;887e
	ld a,(hl)			;887f
	out (098h),a		;8880
	add hl,de			;8882
	ld a,(hl)			;8883
	out (098h),a		;8884
	add hl,de			;8886
	ld a,(hl)			;8887
	out (098h),a		;8888
	add hl,de			;888a
	ld a,(hl)			;888b
	out (098h),a		;888c
	add hl,de			;888e
	ld a,(hl)			;888f
	out (098h),a		;8890
	add hl,de			;8892
	ld a,(hl)			;8893
	out (098h),a		;8894
	pop hl			;8896   ; y a la casilla de la derecha
	inc l			;8897
	dec c			;8898
	jp nz,manda_casilla		;8899
	pop de			;889c
	inc d			;889d   ; la fila siguiente
	inc h			;889e
	ld a,l			;889f
	sub 01ch		;88a0
	ld l,a			;88a2
	djnz manda_fila		;88a3
	ld hl,06010h		;88a5   ; los mismos sitios en la tabla de colores
	ld de,0e002h		;88a8
	ld b,010h		;88ab
manda_colores:
	ld a,l			;88ad
	out (099h),a		;88ae   ; VDP: el byte bajo de la direccion
	ld a,h			;88b0
	out (099h),a		;88b1   ; VDP: el byte alto
	ld c,01ch		;88b3
manda_color:		; El mismo color para las ocho lineas de la casilla
	ld a,(de)			;88b5
	out (098h),a		;88b6
	nop			;88b8   ; la espera que pide el VDP
	ld a,(de)			;88b9
	out (098h),a		;88ba
	nop			;88bc
	ld a,(de)			;88bd
	out (098h),a		;88be
	nop			;88c0
	ld a,(de)			;88c1
	out (098h),a		;88c2
	nop			;88c4
	ld a,(de)			;88c5
	out (098h),a		;88c6
	nop			;88c8
	ld a,(de)			;88c9
	out (098h),a		;88ca
	nop			;88cc
	ld a,(de)			;88cd
	out (098h),a		;88ce
	nop			;88d0
	ld a,(de)			;88d1
	out (098h),a		;88d2
	inc e			;88d4
	dec c			;88d5
	jp nz,manda_color		;88d6
	inc h			;88d9
	inc e			;88da   ; y las cuatro columnas que no se ven
	inc de			;88db
	inc e			;88dc
	inc e			;88dd
	djnz manda_colores		;88de
	ei			;88e0   ; la ensena: los nombres vuelven a su orden
	halt			;88e1
	xor a			;88e2
	out (099h),a		;88e3
	ld a,058h		;88e5
	out (099h),a		;88e7   ; VDP: el byte alto
	ld e,000h		;88e9
	ld bc,001ffh		;88eb
manda_nombres:
	ld a,e			;88ee
	out (098h),a		;88ef
	inc e			;88f1
	dec bc			;88f2
	ld a,b			;88f3   ; queda algo por hacer?
	or c			;88f4
	jp nz,manda_nombres		;88f5
	ret			;88f8
color_msx:		; Cambia un atributo de Spectrum (tinta 0-2, papel 3-5, brillo 6) por el byte de color del VDP
	push bc			;88f9
	push hl			;88fa
	push de			;88fb
	ld e,a			;88fc
	and 007h		;88fd   ; la tinta
	ld c,a			;88ff
	ld b,000h		;8900
	bit 6,e		;8902   ; con brillo o sin el
	jp z,color_sin_brillo		;8904   ; sin brillo
	ld hl,08f87h		;8907   ; los ocho colores con brillo
	jp color_tinta		;890a
color_sin_brillo:
	ld hl,08f7fh		;890d   ; son los datos de colores_sin_brillo
color_tinta:
	add hl,bc			;8910
	ld d,(hl)			;8911
	rlc d		;8912   ; la tinta va en los cuatro bits altos
	rlc d		;8914
	rlc d		;8916
	rlc d		;8918
	ld a,e			;891a
	and 038h		;891b   ; el papel
	srl a		;891d   ; entre ocho: la columna de casillas
	srl a		;891f
	srl a		;8921   ; los tres bits del papel, abajo
	ld c,a			;8923
	bit 6,e		;8924
	jp z,papel_sin_brillo		;8926
	ld hl,08f87h		;8929   ; el papel, con la misma tabla
	jp color_junta		;892c
papel_sin_brillo:
	ld hl,08f7fh		;892f   ; son los datos de colores_sin_brillo
color_junta:
	add hl,bc			;8932
	ld a,(hl)			;8933
	or d			;8934   ; tinta y papel juntos
	pop de			;8935
	pop hl			;8936
	pop bc			;8937
	ret			;8938

; ----------------------------------------------------------------------
; ===== EFECTOS DE SONIDO =====
; Tres punteros, uno por canal: 0x8FA3, 0x8FA5 y 0x8FA7. Cada paso son dos bytes: volumen (bits 4-7), ruido (3), tono (2) y los dos bits
; altos del periodo; y el byte bajo. Con 0xFF el canal calla y se queda ahi. Los catorce registros del PSG van enteros en cada paso.
; ----------------------------------------------------------------------
int_efectos:		; Interrupcion de los efectos de sonido: tres listas a la vez, un paso cada cuatro cuadros
	push af			;8939
	in a,(099h)		;893a   ; el estado del VDP
	and a			;893c
	jp p,efectos_fin		;893d
	ld a,(08fa1h)		;8940   ; el contador de cuadros de los efectos
	inc a			;8943   ; el contador va de 0 a 3
	and 003h		;8944   ; un cuadro de cada cuatro
	ld (08fa1h),a		;8946   ; el contador de cuadros de los efectos
	jp nz,efectos_fin		;8949
	push bc			;894c
	push de			;894d
	push hl			;894e
	push ix		;894f
	ld ix,08f8fh		;8951   ; la copia de los registros del PSG
	ld c,03fh		;8955   ; el mezclador empieza con todo apagado
	ld hl,(08fa3h)		;8957   ; la lista del canal A
	call efecto_paso		;895a
	ld (ix+008h),e		;895d   ; registro 8, su volumen
	jp z,efecto_ruido_a		;8960
	res 0,c		;8963   ; enciende el tono de A
efecto_ruido_a:
	jp nc,efecto_canal_b		;8965
	res 3,c		;8968   ; enciende el ruido de A
efecto_canal_b:
	ld (08fa3h),hl		;896a   ; la lista del canal A
	inc ix		;896d
	inc ix		;896f
	ld hl,(08fa5h)		;8971   ; la lista del canal B
	call efecto_paso		;8974
	ld (ix+007h),e		;8977   ; registro 9
	jp z,efecto_ruido_b		;897a
	res 1,c		;897d   ; el tono de B
efecto_ruido_b:
	jp nc,efecto_canal_c		;897f
	res 4,c		;8982   ; el ruido de B
efecto_canal_c:
	ld (08fa5h),hl		;8984   ; la lista del canal B
	inc ix		;8987
	inc ix		;8989
	ld hl,(08fa7h)		;898b   ; la lista del canal C
	call efecto_paso		;898e
	ld (ix+006h),e		;8991   ; registro 10
	jp z,efecto_ruido_c		;8994
	res 2,c		;8997   ; el tono de C
efecto_ruido_c:
	jp nc,efecto_mezcla		;8999
	res 5,c		;899c   ; el ruido de C
efecto_mezcla:
	ld (08fa7h),hl		;899e   ; la lista del canal C
	ld (ix+003h),c		;89a1   ; registro 7, el mezclador
	jp manda_psg		;89a4
efecto_paso:		; Lee un paso: E = volumen, el periodo a (IX). Sale con Z si hay tono y NC si no hay ruido
	ld e,000h		;89a7
	ld a,(hl)			;89a9
	inc a			;89aa   ; 0xFF: se acabo, volumen 0
	ret z			;89ab
	dec a			;89ac
	srl a		;89ad   ; el volumen, en los cuatro bits altos
	srl a		;89af
	srl a		;89b1
	srl a		;89b3
	ld e,a			;89b5
	ld a,(hl)			;89b6
	ld b,a			;89b7
	and 003h		;89b8   ; los dos bits altos del periodo
	ld (ix+001h),a		;89ba
	inc hl			;89bd
	ld a,(hl)			;89be   ; el byte bajo
	ld (ix+000h),a		;89bf
	inc hl			;89c2
	ld a,001h		;89c3   ; A sale con un 1: es lo que mira el cp de los que llaman
	rr b		;89c5   ; el bit 2 y el 3 acaban en el cero y en el acarreo
	rr b		;89c7
	rr b		;89c9
	ret			;89cb
manda_psg:		; Los catorce registros al PSG
	xor a			;89cc
	ld hl,08f8fh		;89cd   ; la copia de los registros del PSG
psg_registro:
	ld e,(hl)			;89d0
	call 00093h		;89d1   ; BIOS WRTPSG - Writes data to PSG-register | BIOS WRTPSG
	inc hl			;89d4
	inc a			;89d5
	cp 00eh		;89d6
	jp nz,psg_registro		;89d8
	pop ix		;89db
	pop hl			;89dd
	pop de			;89de
	pop bc			;89df
efectos_fin:
	pop af			;89e0
	ei			;89e1
	ret			;89e2
tecla:		; Mira la tecla A (fila x 8 + bit). Sale sin acarreo si esta pulsada
	ld e,a			;89e3
	srl a		;89e4   ; la fila
	srl a		;89e6
	srl a		;89e8
	call 00141h		;89ea   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | BIOS SNSMAT
	ex af,af'			;89ed
	ld a,e			;89ee
	and 007h		;89ef   ; el bit
	inc a			;89f1   ; bit + 1 vueltas del rrca
	ld e,a			;89f2
	ex af,af'			;89f3
tecla_gira:
	rrca			;89f4
	dec e			;89f5
	jp nz,tecla_gira		;89f6
	ret			;89f9
pon_ram:		; Busca RAM para las paginas 0 y 1 y las deja puestas: ahi estan la copia de la BIOS y los datos
	di			;89fa
	xor a			;89fb   ; la pagina 0
	ld (08faah),a		;89fc   ; la pagina que se prueba
	call busca_ram		;89ff
	ld a,040h		;8a02   ; la pagina 1, 0x4000
	ld (08faah),a		;8a04   ; la pagina que se prueba
	call busca_ram		;8a07
	ei			;8a0a
	ret			;8a0b
busca_ram:		; Prueba las cuatro ranuras, de la 3 a la 0, para la pagina que diga 0x8FAA
	ld a,003h		;8a0c
busca_ranura:
	ld (08fabh),a		;8a0e   ; la ranura
	ld e,a			;8a11
	ld d,000h		;8a12
	ld hl,0fcc1h		;8a14   ; EXPTBL: el bit 7 dice si la ranura esta ampliada
	add hl,de			;8a17
	bit 7,(hl)		;8a18
	jr nz,busca_ampliada		;8a1a
	ld a,(08faah)		;8a1c   ; la pagina que se prueba
	ld h,a			;8a1f   ; la direccion que pide la rutina: pagina y ceros
	ld l,000h		;8a20
	ld a,(08fabh)		;8a22   ; la ranura
	ld (0f934h),a		;8a25   ; la ranura en la que hay RAM
	call pon_ranura		;8a28   ; como el ENASLT de la BIOS, pero propio: la BIOS desaparece al cambiar la pagina 0
	call prueba_ram		;8a2b
	ret z			;8a2e   ; Z: es RAM, y se queda puesta
busca_otra:
	ld a,(08fabh)		;8a2f   ; la ranura
	sub 001h		;8a32
	jr nc,busca_ranura		;8a34
	ld (0f934h),a		;8a36   ; la ranura en la que hay RAM
	ret			;8a39
busca_ampliada:		; Ranura ampliada: prueba sus cuatro partes
	xor a			;8a3a
busca_subranura:
	ld (08fach),a		;8a3b   ; la parte de la ranura
	rlca			;8a3e   ; el numero de ranura como lo pide la BIOS: 0x80 + parte x 4 + ranura
	rlca			;8a3f
	and 00ch		;8a40   ; la parte, a los bits 2 y 3
	set 7,a		;8a42   ; el bit 7: ranura ampliada
	ld e,a			;8a44
	ld a,(08fabh)		;8a45   ; la ranura
	or e			;8a48
	ld e,a			;8a49
	ld a,(08faah)		;8a4a   ; la pagina que se prueba
	ld h,a			;8a4d
	ld l,000h		;8a4e
	ld a,e			;8a50
	ld (0f934h),a		;8a51   ; la ranura en la que hay RAM
	call pon_ranura		;8a54
	call prueba_ram		;8a57   ; Z si es RAM
	ret z			;8a5a
	ld a,(08fach)		;8a5b   ; la parte de la ranura
	inc a			;8a5e
	cp 004h		;8a5f   ; la ultima parte
	jr c,busca_subranura		;8a61
	jr busca_otra		;8a63
prueba_ram:		; Copia los 16 bytes de 0x8A0C al principio de la pagina y mira si se quedan. Z si es RAM
	ld a,(08faah)		;8a65   ; la pagina que se prueba
	ld d,a			;8a68   ; en 0x0000 o en 0x4000: los 16 primeros bytes de la RAM buena se quedan con esto
	ld e,000h		;8a69
	ld hl,busca_ram		;8a6b   ; los bytes de prueba son el principio de esta misma busqueda
	ld bc,00010h		;8a6e
	push hl			;8a71
	push de			;8a72
	ldir		;8a73
	pop de			;8a75
	pop hl			;8a76
	ld b,010h		;8a77
prueba_byte:
	ld a,(de)			;8a79
	cp (hl)			;8a7a
	ret nz			;8a7b   ; no se ha quedado: no es RAM
	inc hl			;8a7c
	inc de			;8a7d
	djnz prueba_byte		;8a7e
	ret			;8a80
pon_panel:		; Pinta el panel de abajo, que esta en 0xD418: 2048 bytes de dibujo y 256 de color
	ld hl,0d418h		;8a81   ; son los datos de panel_dibujo
	ld de,01000h		;8a84   ; el tercer tercio de la pantalla
	ld bc,00800h		;8a87
	call copia_a_vram		;8a8a
	ld hl,07000h		;8a8d   ; sus colores, uno por casilla
	ld de,0dc18h		;8a90   ; son los datos de panel_color
	ld bc,00100h		;8a93
	ld a,l			;8a96
	out (099h),a		;8a97   ; VDP: el byte bajo de la direccion
	ld a,h			;8a99
	out (099h),a		;8a9a   ; VDP: el byte alto
panel_casilla:
	ld l,008h		;8a9c
panel_color:
	ld a,(de)			;8a9e
	out (098h),a		;8a9f
	dec l			;8aa1
	jp nz,panel_color		;8aa2
	inc de			;8aa5
	dec bc			;8aa6
	ld a,b			;8aa7   ; queda algo por hacer?
	or c			;8aa8
	jp nz,panel_casilla		;8aa9
	ret			;8aac
guarda_panel:		; Lee del VDP el panel y lo guarda en 0xD418: en la partida esa memoria se usa para otras cosas
	ld de,0d418h		;8aad   ; son los datos de panel_dibujo
	ld hl,05001h		;8ab0   ; un byte mas alla y con el bit de escribir: lo primero que da el VDP es lo que ya tenia leido
	ld bc,00800h		;8ab3
	ld a,l			;8ab6
	out (099h),a		;8ab7   ; VDP: el byte bajo de la direccion
	ld a,h			;8ab9
	out (099h),a		;8aba   ; VDP: el byte alto
panel_lee:
	in a,(098h)		;8abc
	ld (de),a			;8abe
	inc de			;8abf
	dec bc			;8ac0
	ld a,b			;8ac1   ; queda algo por hacer?
	or c			;8ac2
	jp nz,panel_lee		;8ac3
	ld hl,07008h		;8ac6   ; los colores: solo una linea de cada casilla
	ld de,0dc18h		;8ac9   ; son los datos de panel_color
	ld bc,00100h		;8acc
panel_lee_color:
	ld a,l			;8acf
	out (099h),a		;8ad0   ; VDP: el byte bajo de la direccion
	ld a,h			;8ad2
	out (099h),a		;8ad3   ; VDP: el byte alto
	in a,(098h)		;8ad5   ; da lo leido la vez anterior: el color de esta casilla
	ld (de),a			;8ad7
	inc de			;8ad8
	ld a,l			;8ad9
	add a,008h		;8ada
	ld l,a			;8adc
	jp nc,panel_sigue		;8add
	inc h			;8ae0
panel_sigue:
	dec bc			;8ae1
	ld a,b			;8ae2   ; queda algo por hacer?
	or c			;8ae3
	jp nz,panel_lee_color		;8ae4
	ret			;8ae7
pinta_rotulo:		; El rotulo del menu: 8 x 3 casillas, cada una con su atributo
	ld hl,0b5beh		;8ae8   ; son los datos de dib_rotulo
	ld de,04360h		;8aeb   ; fila 3, columna 12
	ld b,003h		;8aee
	di			;8af0
rotulo_fila:
	ld c,008h		;8af1
	push de			;8af3
	push hl			;8af4
rotulo_casilla:
	push bc			;8af5
	push hl			;8af6
	ld c,008h		;8af7
rotulo_byte:
	ld a,e			;8af9
	out (099h),a		;8afa   ; VDP: el byte bajo de la direccion
	ld a,d			;8afc
	out (099h),a		;8afd   ; VDP: el byte alto
	ld a,(hl)			;8aff
	out (098h),a		;8b00
	inc de			;8b02
	ld a,l			;8b03   ; el dibujo va por lineas: ocho bytes hasta la linea de abajo
	add a,008h		;8b04
	ld l,a			;8b06
	jp nc,rotulo_atributo		;8b07
	inc h			;8b0a
rotulo_atributo:
	ld a,c			;8b0b
	cp 008h		;8b0c   ; en la primera linea, el color: C vale 8
	call z,rotulo_color		;8b0e
	dec c			;8b11   ; ocho lineas
	jp nz,rotulo_byte		;8b12
	pop hl			;8b15
	inc hl			;8b16
	pop bc			;8b17
	dec c			;8b18
	jp nz,rotulo_casilla		;8b19
	pop hl			;8b1c
	ld de,00048h		;8b1d   ; la fila de casillas siguiente del rotulo: 72 bytes
	add hl,de			;8b20
	pop de			;8b21
	inc d			;8b22
	djnz rotulo_fila		;8b23
	ei			;8b25
	ret			;8b26
rotulo_color:		; Pone el color de una casilla del rotulo, con el atributo que hay en HL
	set 5,d		;8b27   ; la tabla de colores
	ld a,e			;8b29   ; 0x8B02 ya ha sumado uno: la primera linea de cada casilla se queda con el color de la de su izquierda
	out (099h),a		;8b2a   ; VDP: el byte bajo de la direccion
	ld a,d			;8b2c
	out (099h),a		;8b2d   ; VDP: el byte alto
	push bc			;8b2f
	ld c,008h		;8b30
	ld a,(hl)			;8b32   ; el atributo viene tras la primera linea
	call color_msx		;8b33
rotulo_color_linea:
	out (098h),a		;8b36
	dec c			;8b38
	jp nz,rotulo_color_linea		;8b39
	pop bc			;8b3c
	res 5,d		;8b3d
	ld a,l			;8b3f   ; se salta la fila de atributos
	add a,008h		;8b40   ; y al dibujo de la linea siguiente
	ld l,a			;8b42
	ret nc			;8b43
	inc h			;8b44
	ret			;8b45
pinta_vidas:		; Pinta en el panel el numero de vidas: A = 0 a 4
	inc a			;8b46   ; el dibujo del 0 esta en 0xB697
	ld hl,0b64eh		;8b47
	ld bc,00049h		;8b4a   ; cada dibujo, 73 bytes: 3 x 24 y uno de mas
vidas_busca:
	add hl,bc			;8b4d
	dec a			;8b4e
	jp nz,vidas_busca		;8b4f
	ld de,05228h		;8b52   ; fila 18, columna 5
	ld b,003h		;8b55
	di			;8b57
vidas_fila:
	ld c,003h		;8b58
	ld a,e			;8b5a
	out (099h),a		;8b5b   ; VDP: el byte bajo de la direccion
	ld a,d			;8b5d
	out (099h),a		;8b5e   ; VDP: el byte alto
	push hl			;8b60
vidas_casilla:
	push bc			;8b61
	push hl			;8b62
	ld c,008h		;8b63
vidas_byte:
	ld a,(hl)			;8b65
	out (098h),a		;8b66
	inc hl			;8b68   ; tres bytes por linea
	inc hl			;8b69
	inc hl			;8b6a
	dec c			;8b6b
	jp nz,vidas_byte		;8b6c
	pop hl			;8b6f
	inc hl			;8b70
	pop bc			;8b71
	dec c			;8b72
	jp nz,vidas_casilla		;8b73
	pop hl			;8b76
	push de			;8b77
	ld de,00018h		;8b78   ; y la fila de casillas siguiente: 24 bytes
	add hl,de			;8b7b
	pop de			;8b7c
	inc d			;8b7d
	djnz vidas_fila		;8b7e
	ei			;8b80
	ret			;8b81

; ----------------------------------------------------------------------
; ===== DIBUJAR LOS MUNECOS =====
; La pantalla de trabajo es 0xE200, 32 bytes por linea. En cada vuelta se quitan los munecos (se devuelve lo que habia debajo), se guarda
; el fondo del sitio nuevo, se dibujan y se mandan al VDP solo los trozos tocados. Los colores no se tocan: el muneco toma el de la casilla.
; La y de los munecos empieza 24 lineas por encima de la pantalla: y = 24 es la linea de arriba.
; ----------------------------------------------------------------------
pon_tablas:		; Hace las dos tablas de direcciones: la de cada linea en la RAM y la de cada fila en el VDP
	ld hl,0d9b4h		;8b82   ; la tabla de lineas
	ld de,0d9b5h		;8b85
	ld bc,0018bh		;8b88
	ld (hl),000h		;8b8b   ; a cero: las 24 primeras lineas, encima de la pantalla, se quedan apuntando a 0x0000
	ldir		;8b8d
	call tabla_filas		;8b8f   ; primero la de las filas del VDP
	ld hl,0d9e4h		;8b92   ; la linea 24, la primera que se ve
	ld de,0e200h		;8b95   ; el dibujo de la pantalla de trabajo
	ld b,080h		;8b98   ; 128 lineas
tabla_linea:
	ld (hl),e			;8b9a
	inc l			;8b9b
	ld (hl),d			;8b9c
	inc hl			;8b9d
	ld a,e			;8b9e
	add a,020h		;8b9f
	ld e,a			;8ba1
	jp nc,tabla_linea_sigue		;8ba2
	inc d			;8ba5
tabla_linea_sigue:
	djnz tabla_linea		;8ba6
	ret			;8ba8
tabla_filas:		; La direccion en el VDP de cada una de las 16 filas, ya con el bit de escribir
	ld hl,0db1ah		;8ba9   ; la entrada 3: las tres primeras son las de encima de la pantalla y valen cero
	ld de,04000h		;8bac   ; son los datos de hundra_00
	ld b,010h		;8baf
tabla_fila:
	ld (hl),e			;8bb1
	inc l			;8bb2
	ld (hl),d			;8bb3
	inc l			;8bb4
	inc d			;8bb5
	djnz tabla_fila		;8bb6
	ret			;8bb8
donde_ram:		; Con B = x y C = y: HL = la entrada de esa linea en la tabla y DE = la direccion del byte
	ld l,c			;8bb9
	ld h,000h		;8bba
	add hl,hl			;8bbc   ; dos bytes por linea
	ex de,hl			;8bbd
	ld hl,0d9b4h		;8bbe   ; la tabla de lineas
	add hl,de			;8bc1
	ld e,(hl)			;8bc2   ; la direccion del principio de la linea
	inc l			;8bc3
	ld d,(hl)			;8bc4
	dec l			;8bc5
	srl b		;8bc6   ; ocho pixeles por byte
	srl b		;8bc8
	srl b		;8bca
	ld a,b			;8bcc
	add a,e			;8bcd   ; mas la columna
	ld e,a			;8bce
	ret			;8bcf
donde_vram:		; Con B = x y C = y: HL = la entrada siguiente a la de esa fila de casillas y DE = la direccion en el VDP
	srl c		;8bd0
	srl c		;8bd2
	res 0,c		;8bd4   ; fila de casillas por dos
	ld hl,0db14h		;8bd6   ; la tabla de 0xDB1A menos las tres filas de arriba
	ld a,l			;8bd9
	add a,c			;8bda
	ld l,a			;8bdb
	ld e,(hl)			;8bdc   ; la direccion de la fila en el VDP
	inc l			;8bdd
	ld d,(hl)			;8bde
	inc hl			;8bdf
	ld a,b			;8be0
	and 0f8h		;8be1   ; ocho bytes por casilla
	add a,e			;8be3   ; mas la columna, ocho bytes por casilla
	ld e,a			;8be4
	ret			;8be5
prepara_hundra:		; Copia el dibujo de Hundra (HL) y su mascara, y los corre cuatro pixeles si la x lo pide
	inc hl			;8be6   ; se salta el 0x28 de delante, que nadie lee
	ld de,0d8c4h		;8be7
	ld bc,00078h		;8bea   ; 3 x 40 bytes
	ldir		;8bed
	inc hl			;8bef   ; otro 0x28, y la mascara
	ld bc,00078h		;8bf0   ; 120 bytes: 40 lineas de tres
	ldir		;8bf3
	ld a,(ix+000h)		;8bf5   ; la x
	bit 2,a		;8bf8   ; Hundra va de cuatro en cuatro pixeles: corrida o sin correr
	jp nz,corre_cuatro		;8bfa
	ld bc,00372h		;8bfd   ; si no hay que correrla, una espera en vez del trabajo, para que el juego no vaya a tirones
prepara_espera:
	dec bc			;8c00
	ld a,b			;8c01   ; queda algo por hacer?
	or c			;8c02
	jp nz,prepara_espera		;8c03
	ret			;8c06
corre_cuatro:		; Corre el dibujo cuatro pixeles a la derecha: de cada byte pasan cuatro bits al siguiente
	ld hl,0d8c4h		;8c07
	ld b,028h		;8c0a   ; cuarenta lineas
corre_dibujo:
	ld c,(hl)			;8c0c
	ld a,c			;8c0d
	srl a		;8c0e   ; la mitad alta baja; por la izquierda entran ceros
	srl a		;8c10
	srl a		;8c12
	srl a		;8c14
	ld (hl),a			;8c16
	inc hl			;8c17
	ld e,(hl)			;8c18
	ld a,e			;8c19
	srl a		;8c1a
	srl a		;8c1c
	srl a		;8c1e
	srl a		;8c20
	sla c		;8c22   ; y la mitad baja del byte anterior sube a la alta del siguiente
	sla c		;8c24
	sla c		;8c26
	sla c		;8c28
	or c			;8c2a
	ld (hl),a			;8c2b
	inc hl			;8c2c
	ld a,(hl)			;8c2d
	srl a		;8c2e
	srl a		;8c30
	srl a		;8c32
	srl a		;8c34
	sla e		;8c36   ; lo mismo con el tercero
	sla e		;8c38
	sla e		;8c3a
	sla e		;8c3c
	or e			;8c3e
	ld (hl),a			;8c3f
	inc hl			;8c40
	djnz corre_dibujo		;8c41
	ld b,028h		;8c43   ; ahora la mascara
corre_mascara:
	ld c,(hl)			;8c45
	ld a,c			;8c46
	srl a		;8c47
	srl a		;8c49
	srl a		;8c4b
	srl a		;8c4d
	or 0f0h		;8c4f   ; por la izquierda entran unos: ahi se ve el fondo
	ld (hl),a			;8c51
	inc l			;8c52
	ld e,(hl)			;8c53
	ld a,e			;8c54
	srl a		;8c55
	srl a		;8c57
	srl a		;8c59
	srl a		;8c5b
	sla c		;8c5d
	sla c		;8c5f
	sla c		;8c61
	sla c		;8c63
	or c			;8c65
	ld (hl),a			;8c66
	inc l			;8c67
	ld a,(hl)			;8c68
	srl a		;8c69
	srl a		;8c6b
	srl a		;8c6d
	srl a		;8c6f
	sla e		;8c71
	sla e		;8c73
	sla e		;8c75
	sla e		;8c77
	or e			;8c79
	ld (hl),a			;8c7a
	inc l			;8c7b
	djnz corre_mascara		;8c7c
	ret			;8c7e
guarda_fondo:		; Guarda lo que hay en la pantalla de trabajo donde va a ir un muneco. 0x9059 bytes en 0x905B, tres por linea
	ld b,(ix+000h)		;8c7f
	ld c,(ix+001h)		;8c82
	call donde_ram		;8c85
	ld (08cb3h),sp		;8c88   ; la pila, guardada en la instruccion que la devuelve
	ld sp,hl			;8c8c   ; la tabla de lineas hace de pila: cada pop da la direccion de la linea siguiente
	ex de,hl			;8c8d
	ld de,(0905bh)		;8c8e   ; el bufer
	ld bc,(09059h)		;8c92   ; bytes del muneco
	ld a,(ix+000h)		;8c96
	srl a		;8c99   ; entre ocho: la columna de casillas
	srl a		;8c9b
	srl a		;8c9d
	ld (08cabh),a		;8c9f   ; la columna, metida en el ld a,0 de abajo
guarda_linea:		; Una linea: tres bytes
	ldi		;8ca2
	ldi		;8ca4
	ldi		;8ca6
	ex af,af'			;8ca8   ; el P/V del ldi, a salvo: dice si queda algo
	pop hl			;8ca9   ; la linea siguiente
	ld a,000h		;8caa
	add a,l			;8cac
	ld l,a			;8cad
	ex af,af'			;8cae
	jp pe,guarda_linea		;8caf
	ld sp,00000h		;8cb2   ; el numero lo escribe 0x8C88: la pila de verdad
	ret			;8cb5
devuelve_fondo:		; Al reves: devuelve el fondo guardado al sitio de antes (IX+2, IX+3)
	ld b,(ix+002h)		;8cb6
	ld c,(ix+003h)		;8cb9
	call donde_ram		;8cbc
	ld (08ce8h),sp		;8cbf   ; la pila, guardada en la instruccion que la devuelve
	ld sp,hl			;8cc3   ; otra vez la pila en la tabla de lineas
	ld bc,(09059h)		;8cc4   ; bytes del muneco
	ld hl,(0905bh)		;8cc8   ; el bufer
	ld a,(ix+002h)		;8ccb
	srl a		;8cce   ; entre ocho: la columna de casillas
	srl a		;8cd0
	srl a		;8cd2
	ld (08ce0h),a		;8cd4
devuelve_linea:
	ldi		;8cd7
	ldi		;8cd9
	ldi		;8cdb
	ex af,af'			;8cdd   ; el P/V del ldi, a salvo
	pop de			;8cde
	ld a,000h		;8cdf
	add a,e			;8ce1
	ld e,a			;8ce2
	ex af,af'			;8ce3
	jp pe,devuelve_linea		;8ce4
	ld sp,00000h		;8ce7   ; la pila de verdad, escrita por 0x8CBF
	ret			;8cea
dibuja_hundra:		; Dibuja a Hundra, tres bytes por linea: el fondo pasa por la mascara y encima va el dibujo
	ld b,(ix+000h)		;8ceb   ; la x
	ld c,(ix+001h)		;8cee   ; la y
	call donde_ram		;8cf1
	ld (08d31h),sp		;8cf4   ; la pila, guardada en la instruccion que la devuelve
	ld sp,hl			;8cf8
	ld iy,0d8c4h		;8cf9   ; el dibujo ya corrido
	ld hl,0d93ch		;8cfd   ; y su mascara
	ld a,(09058h)		;8d00   ; lineas de Hundra que se dibujan
	ld b,a			;8d03
	ld c,(ix+000h)		;8d04   ; la x
	srl c		;8d07
	srl c		;8d09
	srl c		;8d0b
hundra_linea:
	ld a,(de)			;8d0d
	and (hl)			;8d0e   ; la mascara agujerea el fondo
	or (iy+000h)		;8d0f   ; y encima, el dibujo
	ld (de),a			;8d12
	inc e			;8d13
	inc hl			;8d14
	inc iy		;8d15
	ld a,(de)			;8d17
	and (hl)			;8d18
	or (iy+000h)		;8d19
	ld (de),a			;8d1c
	inc e			;8d1d
	inc hl			;8d1e
	inc iy		;8d1f
	ld a,(de)			;8d21
	and (hl)			;8d22
	or (iy+000h)		;8d23
	ld (de),a			;8d26
	inc hl			;8d27
	inc iy		;8d28
	pop de			;8d2a   ; la primera vez saca otra vez la primera linea: las dos primeras del dibujo caen en el mismo sitio
	ld a,c			;8d2b
	add a,e			;8d2c
	ld e,a			;8d2d
	djnz hundra_linea		;8d2e
	ld sp,00000h		;8d30   ; la pila de verdad, escrita por 0x8CF4
	ret			;8d33
dibuja_enemigo:		; Dibuja un enemigo o un objeto, 3 x 16. La mascara y el dibujo van alternados, byte a byte
	ld b,(ix+000h)		;8d34
	ld c,(ix+001h)		;8d37   ; la y
	call donde_ram		;8d3a
	ld (08d6eh),sp		;8d3d   ; la pila, guardada en la instruccion que la devuelve
	ld sp,hl			;8d41
	ld l,(ix+008h)		;8d42   ; el dibujo que toca, IX+8 e IX+9; ya viene corrido
	ld h,(ix+009h)		;8d45   ; el dibujo, byte alto
	ld b,010h		;8d48   ; dieciseis lineas
	ld c,(ix+000h)		;8d4a   ; la x
	srl c		;8d4d
	srl c		;8d4f
	srl c		;8d51
enemigo_linea:
	ld a,(de)			;8d53
	and (hl)			;8d54   ; primero la mascara
	inc l			;8d55
	or (hl)			;8d56   ; y luego el dibujo
	inc hl			;8d57
	ld (de),a			;8d58
	inc e			;8d59
	ld a,(de)			;8d5a
	and (hl)			;8d5b
	inc l			;8d5c
	or (hl)			;8d5d
	inc hl			;8d5e
	ld (de),a			;8d5f
	inc e			;8d60
	ld a,(de)			;8d61
	and (hl)			;8d62
	inc l			;8d63
	or (hl)			;8d64
	inc hl			;8d65
	ld (de),a			;8d66
	pop de			;8d67
	ld a,c			;8d68
	add a,e			;8d69
	ld e,a			;8d6a
	djnz enemigo_linea		;8d6b
	ld sp,00000h		;8d6d   ; la pila de verdad, escrita por 0x8D3D
	ret			;8d70

; ----------------------------------------------------------------------
; ===== PONER UNA RANURA =====
; Estas tres rutinas hacen el trabajo de la ENASLT de la BIOS (0x0024). Van aparte porque aqui la pagina 0 cambia, y con ella la propia BIOS.
; ----------------------------------------------------------------------
pon_ranura:		; Pone la ranura A en la pagina de HL. Hace lo mismo que la ENASLT de la BIOS
	call saca_mascaras		;8d71
	jp m,pon_ampliada		;8d74   ; ranura ampliada: primero la parte
	in a,(0a8h)		;8d77   ; el registro de ranuras del PPI
	and c			;8d79
	or b			;8d7a
	out (0a8h),a		;8d7b
	ret			;8d7d
pon_ampliada:
	push hl			;8d7e
	call pon_parte		;8d7f
	ld c,a			;8d82
	ld b,000h		;8d83
	ld a,l			;8d85
	and h			;8d86
	or d			;8d87
	ld hl,0fcc5h		;8d88   ; SLTTBL: ahi se apunta lo escrito en cada 0xFFFF
	add hl,bc			;8d8b
	ld (hl),a			;8d8c
	pop hl			;8d8d
	ld a,c			;8d8e
	jr pon_ranura		;8d8f
saca_mascaras:		; Prepara las mascaras para 0xA8: C, los bits que se quedan; B, los nuevos
	di			;8d91
	push af			;8d92
	ld a,h			;8d93   ; los dos bits altos de la direccion: la pagina
	rlca			;8d94
	rlca			;8d95
	and 003h		;8d96   ; 0 a 3
	ld e,a			;8d98
	ld a,0c0h		;8d99   ; dos unos arriba, que el bucle lleva a la pagina
mascara_pagina:
	rlca			;8d9b
	rlca			;8d9c
	dec e			;8d9d
	jp p,mascara_pagina		;8d9e
	ld e,a			;8da1
	cpl			;8da2
	ld c,a			;8da3
	pop af			;8da4
	push af			;8da5
	and 003h		;8da6   ; la ranura repetida en las cuatro paginas
	inc a			;8da8
	ld b,a			;8da9
	ld a,0abh		;8daa
mascara_ranura:
	add a,055h		;8dac
	djnz mascara_ranura		;8dae   ; un 0x55 por ranura: 0x00, 0x55, 0xAA o 0xFF
	ld d,a			;8db0
	and e			;8db1   ; solo los bits de esa pagina
	ld b,a			;8db2
	pop af			;8db3
	and a			;8db4   ; el signo: el bit 7 es ranura ampliada
	ret			;8db5
pon_parte:		; Escribe la parte en el registro 0xFFFF, con esa ranura puesta un momento en la pagina 3
	push af			;8db6
	ld a,d			;8db7
	and 0c0h		;8db8
	ld c,a			;8dba
	pop af			;8dbb
	push af			;8dbc
	ld d,a			;8dbd
	in a,(0a8h)		;8dbe
	ld b,a			;8dc0
	and 03fh		;8dc1
	or c			;8dc3
	out (0a8h),a		;8dc4
	ld a,d			;8dc6
	rrca			;8dc7   ; la parte de la ranura, bits 2 y 3
	rrca			;8dc8
	and 003h		;8dc9
	ld d,a			;8dcb
	ld a,0abh		;8dcc
parte_repite:
	add a,055h		;8dce
	dec d			;8dd0
	jp p,parte_repite		;8dd1
	and e			;8dd4
	ld d,a			;8dd5
	ld a,e			;8dd6
	cpl			;8dd7
	ld h,a			;8dd8
	ld a,(0ffffh)		;8dd9   ; el registro se lee al reves
	cpl			;8ddc
	ld l,a			;8ddd
	and h			;8dde
	or d			;8ddf
	ld (0ffffh),a		;8de0
	ld a,b			;8de3   ; la pagina 3, como estaba
	out (0a8h),a		;8de4
	pop af			;8de6
	and 003h		;8de7
	ret			;8de9
manda_trozo:		; Manda al VDP el trozo que hay en 0x905B: filas de tres casillas, tantas como diga 0x9059
	ld a,b			;8dea
	and 0f8h		;8deb   ; la x, a columna de casillas: el numero va al ld a,0 de abajo
	ld (08e23h),a		;8ded
	call donde_vram		;8df0
	ld (08e2eh),sp		;8df3   ; la pila, guardada en la instruccion que la devuelve
	ld sp,hl			;8df7   ; la tabla de filas hace de pila
	ld hl,(0905bh)		;8df8   ; el bufer
	ld bc,(09059h)		;8dfb   ; bytes del muneco
	ld a,c			;8dff
	add a,018h		;8e00   ; una fila de casillas mas: el muneco no cae justo
	ld c,a			;8e02
trozo_fila:
	ld b,018h		;8e03
	ld a,d			;8e05   ; direccion 0: esa fila esta por encima de la pantalla
	and a			;8e06
	jp z,trozo_salta		;8e07
	ld a,e			;8e0a
	out (099h),a		;8e0b   ; VDP: el byte bajo de la direccion
	ld a,d			;8e0d
	out (099h),a		;8e0e   ; VDP: el byte alto
trozo_byte:
	ld a,(hl)			;8e10
	out (098h),a		;8e11
	inc hl			;8e13
	djnz trozo_byte		;8e14
	jp trozo_sigue		;8e16
trozo_salta:		; Se la salta: 24 bytes mas alla
	ld a,018h		;8e19
	add a,l			;8e1b
	ld l,a			;8e1c
	jp nc,trozo_sigue		;8e1d
	inc h			;8e20
trozo_sigue:
	pop de			;8e21
	ld a,000h		;8e22
	add a,e			;8e24
	ld e,a			;8e25
	ld a,c			;8e26
	sub 018h		;8e27   ; 24 bytes por fila
	ld c,a			;8e29
	jp nz,trozo_fila		;8e2a
	ld sp,00000h		;8e2d   ; la pila de verdad, escrita por 0x8DF3
	ret			;8e30
corta_trozo:		; Copia de la pantalla de trabajo al bufer 0x905B en el orden del VDP: casilla a casilla, ocho lineas cada una
	ld a,b			;8e31
	srl a		;8e32   ; entre ocho: la columna de casillas
	srl a		;8e34
	srl a		;8e36
	ld (08e6fh),a		;8e38   ; la columna, para el ld a,0 de abajo
	ld a,c			;8e3b
	and 0f8h		;8e3c   ; desde el principio de la fila de casillas
	ld c,a			;8e3e
	call donde_ram		;8e3f
	push hl			;8e42
	pop iy		;8e43   ; IY recorre la tabla de lineas
	ex de,hl			;8e45
	ld de,(0905bh)		;8e46   ; el bufer
	ld bc,(09059h)		;8e4a   ; bytes del muneco
	ld a,c			;8e4e
	add a,018h		;8e4f
	ld c,a			;8e51
corta_fila:
	ld b,003h		;8e52   ; tres casillas
corta_byte:
	ld a,(hl)			;8e54
	ld (de),a			;8e55
	inc de			;8e56
	ld a,l			;8e57
	add a,020h		;8e58   ; la linea de abajo; al pasar de 256 se acaba la casilla
	ld l,a			;8e5a
	jp nc,corta_byte		;8e5b
	inc l			;8e5e   ; arriba, a la casilla de al lado
	djnz corta_byte		;8e5f
	exx			;8e61
	ld de,00010h		;8e62   ; ocho lineas mas abajo en la tabla
	add iy,de		;8e65   ; dos bytes por linea
	exx			;8e67
	ld l,(iy+000h)		;8e68
	ld h,(iy+001h)		;8e6b
	ld a,000h		;8e6e   ; el numero lo pone 0x8E38
	add a,l			;8e70
	ld l,a			;8e71
	ld a,c			;8e72
	sub 018h		;8e73   ; 24 bytes hechos
	ld c,a			;8e75
	jp nz,corta_fila		;8e76
	ret			;8e79
pon_armas:		; Las dos armas que vuelan: son los unicos sprites del VDP
	ld hl,05b00h		;8e7a   ; la tabla de atributos, 0x1B00
	ld ix,09346h		;8e7d   ; el arma 1
	call pon_arma		;8e81
	ld ix,09351h		;8e84   ; el arma 2
	ld hl,05b04h		;8e88
pon_arma:		; Los cuatro bytes del sprite de un arma
	ld a,(ix+007h)		;8e8b   ; en el aire
	and a			;8e8e
	jp z,quita_arma		;8e8f   ; salta si es cero: en el aire
	ld a,l			;8e92
	out (099h),a		;8e93   ; VDP: el byte bajo de la direccion
	ld a,h			;8e95
	out (099h),a		;8e96   ; VDP: el byte alto
	ld a,(ix+001h)		;8e98   ; la y
	sub 018h		;8e9b   ; la y de los munecos empieza 24 lineas por encima
	out (098h),a		;8e9d
	ld a,(ix+000h)		;8e9f   ; la x
	nop			;8ea2   ; la espera que pide el VDP
	nop			;8ea3
	nop			;8ea4
	nop			;8ea5
	out (098h),a		;8ea6
	ld a,(ix+000h)		;8ea8   ; un dibujo distinto cada ocho pixeles: el arma gira
	srl a		;8eab   ; entre ocho: la columna de casillas
	srl a		;8ead
	srl a		;8eaf
	and 003h		;8eb1   ; 0 a 3
	out (098h),a		;8eb3
	ld a,(08fc2h)		;8eb5   ; el contador de vueltas
	and 00fh		;8eb8   ; los cuatro bits del color
	or 002h		;8eba   ; el color cambia en cada vuelta: 2, 3, 6, 7, 10, 11, 14 o 15
	out (098h),a		;8ebc
	ret			;8ebe
quita_arma:		; La esconde con el dibujo 4, que esta vacio
	inc l			;8ebf
	inc l			;8ec0
	ld a,l			;8ec1
	out (099h),a		;8ec2   ; VDP: el byte bajo de la direccion
	ld a,h			;8ec4
	out (099h),a		;8ec5   ; VDP: el byte alto
	ld a,004h		;8ec7   ; el quinto dibujo
	nop			;8ec9
	nop			;8eca
	nop			;8ecb
	nop			;8ecc
	out (098h),a		;8ecd
	ret			;8ecf
quita_armas:
	ld ix,09346h		;8ed0   ; el arma 1
	ld hl,05b00h		;8ed4
	call quita_arma		;8ed7
	ld ix,09351h		;8eda   ; el arma 2
	ld hl,05b04h		;8ede
	call quita_arma		;8ee1
	ld ix,08fb6h		;8ee4   ; la x de Hundra
	ret			;8ee8

; ----------------------------------------------------------------------
; DATOS teclas: Las seis teclas, fila x 8 + bit: O, P, Q, espacio, 1 y 2. En
;   orden: izquierda, derecha, salto, disparo, pausa y musica
;   0x8ee9..0x8eef  (6 bytes)
DATA_teclas:
	defb 024h,025h,026h,040h,001h,002h	; 8ee9

; ----------------------------------------------------------------------
; DATOS nombres_teclas: Dos letras por tecla, fila a fila. Las que no son
;   letras ni numeros van abreviadas: ME, menos; IG, igual; SH, SHIFT; CT,
;   CTRL; GR, GRAPH; CA, CAPS; CO, CODE; ES, ESC; TA, TAB; ST, STOP; BS; SE,
;   SELECT; RE, RETURN; SP, espacio; HO, HOME; IN, INS; DE, DEL; CL, CU, CD y
;   CR, las flechas
;   0x8eef..0x8f7f  (144 bytes)
DATA_nombres_teclas:
	defb 020h,030h,020h,031h,020h,032h,020h,033h,020h,034h,020h,035h,020h,036h,020h,037h	; 8eef   0 1 2 3 4 5 6 7
	defb 020h,038h,020h,039h,04dh,045h,049h,047h,059h,047h,043h,057h,043h,04fh,04dh,041h	; 8eff   8 9MEIGYGCWCOMA
	defb 041h,053h,043h,032h,04dh,045h,04dh,041h,045h,04eh,047h,055h,020h,041h,020h,042h	; 8f0f  ASC2MEMAENGU A B
	defb 020h,043h,020h,044h,020h,045h,020h,046h,020h,047h,020h,048h,020h,049h,020h,04ah	; 8f1f   C D E F G H I J
	defb 020h,04bh,020h,04ch,020h,04dh,020h,04eh,020h,04fh,020h,050h,020h,051h,020h,052h	; 8f2f   K L M N O P Q R
	defb 020h,053h,020h,054h,020h,055h,020h,056h,020h,057h,020h,058h,020h,059h,020h,05ah	; 8f3f   S T U V W X Y Z
	defb 053h,048h,043h,054h,047h,052h,043h,041h,043h,04fh,046h,031h,046h,032h,046h,033h	; 8f4f  SHCTGRCACOF1F2F3
	defb 046h,034h,046h,035h,045h,053h,054h,041h,053h,054h,042h,053h,053h,045h,052h,045h	; 8f5f  F4F5ESTASTBSSERE
	defb 053h,050h,048h,04fh,049h,04eh,044h,045h,043h,04ch,043h,055h,043h,044h,043h,052h	; 8f6f  SPHOINDECLCUCDCR

; ----------------------------------------------------------------------
; DATOS colores_sin_brillo: Los ocho colores del Spectrum sin brillo en
;   colores del MSX: 1, 4, 6, 13, 12, 5, 10 y 14
;   0x8f7f..0x8f87  (8 bytes)
DATA_colores_sin_brillo:
	defb 001h,004h,006h,00dh,00ch,005h,00ah,00eh	; 8f7f  ........

; ----------------------------------------------------------------------
; DATOS colores_con_brillo: Y con brillo: 1, 4, 8, 13, 2, 7, 11 y 15
;   0x8f87..0x8f8f  (8 bytes)
DATA_colores_con_brillo:
	defb 001h,004h,008h,00dh,002h,007h,00bh,00fh	; 8f87  ........

; ----------------------------------------------------------------------
; DATOS copia_psg: La copia de los catorce registros del PSG de los efectos, y
;   dos bytes mas
;   0x8f8f..0x8f9f  (16 bytes)
DATA_copia_psg:
	defb 000h,000h,000h,000h,000h,000h,010h,03fh,000h,000h,000h,000h,000h,004h,000h,000h	; 8f8f  .......?........

; ----------------------------------------------------------------------
; DATOS control: 0, teclado; 1, mando
;   0x8f9f..0x8fa0  (1 bytes)
DATA_control:
	defb 000h	; 8f9f

; ----------------------------------------------------------------------
; DATOS cuenta_menu: De 0 a 3: las franjas del menu, cada cuatro cuadros
;   0x8fa0..0x8fa1  (1 bytes)
DATA_cuenta_menu:
	defb 000h	; 8fa0

; ----------------------------------------------------------------------
; DATOS cuenta_efectos: De 0 a 3: los efectos, cada cuatro cuadros
;   0x8fa1..0x8fa2  (1 bytes)
DATA_cuenta_efectos:
	defb 001h	; 8fa1

; ----------------------------------------------------------------------
; DATOS clase_pieza: La clase de la pieza que se esta pintando
;   0x8fa2..0x8fa3  (1 bytes)
DATA_clase_pieza:
	defb 000h	; 8fa2

; ----------------------------------------------------------------------
; DATOS listas_efectos: Por donde va el efecto de cada canal: A, B y C
;   0x8fa3..0x8fa9  (6 bytes)
DATA_listas_efectos:
	defw 08fa9h	; 8fa3  -> DATA_silencio
	defw 08fa9h	; 8fa5  -> DATA_silencio
	defw 08fa9h	; 8fa7  -> DATA_silencio

; ----------------------------------------------------------------------
; DATOS silencio: Una lista de efecto vacia
;   0x8fa9..0x8faa  (1 bytes)
DATA_silencio:
	defb 0ffh	; 8fa9

; ----------------------------------------------------------------------
; DATOS busca_ram_vars: La pagina, la ranura y la parte que se estan probando
;   0x8faa..0x8fad  (3 bytes)
DATA_busca_ram_vars:
	defb 000h	; 8faa
	defb 000h	; 8fab
	defb 000h	; 8fac

; ----------------------------------------------------------------------
; DATOS gancho_partida: Lo que suena en la partida: 0x9481, musica; 0x8939,
;   efectos
;   0x8fad..0x8faf  (2 bytes)
DATA_gancho_partida:
	defw 09481h	; 8fad  -> int_musica

; ----------------------------------------------------------------------
; DATOS cancion_vars: Por donde va la cancion y su principio
;   0x8faf..0x8fb3  (4 bytes)
DATA_cancion_vars:
	defw 00000h	; 8faf
	defw 00000h	; 8fb1

; ----------------------------------------------------------------------
; DATOS ritmo_ruidos: El ritmo de los ruidos de 0x9502, que no se usan, y un
;   byte mas
;   0x8fb3..0x8fb5  (2 bytes)
DATA_ritmo_ruidos:
	defb 001h	; 8fb3
	defb 00ah	; 8fb4

; ----------------------------------------------------------------------
; DATOS luz_mayusculas: La luz de mayusculas, que cambia con cada nota del
;   canal A
;   0x8fb5..0x8fb6  (1 bytes)
DATA_luz_mayusculas:
	defb 000h	; 8fb5

; ----------------------------------------------------------------------
; DATOS hundra_vars: Hundra: +0 x, +1 y, +2 y +3 las de antes, +4 paso del
;   salto, +5 en el aire, +6 mira a la derecha, +7 dibujo, +10 quieta, +11
;   dibujo de andar, +12 contador de vueltas, +13 vueltas cayendo a tope, +14
;   se ha dado el golpe, +15 vidas, +16 lo que cayo, +17 tirando, +18 dibujo
;   del gesto
;   0x8fb6..0x8fca  (20 bytes)
DATA_hundra_vars:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fb6  ...................
	defb 000h	; 8fc9

; ----------------------------------------------------------------------
; DATOS envolventes: La copia de las tres envolventes de volumen, diez pasos
;   cada una
;   0x8fca..0x8fe8  (30 bytes)
DATA_envolventes:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fca  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fd4  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fde  ..........

; ----------------------------------------------------------------------
; DATOS casillas: La casilla del mapa, la anterior y la de antes
;   0x8fe8..0x8fee  (6 bytes)
DATA_casillas:
	defw 0344eh	; 8fe8
	defw 00000h	; 8fea
	defw 00000h	; 8fec

; ----------------------------------------------------------------------
; DATOS energia: La energia, 0xE5 a 0x82; si hay dano; y el dano que falta por
;   cobrar
;   0x8fee..0x8ff1  (3 bytes)
DATA_energia:
	defb 0e5h	; 8fee
	defb 000h	; 8fef
	defb 000h	; 8ff0

; ----------------------------------------------------------------------
; DATOS casilla_cosas: La casilla en el mapa de enemigos y objetos
;   0x8ff1..0x8ff3  (2 bytes)
DATA_casilla_cosas:
	defw 00000h	; 8ff1

; ----------------------------------------------------------------------
; DATOS estado: La x de la plataforma, su direccion, hay que tirar, racimos
;   guardados, reliquias, vueltas desarmada y vueltas de invulnerable
;   0x8ff3..0x8ffa  (7 bytes)
DATA_estado:
	defb 000h	; 8ff3
	defb 000h	; 8ff4
	defb 000h	; 8ff5
	defb 000h	; 8ff6
	defb 000h	; 8ff7
	defb 000h	; 8ff8
	defb 000h	; 8ff9

; ----------------------------------------------------------------------
; DATOS cogidos_fin: El final de la lista de abajo
;   0x8ffa..0x8ffc  (2 bytes)
DATA_cogidos_fin:
	defw 08ffch	; 8ffa  -> DATA_cogidos

; ----------------------------------------------------------------------
; DATOS cogidos: Los objetos cogidos: la direccion de su casilla y el byte que
;   tenia. Sitio para veinte
;   0x8ffc..0x9038  (60 bytes)
DATA_cogidos:
	defb 000h,000h,000h	; 8ffc
	defb 000h,000h,000h	; 8fff
	defb 000h,000h,000h	; 9002
	defb 000h,000h,000h	; 9005
	defb 000h,000h,000h	; 9008
	defb 000h,000h,000h	; 900b
	defb 000h,000h,000h	; 900e
	defb 000h,000h,000h	; 9011
	defb 000h,000h,000h	; 9014
	defb 000h,000h,000h	; 9017
	defb 000h,000h,000h	; 901a
	defb 000h,000h,000h	; 901d
	defb 000h,000h,000h	; 9020
	defb 000h,000h,000h	; 9023
	defb 000h,000h,000h	; 9026
	defb 000h,000h,000h	; 9029
	defb 000h,000h,000h	; 902c
	defb 000h,000h,000h	; 902f
	defb 000h,000h,000h	; 9032
	defb 000h,000h,000h	; 9035

; ----------------------------------------------------------------------
; DATOS relleno_9038: Treinta ceros. Nada en el listado apunta aqui
;   0x9038..0x9056  (30 bytes)
DATA_relleno_9038:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9038  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9048  ..............

; ----------------------------------------------------------------------
; DATOS montada: Si va montada en la plataforma, y si hay que soltar el
;   disparo
;   0x9056..0x9058  (2 bytes)
DATA_montada:
	defb 000h	; 9056
	defb 000h	; 9057

; ----------------------------------------------------------------------
; DATOS lineas_hundra: Lineas de Hundra que se dibujan: 40, menos cuando se
;   hunde
;   0x9058..0x9059  (1 bytes)
DATA_lineas_hundra:
	defb 028h	; 9058

; ----------------------------------------------------------------------
; DATOS muneco_vars: Bytes del muneco (120 o 48) y direccion del bufer, para
;   las rutinas de dibujar
;   0x9059..0x905d  (4 bytes)
DATA_muneco_vars:
	defw 00000h	; 9059
	defw 00000h	; 905b

; ----------------------------------------------------------------------
; DATOS canales: Los tres canales de la musica, doce bytes cada uno (ver
;   0x9403)
;   0x905d..0x9081  (36 bytes)
DATA_canales:
	defb 000h,000h,000h,000h,0cah,08fh,000h,008h,000h,000h,000h,000h	; 905d  ............
	defb 000h,000h,000h,000h,0d4h,08fh,002h,009h,000h,000h,000h,000h	; 9069  ............
	defb 000h,000h,000h,000h,0deh,08fh,004h,00ah,000h,000h,000h,000h	; 9075  ............

; ----------------------------------------------------------------------
; DATOS dibujos_izquierda: Los dibujos de Hundra mirando a la izquierda: 0-11
;   anda, 12 y 13 parada, 14-21 tira en el aire, 22-29 tira en el suelo
;   0x9081..0x90bd  (60 bytes)
DATA_dibujos_izquierda:
	defw 04790h,04790h,04882h,04882h,04974h,04974h	; 9081
	defw 04a66h,04a66h,04b58h,04b58h,04c4ah,04c4ah	; 908d
	defw 04d3ch,04e2eh,051f6h,051f6h,051f6h,051f6h	; 9099
	defw 05104h,05104h,05104h,05104h,054cch,054cch	; 90a5
	defw 054cch,054cch,055beh,055beh,055beh,055beh	; 90b1

; ----------------------------------------------------------------------
; DATOS dibujos_derecha: Y mirando a la derecha. El primero es la copia de
;   0x8200, no el de 0x4000
;   0x90bd..0x90f9  (60 bytes)
DATA_dibujos_derecha:
	defw 08200h,08200h,040f2h,040f2h,041e4h,041e4h	; 90bd
	defw 042d6h,042d6h,043c8h,043c8h,044bah,044bah	; 90c9
	defw 045ach,0469eh,04f20h,04f20h,04f20h,04f20h	; 90d5
	defw 05012h,05012h,05012h,05012h,052e8h,052e8h	; 90e1
	defw 052e8h,052e8h,053dah,053dah,053dah,053dah	; 90ed

; ----------------------------------------------------------------------
; DATOS salto: Lo que se suma a la y en cada vuelta del salto: de -6 a 6. Lo
;   usan tambien los peces y los objetos que caen
;   0x90f9..0x9112  (25 bytes)
DATA_salto:
	defb 0fah,0fah,0fbh,0fbh,0fch,0fch,0fdh,0fdh,0feh,0feh,0ffh,0ffh	; 90f9  ............
	defb 000h,001h,001h,002h,002h,003h,003h,004h,004h,005h,005h,006h	; 9105  ............
	defb 006h	; 9111

; ----------------------------------------------------------------------
; DATOS txt_fracaso: "HAS FRACASADO EN TU MISION"
;   0x9112..0x912d  (27 bytes)
DATA_txt_fracaso:
	defb 001h,048h,041h,053h,020h,046h,052h,041h,043h,041h,053h,041h,044h,04fh,020h,045h,04eh,020h,054h,055h,020h,04dh,049h,053h,049h,04fh,0ceh	; 9112  .HAS FRACASADO EN TU MISIO.

; ----------------------------------------------------------------------
; DATOS txt_muerto: "HAS MUERTO"
;   0x912d..0x9138  (11 bytes)
DATA_txt_muerto:
	defb 001h,048h,041h,053h,020h,04dh,055h,045h,052h,054h,0cfh	; 912d  .HAS MUERT.

; ----------------------------------------------------------------------
; DATOS txt_final: El letrero del final, ocho renglones de 32, los dos ultimos
;   en blanco: "Has conseguido acabar con e-xito la prueba a la que fuiste
;   sometida. Tus palabras,por tanto,son consideradas verdaderas. Jorund,rey
;   de los Vikingos es ahora libre."
;   0x9138..0x9239  (257 bytes)
DATA_txt_final:
	defb 002h	; 9138
	defb 020h,020h,048h,061h,073h,020h,063h,06fh,06eh,073h,065h,067h,075h,069h,064h,06fh,020h,061h,063h,061h,062h,061h,072h,020h,063h,06fh,06eh,020h,065h,02dh,020h,020h	; 9139    Has conseguido acabar con e-  
	defb 020h,020h,078h,069h,074h,06fh,020h,06ch,061h,020h,070h,072h,075h,065h,062h,061h,020h,061h,020h,06ch,061h,020h,071h,075h,065h,020h,066h,075h,069h,073h,020h,020h	; 9159    xito la prueba a la que fuis  
	defb 020h,020h,074h,065h,020h,073h,06fh,06dh,065h,074h,069h,064h,061h,02eh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 9179    te sometida.                  
	defb 020h,020h,054h,075h,073h,020h,070h,061h,06ch,061h,062h,072h,061h,073h,02ch,070h,06fh,072h,020h,074h,061h,06eh,074h,06fh,02ch,073h,06fh,06eh,020h,020h,020h,020h	; 9199    Tus palabras,por tanto,son    
	defb 020h,020h,063h,06fh,06eh,073h,069h,064h,065h,072h,061h,064h,061h,073h,020h,076h,065h,072h,064h,061h,064h,065h,072h,061h,073h,02eh,020h,020h,020h,020h,020h,020h	; 91b9    consideradas verdaderas.      
	defb 020h,020h,04ah,06fh,072h,075h,06eh,064h,02ch,072h,065h,079h,020h,064h,065h,020h,06ch,06fh,073h,020h,056h,069h,06bh,069h,06eh,067h,06fh,073h,020h,020h,020h,020h	; 91d9    Jorund,rey de los Vikingos    
	defb 020h,020h,065h,073h,020h,061h,068h,06fh,072h,061h,020h,06ch,069h,062h,072h,065h,02eh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 91f9    es ahora libre.               
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0a0h	; 9219                                 .

; ----------------------------------------------------------------------
; DATOS enemigos: Los tres enemigos, 19 bytes cada uno (ver 0xA604)
;   0x9239..0x9272  (57 bytes)
DATA_enemigos:
	defb 080h,028h,080h,028h,000h,000h,000h,000h,007h,0b0h,000h,000h,000h,001h,000h,000h,000h,000h,000h	; 9239  .(.(...............
	defb 080h,03ch,080h,03ch,000h,000h,000h,000h,047h,0c7h,001h,000h,000h,002h,000h,000h,000h,000h,000h	; 924c  .<.<....G..........
	defb 080h,050h,080h,050h,000h,000h,000h,000h,0c7h,0b3h,000h,000h,000h,003h,000h,000h,000h,000h,000h	; 925f  .P.P...............

; ----------------------------------------------------------------------
; DATOS enemigos_izquierda: Los dibujos de los diez tipos mirando a la
;   izquierda, cuatro por tipo: corridos 0, 2, 4 y 6 pixeles
;   0x9272..0x92c2  (80 bytes)
DATA_enemigos_izquierda:
	defw 056b0h,056b0h,05710h,05710h	; 9272
	defw 05770h,057d0h,05830h,05890h	; 927a
	defw 05a70h,05ad0h,05b30h,05b90h	; 9282
	defw 05bf0h,05c50h,05cb0h,05d10h	; 928a
	defw 05ef0h,05f50h,05fb0h,06010h	; 9292
	defw 06070h,060d0h,06130h,06190h	; 929a
	defw 06370h,063d0h,06430h,06490h	; 92a2
	defw 064f0h,06550h,065b0h,06610h	; 92aa
	defw 067f0h,06850h,068b0h,06910h	; 92b2
	defw 06af0h,06b50h,06bb0h,06c10h	; 92ba

; ----------------------------------------------------------------------
; DATOS enemigos_derecha: Y mirando a la derecha
;   0x92c2..0x9312  (80 bytes)
DATA_enemigos_derecha:
	defw 056b0h,056b0h,05710h,05710h	; 92c2
	defw 058f0h,05950h,059b0h,05a10h	; 92ca
	defw 05a70h,05ad0h,05b30h,05b90h	; 92d2
	defw 05d70h,05dd0h,05e30h,05e90h	; 92da
	defw 05ef0h,05f50h,05fb0h,06010h	; 92e2
	defw 061f0h,06250h,062b0h,06310h	; 92ea
	defw 06370h,063d0h,06430h,06490h	; 92f2
	defw 06670h,066d0h,06730h,06790h	; 92fa
	defw 06970h,069d0h,06a30h,06a90h	; 9302
	defw 06c70h,06cd0h,06d30h,06d90h	; 930a

; ----------------------------------------------------------------------
; DATOS rutinas_enemigos: La rutina de cada tipo
;   0x9312..0x9326  (20 bytes)
DATA_rutinas_enemigos:
	defw 0a98bh	; 9312  -> mueve_plataforma
	defw 0a9c8h	; 9314  -> mueve_pez
	defw 0aa06h	; 9316  -> persigue
	defw 0aacfh	; 9318  -> mueve_mixto
	defw 0aadah	; 931a  -> mueve_4
	defw 0aaddh	; 931c  -> mueve_5
	defw 0aae0h	; 931e  -> mueve_6
	defw 0aae3h	; 9320  -> mueve_7
	defw 0aae9h	; 9322  -> va_y_viene
	defw 0aae6h	; 9324  -> mueve_9

; ----------------------------------------------------------------------
; DATOS dibujos_revienta: Los seis pasos de reventar
;   0x9326..0x9332  (12 bytes)
DATA_dibujos_revienta:
	defw 06df0h,06e50h,06eb0h,06f10h,06f70h,06fd0h	; 9326

; ----------------------------------------------------------------------
; DATOS dibujos_aparece: Los seis pasos de aparecer
;   0x9332..0x933e  (12 bytes)
DATA_dibujos_aparece:
	defw 06fd0h,06f70h,06f10h,06f70h,06fd0h,06f70h	; 9332

; ----------------------------------------------------------------------
; DATOS dibujos_arma: Cuatro direcciones que 0xAD8C apunta y nadie lee: caen
;   en medio de los dibujos de los enemigos
;   0x933e..0x9346  (8 bytes)
DATA_dibujos_arma:
	defw 058cch,058deh,058f0h,05902h	; 933e

; ----------------------------------------------------------------------
; DATOS armas: Las dos armas que vuelan, once bytes cada una (ver 0x9D32)
;   0x9346..0x935c  (22 bytes)
DATA_armas:
	defb 040h,040h,040h,040h,000h,057h,0d4h,001h,000h,000h,000h	; 9346  @@@@.W.....
	defb 048h,048h,048h,048h,000h,057h,0d4h,001h,000h,000h,000h	; 9351  HHHH.W.....

; ----------------------------------------------------------------------
; DATOS onda: La onda de los que van y vienen, 32 pasos
;   0x935c..0x937c  (32 bytes)
DATA_onda:
	defb 0fch,0fch,0fdh,0fdh,0feh,0feh,0ffh,0ffh,000h,000h,001h,001h,002h,002h,003h,003h	; 935c  ................
	defb 004h,004h,003h,003h,002h,002h,001h,001h,000h,000h,0ffh,0ffh,0feh,0feh,0fdh,0fdh	; 936c  ................

; ----------------------------------------------------------------------
; DATOS rutinas_objetos: La rutina de cada objeto
;   0x937c..0x938c  (16 bytes)
DATA_rutinas_objetos:
	defw 0abc3h	; 937c  -> coge_calavera
	defw 0abcbh	; 937e  -> coge_energia
	defw 0abd6h	; 9380  -> coge_hacha
	defw 0abdeh	; 9382  -> coge_racimo
	defw 0abe8h	; 9384  -> coge_llave_2
	defw 0abf3h	; 9386  -> coge_llave_1
	defw 0abfbh	; 9388  -> coge_reliquia
	defw 0ac09h	; 938a  -> coge_corazon_roto

; ----------------------------------------------------------------------
; DATOS escudo_1: Los atributos de la calavera del panel mientras se es
;   invulnerable, 3 x 3
;   0x938c..0x9395  (9 bytes)
DATA_escudo_1:
	defb 003h,002h,003h	; 938c
	defb 002h,002h,002h	; 938f
	defb 042h,042h,042h	; 9392

; ----------------------------------------------------------------------
; DATOS escudo_2: Y los normales; en las vueltas pares se ponen estos
;   0x9395..0x939e  (9 bytes)
DATA_escudo_2:
	defb 006h,007h,006h	; 9395
	defb 007h,007h,007h	; 9398
	defb 047h,047h,047h	; 939b

; ----------------------------------------------------------------------
; DATOS reliquia_encendida: Los atributos de una reliquia cogida, 3 x 3
;   0x939e..0x93a7  (9 bytes)
DATA_reliquia_encendida:
	defb 006h,005h,047h	; 939e
	defb 005h,045h,047h	; 93a1
	defb 006h,005h,047h	; 93a4

; ----------------------------------------------------------------------
; DATOS reliquia_apagada: Y de una que falta: azul sobre negro
;   0x93a7..0x93b0  (9 bytes)
DATA_reliquia_apagada:
	defb 001h,001h,001h	; 93a7
	defb 001h,001h,001h	; 93aa
	defb 001h,001h,001h	; 93ad

; ----------------------------------------------------------------------
; DATOS txt_pulsa: " Pulsa "
;   0x93b0..0x93b8  (8 bytes)
DATA_txt_pulsa:
	defb 003h,020h,050h,075h,06ch,073h,061h,0a0h	; 93b0  . Pulsa.

; ----------------------------------------------------------------------
; DATOS txt_stop: "STOP "
;   0x93b8..0x93be  (6 bytes)
DATA_txt_stop:
	defb 004h,053h,054h,04fh,050h,0a0h	; 93b8

; ----------------------------------------------------------------------
; DATOS txt_shift: "SHIFT"
;   0x93be..0x93c4  (6 bytes)
DATA_txt_shift:
	defb 004h,053h,048h,049h,046h,0d4h	; 93be

; ----------------------------------------------------------------------
; DATOS txt_continuar: " para continuar "
;   0x93c4..0x93d5  (17 bytes)
DATA_txt_continuar:
	defb 003h,020h,070h,061h,072h,061h,020h,063h,06fh,06eh,074h,069h,06eh,075h,061h,072h,0a0h	; 93c4  . para continuar.

; ----------------------------------------------------------------------
; DATOS txt_abortar: " para abortar   "
;   0x93d5..0x93e6  (17 bytes)
DATA_txt_abortar:
	defb 003h,020h,070h,061h,072h,061h,020h,061h,062h,06fh,072h,074h,061h,072h,020h,020h,0a0h	; 93d5  . para abortar  .

; ----------------------------------------------------------------------
; DATOS txt_blanco: 28 espacios
;   0x93e6..0x9403  (29 bytes)
DATA_txt_blanco:
	defb 003h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0a0h	; 93e6  .                           .

; ======================================================================
; CODIGO 0x9403..0x9dde  (2523 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== MUSICA =====
; La cancion (0xADD4) es una lista de pasos: tres punteros, uno por canal, y otro a las envolventes de volumen. 0xFFFF: vuelta a empezar.
; Cada nota son tres bytes: cuadros que dura y periodo. 0xFF acaba el paso, a la vez en los tres canales. Un canal son doce bytes en 0x905D:
; +0 cuadro de la nota, +1 cuadros que quedan, +2 por donde va, +4 envolvente, +6 registro del tono, +7 registro del volumen.
; ----------------------------------------------------------------------
empieza_musica:		; Empieza la musica desde el principio
	ld hl,0add4h		;9403   ; son los datos de cancion
	di			;9406
	ld (08fb1h),hl		;9407   ; el principio de la cancion
musica_vuelve:
	ld (08fafh),hl		;940a   ; por donde va la cancion
musica_paso:		; Prepara el paso de la cancion que senala 0x8FAF
	ld hl,(08fafh)		;940d   ; por donde va la cancion
	ld iy,0905dh		;9410   ; son los datos de canales
	ld b,003h		;9414   ; tres canales
paso_canal:
	ld (iy+000h),000h		;9416   ; el cuadro de la nota
	ld (iy+001h),000h		;941a   ; los cuadros que quedan
	ld (iy+008h),000h		;941e   ; hay lista de ruidos
	ld e,(hl)			;9422
	inc hl			;9423
	ld d,(hl)			;9424
	inc hl			;9425
	ld a,e			;9426   ; 0xFFFF si los dos son 0xFF
	and d			;9427
	cp 0ffh		;9428   ; 0xFFFF: se acabo la lista
	jr nz,paso_apunta		;942a
	ld hl,(08fb1h)		;942c   ; vuelta al principio
	jr musica_vuelve		;942f
paso_apunta:
	ld (iy+002h),e		;9431   ; por donde va, byte bajo
	ld (iy+003h),d		;9434   ; por donde va, byte alto
	ld de,0000ch		;9437   ; doce bytes por canal
	add iy,de		;943a
	djnz paso_canal		;943c
	ld e,(hl)			;943e   ; detras de los tres canales, las envolventes
	inc hl			;943f
	ld d,(hl)			;9440
	inc hl			;9441
	ld (08fafh),hl		;9442   ; por donde va la cancion
	ld hl,08fcah		;9445   ; son los datos de envolventes
	ex de,hl			;9448
	ld bc,0001eh		;9449   ; tres de diez bytes, a 0x8FCA
	ldir		;944c
	ld a,028h		;944e   ; el codigo de jr z: deshace un parche que en esta cinta no hace nadie
	di			;9450
	ld (toca_sin_nota),a		;9451
	ld a,007h		;9454   ; el mezclador: los tres tonos y ningun ruido
	ld c,0b8h		;9456
	call escribe_psg		;9458   ; registro 7 = 0xB8
	ld a,006h		;945b   ; registro 6, el periodo del ruido
	ld c,01fh		;945d
	call escribe_psg		;945f   ; registro 6 = 31
	ld a,008h		;9462   ; los tres volumenes, a cero
	call calla		;9464
	ld a,009h		;9467   ; registro 9
	call calla		;9469
	ld a,00ah		;946c   ; registro 10
	call calla		;946e
musica_ei:		; Este ei se cambia por un nop mientras la llamada sale de dentro de la interrupcion
	ei			;9471
	ret			;9472
calla:
	ld c,000h		;9473
	jp escribe_psg		;9475
nota_donde:		; HL = por donde va el canal; Z si no tiene nada
	ld l,(iy+002h)		;9478   ; por donde va, byte bajo
	ld h,(iy+003h)		;947b   ; por donde va, byte alto
	ld a,h			;947e
	or l			;947f
	ret			;9480
int_musica:		; Interrupcion de la musica
	push af			;9481
	push bc			;9482
	push de			;9483
	push hl			;9484
	push ix		;9485
	push iy		;9487
	in a,(099h)		;9489   ; el estado del VDP: solo en el fin de cuadro
	and a			;948b
	call m,toca		;948c
	pop iy		;948f
	pop ix		;9491
	pop hl			;9493
	pop de			;9494
	pop bc			;9495
	pop af			;9496
	ei			;9497
	ret			;9498
toca:		; Un cuadro de musica
	ld iy,0905dh		;9499   ; son los datos de canales
	ld b,003h		;949d   ; tres canales; el B = 3 es el canal A
toca_canal:
	push bc			;949f
	call nota_donde		;94a0
toca_sin_nota:
	jr z,toca_ruidos		;94a3
	ld a,(iy+001h)		;94a5   ; los cuadros que quedan
	or a			;94a8
	jr z,toca_nota		;94a9
	dec (iy+001h)		;94ab   ; sigue la misma nota
	jr toca_volumen		;94ae
toca_nota:		; Una nota nueva: su duracion y su periodo
	ld a,(hl)			;94b0
	dec a			;94b1   ; en el ultimo cuadro ya esta en cero
	ld (iy+001h),a		;94b2   ; los cuadros que quedan
	ld (iy+000h),0ffh		;94b5   ; la envolvente, desde el principio: 0xFF pasa a 0 mas abajo
	inc hl			;94b9
	ld d,(iy+006h)		;94ba   ; el registro del tono
	call pon_periodo		;94bd
	ld a,(hl)			;94c0
	cp 0ffh		;94c1   ; detras hay un 0xFF: esta era la ultima, que no llega a sonar, y empieza el paso siguiente
	jr nz,toca_apunta		;94c3
	pop bc			;94c5
	xor a			;94c6   ; sin ei: estamos dentro de la interrupcion
	ld (musica_ei),a		;94c7
	call musica_paso		;94ca   ; los tres canales pasan al paso siguiente
	ld a,0fbh		;94cd   ; y el ei, otra vez en su sitio
	ld (musica_ei),a		;94cf
	ret			;94d2
toca_apunta:
	ld (iy+002h),l		;94d3   ; por donde va, byte bajo
	ld (iy+003h),h		;94d6   ; por donde va, byte alto
	pop bc			;94d9
	push bc			;94da
	ld a,b			;94db
	cp 003h		;94dc   ; cada nota del canal A
	jp nz,toca_volumen		;94de
	ld a,(08fb5h)		;94e1   ; la luz de mayusculas
	xor 001h		;94e4   ; enciende o apaga la luz de mayusculas del teclado
	ld (08fb5h),a		;94e6   ; la luz de mayusculas
	call 00132h		;94e9   ; BIOS CHGCAP - Alternates the CAPS lamp status | BIOS CHGCAP
toca_volumen:
	ld a,(iy+000h)		;94ec   ; el cuadro de la nota
	cp 009h		;94ef   ; la envolvente son diez pasos; se queda en el ultimo
	jr z,toca_pon_volumen		;94f1
	inc (iy+000h)		;94f3   ; el cuadro de la nota
toca_pon_volumen:
	call mira_volumen		;94f6
toca_sigue:
	ld de,0000ch		;94f9
	add iy,de		;94fc
	pop bc			;94fe
	djnz toca_canal		;94ff
	ret			;9501
toca_ruidos:		; Un canal sin musica: tocaria una lista de ruidos, con los mismos dos bytes por paso que 0x8939. Solo se entra con un canal a cero
	ld a,(iy+008h)		;9502   ; hay lista de ruidos
	or a			;9505   ; IX+8 no lo pone nadie: no hay lista
	jr z,toca_sigue		;9506
	ld a,(iy+009h)		;9508   ; cuadros hasta el ruido siguiente
	or a			;950b
	jr z,ruidos_paso		;950c
	dec (iy+009h)		;950e   ; cuadros hasta el ruido siguiente
	jr toca_sigue		;9511
ruidos_paso:
	ld a,(08fb3h)		;9513   ; el ritmo de los ruidos
	ld (iy+009h),a		;9516   ; cuadros hasta el ruido siguiente
	ld l,(iy+00ah)		;9519   ; la lista de ruidos, byte bajo
	ld h,(iy+00bh)		;951c   ; la lista de ruidos, byte alto
	ld a,(hl)			;951f
	cp 0ffh		;9520   ; 0xFF: se acabo
	jr nz,ruidos_mezcla		;9522
	ld (iy+008h),000h		;9524   ; hay lista de ruidos
	ld c,000h		;9528
	jr ruidos_volumen		;952a
ruidos_mezcla:
	ld d,a			;952c
	bit 2,d		;952d
	jr z,ruidos_sin_ruido		;952f   ; con el bit 2, ruido en el canal C
	ld c,0a8h		;9531
	jr ruidos_tono		;9533
ruidos_sin_ruido:
	ld c,0b8h		;9535
ruidos_tono:
	ld a,007h		;9537
	call escribe_psg		;9539   ; registro 7
	inc hl			;953c
	ld c,(hl)			;953d
	inc hl			;953e
	ld (iy+00ah),l		;953f   ; la lista de ruidos, byte bajo
	ld (iy+00bh),h		;9542   ; la lista de ruidos, byte alto
	ld a,(iy+006h)		;9545   ; el registro del tono
	push af			;9548
	call escribe_psg		;9549   ; el byte bajo del periodo
	ld a,d			;954c
	and 003h		;954d   ; los bits altos del periodo
	ld c,a			;954f
	pop af			;9550
	inc a			;9551
	call escribe_psg		;9552   ; el alto
	ld c,d			;9555
	srl c		;9556   ; el volumen
	srl c		;9558
	srl c		;955a
	srl c		;955c
ruidos_volumen:
	call escribe_volumen		;955e
	jr toca_sigue		;9561
pon_periodo:		; Los dos registros del periodo de un canal
	ld a,d			;9563
	ld c,(hl)			;9564
	inc hl			;9565
	call escribe_psg		;9566   ; el byte bajo
	ld a,d			;9569
	inc a			;956a
	ld c,(hl)			;956b
	inc hl			;956c
	jr escribe_psg		;956d   ; y el alto
mira_volumen:		; C = el volumen de la envolvente, o 0 si la nota es un silencio (periodo 0)
	ld c,000h		;956f
	dec hl			;9571   ; el periodo de la nota que suena
	ld a,(hl)			;9572
	dec hl			;9573
	or (hl)			;9574   ; los dos bytes a cero: silencio
	jr z,escribe_volumen		;9575
	ld e,(iy+000h)		;9577   ; el cuadro de la nota
	ld d,000h		;957a
	ld l,(iy+004h)		;957c   ; la envolvente, byte bajo
	ld h,(iy+005h)		;957f   ; la envolvente, byte alto
	add hl,de			;9582
	ld c,(hl)			;9583   ; el volumen de ese cuadro
escribe_volumen:
	ld a,(iy+007h)		;9584   ; el registro del volumen
escribe_psg:		; Registro A, valor C
	ld e,c			;9587
	call 00093h		;9588   ; BIOS WRTPSG - Writes data to PSG-register | BIOS WRTPSG, que acaba con las interrupciones puestas
	di			;958b
	ret			;958c

; ----------------------------------------------------------------------
; ===== LA PARTIDA =====
; ----------------------------------------------------------------------
principio:		; Primero la RAM y las tablas; luego el menu y la partida
	call pon_ram		;958d   ; a partir de aqui la BIOS es una copia en RAM
	ld hl,07030h		;9590   ; los cuatro dibujos del arma, de 8 x 8
	ld de,07800h		;9593   ; 0x3800, los dibujos de los sprites
	ld b,020h		;9596
	ld a,e			;9598
	out (099h),a		;9599   ; VDP: el byte bajo de la direccion
	ld a,d			;959b
	out (099h),a		;959c   ; VDP: el byte alto
principio_arma:
	ld a,(hl)			;959e
	inc hl			;959f
	out (098h),a		;95a0
	djnz principio_arma		;95a2
	ld b,008h		;95a4   ; y el quinto, vacio, para esconderla
principio_vacio:
	xor a			;95a6
	out (098h),a		;95a7
	nop			;95a9
	djnz principio_vacio		;95aa
	ld ix,03200h		;95ac   ; las 55 direcciones de las piezas vienen restadas
	ld bc,06003h		;95b0   ; 0x6003 mas: donde estan de verdad
	ld e,037h		;95b3
principio_piezas:
	ld l,(ix+000h)		;95b5
	ld h,(ix+001h)		;95b8
	add hl,bc			;95bb   ; la direccion de verdad
	ld (ix+000h),l		;95bc
	ld (ix+001h),h		;95bf
	inc ix		;95c2
	inc ix		;95c4
	dec e			;95c6   ; 55 piezas
	jp nz,principio_piezas		;95c7
	call empieza_musica		;95ca
	ld hl,int_musica		;95cd   ; la musica
	ld (08fadh),hl		;95d0   ; lo que suena en la partida: musica o efectos
	ld (08384h),hl		;95d3   ; el gancho de la interrupcion
	call pon_im2		;95d6
	ld hl,0dd18h		;95d9   ; el primer dibujo de Hundra, otra vez y en otro sitio: el de 0x4000 lo ha pisado la prueba de RAM (0x8A65)
	ld de,08200h		;95dc   ; la copia del primer dibujo
	ld bc,000f2h		;95df   ; 242 bytes
	ldir		;95e2
	call espera_tecla		;95e4   ; la pantalla de carga sigue puesta hasta que se pulse algo
	call menu		;95e7
	ld hl,08939h		;95ea   ; en la partida se empieza con los efectos, sin musica
	ld (08fadh),hl		;95ed   ; lo que suena en la partida: musica o efectos
	jp partida		;95f0
otra_partida:		; Vuelta al menu
	call menu		;95f3
partida:		; Empieza una partida
	ld sp,0f37fh		;95f6
	ld hl,(08fadh)		;95f9   ; lo que suena en la partida: musica o efectos
	ld (08384h),hl		;95fc   ; el gancho de la interrupcion
	call borra_pantalla		;95ff   ; limpia la pantalla
	ld ix,09346h		;9602   ; el arma 1
	ld (ix+007h),000h		;9606   ; en el aire
	ld ix,09351h		;960a   ; el arma 2
	ld (ix+007h),000h		;960e   ; en el aire
	ld ix,08fb6h		;9612   ; la x de Hundra
	ld (ix+00fh),004h		;9616   ; cuatro vidas, sin contar la que se juega
	ld a,0e5h		;961a   ; la energia, llena: 0xE5; se acaba en 0x82
	ld (08feeh),a		;961c   ; la energia
	xor a			;961f
	ld (08ff0h),a		;9620   ; el dano que queda por cobrar
	ld (08fefh),a		;9623   ; hay dano
	xor a			;9626
	ld (08ff6h),a		;9627   ; los racimos guardados
	ld (08ff9h),a		;962a   ; vueltas de invulnerable
	ld (08ff5h),a		;962d   ; hay que tirar
	ld (08ff8h),a		;9630   ; vueltas desarmada
	ld (08ff7h),a		;9633   ; las reliquias
	ld a,062h		;9636   ; 0x62, que es "pared": cierra las dos puertas, que en la cinta vienen abiertas
	ld (07c8fh),a		;9638   ; la segunda puerta
	ld (0753ah),a		;963b   ; la primera puerta
	call pon_panel		;963e
	call pon_vidas		;9641
	call llena_barra		;9644
	ld a,001h		;9647   ; las tres reliquias del panel, apagadas
	and a			;9649   ; sin acarreo: apagada
	call pinta_reliquia		;964a
	ld a,002h		;964d
	and a			;964f   ; sin acarreo: apagada
	call pinta_reliquia		;9650
	ld a,003h		;9653
	and a			;9655   ; sin acarreo: apagada
	call pinta_reliquia		;9656
	ld hl,0344eh		;9659   ; fila 6, columna 0
	ld (08fe8h),hl		;965c   ; la casilla del mapa
	ld hl,036ceh		;965f   ; su casilla en el mapa de enemigos y objetos, 0x280 mas alla
	ld (08ff1h),hl		;9662   ; la casilla del mapa de enemigos y objetos
	call pon_tablas		;9665
	call pinta_habitacion		;9668
	call apaga_escudo		;966b   ; la calavera del panel, con su color normal
	call limpia_enemigos		;966e
	ld a,0e0h		;9671   ; la pantalla, a la vista, con sprites de 8 x 8
	out (099h),a		;9673   ; VDP: el valor de un registro
	ld a,081h		;9675
	out (099h),a		;9677   ; registro 1 del VDP
	ld (ix+000h),010h		;9679   ; empieza en el borde de la izquierda
	ld (ix+001h),040h		;967d   ; la y
	ld (ix+002h),010h		;9681   ; la x de antes
	ld (ix+003h),040h		;9685   ; la y de antes
	xor a			;9689
	ld (ix+00bh),a		;968a   ; el dibujo de andar
	ld (ix+007h),a		;968d   ; el dibujo
	ld (ix+004h),a		;9690   ; el paso del salto
	ld (ix+00dh),a		;9693   ; vueltas cayendo a tope
	ld (ix+00eh),a		;9696   ; ha caido de muy alto
	ld (ix+011h),a		;9699   ; tirando
	ld (ix+012h),a		;969c   ; el dibujo del gesto
	inc a			;969f   ; a uno: en el aire y mirando a la derecha
	ld (ix+005h),a		;96a0   ; en el aire
	ld (ix+006h),a		;96a3   ; mira a la derecha
	ld hl,00078h		;96a6   ; cuarenta lineas de tres bytes
	ld (09059h),hl		;96a9   ; bytes del muneco
	ld hl,0d744h		;96ac   ; el fondo de debajo de Hundra
	ld (0905bh),hl		;96af   ; el bufer
	di			;96b2   ; que no entre una interrupcion: la pila va a estar en una tabla
	call guarda_fondo		;96b3
	ei			;96b6   ; la pila, otra vez en su sitio
	call devuelve_objetos		;96b7   ; los objetos de la partida anterior, a su sitio
	call pone_objeto		;96ba
	call borra_enemigos		;96bd
	call pone_enemigos		;96c0
entrada:		; Entra sola andando hasta la x 0x84, sin mirar las teclas
	ld a,(ix+000h)		;96c3   ; la x
	cp 084h		;96c6
	jp z,bucle		;96c8
	add a,004h		;96cb
	ld (ix+000h),a		;96cd   ; la x
	call vuelta		;96d0
	jp entrada		;96d3
bucle:		; Una vuelta del juego con el mando
	ld a,(08f9fh)		;96d6   ; el control: 0 teclado, 1 mando
	and a			;96d9
	jp z,bucle_teclado		;96da   ; con el teclado, por el otro lado
	inc (ix+00ch)		;96dd   ; el contador de vueltas
	ld (ix+00ah),001h		;96e0   ; si nadie dice lo contrario, quieta
	ld a,(ix+00bh)		;96e4   ; el dibujo de andar
	ld (ix+007h),a		;96e7   ; el dibujo
	ld a,(09057h)		;96ea   ; hay que soltar el boton antes de volver a tirar
	and a			;96ed
	jp z,bucle_tira		;96ee   ; salta si es cero: hay que soltar el disparo
	ld a,001h		;96f1   ; el boton del mando 1
	call 000d8h		;96f3   ; BIOS GTTRIG - Returns current trigger status | BIOS GTTRIG
	inc a			;96f6
	jp z,bucle_mando		;96f7
	xor a			;96fa
	ld (09057h),a		;96fb   ; hay que soltar el disparo
bucle_tira:
	ld a,001h		;96fe
	call 000d8h		;9700   ; BIOS GTTRIG - Returns current trigger status | BIOS GTTRIG
	inc a			;9703
	jp nz,bucle_mando		;9704   ; sin pulsar
	ld a,(08ff8h)		;9707   ; desarmada, no tira
	and a			;970a
	jp nz,bucle_mando		;970b   ; salta si no es cero: vueltas desarmada
	ld a,(ix+011h)		;970e   ; ya esta tirando
	and a			;9711
	jp nz,bucle_mando		;9712   ; salta si no es cero: tirando
	ld a,(0934dh)		;9715   ; el arma 1, en el aire
	ld b,a			;9718
	ld a,(09358h)		;9719   ; el arma 2, en el aire
	add a,b			;971c   ; las dos sumadas
	cp 002h		;971d   ; las dos armas por el aire: no hay mas
	jp z,bucle_mando		;971f
	ld (ix+011h),001h		;9722   ; empieza el gesto, desde su primer dibujo
	ld (ix+012h),00eh		;9726   ; el dibujo 14, el primero de tirar
	ld hl,0d38eh		;972a   ; el ruido de tirar, por el canal A
	ld (08fa3h),hl		;972d   ; la lista del canal A
bucle_mando:
	ld a,001h		;9730
	call 000d5h		;9732   ; BIOS GTSTCK - Returns the joystick status | BIOS GTSTCK: 1 arriba y, en el sentido del reloj, hasta 8
	cp 001h		;9735   ; arriba: salta
	push af			;9737
	call z,salta		;9738
	pop af			;973b
	cp 002h		;973c   ; arriba y derecha: salta
	push af			;973e
	call z,salta		;973f
	pop af			;9742
	cp 008h		;9743   ; arriba e izquierda: salta
	push af			;9745
	call z,salta		;9746
	pop af			;9749
	cp 002h		;974a   ; los tres de la derecha
	push af			;974c
	call z,anda_derecha		;974d
	pop af			;9750
	cp 003h		;9751
	push af			;9753
	call z,anda_derecha		;9754
	pop af			;9757
	cp 004h		;9758
	push af			;975a
	call z,anda_derecha		;975b
	pop af			;975e
	cp 006h		;975f   ; 6, 7 u 8: a la izquierda. El 5, abajo, no hace nada
	call nc,anda_izquierda		;9761   ; seis o mas
	ld a,(08eeeh)		;9764   ; la tecla de la musica
	call tecla		;9767
	call nc,cambia_musica		;976a
	ld a,(08eedh)		;976d   ; la tecla de la pausa
	call tecla		;9770
	call nc,pausa		;9773
	ld a,(ix+00ah)		;9776   ; quieta
	and a			;9779
	jp nz,quieta		;977a   ; no ha pulsado nada
	call vuelta		;977d
	jp bucle		;9780
bucle_teclado:		; Una vuelta del juego con el teclado
	inc (ix+00ch)		;9783   ; el contador de vueltas
	ld (ix+00ah),001h		;9786   ; quieta
	ld a,(ix+00bh)		;978a   ; el dibujo de andar
	ld (ix+007h),a		;978d   ; el dibujo
	ld a,(09057h)		;9790   ; hay que soltar la tecla antes de volver a tirar
	and a			;9793
	jp z,teclado_tira		;9794   ; salta si es cero: hay que soltar el disparo
	ld a,(08eech)		;9797   ; la tecla de disparo
	call tecla		;979a
	jp nc,teclado_mueve		;979d
	xor a			;97a0
	ld (09057h),a		;97a1   ; hay que soltar el disparo
teclado_tira:
	ld a,(08eech)		;97a4   ; la tecla de disparo
	call tecla		;97a7
	jp c,teclado_mueve		;97aa   ; sin pulsar
	ld a,(08ff8h)		;97ad   ; desarmada, no tira
	and a			;97b0
	jp nz,teclado_mueve		;97b1   ; salta si no es cero: vueltas desarmada
	ld a,(ix+011h)		;97b4   ; tirando
	and a			;97b7
	jp nz,teclado_mueve		;97b8   ; salta si no es cero: tirando
	ld a,(0934dh)		;97bb   ; el arma 1, en el aire
	ld b,a			;97be
	ld a,(09358h)		;97bf   ; el arma 2, en el aire
	add a,b			;97c2
	cp 002h		;97c3   ; las dos armas por el aire
	jp z,teclado_mueve		;97c5
	ld (ix+011h),001h		;97c8   ; empieza el gesto
	ld (ix+012h),00eh		;97cc   ; el dibujo del gesto
	ld hl,0d38eh		;97d0   ; el ruido de tirar, por el canal A
	ld (08fa3h),hl		;97d3   ; la lista del canal A
teclado_mueve:
	ld a,(08eebh)		;97d6   ; la tecla de saltar
	call tecla		;97d9
	call nc,salta		;97dc   ; a saltar
	ld a,(08eeah)		;97df   ; la tecla de la derecha
	call tecla		;97e2
	call nc,anda_derecha		;97e5   ; a la derecha
	ld a,(08ee9h)		;97e8   ; la tecla de la izquierda
	call tecla		;97eb
	call nc,anda_izquierda		;97ee   ; a la izquierda
	ld a,(08eeeh)		;97f1   ; la tecla de la musica
	call tecla		;97f4
	call nc,cambia_musica		;97f7   ; musica o efectos
	ld a,(08eedh)		;97fa   ; la tecla de la pausa
	call tecla		;97fd
	call nc,pausa		;9800   ; a la pausa
	ld a,(ix+00ah)		;9803   ; quieta
	and a			;9806
	jp nz,quieta		;9807   ; no ha pulsado nada
	call vuelta		;980a
	jp bucle		;980d
pausa:		; Pausa: SHIFT sigue y STOP deja la partida
	call quita_armas		;9810
	ld de,093e6h		;9813   ; una linea en blanco por arriba
	ld bc,00206h		;9816   ; fila 6, columna 2
	call escribe		;9819
	ld de,093b0h		;981c   ; "Pulsa"
	ld bc,00207h		;981f   ; fila 7, columna 2
	call escribe		;9822
	ld de,093b8h		;9825   ; "STOP"
	ld bc,00907h		;9828   ; fila 7, columna 9
	call escribe		;982b
	ld de,093d5h		;982e   ; "para abortar"
	ld bc,00e07h		;9831   ; fila 7, columna 14
	call escribe		;9834
	ld de,093e6h		;9837   ; y otra por abajo
	ld bc,00209h		;983a   ; fila 9, columna 2
	call escribe		;983d
	ld de,093b0h		;9840   ; "Pulsa"
	ld bc,00208h		;9843   ; fila 8, columna 2
	call escribe		;9846
	ld de,093beh		;9849   ; "SHIFT"
	ld bc,00908h		;984c   ; fila 8, columna 9
	call escribe		;984f
	ld de,093c4h		;9852   ; "para continuar"
	ld bc,00e08h		;9855   ; fila 8, columna 14
	call escribe		;9858
	call suelta_teclas		;985b
pausa_mira:
	ld a,03ch		;985e   ; fila 7, bit 4: STOP
	call tecla		;9860
	jp nc,pausa_abandona		;9863
	ld a,030h		;9866   ; fila 6, bit 0: SHIFT
	call tecla		;9868
	jp c,pausa_mira		;986b
	jp manda_habitacion		;986e   ; la habitacion entera otra vez, para borrar los letreros
pausa_abandona:
	pop hl			;9871   ; fuera la direccion de vuelta: no se vuelve a la partida
	call guarda_panel		;9872
	jp otra_partida		;9875
cambia_musica:		; Musica o efectos: las dos cosas a la vez no pueden ser
	ld hl,(08fadh)		;9878   ; lo que suena en la partida: musica o efectos
	ld de,08939h		;987b   ; lo que suena ahora
	and a			;987e
	sbc hl,de		;987f
	jp z,cambia_a_musica		;9881
	ld hl,08939h		;9884   ; pasa a los efectos
	ld (08fadh),hl		;9887   ; lo que suena en la partida: musica o efectos
	ld (08384h),hl		;988a   ; el gancho de la interrupcion
	ld a,001h		;988d   ; apaga la luz de mayusculas
	call 00132h		;988f   ; BIOS CHGCAP - Alternates the CAPS lamp status
	ld hl,08fa9h		;9892   ; un 0xFF: los tres canales, callados
	ld (08fa3h),hl		;9895   ; la lista del canal A
	ld (08fa5h),hl		;9898   ; la lista del canal B
	ld (08fa7h),hl		;989b   ; la lista del canal C
	jp cambia_suelta		;989e
cambia_a_musica:
	call empieza_musica		;98a1
	ld hl,int_musica		;98a4   ; la musica
	ld (08fadh),hl		;98a7   ; lo que suena en la partida: musica o efectos
	ld (08384h),hl		;98aa   ; el gancho de la interrupcion
cambia_suelta:
	ld a,(08eeeh)		;98ad   ; la tecla de la musica
	call tecla		;98b0
	jp nc,cambia_suelta		;98b3
	ret			;98b6
quieta:		; Nadie ha pulsado nada: Hundra, parada
	ld a,(ix+005h)		;98b7   ; en el aire
	and a			;98ba   ; en el aire se queda con el dibujo que lleve
	jp nz,quieta_pinta		;98bb   ; salta si no es cero: en el aire
	ld (ix+00bh),000h		;98be   ; el dibujo de andar
	ld a,(ix+00ch)		;98c2   ; el contador de vueltas
	and 07fh		;98c5   ; de cada 128 vueltas, 20 con un dibujo y el resto con otro
	cp 014h		;98c7
	jp c,quieta_otro		;98c9
	ld (ix+007h),00ch		;98cc   ; el dibujo
	call vuelta		;98d0
	jp bucle		;98d3
quieta_otro:
	ld (ix+007h),00dh		;98d6   ; el dibujo
quieta_pinta:
	call vuelta		;98da
	jp bucle		;98dd
salta:		; Empieza un salto, si no hay pared justo encima
	ld a,(ix+001h)		;98e0   ; la y
	sub 004h		;98e3   ; la casilla de encima de la cabeza
	and 0f8h		;98e5   ; fuera los tres bits bajos: la fila de casillas por ocho
	ld l,a			;98e7
	ld h,000h		;98e8
	add hl,hl			;98ea   ; por cuatro mas: 32 casillas por fila
	add hl,hl			;98eb
	ld de,0db40h		;98ec   ; el mapa de clases
	add hl,de			;98ef
	ld a,(ix+000h)		;98f0   ; la x
	add a,005h		;98f3   ; la columna del cuerpo
	srl a		;98f5   ; entre ocho: la columna de casillas
	srl a		;98f7
	srl a		;98f9
	add a,l			;98fb
	ld l,a			;98fc
	ld a,(hl)			;98fd
	cp 003h		;98fe   ; 3: pared
	ret z			;9900   ; hay pared: no salta
	ld (ix+005h),001h		;9901   ; en el aire
	xor a			;9905   ; los dibujos, desde el primero
	ld (ix+007h),a		;9906   ; el dibujo
	ld (ix+00bh),a		;9909   ; el dibujo de andar
	ld (ix+00ah),a		;990c   ; quieta
	ret			;990f
cae_o_sube:		; Suma a la y el paso del salto: primero sube, luego baja cada vez mas deprisa
	ld a,(ix+005h)		;9910   ; en el aire
	and a			;9913
	ret z			;9914   ; vuelve si es cero: en el aire
	ld a,(ix+004h)		;9915   ; el paso del salto
	cp 018h		;9918   ; ya cae a lo mas que se cae
	jp nz,paso_salto		;991a
	dec a			;991d
	inc (ix+00dh)		;991e   ; cuenta las vueltas cayendo asi
paso_salto:
	inc a			;9921
	ld (ix+004h),a		;9922   ; el paso del salto
	ld c,a			;9925
	ld b,000h		;9926
	ld hl,090f9h		;9928   ; -6 al empezar, 0 a la mitad y 6 al final
	add hl,bc			;992b
	ld a,(hl)			;992c
	add a,(ix+001h)		;992d   ; la y
	ld (ix+001h),a		;9930   ; la y
	ret			;9933
anda_derecha:
	ld (ix+00ah),001h		;9934   ; quieta
	ld a,(08ee9h)		;9938   ; la tecla de la izquierda
	call tecla		;993b   ; las dos a la vez: nada
	ret nc			;993e
	ld a,(ix+005h)		;993f   ; en el aire
	and a			;9942
	jp z,anda_derecha_dibujo		;9943   ; en el aire no mueve las piernas
	ld (ix+007h),000h		;9946   ; el dibujo
	ld (ix+00bh),000h		;994a   ; el dibujo de andar
	jp anda_derecha_mueve		;994e
anda_derecha_dibujo:
	ld a,(ix+007h)		;9951   ; el dibujo
	inc a			;9954
	cp 00ch		;9955   ; doce dibujos
	jp nz,anda_derecha_pie		;9957
	xor a			;995a
	call pisoton		;995b   ; un pisoton cada media zancada
anda_derecha_pie:
	ld (ix+007h),a		;995e   ; el dibujo
	ld (ix+00bh),a		;9961   ; el dibujo de andar
	ld a,(ix+007h)		;9964   ; el dibujo
	cp 006h		;9967   ; y otro a la mitad
	call z,pisoton		;9969
anda_derecha_mueve:
	ld a,(ix+006h)		;996c   ; mira a la derecha
	and a			;996f
	jp z,anda_derecha_fin		;9970   ; si miraba al otro lado, esta vuelta solo se gira
	ld a,(ix+000h)		;9973   ; la x
	add a,004h		;9976   ; cuatro pixeles
	ld (ix+000h),a		;9978   ; la x
anda_derecha_fin:
	ld (ix+006h),001h		;997b   ; mira a la derecha
	ld (ix+00ah),000h		;997f   ; quieta
	ret			;9983
anda_izquierda:
	ld (ix+00ah),001h		;9984   ; quieta
	ld a,(08eeah)		;9988   ; la tecla de la derecha
	call tecla		;998b   ; las dos a la vez: nada
	ret nc			;998e
	ld a,(ix+005h)		;998f   ; en el aire
	and a			;9992
	jp z,anda_izquierda_dibujo		;9993   ; en el aire no mueve las piernas
	ld (ix+007h),000h		;9996   ; el dibujo
	ld (ix+00bh),000h		;999a   ; el dibujo de andar
	jp anda_izquierda_mueve		;999e
anda_izquierda_dibujo:
	ld a,(ix+007h)		;99a1   ; el dibujo
	inc a			;99a4
	cp 00ch		;99a5   ; doce dibujos
	jp nz,anda_izquierda_pie		;99a7
	xor a			;99aa
	call pisoton		;99ab   ; un pisoton cada media zancada
anda_izquierda_pie:
	ld (ix+007h),a		;99ae   ; el dibujo
	ld (ix+00bh),a		;99b1   ; el dibujo de andar
	ld a,(ix+007h)		;99b4   ; el dibujo
	cp 006h		;99b7   ; y otro a la mitad
	call z,pisoton		;99b9
anda_izquierda_mueve:
	ld a,(ix+006h)		;99bc   ; mira a la derecha
	and a			;99bf
	jp nz,anda_izquierda_fin		;99c0   ; si miraba al otro lado, solo se gira
	ld a,(ix+000h)		;99c3   ; la x
	sub 004h		;99c6   ; cuatro pixeles
	ld (ix+000h),a		;99c8   ; la x
anda_izquierda_fin:
	ld (ix+006h),000h		;99cb   ; mira a la derecha
	ld (ix+00ah),000h		;99cf   ; quieta
	ret			;99d3
pisoton:		; El ruido del pie, por el canal C
	ld hl,0d415h		;99d4   ; son los datos de ef_pisoton
	ld (08fa7h),hl		;99d7   ; la lista del canal C
	ret			;99da

; ----------------------------------------------------------------------
; ===== UNA VUELTA DEL JUEGO =====
; ----------------------------------------------------------------------
vuelta:		; Todo lo que pasa en una vuelta: moverse, cambiar de habitacion, enemigos, choques y dibujar
	ei			;99db   ; espera al cuadro siguiente
	halt			;99dc
	call gesto		;99dd
	ld a,(ix+001h)		;99e0   ; la y
	cp 007h		;99e3   ; por arriba
	call c,sale_arriba		;99e5   ; y fuera: habitacion nueva
	ld a,(ix+001h)		;99e8   ; la y
	cp 081h		;99eb   ; por abajo
	call nc,sale_abajo		;99ed
	ld a,(ix+000h)		;99f0   ; la x
	cp 008h		;99f3   ; por la izquierda
	call c,sale_izquierda		;99f5
	ld a,(ix+000h)		;99f8   ; la x
	cp 0e8h		;99fb   ; por la derecha
	call nc,sale_derecha		;99fd
	ld hl,(08fe8h)		;9a00   ; la casilla del mapa
	ld de,0348eh		;9a03   ; el final esta en la fila 6, columna 32
	and a			;9a06
	sbc hl,de		;9a07
	jp nz,vuelta_sigue		;9a09   ; no es esa habitacion
	ld a,(ix+000h)		;9a0c   ; la x
	cp 06ch		;9a0f   ; la x que acaba de poner la tecla: 0x6C es dar un paso contra la figura del arbol, antes de que 0xA03F la devuelva a 0x68
	jp c,vuelta_sigue		;9a11
	ld a,(08ff7h)		;9a14   ; las reliquias
	cp 003h		;9a17   ; con las tres reliquias
	jp z,final		;9a19   ; el final
vuelta_sigue:
	ld ix,08fb6h		;9a1c   ; la x de Hundra
	call cae_o_sube		;9a20
	call mira_techo		;9a23
	call mira_paredes		;9a26
	call mira_suelo		;9a29
vuelta_dibuja:		; Mueve los enemigos y las armas y lo dibuja todo. Aqui entra tambien Hundra hundiendose (0xA0A4)
	call cae_objeto		;9a2c
	ld ix,09239h		;9a2f   ; la x del enemigo 1
	call mueve_enemigo		;9a33
	call dibujo_enemigo		;9a36
	ld ix,0924ch		;9a39   ; el enemigo 2
	call mueve_enemigo		;9a3d
	call dibujo_enemigo		;9a40
	ld ix,0925fh		;9a43   ; el enemigo 3
	call mueve_enemigo		;9a47
	call dibujo_enemigo		;9a4a
	ld ix,09346h		;9a4d   ; el arma 1
	call dibujo_arma		;9a51
	ld ix,09351h		;9a54   ; el arma 2
	call dibujo_arma		;9a58
	ld ix,08fb6h		;9a5b   ; la x de Hundra
	call dibujo_hundra		;9a5f   ; el dibujo de Hundra de esta vuelta
	call prepara_hundra		;9a62
	ld ix,08fb6h		;9a65   ; la x de Hundra
	ld hl,00078h		;9a69   ; 120 bytes: 40 lineas de tres
	ld (09059h),hl		;9a6c   ; 40 lineas
	ld hl,0d744h		;9a6f   ; el fondo de Hundra
	ld (0905bh),hl		;9a72   ; el bufer
	di			;9a75   ; sin interrupciones: la pila va a estar en la tabla de lineas
	call devuelve_fondo		;9a76   ; primero se quita a Hundra
	ei			;9a79   ; la pila, otra vez en su sitio
	ld ix,09239h		;9a7a   ; la x del enemigo 1
	ld a,(ix+00ah)		;9a7e   ; esta
	and a			;9a81   ; los tres enemigos salen juntos o no sale ninguno
	jp z,dibuja_guarda		;9a82   ; salta si es cero: esta
	ld hl,00030h		;9a85   ; 16 lineas de tres bytes
	ld (09059h),hl		;9a88   ; bytes del muneco
	ld hl,0d6b4h		;9a8b   ; el fondo del enemigo 1
	ld (0905bh),hl		;9a8e   ; el bufer
	di			;9a91   ; que no entre una interrupcion: la pila va a estar en una tabla
	call devuelve_fondo		;9a92   ; lo que habia debajo del enemigo 1
	ld ix,0924ch		;9a95   ; el enemigo 2
	ld hl,0d6e4h		;9a99   ; el del 2
	ld (0905bh),hl		;9a9c   ; el bufer
	call devuelve_fondo		;9a9f   ; y del 2
	ld ix,0925fh		;9aa2   ; el enemigo 3
	ld hl,0d714h		;9aa6   ; el del 3
	ld (0905bh),hl		;9aa9   ; el bufer
	call devuelve_fondo		;9aac   ; y del 3
	ei			;9aaf
dibuja_guarda:		; Ya sin munecos, guarda el fondo de los sitios nuevos y corta los trozos de los viejos
	ld ix,08fb6h		;9ab0   ; la x de Hundra
	ld hl,00078h		;9ab4   ; 120 bytes: 40 lineas de tres
	ld (09059h),hl		;9ab7   ; bytes del muneco
	ld hl,0d744h		;9aba   ; el fondo de Hundra
	ld (0905bh),hl		;9abd   ; el bufer
	di			;9ac0   ; que no entre una interrupcion: la pila va a estar en una tabla
	call guarda_fondo		;9ac1
	ei			;9ac4   ; la pila, otra vez en su sitio
	ld hl,07f1ah		;9ac5   ; el trozo del sitio viejo de Hundra, ya sin ella
	ld (0905bh),hl		;9ac8   ; el bufer
	ld b,(ix+002h)		;9acb   ; la x de antes
	ld c,(ix+003h)		;9ace   ; la y de antes
	call corta_trozo		;9ad1
	ld ix,09239h		;9ad4   ; la x del enemigo 1
	ld a,(ix+00ah)		;9ad8   ; esta
	and a			;9adb
	jp z,dibuja_munecos		;9adc   ; salta si es cero: esta
	ld hl,00030h		;9adf   ; 48 bytes: 16 lineas de tres
	ld (09059h),hl		;9ae2   ; bytes del muneco
	ld hl,0d6b4h		;9ae5   ; el fondo del enemigo 1
	ld (0905bh),hl		;9ae8   ; el bufer
	di			;9aeb   ; que no entre una interrupcion: la pila va a estar en una tabla
	call guarda_fondo		;9aec
	ld hl,07faah		;9aef   ; el trozo viejo del enemigo 1
	ld (0905bh),hl		;9af2   ; el bufer
	ld b,(ix+002h)		;9af5   ; la x de antes
	ld c,(ix+003h)		;9af8   ; la y de antes
	call corta_trozo		;9afb
	ld ix,0924ch		;9afe   ; el enemigo 2
	ld hl,0d6e4h		;9b02   ; el fondo del enemigo 2
	ld (0905bh),hl		;9b05   ; el bufer
	call guarda_fondo		;9b08
	ld hl,07ff2h		;9b0b   ; el del 2
	ld (0905bh),hl		;9b0e   ; el bufer
	ld b,(ix+002h)		;9b11   ; la x de antes
	ld c,(ix+003h)		;9b14   ; la y de antes
	call corta_trozo		;9b17
	ld ix,0925fh		;9b1a   ; el enemigo 3
	ld hl,0d714h		;9b1e   ; el fondo del enemigo 3
	ld (0905bh),hl		;9b21   ; el bufer
	call guarda_fondo		;9b24
	ld hl,0803ah		;9b27   ; el del 3
	ld (0905bh),hl		;9b2a   ; el bufer
	ld b,(ix+002h)		;9b2d   ; la x de antes
	ld c,(ix+003h)		;9b30   ; la y de antes
	call corta_trozo		;9b33
	ei			;9b36
dibuja_munecos:		; Dibuja a Hundra y a los enemigos y corta los trozos de los sitios nuevos
	ld ix,08fb6h		;9b37   ; la x de Hundra
	di			;9b3b   ; que no entre una interrupcion: la pila va a estar en una tabla
	call dibuja_hundra		;9b3c   ; Hundra, encima de todo el fondo
	ei			;9b3f   ; la pila, otra vez en su sitio
	ld hl,07db2h		;9b40   ; el trozo nuevo de Hundra
	ld (0905bh),hl		;9b43   ; el bufer
	ld hl,00078h		;9b46   ; 120 bytes: 40 lineas de tres
	ld (09059h),hl		;9b49   ; bytes del muneco
	ld b,(ix+000h)		;9b4c   ; la x
	ld c,(ix+001h)		;9b4f   ; la y
	call corta_trozo		;9b52
	ld ix,09239h		;9b55   ; la x del enemigo 1
	ld a,(ix+00ah)		;9b59   ; esta
	and a			;9b5c
	di			;9b5d   ; que no entre una interrupcion: la pila va a estar en una tabla
	call nz,dibuja_enemigo		;9b5e   ; el enemigo 1
	ld hl,00030h		;9b61   ; 48 bytes: 16 lineas de tres
	ld (09059h),hl		;9b64   ; bytes del muneco
	ld hl,07e42h		;9b67   ; y su trozo
	ld (0905bh),hl		;9b6a   ; el bufer
	ld b,(ix+000h)		;9b6d   ; la x
	ld c,(ix+001h)		;9b70   ; la y
	ld a,(ix+00ah)		;9b73   ; esta
	and a			;9b76
	call nz,corta_trozo		;9b77   ; llama si no es cero: esta
	ld ix,0924ch		;9b7a   ; el enemigo 2
	ld a,(ix+00ah)		;9b7e   ; esta
	and a			;9b81
	call nz,dibuja_enemigo		;9b82   ; el 2
	ld hl,07e8ah		;9b85   ; y su trozo
	ld (0905bh),hl		;9b88   ; el bufer
	ld b,(ix+000h)		;9b8b   ; la x
	ld c,(ix+001h)		;9b8e   ; la y
	ld a,(ix+00ah)		;9b91   ; esta
	and a			;9b94
	call nz,corta_trozo		;9b95   ; llama si no es cero: esta
	ld ix,0925fh		;9b98   ; el enemigo 3
	ld a,(ix+00ah)		;9b9c   ; esta
	and a			;9b9f
	call nz,dibuja_enemigo		;9ba0   ; el 3
	ld hl,07ed2h		;9ba3   ; y su trozo
	ld (0905bh),hl		;9ba6   ; el bufer
	ld b,(ix+000h)		;9ba9   ; la x
	ld c,(ix+001h)		;9bac   ; la y
	ld a,(ix+00ah)		;9baf   ; esta
	and a			;9bb2
	call nz,corta_trozo		;9bb3   ; llama si no es cero: esta
	ei			;9bb6
	ld ix,08fb6h		;9bb7   ; la x de Hundra
	ld b,(ix+002h)		;9bbb   ; la x de antes
	ld c,(ix+003h)		;9bbe   ; la y de antes
	ld hl,07f1ah		;9bc1   ; y ahora, al VDP: los sitios viejos
	ld (0905bh),hl		;9bc4   ; el bufer
	ld hl,00078h		;9bc7   ; 120 bytes: 40 lineas de tres
	ld (09059h),hl		;9bca   ; bytes del muneco
	di			;9bcd   ; que no entre una interrupcion: la pila va a estar en una tabla
	call manda_trozo		;9bce
	ei			;9bd1   ; la pila, otra vez en su sitio
	ld ix,09239h		;9bd2   ; la x del enemigo 1
	ld a,(ix+00ah)		;9bd6   ; esta
	and a			;9bd9
	jp z,dibuja_manda		;9bda   ; salta si es cero: esta
	ld b,(ix+002h)		;9bdd   ; la x de antes
	ld c,(ix+003h)		;9be0   ; la y de antes
	ld hl,07faah		;9be3   ; el trozo viejo del enemigo 1
	ld (0905bh),hl		;9be6   ; el bufer
	ld hl,00030h		;9be9   ; 48 bytes: 16 lineas de tres
	ld (09059h),hl		;9bec   ; bytes del muneco
	di			;9bef   ; que no entre una interrupcion: la pila va a estar en una tabla
	call manda_trozo		;9bf0
	ei			;9bf3   ; la pila, otra vez en su sitio
	ld ix,0924ch		;9bf4   ; el enemigo 2
	ld b,(ix+002h)		;9bf8   ; la x de antes
	ld c,(ix+003h)		;9bfb   ; la y de antes
	ld hl,07ff2h		;9bfe   ; el del 2
	ld (0905bh),hl		;9c01   ; el bufer
	ld hl,00030h		;9c04   ; 48 bytes: 16 lineas de tres
	ld (09059h),hl		;9c07   ; bytes del muneco
	di			;9c0a   ; que no entre una interrupcion: la pila va a estar en una tabla
	call manda_trozo		;9c0b
	ei			;9c0e   ; la pila, otra vez en su sitio
	ld ix,0925fh		;9c0f   ; el enemigo 3
	ld b,(ix+002h)		;9c13   ; la x de antes
	ld c,(ix+003h)		;9c16   ; la y de antes
	ld hl,0803ah		;9c19   ; el del 3
	ld (0905bh),hl		;9c1c   ; el bufer
	ld hl,00030h		;9c1f   ; 48 bytes: 16 lineas de tres
	ld (09059h),hl		;9c22   ; bytes del muneco
	di			;9c25   ; que no entre una interrupcion: la pila va a estar en una tabla
	call manda_trozo		;9c26
	ei			;9c29   ; la pila, otra vez en su sitio
dibuja_manda:		; Los sitios nuevos
	ld ix,08fb6h		;9c2a   ; la x de Hundra
	ld b,(ix+000h)		;9c2e   ; la x
	ld c,(ix+001h)		;9c31   ; la y
	ld hl,07db2h		;9c34   ; el trozo nuevo de Hundra
	ld (0905bh),hl		;9c37   ; el bufer
	ld hl,00078h		;9c3a   ; 120 bytes: 40 lineas de tres
	ld (09059h),hl		;9c3d   ; bytes del muneco
	di			;9c40   ; que no entre una interrupcion: la pila va a estar en una tabla
	call manda_trozo		;9c41
	ei			;9c44   ; la pila, otra vez en su sitio
	ld ix,09239h		;9c45   ; la x del enemigo 1
	ld a,(ix+00ah)		;9c49   ; esta
	and a			;9c4c
	jp z,dibuja_sin_enemigos		;9c4d   ; salta si es cero: esta
	ld b,(ix+000h)		;9c50   ; la x
	ld c,(ix+001h)		;9c53   ; la y
	ld hl,07e42h		;9c56   ; el del enemigo 1
	ld (0905bh),hl		;9c59   ; el bufer
	ld hl,00030h		;9c5c   ; 48 bytes: 16 lineas de tres
	ld (09059h),hl		;9c5f   ; bytes del muneco
	di			;9c62   ; que no entre una interrupcion: la pila va a estar en una tabla
	call manda_trozo		;9c63
	ei			;9c66   ; la pila, otra vez en su sitio
	ld ix,0924ch		;9c67   ; el enemigo 2
	ld b,(ix+000h)		;9c6b   ; la x
	ld c,(ix+001h)		;9c6e   ; la y
	ld hl,07e8ah		;9c71   ; el del 2
	ld (0905bh),hl		;9c74   ; el bufer
	ld hl,00030h		;9c77   ; 48 bytes: 16 lineas de tres
	ld (09059h),hl		;9c7a   ; bytes del muneco
	di			;9c7d   ; que no entre una interrupcion: la pila va a estar en una tabla
	call manda_trozo		;9c7e
	ei			;9c81   ; la pila, otra vez en su sitio
	ld ix,0925fh		;9c82   ; el enemigo 3
	ld b,(ix+000h)		;9c86   ; la x
	ld c,(ix+001h)		;9c89   ; la y
	ld hl,07ed2h		;9c8c   ; el del 3
	ld (0905bh),hl		;9c8f   ; el bufer
	ld hl,00030h		;9c92   ; 48 bytes: 16 lineas de tres
	ld (09059h),hl		;9c95   ; bytes del muneco
	di			;9c98   ; que no entre una interrupcion: la pila va a estar en una tabla
	call manda_trozo		;9c99
	ei			;9c9c   ; la pila, otra vez en su sitio
	jp vuelta_final		;9c9d
dibuja_sin_enemigos:
	ei			;9ca0   ; espera al cuadro siguiente
	halt			;9ca1   ; sin enemigos se acaba antes: espera otro cuadro
vuelta_final:
	call mueve_armas		;9ca2
	call pon_armas		;9ca5
	ld ix,09346h		;9ca8   ; el arma 1
	ld a,(08ff5h)		;9cac   ; hay que tirar
	and a			;9caf   ; hay que tirar?
	ld a,000h		;9cb0
	ld (08ff5h),a		;9cb2   ; hay que tirar
	call nz,tira_arma		;9cb5
	ld ix,09351h		;9cb8   ; no lo usa nadie: lo pisa la linea siguiente
	ld ix,09239h		;9cbc   ; la x del enemigo 1
	ld a,(ix+000h)		;9cc0   ; lo de ahora pasa a ser lo de antes, para borrarlo en la proxima
	ld (ix+002h),a		;9cc3   ; la x de antes
	ld a,(ix+001h)		;9cc6   ; la y
	ld (ix+003h),a		;9cc9   ; la y de antes
	ld ix,0924ch		;9ccc   ; el enemigo 2
	ld a,(ix+000h)		;9cd0   ; la x
	ld (ix+002h),a		;9cd3   ; la x de antes
	ld a,(ix+001h)		;9cd6   ; la y
	ld (ix+003h),a		;9cd9   ; la y de antes
	ld ix,0925fh		;9cdc   ; el enemigo 3
	ld a,(ix+000h)		;9ce0   ; la x
	ld (ix+002h),a		;9ce3   ; la x de antes
	ld a,(ix+001h)		;9ce6   ; la y
	ld (ix+003h),a		;9ce9   ; la y de antes
	ld ix,08fb6h		;9cec   ; la x de Hundra
	ld a,(ix+000h)		;9cf0   ; la x
	ld (ix+002h),a		;9cf3   ; la x de antes
	ld a,(ix+001h)		;9cf6   ; la y
	ld (ix+003h),a		;9cf9   ; la y de antes
	ld ix,09239h		;9cfc   ; la x del enemigo 1
	call toca_hundra		;9d00   ; tocan a Hundra?
	ld ix,0924ch		;9d03   ; el enemigo 2
	call toca_hundra		;9d07
	ld ix,0925fh		;9d0a   ; el enemigo 3
	call toca_hundra		;9d0e
	ld ix,08fb6h		;9d11   ; la x de Hundra
	call gasta_energia		;9d15   ; cobra el dano de uno en uno
	call parpadea_escudo		;9d18   ; si es invulnerable
	ld a,(08ff8h)		;9d1b   ; vueltas desarmada
	and a			;9d1e
	jp z,vuelta_golpe		;9d1f   ; salta si es cero: vueltas desarmada
	dec a			;9d22   ; se vuelve a armar sola al cabo de un rato
	ld (08ff8h),a		;9d23   ; vueltas desarmada
vuelta_golpe:
	ld a,(ix+00eh)		;9d26   ; ha caido de muy alto
	and a			;9d29
	ret z			;9d2a   ; vuelve si es cero: ha caido de muy alto
	ld (ix+00eh),000h		;9d2b   ; ha caido de muy alto
	jp golpe		;9d2f   ; ha caido de muy alto

; ----------------------------------------------------------------------
; ===== LAS ARMAS =====
; Dos huecos de once bytes, 0x9346 y 0x9351: +0 x, +1 y, +4 hacia donde va, +7 en el aire, +8 ha dado en algo.
; ----------------------------------------------------------------------
mueve_armas:
	ld ix,09346h		;9d32   ; el arma 1
	ld a,(ix+007h)		;9d36   ; en el aire
	and a			;9d39
	jp z,arma2		;9d3a   ; salta si es cero: en el aire
	ld a,(ix+008h)		;9d3d   ; ha dado en algo
	and a			;9d40
	jp z,arma1_izquierda		;9d41   ; salta si es cero: ha dado en algo
	ld (ix+008h),000h		;9d44   ; dio en algo en la vuelta anterior: fuera
	ld (ix+007h),000h		;9d48   ; en el aire
	jp arma2		;9d4c
arma1_izquierda:
	ld a,(ix+004h)		;9d4f   ; hacia donde va: 1, derecha
	and a			;9d52
	jp nz,arma1_derecha		;9d53   ; salta si no es cero: hacia donde va: 1, derecha
	ld a,(ix+000h)		;9d56   ; la x
	ld (ix+002h),a		;9d59   ; la x de antes
	ld a,(ix+001h)		;9d5c   ; la y
	ld (ix+003h),a		;9d5f   ; la y de antes
	ld a,(ix+000h)		;9d62   ; la x
	sub 008h		;9d65   ; ocho pixeles por vuelta
	ld (ix+000h),a		;9d67   ; la x
	jp arma2		;9d6a
arma1_derecha:
	ld a,(ix+000h)		;9d6d   ; la x
	ld (ix+002h),a		;9d70   ; la x de antes
	ld a,(ix+001h)		;9d73   ; la y
	ld (ix+003h),a		;9d76   ; la y de antes
	ld a,(ix+000h)		;9d79   ; la x
	add a,008h		;9d7c
	ld (ix+000h),a		;9d7e   ; la x
arma2:
	ld ix,09351h		;9d81   ; el arma 2
	ld a,(ix+007h)		;9d85   ; en el aire
	and a			;9d88
	jp z,armas_chocan		;9d89   ; salta si es cero: en el aire
	ld a,(ix+008h)		;9d8c   ; ha dado en algo
	and a			;9d8f
	jp z,arma2_derecha		;9d90   ; salta si es cero: ha dado en algo
	ld (ix+008h),000h		;9d93   ; ha dado en algo
	ld (ix+007h),000h		;9d97   ; en el aire
	jp armas_chocan		;9d9b
arma2_derecha:
	ld a,(ix+004h)		;9d9e   ; hacia donde va: 1, derecha
	and a			;9da1
	jp z,arma2_izquierda		;9da2   ; salta si es cero: hacia donde va: 1, derecha
	ld a,(ix+000h)		;9da5   ; la x
	ld (ix+002h),a		;9da8   ; la x de antes
	ld a,(ix+001h)		;9dab   ; la y
	ld (ix+003h),a		;9dae   ; la y de antes
	ld a,(ix+000h)		;9db1   ; la x
	add a,008h		;9db4   ; ocho pixeles por vuelta
	ld (ix+000h),a		;9db6   ; la x
	jp armas_chocan		;9db9
arma2_izquierda:
	ld a,(ix+000h)		;9dbc   ; la x
	ld (ix+002h),a		;9dbf   ; la x de antes
	ld a,(ix+001h)		;9dc2   ; la y
	ld (ix+003h),a		;9dc5   ; la y de antes
	ld a,(ix+000h)		;9dc8   ; la x
	sub 008h		;9dcb
	ld (ix+000h),a		;9dcd   ; la x
armas_chocan:
	ld ix,09346h		;9dd0   ; el arma 1
	call arma_choca		;9dd4
	ld ix,09351h		;9dd7   ; el arma 2
	jp arma_choca		;9ddb

; ----------------------------------------------------------------------
; DATOS resto_9dde: Un cero entre dos rutinas
;   0x9dde..0x9ddf  (1 bytes)
DATA_resto_9dde:
	defb 000h	; 9dde

; ======================================================================
; CODIGO 0x9ddf..0xada8  (4041 bytes)
; ======================================================================


dibujo_hundra:		; HL = el dibujo de Hundra segun IX+7 y hacia donde mira
	ld a,(ix+006h)		;9ddf   ; mira a la derecha
	and a			;9de2
	jp nz,dibujo_derecha		;9de3   ; salta si no es cero: mira a la derecha
	ld hl,09081h		;9de6   ; los de mirar a la izquierda
	jp dibujo_busca		;9de9
dibujo_derecha:
	ld hl,090bdh		;9dec   ; son los datos de dibujos_derecha
dibujo_busca:
	ld c,(ix+007h)		;9def   ; el dibujo
	sla c		;9df2   ; dos bytes por dibujo
	ld b,000h		;9df4
	add hl,bc			;9df6
	ld e,(hl)			;9df7
	inc hl			;9df8
	ld d,(hl)			;9df9
	ex de,hl			;9dfa
	ret			;9dfb

; ----------------------------------------------------------------------
; ===== CAMBIAR DE HABITACION =====
; Los dos mapas tienen 40 casillas de dos bytes por fila: arriba y abajo son 0x50 bytes; izquierda y derecha, dos.
; ----------------------------------------------------------------------
sale_arriba:
	call apunta_casilla		;9dfc
	ld hl,(08ff1h)		;9dff   ; la casilla del mapa de enemigos y objetos
	ld de,00050h		;9e02   ; una fila menos
	and a			;9e05
	sbc hl,de		;9e06   ; 0x50 menos: la fila de arriba
	ld (08ff1h),hl		;9e08   ; la casilla del mapa de enemigos y objetos
	ld hl,(08fe8h)		;9e0b   ; la casilla del mapa
	and a			;9e0e
	sbc hl,de		;9e0f   ; lo mismo en el otro mapa
	ld (08fe8h),hl		;9e11   ; la casilla del mapa
	call pinta_habitacion		;9e14   ; la pinta y la ensena
	call limpia_enemigos		;9e17
	ld hl,00078h		;9e1a   ; 120 bytes: 40 lineas de tres
	ld (09059h),hl		;9e1d   ; bytes del muneco
	ld hl,0d744h		;9e20   ; el fondo de Hundra
	ld (0905bh),hl		;9e23   ; el bufer
	ld a,(ix+002h)		;9e26   ; la x de la vuelta pasada
	ld (ix+000h),a		;9e29   ; la x
	call guarda_fondo		;9e2c   ; la pantalla de trabajo ya es la nueva: hay que guardar su fondo
	call borra_enemigos		;9e2f
	call pone_objeto		;9e32
	call pone_enemigos		;9e35   ; los enemigos, al azar cada vez que se entra
	ld a,(ix+001h)		;9e38   ; la y
	ld (ix+003h),a		;9e3b   ; la y de antes
	ld (ix+001h),080h		;9e3e   ; aparece abajo
	jp borra_armas		;9e42
sale_abajo:
	call apunta_casilla		;9e45
	ld hl,(08ff1h)		;9e48   ; la casilla del mapa de enemigos y objetos
	ld de,00050h		;9e4b   ; una fila mas
	and a			;9e4e
	add hl,de			;9e4f   ; 0x50 mas: la fila de abajo
	ld (08ff1h),hl		;9e50   ; la casilla del mapa de enemigos y objetos
	ld hl,(08fe8h)		;9e53   ; la casilla del mapa
	and a			;9e56
	add hl,de			;9e57   ; lo mismo en el otro mapa
	ld (08fe8h),hl		;9e58   ; la casilla del mapa
	call pinta_habitacion		;9e5b
	ld hl,00078h		;9e5e   ; 120 bytes: 40 lineas de tres
	ld (09059h),hl		;9e61   ; bytes del muneco
	ld hl,0d744h		;9e64   ; el fondo de Hundra
	ld (0905bh),hl		;9e67   ; el bufer
	ld a,(ix+002h)		;9e6a   ; la x de antes
	ld (ix+000h),a		;9e6d   ; la x
	call guarda_fondo		;9e70
	ld a,(ix+000h)		;9e73   ; la x
	ld (08ff3h),a		;9e76   ; por si en la nueva hay plataforma: que salga debajo de ella
	ld a,(ix+006h)		;9e79   ; mira a la derecha
	and a			;9e7c
	jp z,abajo_izquierda		;9e7d   ; salta si es cero: mira a la derecha
	ld a,004h		;9e80   ; a la derecha
	ld (08ff4h),a		;9e82   ; hacia donde va la plataforma
	ld (0923fh),a		;9e85   ; IX+6 del enemigo 1, que A71F borra enseguida
	jp abajo_pinta		;9e88
abajo_izquierda:
	ld a,0fch		;9e8b
	ld (08ff4h),a		;9e8d   ; hacia donde va la plataforma
	ld (0923fh),a		;9e90
abajo_pinta:
	call borra_enemigos		;9e93
	call limpia_enemigos		;9e96
	call pone_objeto		;9e99
	call pone_enemigos		;9e9c
	ld a,(ix+001h)		;9e9f   ; la y
	ld (ix+003h),a		;9ea2   ; la y de antes
	ld (ix+001h),004h		;9ea5   ; aparece arriba
	jp borra_armas		;9ea9
sale_izquierda:
	call apunta_casilla		;9eac
	ld hl,(08ff1h)		;9eaf   ; la casilla del mapa de enemigos y objetos
	dec hl			;9eb2   ; una columna menos
	dec hl			;9eb3   ; una casilla son dos bytes
	ld (08ff1h),hl		;9eb4   ; la casilla del mapa de enemigos y objetos
	ld hl,(08fe8h)		;9eb7   ; la casilla del mapa
	dec hl			;9eba   ; lo mismo en el otro mapa
	dec hl			;9ebb
	ld (08fe8h),hl		;9ebc   ; la casilla del mapa
	call pinta_habitacion		;9ebf
	ld hl,00078h		;9ec2   ; 120 bytes: 40 lineas de tres
	ld (09059h),hl		;9ec5   ; bytes del muneco
	ld hl,0d744h		;9ec8   ; el fondo de Hundra
	ld (0905bh),hl		;9ecb   ; el bufer
	call guarda_fondo		;9ece
	ld a,0e8h		;9ed1   ; la plataforma, si la hay, saldra por la derecha
	ld (08ff3h),a		;9ed3   ; la x de la plataforma
	call limpia_enemigos		;9ed6
	call borra_enemigos		;9ed9
	call pone_objeto		;9edc
	call pone_enemigos		;9edf
	ld a,(ix+000h)		;9ee2   ; la x
	ld (ix+002h),a		;9ee5   ; la x de antes
	ld a,(ix+001h)		;9ee8   ; la y
	ld (ix+003h),a		;9eeb   ; la y de antes
	ld (ix+000h),0e4h		;9eee   ; aparece en el borde derecho
	jp borra_armas		;9ef2
sale_derecha:
	call apunta_casilla		;9ef5
	ld hl,(08ff1h)		;9ef8   ; la casilla del mapa de enemigos y objetos
	inc hl			;9efb   ; una columna mas
	inc hl			;9efc   ; una casilla son dos bytes
	ld (08ff1h),hl		;9efd   ; la casilla del mapa de enemigos y objetos
	ld hl,(08fe8h)		;9f00   ; la casilla del mapa
	inc hl			;9f03   ; lo mismo en el otro mapa
	inc hl			;9f04
	ld (08fe8h),hl		;9f05   ; la casilla del mapa
	call pinta_habitacion		;9f08
	ld hl,00078h		;9f0b   ; 120 bytes: 40 lineas de tres
	ld (09059h),hl		;9f0e   ; bytes del muneco
	ld hl,0d744h		;9f11   ; el fondo de Hundra
	ld (0905bh),hl		;9f14   ; el bufer
	call guarda_fondo		;9f17
	ld a,004h		;9f1a   ; la plataforma saldra por la izquierda
	ld (08ff3h),a		;9f1c   ; la x de la plataforma
	call limpia_enemigos		;9f1f
	call borra_enemigos		;9f22
	call pone_objeto		;9f25
	call pone_enemigos		;9f28
	ld a,(ix+000h)		;9f2b   ; la x
	ld (ix+002h),a		;9f2e   ; la x de antes
	ld a,(ix+001h)		;9f31   ; la y
	ld (ix+003h),a		;9f34   ; la y de antes
	ld (ix+000h),008h		;9f37   ; aparece en el borde izquierdo
borra_armas:
	xor a			;9f3b
	ld (0934dh),a		;9f3c   ; el arma 1, en el aire
	ld (09358h),a		;9f3f   ; el arma 2, en el aire
	ret			;9f42
apunta_casilla:		; Guarda las dos ultimas casillas del mapa: hacen falta para volver a empezar tras morir
	ld hl,(08feah)		;9f43   ; la casilla anterior
	ld (08fech),hl		;9f46   ; la de antes de esa
	ld hl,(08fe8h)		;9f49   ; la casilla del mapa
	ld (08feah),hl		;9f4c   ; la casilla anterior
	ret			;9f4f

; ----------------------------------------------------------------------
; ===== SUELO, TECHO Y PAREDES =====
; Todo se mira en el mapa de clases de 0xDB40, 32 casillas por fila: 0 aire, 1 mata, 2 suelo, 3 suelo y pared.
; ----------------------------------------------------------------------
mira_suelo:		; Que hay debajo de los pies
	xor a			;9f50
	ld (09056h),a		;9f51   ; va montada en la plataforma
	ld a,(ix+004h)		;9f54   ; el paso del salto
	and a			;9f57
	jp m,suelo_casilla		;9f58   ; 0xFF: en el suelo
	cp 00dh		;9f5b
	ret c			;9f5d   ; subiendo no se posa
suelo_casilla:
	ld a,(ix+001h)		;9f5e   ; la y
	add a,028h		;9f61   ; 40 lineas mas abajo, los pies
	and 0f8h		;9f63   ; fuera los tres bits bajos: la fila de casillas por ocho
	ld l,a			;9f65
	ld h,000h		;9f66
	add hl,hl			;9f68   ; por cuatro mas: 32 casillas por fila
	add hl,hl			;9f69
	ld de,0db40h		;9f6a   ; el mapa de clases
	add hl,de			;9f6d
	ld a,008h		;9f6e   ; y ocho pixeles a la derecha: una sola casilla
	add a,(ix+000h)		;9f70   ; la x
	srl a		;9f73   ; entre ocho: la columna de casillas
	srl a		;9f75
	srl a		;9f77
	add a,l			;9f79
	ld l,a			;9f7a
	ld a,(hl)			;9f7b
	cp 003h		;9f7c   ; pared: tambien es suelo
	jp z,suelo_posa		;9f7e
	cp 002h		;9f81   ; suelo
	jp z,suelo_posa		;9f83
	cp 001h		;9f86   ; agua: muere
	jp z,se_hunde		;9f88
	ld a,(0923ah)		;9f8b   ; la y del enemigo 1
	ld b,a			;9f8e
	ld a,(ix+001h)		;9f8f   ; la y
	add a,020h		;9f92
	sub b			;9f94   ; la y de los pies, menos ocho, contra la de la plataforma
	cp 0fah		;9f95
	jp nc,suelo_plataforma		;9f97   ; a seis pixeles o menos por encima de la plataforma
	jp suelo_nada		;9f9a
suelo_posa:		; Se posa
	ld (ix+005h),000h		;9f9d   ; en el aire
	ld (ix+004h),0ffh		;9fa1   ; 0xFF: en el suelo
	ld a,(ix+001h)		;9fa5   ; la y
	and 0f8h		;9fa8
	or 002h		;9faa   ; justo encima de la casilla
	ld (ix+001h),a		;9fac   ; la y
	ld a,(ix+00dh)		;9faf   ; vueltas cayendo a tope
	ld (ix+010h),a		;9fb2   ; lo que cayo
	cp 014h		;9fb5   ; veinte vueltas o mas cayendo a tope: se da el golpe
	ld (ix+00dh),000h		;9fb7   ; vueltas cayendo a tope
	ret c			;9fbb
	ld (ix+00eh),001h		;9fbc   ; ha caido de muy alto
	ret			;9fc0
suelo_plataforma:		; Puede ser la plataforma: el enemigo 1, si es del tipo 0
	ld a,(09245h)		;9fc1   ; su tipo
	and a			;9fc4   ; lleva un objeto
	jp nz,suelo_nada		;9fc5   ; salta si no es cero: su tipo
	ld a,(09244h)		;9fc8   ; es un objeto
	and a			;9fcb
	jp nz,suelo_nada		;9fcc   ; salta si no es cero: es un objeto
	ld a,(09243h)		;9fcf   ; esta el enemigo 1
	and a			;9fd2
	jp z,suelo_nada		;9fd3   ; salta si es cero: esta el enemigo 1
	ld a,(09239h)		;9fd6   ; la x del enemigo 1
	ld b,a			;9fd9
	ld a,(ix+000h)		;9fda   ; la x
	add a,00fh		;9fdd   ; desde 15 pixeles antes
	cp b			;9fdf
	jp c,suelo_nada		;9fe0
	ld a,(09239h)		;9fe3   ; la x del enemigo 1
	add a,014h		;9fe6   ; hasta 20 despues, con los pies en el medio
	ld b,a			;9fe8
	ld a,(ix+000h)		;9fe9   ; la x
	add a,005h		;9fec
	cp b			;9fee   ; entre los dos limites?
	jp nc,suelo_nada		;9fef
	ld a,001h		;9ff2   ; va montada: 0xA9A7 la lleva
	ld (09056h),a		;9ff4   ; va montada en la plataforma
	jp suelo_posa		;9ff7
suelo_nada:
	ld a,(ix+005h)		;9ffa   ; en el aire
	and a			;9ffd
	ret nz			;9ffe   ; ya estaba en el aire
empieza_a_caer:
	ld (ix+005h),001h		;9fff   ; en el aire
	ld (ix+004h),00ch		;a003   ; la mitad del salto: empieza a caer desde parada
	xor a			;a007
	ld (ix+007h),a		;a008   ; el dibujo
	ld (ix+00bh),a		;a00b   ; el dibujo de andar
	ret			;a00e
mira_techo:		; Si sube y da con la cabeza en una pared, empieza a caer
	ld a,(ix+004h)		;a00f   ; el paso del salto
	cp 00dh		;a012
	ret nc			;a014   ; ya cae: no mira
	ld a,(ix+001h)		;a015   ; la y
	and 0f8h		;a018   ; fuera los tres bits bajos: la fila de casillas por ocho
	ld l,a			;a01a
	ld h,000h		;a01b
	add hl,hl			;a01d   ; por cuatro mas: 32 casillas por fila
	add hl,hl			;a01e
	ld de,0db40h		;a01f   ; el mapa de clases
	add hl,de			;a022
	ld a,(ix+000h)		;a023   ; la x
	add a,008h		;a026   ; el centro del cuerpo
	srl a		;a028   ; entre ocho: la columna de casillas
	srl a		;a02a
	srl a		;a02c
	add a,l			;a02e
	ld l,a			;a02f
	ld a,003h		;a030
	cp (hl)			;a032   ; pared
	ret nz			;a033
	ld a,(ix+001h)		;a034   ; la y
	add a,006h		;a037   ; la baja seis lineas
	ld (ix+001h),a		;a039   ; la y
	jp empieza_a_caer		;a03c
mira_paredes:		; Si delante hay pared en alguna de cinco casillas, vuelve a la x de antes
	ld a,(ix+001h)		;a03f   ; la y
	and 0f8h		;a042   ; fuera los tres bits bajos: la fila de casillas por ocho
	ld l,a			;a044
	ld h,000h		;a045
	add hl,hl			;a047   ; por cuatro mas: 32 casillas por fila
	add hl,hl			;a048
	ld de,0db40h		;a049   ; el mapa de clases
	add hl,de			;a04c
	ld a,(ix+006h)		;a04d   ; mira a la derecha
	and a			;a050
	jp z,paredes_izquierda		;a051   ; salta si es cero: mira a la derecha
	ld a,00ch		;a054   ; el lado hacia el que mira
	jp paredes_casilla		;a056
paredes_izquierda:
	ld a,004h		;a059
paredes_casilla:
	add a,(ix+000h)		;a05b   ; la x
	srl a		;a05e   ; entre ocho: la columna de casillas
	srl a		;a060
	srl a		;a062
	add a,l			;a064
	ld l,a			;a065
	ld a,(hl)			;a066
	cp 003h		;a067
	jp z,paredes_atras		;a069
	ld de,00020h		;a06c   ; la casilla de abajo
	add hl,de			;a06f
	ld a,(hl)			;a070
	cp 003h		;a071   ; pared en la segunda
	jp z,paredes_atras		;a073
	add hl,de			;a076
	ld a,(hl)			;a077
	cp 003h		;a078   ; en la tercera
	jp z,paredes_atras		;a07a
	add hl,de			;a07d
	ld a,(hl)			;a07e
	cp 003h		;a07f   ; en la cuarta
	jp z,paredes_atras		;a081
	add hl,de			;a084
	ld a,(hl)			;a085
	cp 003h		;a086   ; y en la quinta
	ret nz			;a088
paredes_atras:
	ld a,(ix+002h)		;a089   ; la x de antes
	ld (ix+000h),a		;a08c   ; la x
	ret			;a08f

; ----------------------------------------------------------------------
; ===== MORIR =====
; ----------------------------------------------------------------------
se_hunde:		; Cae en el agua: baja recortada por la linea del agua hasta que desaparece
	ld hl,0d321h		;a090   ; el ruido de hundirse, por el canal C
	ld (08fa7h),hl		;a093   ; la lista del canal C
hundirse:
	ld ix,08fb6h		;a096   ; la x de Hundra
	ld a,090h		;a09a   ; solo se dibuja lo que queda por encima de la y 0x90
	sub (ix+001h)		;a09c   ; la y
	ld (09058h),a		;a09f   ; lineas de Hundra que se dibujan
	ei			;a0a2   ; espera al cuadro siguiente
	halt			;a0a3
	call vuelta_dibuja		;a0a4   ; sin mirar suelo ni teclas: solo dibujar
	ld c,(ix+004h)		;a0a7   ; el paso del salto
	ld b,000h		;a0aa
	ld hl,090f9h		;a0ac   ; son los datos de salto
	add hl,bc			;a0af
	ld a,(hl)			;a0b0   ; el paso del salto que llevaba, entre 1 y 5
	and a			;a0b1
	jp z,hundirse_uno		;a0b2   ; 0 pasa a 1
	cp 006h		;a0b5   ; 6 o mas, o negativo, pasa a 1
	jp nc,hundirse_uno		;a0b7
	jp hundirse_baja		;a0ba
hundirse_uno:
	ld a,001h		;a0bd
hundirse_baja:
	add a,(ix+001h)		;a0bf   ; la y
	ld (ix+001h),a		;a0c2   ; la y
	cp 088h		;a0c5   ; ya no queda nada fuera
	jp c,hundirse		;a0c7
	ld a,028h		;a0ca   ; otra vez las cuarenta lineas
	ld (09058h),a		;a0cc   ; lineas de Hundra que se dibujan
	ld a,(08ff6h)		;a0cf   ; los racimos guardados
	and a			;a0d2
	jp z,pierde_vida		;a0d3   ; salta si es cero: los racimos guardados
	dec a			;a0d6   ; el racimo guardado paga esta muerte
	ld (08ff6h),a		;a0d7   ; los racimos guardados
	jp mira_vidas		;a0da
pierde_vida:
	dec (ix+00fh)		;a0dd   ; las vidas
mira_vidas:
	ld a,(ix+00fh)		;a0e0   ; las vidas
	inc a			;a0e3   ; 0xFF: no quedaban
	jp nz,revive		;a0e4
fin_partida:		; Se acabaron las vidas: la habitacion entera cambia ocho veces de color y sale el letrero
	ld a,007h		;a0e7
	ld hl,08f8eh		;a0e9   ; los ocho colores con brillo, del ultimo al primero
fin_color:
	ei			;a0ec   ; espera al cuadro siguiente
	halt			;a0ed
	ex af,af'			;a0ee
	push hl			;a0ef
	ld e,(hl)			;a0f0
	rlc e		;a0f1   ; a la mitad alta: solo la tinta
	rlc e		;a0f3
	rlc e		;a0f5
	rlc e		;a0f7
	call colorea_habitacion		;a0f9   ; la habitacion entera
	ld b,005h		;a0fc   ; cinco cuadros mas
fin_espera:
	ei			;a0fe   ; cinco cuadros mas
	halt			;a0ff
	djnz fin_espera		;a100
	pop hl			;a102
	dec hl			;a103
	ex af,af'			;a104
	dec a			;a105
	jp p,fin_color		;a106
	call quita_armas		;a109
	ld hl,00000h		;a10c   ; los dos primeros tercios, en blanco
	ld bc,01000h		;a10f   ; 4096 bytes: dos tercios
	ld e,000h		;a112
	call rellena_vram		;a114
	ld de,09112h		;a117   ; "HAS FRACASADO EN TU MISION"
	ld bc,00309h		;a11a   ; fila 9, columna 3
	call escribe		;a11d
	ld de,0912dh		;a120   ; "HAS MUERTO"
	ld bc,00b0bh		;a123   ; fila 11, columna 11
	call escribe		;a126
	call pinta_rotulo		;a129
	call espera_tecla		;a12c
	call guarda_panel		;a12f   ; el panel, a la memoria: la partida siguiente lo necesita
	jp otra_partida		;a132
revive:		; Vuelve a empezar la habitacion con la energia llena
	call donde_revive		;a135
	ld a,0e5h		;a138   ; energia llena
	ld (08feeh),a		;a13a   ; la energia
	call llena_barra		;a13d
	call pon_vidas		;a140
	call pinta_habitacion		;a143   ; la habitacion, otra vez entera
	ld hl,00078h		;a146   ; 120 bytes: 40 lineas de tres
	ld (09059h),hl		;a149   ; bytes del muneco
	ld hl,0d744h		;a14c   ; el fondo de Hundra
	ld (0905bh),hl		;a14f   ; el bufer
	call guarda_fondo		;a152
	call borra_armas		;a155
	ld ix,08fb6h		;a158   ; la x de Hundra
	call borra_enemigos		;a15c
	call pone_objeto		;a15f
	call pone_enemigos		;a162
	jp bucle		;a165   ; y a seguir jugando
donde_revive:		; Donde vuelve a salir. Hay cinco casos apuntados a mano; lo demas, por el lado por el que entro
	ld hl,0344eh		;a168   ; la primera habitacion
	ld de,(08fe8h)		;a16b   ; la casilla del mapa
	and a			;a16f
	sbc hl,de		;a170
	jp z,revive_principio		;a172
	ld hl,034cah		;a175   ; fila 7, columna 22: el pozo del castillo
	and a			;a178
	sbc hl,de		;a179
	jp z,revive_pozo		;a17b
	ld de,0345eh		;a17e   ; fila 6, columnas 8 a 11
	ld hl,(08fe8h)		;a181   ; la casilla del mapa
	and a			;a184
	sbc hl,de		;a185
	ld a,l			;a187   ; solo mira el byte bajo de la resta
	cp 008h		;a188
	jp c,revive_isla		;a18a
	ld de,034b8h		;a18d   ; fila 7, columnas 13 a 18: el agua de debajo de los puentes
	ld hl,(08fe8h)		;a190   ; la casilla del mapa
	and a			;a193
	sbc hl,de		;a194   ; menos de 12: seis casillas
	ld a,l			;a196
	cp 00ch		;a197
	jp c,revive_agua		;a199
	ld hl,(08fe8h)		;a19c   ; la casilla del mapa
	ld de,03428h		;a19f   ; fila 5, columna 21: el foso de la entrada del castillo
	and a			;a1a2
	sbc hl,de		;a1a3
	jp z,revive_foso		;a1a5
	ld hl,(08fe8h)		;a1a8   ; la casilla del mapa
	ld de,(08feah)		;a1ab   ; la casilla de antes: si es mayor, es que venia de la derecha
	and a			;a1af
	sbc hl,de		;a1b0
	jp c,revive_derecha		;a1b2
	ld (ix+000h),028h		;a1b5   ; por la izquierda, en el aire y mirando a la derecha
	ld (ix+001h),03ch		;a1b9   ; la y
	ld (ix+002h),028h		;a1bd   ; la x de antes
	ld (ix+003h),03ch		;a1c1   ; la y de antes
	ld (ix+006h),001h		;a1c5   ; mira a la derecha
	ld (ix+004h),00ch		;a1c9   ; el paso del salto
	ld (ix+005h),001h		;a1cd   ; en el aire
	ld (ix+007h),000h		;a1d1   ; el dibujo
	ld (ix+00bh),000h		;a1d5   ; el dibujo de andar
	ret			;a1d9
revive_derecha:		; Por la derecha y mirando a la izquierda
	ld (ix+000h),0dch		;a1da   ; la x
	ld (ix+001h),03ch		;a1de   ; la y
	ld (ix+002h),0dch		;a1e2   ; la x de antes
	ld (ix+003h),03ch		;a1e6   ; la y de antes
	ld (ix+006h),000h		;a1ea   ; mira a la derecha
	ld (ix+004h),00ch		;a1ee   ; el paso del salto
	ld (ix+005h),001h		;a1f2   ; en el aire
	ld (ix+007h),000h		;a1f6   ; el dibujo
	ld (ix+00bh),000h		;a1fa   ; el dibujo de andar
	ret			;a1fe
revive_principio:
	ld (ix+000h),0a8h		;a1ff   ; la x
	ld (ix+001h),03ch		;a203   ; la y
	ld (ix+002h),0a8h		;a207   ; la x de antes
	ld (ix+003h),03ch		;a20b   ; la y de antes
	ld (ix+006h),001h		;a20f   ; mira a la derecha
	ld (ix+004h),00ch		;a213   ; el paso del salto
	ret			;a217
revive_pozo:		; Del pozo sale a la habitacion de encima, por el lado del que venia
	ld hl,(08fech)		;a218   ; la de antes de esa
	ld de,(08feah)		;a21b   ; la penultima casilla
	and a			;a21f
	sbc hl,de		;a220
	jp c,revive_pozo_izquierda		;a222
	ld (ix+000h),0d0h		;a225   ; la x
	ld (ix+001h),03ch		;a229   ; la y
	ld (ix+002h),0d0h		;a22d   ; la x de antes
	ld (ix+003h),03ch		;a231   ; la y de antes
	ld (ix+006h),000h		;a235   ; mira a la derecha
	ld (ix+004h),00ch		;a239   ; el paso del salto
	ld hl,0347ch		;a23d   ; y se inventa las casillas anteriores
	ld (08feah),hl		;a240   ; la casilla anterior
	ld hl,0347eh		;a243
	ld (08fech),hl		;a246   ; la de antes de esa
	jp revive_pozo_sube		;a249
revive_pozo_izquierda:
	ld (ix+000h),020h		;a24c   ; la x
	ld (ix+001h),03ch		;a250   ; la y
	ld (ix+002h),020h		;a254   ; la x de antes
	ld (ix+003h),03ch		;a258   ; la y de antes
	ld (ix+006h),001h		;a25c   ; mira a la derecha
	ld (ix+004h),00ch		;a260   ; el paso del salto
	ld hl,03478h		;a264
	ld (08feah),hl		;a267   ; la casilla anterior
	ld hl,03476h		;a26a
	ld (08fech),hl		;a26d   ; la de antes de esa
revive_pozo_sube:
	ld hl,0347ah		;a270   ; fila 6, columna 22
	ld (08fe8h),hl		;a273   ; la casilla del mapa
	ld hl,036fah		;a276
	ld (08ff1h),hl		;a279   ; la casilla del mapa de enemigos y objetos
	ld (ix+00dh),000h		;a27c   ; vueltas cayendo a tope
	ret			;a280
revive_isla:
	and a			;a281
	jp z,revive_agua		;a282   ; la primera y la ultima, como los puentes
	cp 006h		;a285
	jp z,revive_agua		;a287
	ld (ix+000h),040h		;a28a   ; la x
	ld (ix+001h),044h		;a28e   ; la y
	ld (ix+002h),040h		;a292   ; la x de antes
	ld (ix+003h),044h		;a296   ; la y de antes
	ld (ix+004h),00ch		;a29a   ; el paso del salto
	cp 004h		;a29e   ; la tercera
	jp z,revive_isla_3		;a2a0
	ret			;a2a3
revive_isla_3:
	ld (ix+000h),060h		;a2a4   ; la x
	ld (ix+002h),060h		;a2a8   ; la x de antes
	ret			;a2ac
revive_agua:		; Encima de la plataforma, que sale debajo
	ld (ix+000h),070h		;a2ad   ; la x
	ld (ix+001h),038h		;a2b1   ; la y
	ld (ix+002h),070h		;a2b5   ; la x de antes
	ld (ix+003h),038h		;a2b9   ; la y de antes
	ld (ix+005h),001h		;a2bd   ; en el aire
	ld (ix+004h),00ch		;a2c1   ; el paso del salto
	and a			;a2c5   ; la primera de la fila
	jp nz,revive_plataforma		;a2c6   ; salta si no es cero: el paso del salto
	ld (ix+000h),040h		;a2c9   ; la x
	ld (ix+002h),040h		;a2cd   ; la x de antes
revive_plataforma:
	ld a,(ix+006h)		;a2d1   ; mira a la derecha
	rra			;a2d4
	jp nc,revive_plataforma_izquierda		;a2d5
	ld a,048h		;a2d8
	ld (08ff3h),a		;a2da   ; la x de la plataforma
	ld a,004h		;a2dd
	ld (08ff4h),a		;a2df   ; hacia donde va la plataforma
	ret			;a2e2
revive_plataforma_izquierda:
	ld a,098h		;a2e3
	ld (08ff3h),a		;a2e5   ; la x de la plataforma
	ld a,0fch		;a2e8
	ld (08ff4h),a		;a2ea   ; hacia donde va la plataforma
	ret			;a2ed
revive_foso:		; Del foso sale al puente de encima, fila 4, columna 21
	ld (ix+000h),0b4h		;a2ee   ; la x
	ld (ix+001h),050h		;a2f2   ; la y
	ld (ix+002h),0b4h		;a2f6   ; la x de antes
	ld (ix+003h),050h		;a2fa   ; la y de antes
	ld (ix+005h),001h		;a2fe   ; en el aire
	ld (ix+004h),00ch		;a302   ; el paso del salto
	ld (ix+006h),000h		;a306   ; mira a la derecha
	ld (ix+00dh),000h		;a30a   ; vueltas cayendo a tope
	ld hl,033d8h		;a30e
	ld (08fe8h),hl		;a311   ; la casilla del mapa
	ld hl,03658h		;a314
	ld (08ff1h),hl		;a317   ; la casilla del mapa de enemigos y objetos
	ret			;a31a
pon_vidas:
	ld a,(ix+00fh)		;a31b   ; las vidas
	jp pinta_vidas		;a31e

; ----------------------------------------------------------------------
; ===== EL FINAL =====
; ----------------------------------------------------------------------
final:		; Con las tres reliquias, junto a la figura del arbol: el final
	call quita_armas		;a321
	ld hl,08939h		;a324   ; los efectos, para que suene el de coger algo
	ld (08384h),hl		;a327   ; el gancho de la interrupcion
	ld a,001h		;a32a
	call 00132h		;a32c   ; BIOS CHGCAP - Alternates the CAPS lamp status
	ld hl,0d3d6h		;a32f   ; son los datos de ef_coger
	ld (08fa7h),hl		;a332   ; la lista del canal C
	ld b,064h		;a335   ; cien cuadros
final_espera:
	ei			;a337   ; espera al cuadro siguiente
	halt			;a338
	djnz final_espera		;a339
	call empieza_musica		;a33b   ; y la musica
	ld hl,09481h		;a33e   ; la musica
	ld (08384h),hl		;a341   ; el gancho de la interrupcion
	ld hl,(08fe8h)		;a344   ; la casilla del mapa
	inc hl			;a347   ; la habitacion de al lado, columna 33: los dos barcos
	inc hl			;a348
	ld (08fe8h),hl		;a349   ; la casilla del mapa
	ei			;a34c   ; espera al cuadro siguiente
	halt			;a34d
	ld a,0a2h		;a34e   ; pantalla apagada mientras la monta
	out (099h),a		;a350   ; VDP: el valor de un registro
	ld a,081h		;a352
	out (099h),a		;a354   ; registro 1 del VDP
	call pinta_habitacion		;a356
	call guarda_panel		;a359   ; la partida siguiente necesita el panel
	ld de,09138h		;a35c   ; el letrero del final, que ocupa seis renglones
	ld bc,00010h		;a35f   ; fila 16, columna 0: encima del panel
	call escribe		;a362
	ei			;a365   ; espera al cuadro siguiente
	halt			;a366
	ld a,0e2h		;a367   ; pantalla encendida
	out (099h),a		;a369   ; VDP: el valor de un registro
	ld a,081h		;a36b
	out (099h),a		;a36d   ; registro 1 del VDP
	call espera_tecla		;a36f   ; una tecla y al menu
	jp otra_partida		;a372

; ----------------------------------------------------------------------
; ===== CAER DE MUY ALTO =====
; ----------------------------------------------------------------------
golpe:		; Ha caido de muy alto: la pantalla tiembla, Hundra se queda a medio caer y pierde energia
	ei			;a375   ; espera al cuadro siguiente
	halt			;a376
	ld hl,0d36dh		;a377   ; el ruido del golpe, por el canal C
	ld (08fa7h),hl		;a37a   ; la lista del canal C
	ld bc,0044ch		;a37d   ; una pausa de unas centesimas
golpe_espera:
	dec bc			;a380
	ld a,b			;a381   ; queda algo por hacer?
	or c			;a382
	jp nz,golpe_espera		;a383
	ld de,00200h		;a386   ; los nombres, corridos una fila: todo sube ocho lineas
	ld hl,05800h		;a389   ; la tabla de nombres, para escribir
	ld a,l			;a38c
	out (099h),a		;a38d   ; VDP: el byte bajo de la direccion
	ld a,h			;a38f
	out (099h),a		;a390   ; VDP: el byte alto
	ld l,0e0h		;a392   ; la casilla de abajo: 32 menos, contando desde cero
golpe_sube:
	ld a,l			;a394
	out (098h),a		;a395
	inc l			;a397
	dec de			;a398
	ld a,d			;a399   ; queda algo por hacer?
	or e			;a39a
	jp nz,golpe_sube		;a39b
	ld hl,05802h		;a39e   ; y la primera fila, en blanco
	ld bc,0001ch		;a3a1   ; 28 casillas
	ld e,000h		;a3a4
	call rellena_vram		;a3a6
	call fila_penultima		;a3a9   ; el dibujo de la fila que se ha quedado sin sitio
	ld b,004h		;a3ac   ; cuatro cuadros asi
golpe_cuadros:
	ei			;a3ae   ; espera al cuadro siguiente
	halt			;a3af
	djnz golpe_cuadros		;a3b0
	ld hl,05800h		;a3b2   ; cuatro cuadros despues, los nombres a su orden
	ld a,l			;a3b5
	out (099h),a		;a3b6   ; VDP: el byte bajo de la direccion
	ld a,h			;a3b8
	out (099h),a		;a3b9   ; VDP: el byte alto
	ld de,00200h		;a3bb   ; 512 nombres
	ld l,000h		;a3be
golpe_baja:
	ld a,l			;a3c0
	out (098h),a		;a3c1
	inc l			;a3c3
	dec de			;a3c4
	ld a,d			;a3c5   ; queda algo por hacer?
	or e			;a3c6
	jp nz,golpe_baja		;a3c7
	call fila_ultima		;a3ca   ; y el dibujo de esa fila, el bueno
	xor a			;a3cd
	ld (ix+007h),a		;a3ce   ; el dibujo
	ld (ix+00bh),a		;a3d1   ; el dibujo de andar
	ld (ix+004h),006h		;a3d4   ; a medio bajar del salto
	ld (ix+005h),001h		;a3d8   ; en el aire
	ld a,(08ff9h)		;a3dc   ; vueltas de invulnerable
	and a			;a3df
	ret nz			;a3e0   ; sin dano si es invulnerable
	ld a,001h		;a3e1
	ld (08fefh),a		;a3e3   ; hay dano
	ld b,(ix+010h)		;a3e6   ; lo que cayo
	srl b		;a3e9   ; la mitad de las vueltas que ha caido a tope
	ld a,(08ff0h)		;a3eb   ; el dano que queda por cobrar
	add a,b			;a3ee
	ld (08ff0h),a		;a3ef   ; el dano que queda por cobrar
	ret			;a3f2
fila_ultima:		; La fila 15 de la habitacion
	ld hl,0f102h		;a3f3
	ld bc,0e1e2h		;a3f6
	push bc			;a3f9
	jp manda_una_fila		;a3fa
fila_penultima:		; La fila 14 en el sitio de la 15
	ld hl,0e902h		;a3fd
	ld bc,0e0e2h		;a400
	push bc			;a403
manda_una_fila:		; Manda al VDP una fila de casillas de la pantalla de trabajo: HL el dibujo y BC los colores
	ld de,04f10h		;a404   ; la fila 15
	ld b,01ch		;a407
	di			;a409
	ld a,e			;a40a
	out (099h),a		;a40b   ; VDP: el byte bajo de la direccion
	ld a,d			;a40d
	out (099h),a		;a40e   ; VDP: el byte alto
una_fila_casilla:
	ld c,008h		;a410
una_fila_byte:
	ld a,(hl)			;a412
	out (098h),a		;a413
	ld a,020h		;a415
	add a,l			;a417   ; la linea de abajo de la casilla
	ld l,a			;a418
	dec c			;a419
	jp nz,una_fila_byte		;a41a
	inc l			;a41d
	djnz una_fila_casilla		;a41e
	pop hl			;a420
	ld de,06f10h		;a421   ; los colores
	ld a,e			;a424
	out (099h),a		;a425   ; VDP: el byte bajo de la direccion
	ld a,d			;a427
	out (099h),a		;a428   ; VDP: el byte alto
	ld b,01ch		;a42a
una_fila_color:
	ld c,008h		;a42c
una_fila_linea:
	ld a,(hl)			;a42e
	out (098h),a		;a42f
	dec c			;a431
	jp nz,una_fila_linea		;a432
	inc l			;a435
	djnz una_fila_color		;a436
	ei			;a438
	ret			;a439

; ----------------------------------------------------------------------
; ===== LA ENERGIA =====
; ----------------------------------------------------------------------
gasta_energia:		; Quita un punto de energia por vuelta mientras quede dano por cobrar
	ld a,(08fefh)		;a43a   ; hay dano
	and a			;a43d
	ret z			;a43e   ; vuelve si es cero: hay dano
	ld a,(08ff0h)		;a43f   ; el dano que queda por cobrar
	and a			;a442
	ret z			;a443   ; vuelve si es cero: el dano que queda por cobrar
	dec a			;a444
	ld (08ff0h),a		;a445   ; el dano que queda por cobrar
	ld a,010h		;a448   ; cualquier cosa que no sea cero
	call 00135h		;a44a   ; BIOS CHGSND - Alternates the 1-bit sound port status | BIOS CHGSND: el altavoz de las teclas, un clic por punto
	ld a,(08feeh)		;a44d   ; la energia
	dec a			;a450
	ld (08feeh),a		;a451   ; la energia
	cp 082h		;a454   ; 0x82: se ha vaciado
	jp z,energia_cero		;a456
	and 0f8h		;a459
	ld c,a			;a45b
	ld b,000h		;a45c
	ld hl,05003h		;a45e   ; la casilla de la barra: fila 16, linea 3
	add hl,bc			;a461
	ld a,(08feeh)		;a462   ; la energia
	and 007h		;a465   ; el bit dentro de la casilla
	inc a			;a467   ; cuantas veces gira el cero
	ld b,a			;a468
	ld a,0feh		;a469   ; un solo cero
energia_bit:
	rrca			;a46b
	djnz energia_bit		;a46c
	ld b,a			;a46e   ; la mascara con el pixel a cero
	di			;a46f
	ld a,l			;a470
	out (099h),a		;a471   ; VDP: el byte bajo de la direccion
	ld a,h			;a473
	out (099h),a		;a474   ; VDP: el byte alto
	in a,(098h)		;a476   ; la primera lectura no vale: es lo que el VDP ya tenia
	nop			;a478
	nop			;a479
	nop			;a47a
	nop			;a47b
	in a,(098h)		;a47c   ; esta si
	xor b			;a47e   ; quita un pixel de la barra
	cpl			;a47f
	ld b,a			;a480
	ld a,l			;a481
	out (099h),a		;a482   ; VDP: el byte bajo de la direccion
	ld a,h			;a484
	out (099h),a		;a485   ; VDP: el byte alto
	ld a,b			;a487
	out (098h),a		;a488   ; en dos lineas seguidas
	nop			;a48a
	nop			;a48b
	nop			;a48c
	nop			;a48d
	out (098h),a		;a48e
	ei			;a490
	xor a			;a491
	call 00135h		;a492   ; BIOS CHGSND - Alternates the 1-bit sound port status | y el altavoz, a cero
	ret			;a495
energia_cero:		; Barra vacia: una vida menos y otra vez llena, sin moverse del sitio
	ld a,0e5h		;a496
	ld (08feeh),a		;a498   ; la energia
	dec (ix+00fh)		;a49b   ; las vidas
	jp m,fin_partida		;a49e
	call pon_vidas		;a4a1
llena_barra:		; Pinta la barra entera: 103 pixeles por dos lineas
	ld hl,05083h		;a4a4   ; fila 16, columna 16, linea 3
	ld c,00ch		;a4a7
	di			;a4a9
barra_casilla:
	ld a,l			;a4aa
	out (099h),a		;a4ab   ; VDP: el byte bajo de la direccion
	ld a,h			;a4ad
	out (099h),a		;a4ae   ; VDP: el byte alto
	ld a,0ffh		;a4b0   ; ocho pixeles, linea 3
	out (098h),a		;a4b2
	ld a,0ffh		;a4b4   ; y linea 4
	out (098h),a		;a4b6
	ld a,l			;a4b8
	add a,008h		;a4b9   ; la casilla de al lado
	ld l,a			;a4bb
	dec c			;a4bc
	jp nz,barra_casilla		;a4bd
	ld a,l			;a4c0
	out (099h),a		;a4c1   ; VDP: el byte bajo de la direccion
	ld a,h			;a4c3
	out (099h),a		;a4c4   ; VDP: el byte alto
	ld a,0feh		;a4c6   ; la ultima, sin el pixel de la derecha
	out (098h),a		;a4c8   ; siete pixeles
	ld a,0feh		;a4ca
	out (098h),a		;a4cc
	ei			;a4ce
	ret			;a4cf
colorea_habitacion:		; Pone el mismo color E en las 16 filas y 28 columnas
	ld b,010h		;a4d0
	ld hl,06010h		;a4d2   ; son los datos de enemigo_25
colorea_fila:
	ld c,0e0h		;a4d5
	ld a,l			;a4d7
	out (099h),a		;a4d8   ; VDP: el byte bajo de la direccion
	ld a,h			;a4da
	out (099h),a		;a4db   ; VDP: el byte alto
colorea_byte:
	ld a,e			;a4dd
	out (098h),a		;a4de
	dec c			;a4e0
	jp nz,colorea_byte		;a4e1
	inc h			;a4e4
	djnz colorea_fila		;a4e5
	ret			;a4e7

; ----------------------------------------------------------------------
; ===== CONTRA QUE DAN LAS ARMAS =====
; ----------------------------------------------------------------------
arma_choca:		; Mira si el arma IX da en un enemigo, en el decorado o en el borde
	ld iy,09239h		;a4e8   ; la x del enemigo 1
	call arma_enemigo		;a4ec
	ld iy,0924ch		;a4ef   ; el enemigo 2
	call arma_enemigo		;a4f3
	ld iy,0925fh		;a4f6   ; el enemigo 3
	call arma_enemigo		;a4fa
	call clase_en		;a4fd   ; y el decorado
	jp nz,arma_acaba		;a500   ; cualquier casilla que no sea aire
	ld a,(ix+004h)		;a503   ; hacia donde va: 1, derecha
	and a			;a506   ; hacia la izquierda?
	jp z,arma_borde_izquierdo		;a507   ; salta si es cero: hacia donde va: 1, derecha
	ld a,(ix+000h)		;a50a   ; la x
	cp 0e7h		;a50d   ; el borde de la derecha
	ret c			;a50f
arma_acaba:
	ld (ix+008h),001h		;a510   ; dara en algo: fuera en la vuelta siguiente
	ret			;a514
arma_borde_izquierdo:
	ld a,(ix+000h)		;a515   ; la x
	cp 017h		;a518
	ret nc			;a51a
	ld (ix+008h),001h		;a51b   ; ha dado en algo
	ret			;a51f
clase_en:		; Clase de la casilla en la que esta IX
	ld a,(ix+001h)		;a520   ; la y
	and 0f8h		;a523   ; fuera los tres bits bajos: la fila de casillas por ocho
	ld l,a			;a525
	ld h,000h		;a526
	add hl,hl			;a528   ; por cuatro mas: 32 casillas por fila
	add hl,hl			;a529
	ld de,0db40h		;a52a   ; el mapa de clases
	add hl,de			;a52d
	ld a,(ix+000h)		;a52e   ; la x
	srl a		;a531   ; entre ocho: la columna de casillas
	srl a		;a533
	srl a		;a535
	add a,l			;a537
	ld l,a			;a538
	ld a,(hl)			;a539
	and a			;a53a
	ret			;a53b
arma_enemigo:		; Mira si el arma IX da en el enemigo IY
	ld a,(ix+007h)		;a53c   ; en el aire
	and a			;a53f
	ret z			;a540   ; vuelve si es cero: en el aire
	ld a,(iy+00ah)		;a541   ; esta
	and a			;a544
	ret z			;a545   ; vuelve si es cero: esta
	ld a,(iy+00bh)		;a546   ; es un objeto
	and a			;a549
	ret nz			;a54a   ; a los objetos no les hace nada
	ld a,(iy+00eh)		;a54b   ; revienta
	and a			;a54e
	ret nz			;a54f   ; ya esta reventando
	ld a,(iy+00ch)		;a550   ; el tipo
	and a			;a553
	ret z			;a554   ; ni a la plataforma
	ld b,(ix+000h)		;a555   ; la x
	ld c,(ix+001h)		;a558   ; la y
	ld a,(iy+000h)		;a55b   ; la x
	add a,010h		;a55e   ; menos de 16 pixeles a cada lado
	cp b			;a560
	ret c			;a561
	sub 020h		;a562   ; de +16 a -16
	cp b			;a564
	ret nc			;a565
	ld a,(iy+001h)		;a566   ; la y
	add a,010h		;a569   ; y menos de 16 en vertical
	cp c			;a56b
	ret c			;a56c
	sub 020h		;a56d   ; de +16 a -16
	cp c			;a56f
	ret nc			;a570
	ld (iy+00eh),001h		;a571   ; el enemigo revienta
	ld (ix+008h),001h		;a575   ; y el arma se acaba
	xor a			;a579
	ld (0924bh),a		;a57a   ; IX+0x12 de los tres enemigos; nadie lo lee
	ld (0925eh),a		;a57d
	ld (09271h),a		;a580
	ld hl,0d3afh		;a583   ; el ruido de darle, por el canal A
	ld (08fa3h),hl		;a586   ; la lista del canal A
	ret			;a589
tira_arma:		; Busca un hueco libre de los dos
	ld ix,09346h		;a58a   ; el arma 1
	ld a,(ix+007h)		;a58e   ; en el aire
	and a			;a591
	jp z,arma_sale		;a592   ; salta si es cero: en el aire
	ld ix,09351h		;a595   ; el arma 2
	ld a,(ix+007h)		;a599   ; en el aire
	and a			;a59c
	jp z,arma_sale		;a59d   ; salta si es cero: en el aire
	ld ix,08fb6h		;a5a0   ; la x de Hundra
	ret			;a5a4
arma_sale:
	ld (ix+007h),001h		;a5a5   ; en el aire
	ld a,(08fbch)		;a5a9   ; hacia donde mira Hundra
	and a			;a5ac
	jp nz,arma_sale_derecha		;a5ad   ; salta si no es cero: hacia donde mira Hundra
	ld a,(08fb6h)		;a5b0   ; la x de Hundra
	ld (ix+000h),a		;a5b3   ; la x
	ld (ix+002h),a		;a5b6   ; la x de antes
	ld a,(08fb7h)		;a5b9   ; la y de Hundra
	add a,010h		;a5bc
	and 0f8h		;a5be   ; a la altura de la mano y en linea con las casillas
	ld (ix+001h),a		;a5c0   ; la y
	ld (ix+003h),a		;a5c3   ; la y de antes
	jp arma_apunta		;a5c6
arma_sale_derecha:
	ld a,(08fb6h)		;a5c9   ; la x de Hundra
	add a,010h		;a5cc   ; y por delante
	ld (ix+000h),a		;a5ce   ; la x
	ld (ix+002h),a		;a5d1   ; la x de antes
	ld a,(08fb7h)		;a5d4   ; la y de Hundra
	add a,010h		;a5d7
	and 0f8h		;a5d9
	ld (ix+001h),a		;a5db   ; la y
	ld (ix+003h),a		;a5de   ; la y de antes
arma_apunta:
	ld a,(08fbch)		;a5e1   ; hacia donde mira Hundra
	ld (ix+004h),a		;a5e4   ; hacia donde va: 1, derecha
	ld de,00000h		;a5e7   ; +5, +6, +9 y +10: nadie los lee en esta version
	ld (ix+005h),e		;a5ea
	ld (ix+006h),d		;a5ed
	xor a			;a5f0
	ld (0934fh),a		;a5f1   ; el +9 del arma 1
	ld (0935ah),a		;a5f4   ; y el de la 2
	ld (ix+009h),001h		;a5f7
	ld (ix+00ah),00ah		;a5fb
	ld ix,08fb6h		;a5ff   ; la x de Hundra
	ret			;a603

; ----------------------------------------------------------------------
; ===== ENEMIGOS Y OBJETOS =====
; Tres huecos de 19 bytes: 0x9239, 0x924C y 0x925F. +0 x, +1 y, +2 y +3 las de antes, +4 y +5 el movimiento, +6 mira a la derecha,
; +8 el dibujo, +10 esta, +11 es un objeto, +12 el tipo, +13 su numero (1-3), +14 y +15 revienta, +16 y +17 aparece.
; ----------------------------------------------------------------------
cae_objeto:		; Un objeto recien salido cae hasta que toca algo
	ld ix,09239h		;a604   ; solo el hueco 1 puede llevar un objeto
	ld a,(ix+00ah)		;a608   ; esta
	and a			;a60b
	jp z,cae_objeto_fin		;a60c   ; salta si es cero: esta
	ld a,(ix+00bh)		;a60f   ; es un objeto
	and a			;a612
	jp z,cae_objeto_fin		;a613   ; salta si es cero: es un objeto
	ld a,(ix+005h)		;a616   ; el movimiento en x
	and a			;a619
	jp z,cae_objeto_fin		;a61a   ; salta si es cero: el movimiento en x
	ld c,(ix+004h)		;a61d   ; el movimiento en y, o el paso
	ld b,000h		;a620
	ld hl,090f9h		;a622   ; con la tabla del salto, desde la mitad
	add hl,bc			;a625
	ld a,(hl)			;a626
	add a,(ix+001h)		;a627   ; la y
	ld (ix+001h),a		;a62a   ; la y
	call clases_abajo		;a62d
	jp z,cae_objeto_sigue		;a630   ; sigue en el aire
	ld (ix+004h),006h		;a633   ; ha tocado: vuelve a un paso de los de subir
cae_objeto_sigue:
	ld a,(ix+004h)		;a637   ; el movimiento en y, o el paso
	cp 017h		;a63a   ; el paso mas rapido es el 0x17
	jp z,cae_objeto_fin		;a63c
	inc (ix+004h)		;a63f   ; el movimiento en y, o el paso
cae_objeto_fin:
	ld ix,08fb6h		;a642   ; la x de Hundra
	ret			;a646
clases_lado:		; Junta las clases de tres casillas en vertical, a B pixeles de la x de IX. Z si todo es aire
	ld a,(ix+001h)		;a647   ; la y
	and 0f8h		;a64a   ; fuera los tres bits bajos: la fila de casillas por ocho
	ld l,a			;a64c
	ld h,000h		;a64d
	add hl,hl			;a64f   ; por cuatro mas: 32 casillas por fila
	add hl,hl			;a650
	ld de,0db40h		;a651   ; el mapa de clases
	add hl,de			;a654
	ld a,(ix+000h)		;a655   ; la x
	add a,b			;a658
	srl a		;a659   ; entre ocho: la columna de casillas
	srl a		;a65b
	srl a		;a65d
	add a,l			;a65f
	ld l,a			;a660
	ld a,(hl)			;a661
	ld de,00020h		;a662
	add hl,de			;a665
	or (hl)			;a666   ; la casilla de abajo
	add hl,de			;a667
	or (hl)			;a668   ; y la de mas abajo
	ret			;a669
clases_arriba:		; Lo mismo con tres casillas en horizontal, por encima
	ld a,(ix+001h)		;a66a   ; la y
	sub 006h		;a66d
	and 0f8h		;a66f
	jp clases_fila		;a671
clases_abajo:		; Y por debajo
	ld a,(ix+001h)		;a674   ; la y
	add a,016h		;a677
	and 0f8h		;a679   ; fuera los tres bits bajos: la fila de casillas por ocho
clases_fila:
	ld l,a			;a67b
	ld h,000h		;a67c
	add hl,hl			;a67e   ; por cuatro mas: 32 casillas por fila
	add hl,hl			;a67f
	ld de,0db40h		;a680   ; el mapa de clases
	add hl,de			;a683
	ld a,(ix+000h)		;a684   ; la x
	srl a		;a687   ; entre ocho: la columna de casillas
	srl a		;a689
	srl a		;a68b
	add a,l			;a68d
	ld l,a			;a68e
	ld a,(hl)			;a68f
	inc l			;a690
	or (hl)			;a691   ; la de la derecha
	inc l			;a692
	or (hl)			;a693   ; y la otra
	ret			;a694
mueve_enemigo:		; Salta a la rutina de su tipo
	ld a,(ix+00ah)		;a695   ; esta
	and a			;a698
	ret z			;a699   ; vuelve si es cero: esta
	ld a,(ix+00bh)		;a69a   ; es un objeto
	and a			;a69d
	ret nz			;a69e   ; los objetos no van por aqui
	ld c,(ix+00ch)		;a69f   ; el tipo
	sla c		;a6a2   ; dos bytes por rutina
	ld b,000h		;a6a4
	ld hl,09312h		;a6a6   ; la tabla de rutinas
	add hl,bc			;a6a9
	ld a,(hl)			;a6aa
	inc hl			;a6ab
	ld h,(hl)			;a6ac
	ld l,a			;a6ad
	jp (hl)			;a6ae
dibujo_enemigo:		; Pone en IX+8 el dibujo que toca
	ld a,(ix+00bh)		;a6af   ; es un objeto
	and a			;a6b2
	ret nz			;a6b3   ; vuelve si no es cero: es un objeto
	ld a,(ix+00eh)		;a6b4   ; revienta
	and a			;a6b7
	jp nz,revienta		;a6b8   ; reventando
	ld a,(ix+010h)		;a6bb   ; aparece
	and a			;a6be
	jp nz,aparece		;a6bf   ; apareciendo
	ld a,(ix+006h)		;a6c2   ; mira a la derecha
	rra			;a6c5
	jp c,enemigo_derecha		;a6c6
	ld hl,09272h		;a6c9   ; los de mirar a la izquierda
	jp enemigo_dibujo		;a6cc
enemigo_derecha:
	ld hl,092c2h		;a6cf   ; son los datos de enemigos_derecha
enemigo_dibujo:
	ld c,(ix+00ch)		;a6d2   ; el tipo
	sla c		;a6d5   ; ocho bytes por tipo: cuatro dibujos
	sla c		;a6d7
	sla c		;a6d9
	ld b,000h		;a6db
	add hl,bc			;a6dd
	ld a,(ix+000h)		;a6de   ; la x
	and 006h		;a6e1   ; el dibujo sale de la x: ya viene corrido 0, 2, 4 o 6 pixeles
	ld c,a			;a6e3
	ld b,000h		;a6e4
	add hl,bc			;a6e6
	ld a,(hl)			;a6e7
	ld (ix+008h),a		;a6e8   ; el dibujo, byte bajo
	inc hl			;a6eb
	ld a,(hl)			;a6ec
	ld (ix+009h),a		;a6ed   ; el dibujo, byte alto
	ret			;a6f0
limpia_enemigos:
	ld ix,09239h		;a6f1   ; la x del enemigo 1
	call limpia_enemigo		;a6f5
	ld ix,0924ch		;a6f8   ; el enemigo 2
	call limpia_enemigo		;a6fc
	ld ix,0925fh		;a6ff   ; el enemigo 3
	call limpia_enemigo		;a703
	ld ix,08fb6h		;a706   ; la x de Hundra
	ret			;a70a
limpia_enemigo:		; Deja de reventar, de aparecer y de estar
	xor a			;a70b
	ld (ix+00eh),a		;a70c   ; revienta
	ld (ix+00fh),a		;a70f   ; por donde va reventando
	ld (ix+010h),a		;a712   ; aparece
	ld (ix+011h),a		;a715   ; por donde va apareciendo
	ld (ix+012h),a		;a718
	ld (ix+00ah),a		;a71b   ; esta
	ret			;a71e
borra_enemigos:		; Pone a cero los tres huecos y les da su numero
	ld hl,09239h		;a71f   ; la x del enemigo 1
	ld de,0923ah		;a722
	ld bc,00035h		;a725   ; tres veces 19 menos tres
	ld (hl),000h		;a728
	ldir		;a72a
	ld ix,09239h		;a72c   ; la x del enemigo 1
	ld (ix+00dh),001h		;a730   ; que hueco es
	ld ix,0924ch		;a734   ; el enemigo 2
	ld (ix+00dh),002h		;a738   ; que hueco es
	ld ix,0925fh		;a73c   ; el enemigo 3
	ld (ix+00dh),003h		;a740   ; que hueco es
	ld ix,08fb6h		;a744   ; la x de Hundra
	ret			;a748
pone_enemigos:		; Pone los enemigos de la habitacion
	ld ix,09239h		;a749   ; la x del enemigo 1
	ld hl,0d6b4h		;a74d   ; el fondo del enemigo 1
	call pone_enemigo		;a750
	ld ix,0924ch		;a753   ; el enemigo 2
	ld hl,0d6e4h		;a757   ; el fondo del enemigo 2
	call pone_enemigo		;a75a
	ld ix,0925fh		;a75d   ; el enemigo 3
	ld hl,0d714h		;a761   ; el fondo del enemigo 3
	call pone_enemigo		;a764
	ld ix,08fb6h		;a767   ; la x de Hundra
	ret			;a76b
pone_enemigo:
	ld de,(08ff1h)		;a76c   ; la casilla del mapa de enemigos y objetos
	ld a,(ix+00bh)		;a770   ; es un objeto
	and a			;a773
	ret nz			;a774   ; el hueco lo tiene un objeto
	ld a,(de)			;a775
	and a			;a776   ; el bit 7: aqui hay enemigos
	jp p,sin_enemigo		;a777   ; sin el bit 7, no hay
	ld (ix+00bh),000h		;a77a   ; es un objeto
	ld (ix+00ah),001h		;a77e   ; esta
	push hl			;a782
	call elige_enemigo		;a783
	call dibujo_enemigo		;a786
	ld hl,00030h		;a789   ; 48 bytes
	ld (09059h),hl		;a78c   ; bytes del muneco
	pop hl			;a78f
	ld (0905bh),hl		;a790   ; el bufer
	di			;a793   ; que no entre una interrupcion: la pila va a estar en una tabla
	call guarda_fondo		;a794
	ei			;a797   ; la pila, otra vez en su sitio
	ret			;a798
sin_enemigo:
	push hl			;a799
	call sitio_al_azar		;a79a   ; busca un sitio al azar igual, aunque no salga nada
	ld (ix+00ah),000h		;a79d   ; esta
	ld (ix+00bh),000h		;a7a1   ; es un objeto
	ld hl,00030h		;a7a5   ; 48 bytes: 16 lineas de tres
	ld (09059h),hl		;a7a8   ; bytes del muneco
	pop hl			;a7ab
	ld (0905bh),hl		;a7ac   ; el bufer
	di			;a7af   ; que no entre una interrupcion: la pila va a estar en una tabla
	call guarda_fondo		;a7b0
	ret			;a7b3
elige_enemigo:		; Los bits 4 y 5 dicen que clase de enemigos hay; el tipo, al azar
	ld a,(de)			;a7b4
	and 030h		;a7b5
	jp z,elige_0		;a7b7
	cp 010h		;a7ba   ; 1: los del agua
	jp z,enemigo_agua		;a7bc
	cp 020h		;a7bf   ; 2
	jp z,elige_6		;a7c1
	ld a,r		;a7c4   ; 3: tipo 9 o 3
	rra			;a7c6   ; un dado de dos caras
	jp nc,elige_3		;a7c7
	ld (ix+00ch),009h		;a7ca   ; el tipo
	jp enemigo_al_azar		;a7ce
elige_3:
	ld (ix+00ch),003h		;a7d1   ; el tipo
	jp enemigo_al_azar		;a7d5
elige_0:
	ld a,r		;a7d8   ; 0: tipo 2, 5, 7 u 8
	and 003h		;a7da
	jp z,elige_2		;a7dc   ; a suertes entre cuatro
	cp 001h		;a7df
	jp z,elige_5		;a7e1
	cp 002h		;a7e4
	jp z,elige_7		;a7e6
	ld (ix+00ch),008h		;a7e9   ; el tipo
	jp enemigo_onda		;a7ed
elige_2:
	ld (ix+00ch),002h		;a7f0   ; el tipo
enemigo_al_azar:		; Velocidad al azar en los dos ejes: -6, -2, 2 o 6
	ld a,r		;a7f4   ; el registro R hace de dado
	and 00ch		;a7f6   ; 0, 4, 8 o 12
	sub 006h		;a7f8
	ld (ix+004h),a		;a7fa   ; el movimiento en y, o el paso
	ld a,r		;a7fd
	and 00ch		;a7ff
	sub 006h		;a801   ; a -6, -2, 2 o 6
	ld (ix+005h),a		;a803   ; el movimiento en x
	ld a,(ix+005h)		;a806   ; el movimiento en x
	and 080h		;a809   ; mira hacia donde va
	xor 080h		;a80b   ; el signo al reves: 1 si va a la derecha
	rlca			;a80d
	ld (ix+006h),a		;a80e   ; mira a la derecha
	jp sitio_al_azar		;a811
elige_5:
	ld (ix+00ch),005h		;a814   ; el tipo
	jp enemigo_al_azar		;a818
elige_7:
	ld (ix+00ch),007h		;a81b   ; el tipo
enemigo_onda:		; Los que van y vienen: a la derecha, a dos pixeles por vuelta y en un punto cualquiera de la onda
	ld a,r		;a81f
	and 01fh		;a821
	ld (ix+004h),a		;a823   ; el movimiento en y, o el paso
	ld (ix+005h),002h		;a826   ; el movimiento en x
	ld (ix+006h),001h		;a82a   ; mira a la derecha
	jp sitio_al_azar		;a82e
enemigo_agua:		; El hueco 1 es la plataforma y los otros dos, los que saltan del agua
	ld a,(ix+00dh)		;a831   ; que hueco es
	dec a			;a834
	jp z,enemigo_plataforma		;a835
	ld (ix+00ch),001h		;a838   ; tipo 1
	ld (ix+001h),082h		;a83c   ; desde debajo del agua
	ld (ix+003h),082h		;a840   ; la y de antes
	ld a,(08fc2h)		;a844   ; el contador de vueltas
	and 07fh		;a847   ; 0 a 127
	add a,020h		;a849   ; en una x que sale del contador de vueltas
	ld (ix+000h),a		;a84b   ; la x
	ld (ix+002h),a		;a84e   ; la x de antes
	ld a,r		;a851   ; y hacia un lado al azar
	and 001h		;a853
	ld (ix+006h),a		;a855   ; mira a la derecha
	ld a,(ix+00dh)		;a858   ; que hueco es
	sub 002h		;a85b   ; cada uno en un punto del salto
	sla a		;a85d   ; 0 o 4
	sla a		;a85f
	ld (ix+004h),a		;a861   ; el movimiento en y, o el paso
	ret			;a864
enemigo_plataforma:		; Tipo 0
	ld (ix+002h),000h		;a865   ; la x de antes
	ld a,(08ff3h)		;a869   ; donde la dejo la habitacion de al lado
	ld (ix+000h),a		;a86c   ; la x
	ld (ix+002h),a		;a86f   ; la x de antes
	ld (ix+001h),078h		;a872   ; la y
	ld (ix+003h),078h		;a876   ; la y de antes
	ld a,(08ff4h)		;a87a   ; hacia donde va la plataforma
	ld (ix+006h),a		;a87d   ; mira a la derecha
	ret			;a880
elige_6:
	ld a,r		;a881
	rra			;a883
	jp nc,elige_4		;a884
	ld (ix+00ch),006h		;a887   ; el tipo
	jp enemigo_al_azar		;a88b
elige_4:
	ld (ix+00ch),004h		;a88e   ; el tipo
	jp enemigo_al_azar		;a892
sitio_al_azar:		; Busca un sitio en el que no haya nada, tirando de R hasta que lo encuentra
	ld a,r		;a895
	and 007h		;a897
	rla			;a899   ; por dieciseis
	rla			;a89a
	rla			;a89b
	rla			;a89c
	add a,040h		;a89d   ; x: 0x40, 0x50... 0xB0
	or (ix+00dh)		;a89f   ; y el numero del enemigo, para que no salgan juntos
	ld (ix+000h),a		;a8a2   ; la x
	ld (ix+002h),a		;a8a5   ; la x de antes
	ld a,r		;a8a8
	and 038h		;a8aa
	add a,028h		;a8ac   ; y: 0x28, 0x30... 0x60
	or (ix+00dh)		;a8ae   ; que hueco es
	ld (ix+001h),a		;a8b1   ; la y
	ld (ix+003h),a		;a8b4   ; la y de antes
	call clases_9		;a8b7
	and a			;a8ba
	jp nz,sitio_al_azar		;a8bb   ; hay algo: otro sitio
	ld (ix+00ah),001h		;a8be   ; esta
	ret			;a8c2
clases_9:		; Junta las clases de 3 x 3 casillas
	ld a,(ix+001h)		;a8c3   ; la y
	and 0f8h		;a8c6   ; fuera los tres bits bajos: la fila de casillas por ocho
	ld l,a			;a8c8
	ld h,000h		;a8c9
	add hl,hl			;a8cb   ; por cuatro mas: 32 casillas por fila
	add hl,hl			;a8cc
	ld de,0db40h		;a8cd   ; el mapa de clases
	add hl,de			;a8d0
	ld a,(ix+000h)		;a8d1   ; la x
	srl a		;a8d4   ; entre ocho: la columna de casillas
	srl a		;a8d6
	srl a		;a8d8
	add a,l			;a8da
	ld l,a			;a8db
	ld a,(hl)			;a8dc
	inc l			;a8dd
	or (hl)			;a8de   ; tres casillas de la primera fila
	inc l			;a8df
	or (hl)			;a8e0
	ld de,0001eh		;a8e1   ; la fila siguiente
	add hl,de			;a8e4
	or (hl)			;a8e5
	inc l			;a8e6
	or (hl)			;a8e7
	inc l			;a8e8
	or (hl)			;a8e9
	add hl,de			;a8ea
	or (hl)			;a8eb   ; y tres de la tercera
	inc l			;a8ec
	or (hl)			;a8ed
	inc l			;a8ee
	or (hl)			;a8ef
	ret			;a8f0   ; cero si las nueve estan libres
pone_objeto:		; Pone el objeto de la habitacion, si lo hay
	ld ix,09239h		;a8f1   ; la x del enemigo 1
	ld hl,(08ff1h)		;a8f5   ; la casilla del mapa de enemigos y objetos
	ld (ix+00ah),000h		;a8f8   ; esta
	ld c,(hl)			;a8fc
	inc hl			;a8fd
	ld b,(hl)			;a8fe
	ld a,c			;a8ff
	bit 3,a		;a900   ; el bit 3: hay objeto
	jp z,pone_objeto_fin		;a902   ; no hay objeto
	ld a,b			;a905
	and 0f0h		;a906   ; la x, en los cuatro bits altos
	ld h,a			;a908
	ld a,b			;a909
	and 00fh		;a90a   ; la y, en los bajos, por ocho
	rla			;a90c   ; por ocho
	rla			;a90d
	rla			;a90e
	ld (ix+001h),a		;a90f   ; la y
	ld (ix+003h),a		;a912   ; la y de antes
	ld (ix+000h),h		;a915   ; la x
	ld (ix+002h),h		;a918   ; la x de antes
	call dibujo_objeto		;a91b
	ld (ix+008h),l		;a91e   ; el dibujo, byte bajo
	ld (ix+009h),h		;a921   ; el dibujo, byte alto
	ld (ix+004h),00ch		;a924   ; en el aire: cae hasta el suelo
	ld (ix+005h),001h		;a928   ; el movimiento en x
	ld (ix+00bh),001h		;a92c   ; es un objeto
	ld (ix+00ah),001h		;a930   ; esta
	ld hl,00030h		;a934   ; 48 bytes: 16 lineas de tres
	ld (09059h),hl		;a937   ; bytes del muneco
	ld hl,0d6b4h		;a93a   ; el fondo del enemigo 1
	ld (0905bh),hl		;a93d   ; el bufer
	di			;a940   ; que no entre una interrupcion: la pila va a estar en una tabla
	call guarda_fondo		;a941
	ei			;a944   ; la pila, otra vez en su sitio
pone_objeto_fin:
	ld ix,08fb6h		;a945   ; la x de Hundra
	ret			;a949
dibujo_objeto:		; HL = el dibujo del objeto de los bits 0-2
	ld a,c			;a94a
	and 007h		;a94b
	ld hl,07050h		;a94d   ; son los datos de objeto_0
	ret z			;a950
	ld de,00060h		;a951   ; 96 bytes cada uno
dibujo_objeto_busca:
	add hl,de			;a954
	dec a			;a955
	jp nz,dibujo_objeto_busca		;a956
	ret			;a959
devuelve_objetos:		; Al empezar una partida, los objetos cogidos en la anterior vuelven a su casilla
	ld hl,08ffch		;a95a   ; la lista de objetos cogidos
	ld b,014h		;a95d   ; sitio para veinte
devuelve_objeto:
	ld e,(hl)			;a95f
	inc hl			;a960
	ld d,(hl)			;a961
	inc hl			;a962
	ld a,(hl)			;a963   ; el byte que tenia, con su bit 3
	inc hl			;a964
	ld (de),a			;a965
	djnz devuelve_objeto		;a966
	ld hl,08ffch		;a968   ; la lista de objetos cogidos
	ld (08ffah),hl		;a96b   ; la lista, vacia
	ld de,08ffdh		;a96e
	ld bc,0003bh		;a971   ; 60 bytes a cero
	ld (hl),000h		;a974
	ldir		;a976
	ret			;a978
reaparece:		; Otro enemigo en el mismo sitio, o donde le toque a su tipo
	ld b,(ix+002h)		;a979   ; la x de antes
	ld c,(ix+003h)		;a97c   ; la y de antes
	push bc			;a97f   ; la posicion vieja, a salvo
	call elige_enemigo		;a980
	pop bc			;a983
	ld (ix+002h),b		;a984   ; la x de antes
	ld (ix+003h),c		;a987   ; la y de antes
	ret			;a98a

; ----------------------------------------------------------------------
; ===== COMO SE MUEVE CADA TIPO =====
; ----------------------------------------------------------------------
mueve_plataforma:		; Tipo 0: la plataforma va y viene
	ld a,(ix+002h)		;a98b   ; la x de antes
	cp 006h		;a98e
	call c,plataforma_derecha		;a990   ; en el borde izquierdo, a la derecha
	ld a,(ix+000h)		;a993   ; la x
	cp 0eah		;a996
	call nc,plataforma_izquierda		;a998   ; y al reves
	ld a,(ix+000h)		;a99b   ; la x
	add a,(ix+006h)		;a99e   ; mira a la derecha
	ld (ix+000h),a		;a9a1   ; la x
	ld (08ff3h),a		;a9a4   ; para la habitacion siguiente
	ld a,(09056h)		;a9a7   ; va montada en la plataforma
	and a			;a9aa
	ret z			;a9ab   ; vuelve si es cero: va montada en la plataforma
	ld a,(08fb6h)		;a9ac   ; y se mueve con ella
	add a,(ix+006h)		;a9af   ; mira a la derecha
	ld (08fb6h),a		;a9b2   ; la x de Hundra
	ret			;a9b5
plataforma_derecha:
	ld a,004h		;a9b6
	ld (08ff4h),a		;a9b8   ; hacia donde va la plataforma
	ld (ix+006h),a		;a9bb   ; mira a la derecha
	ret			;a9be
plataforma_izquierda:
	ld a,0fch		;a9bf
	ld (08ff4h),a		;a9c1   ; hacia donde va la plataforma
	ld (ix+006h),a		;a9c4   ; mira a la derecha
	ret			;a9c7
mueve_pez:		; Tipo 1: salta del agua en arco, con la misma tabla que el salto de Hundra
	inc (ix+004h)		;a9c8   ; el movimiento en y, o el paso
	ld c,(ix+004h)		;a9cb   ; el movimiento en y, o el paso
	srl c		;a9ce   ; un paso cada dos vueltas
	ld b,000h		;a9d0
	ld hl,090f9h		;a9d2   ; son los datos de salto
	add hl,bc			;a9d5
	ld a,(hl)			;a9d6
	add a,(ix+001h)		;a9d7   ; la y
	ld (ix+001h),a		;a9da   ; la y
	ld a,(ix+006h)		;a9dd   ; mira a la derecha
	sla a		;a9e0   ; dos pixeles hacia su lado: 0 o 1 pasa a -2 o 2
	sla a		;a9e2
	sub 002h		;a9e4
	add a,(ix+000h)		;a9e6   ; la x
	ld (ix+000h),a		;a9e9   ; la x
	ld de,(08ff1h)		;a9ec   ; la casilla del mapa de enemigos y objetos
	ld a,(ix+001h)		;a9f0   ; la y
	cp 083h		;a9f3   ; otra vez en el agua: vuelve a empezar en otro sitio
	jp nc,reaparece		;a9f5   ; se ha acabado el salto
	ld a,(ix+000h)		;a9f8   ; la x
	cp 006h		;a9fb
	jp c,reaparece		;a9fd   ; por la izquierda
	cp 0eah		;aa00
	jp nc,reaparece		;aa02   ; por la derecha
	ret			;aa05
persigue:		; Va hacia Hundra, acelerando poco a poco
	ld a,(ix+005h)		;aa06   ; el movimiento en x
	sra a		;aa09   ; la velocidad va en cuartos de pixel
	sra a		;aa0b
	add a,(ix+000h)		;aa0d   ; la x
	ld (ix+000h),a		;aa10   ; la x
	ld a,(ix+004h)		;aa13   ; el movimiento en y, o el paso
	sra a		;aa16
	sra a		;aa18
	add a,(ix+001h)		;aa1a   ; la y
	ld (ix+001h),a		;aa1d   ; la y
	ld a,(ix+00dh)		;aa20   ; que hueco es
	inc a			;aa23   ; cada uno con su velocidad maxima: (numero + 1) x 4
	sla a		;aa24
	sla a		;aa26
	ld b,a			;aa28
	ld a,(08fb6h)		;aa29   ; la x de Hundra
	sub (ix+000h)		;aa2c   ; la x
	jp c,persigue_izquierda		;aa2f   ; Hundra esta a la izquierda
	jp persigue_derecha		;aa32
persigue_y:
	ld a,(08fb7h)		;aa35   ; la y de Hundra
	sub (ix+001h)		;aa38   ; la y
	jp c,persigue_arriba		;aa3b
	jp persigue_abajo		;aa3e
persigue_izquierda:
	ld a,(ix+005h)		;aa41   ; el movimiento en x
	cp 0f4h		;aa44   ; hacia la izquierda y hacia arriba, -12 para todos
	jp z,persigue_y		;aa46
	dec a			;aa49
	ld (ix+005h),a		;aa4a   ; el movimiento en x
	jp persigue_y		;aa4d
persigue_derecha:
	ld a,(ix+005h)		;aa50   ; el movimiento en x
	cp b			;aa53
	jp z,persigue_y		;aa54
	inc a			;aa57
	ld (ix+005h),a		;aa58   ; el movimiento en x
	jp persigue_y		;aa5b
persigue_arriba:
	ld a,(ix+004h)		;aa5e   ; el movimiento en y, o el paso
	cp 0f4h		;aa61
	jp z,persigue_bordes		;aa63
	dec a			;aa66
	ld (ix+004h),a		;aa67   ; el movimiento en y, o el paso
	jp persigue_bordes		;aa6a
persigue_abajo:
	ld a,(ix+004h)		;aa6d   ; el movimiento en y, o el paso
	cp b			;aa70
	jp z,persigue_bordes		;aa71
	inc a			;aa74
	ld (ix+004h),a		;aa75   ; el movimiento en y, o el paso
persigue_bordes:
	ld a,(ix+000h)		;aa78   ; la x
	cp 006h		;aa7b
	call c,vuelve_x		;aa7d   ; por la izquierda, se queda
	cp 0eah		;aa80
	call nc,vuelve_x		;aa82   ; y por la derecha
	ld a,(ix+001h)		;aa85   ; la y
	cp 008h		;aa88
	call c,vuelve_y		;aa8a   ; por arriba
	cp 096h		;aa8d
	call nc,vuelve_y		;aa8f   ; por abajo
	ld b,0fch		;aa92   ; cuatro pixeles a la izquierda
	call clases_lado		;aa94
	jp nz,rebota_izquierda		;aa97
	ld b,018h		;aa9a   ; y por la derecha
	call clases_lado		;aa9c
	jp nz,rebota_derecha		;aa9f
persigue_choca:
	call clases_arriba		;aaa2
	call nz,vuelve_y		;aaa5
	call clases_abajo		;aaa8
	call nz,vuelve_y		;aaab
	ld a,(ix+005h)		;aaae   ; el movimiento en x
	and 080h		;aab1   ; el signo de la velocidad
	xor 080h		;aab3   ; uno si es positiva
	rlca			;aab5
	ld (ix+006h),a		;aab6   ; mira a la derecha
	ret			;aab9
rebota_izquierda:
	ld (ix+005h),004h		;aaba   ; el movimiento en x
	jp persigue_choca		;aabe
rebota_derecha:
	ld (ix+005h),0feh		;aac1   ; el movimiento en x
	jp persigue_choca		;aac5
vuelve_x:
	ld a,(ix+002h)		;aac8   ; la x de antes
	ld (ix+000h),a		;aacb   ; la x
	ret			;aace
mueve_mixto:		; Tipos 2, 3, 4, 5, 6 y 9: el primero de los tres va y viene; los otros dos persiguen
	ld a,(ix+00dh)		;aacf   ; que hueco es
	cp 001h		;aad2
	jp z,va_y_viene		;aad4
	jp persigue		;aad7
mueve_4:
	jp mueve_mixto		;aada
mueve_5:
	jp mueve_mixto		;aadd
mueve_6:
	jp mueve_mixto		;aae0
mueve_7:
	jp va_y_viene		;aae3
mueve_9:
	jp mueve_mixto		;aae6
va_y_viene:		; Tipos 7 y 8, y el primero de los demas: en linea recta y haciendo ondas
	ld c,(ix+004h)		;aae9   ; el movimiento en y, o el paso
	ld b,000h		;aaec
	ld hl,0935ch		;aaee   ; 32 pasos de onda
	add hl,bc			;aaf1
	ld a,(hl)			;aaf2
	add a,(ix+001h)		;aaf3   ; la y
	ld (ix+001h),a		;aaf6   ; la y
	ld a,(ix+000h)		;aaf9   ; la x
	add a,(ix+005h)		;aafc   ; el movimiento en x
	ld (ix+000h),a		;aaff   ; la x
	inc (ix+004h)		;ab02   ; el movimiento en y, o el paso
	ld a,(ix+004h)		;ab05   ; el movimiento en y, o el paso
	cp 020h		;ab08
	jp nz,va_y_viene_choca		;ab0a
	ld (ix+004h),000h		;ab0d   ; la onda da la vuelta
va_y_viene_choca:
	ld b,0feh		;ab11
	call clases_lado		;ab13
	call nz,media_vuelta		;ab16   ; a los lados, media vuelta
	ld b,014h		;ab19
	call clases_lado		;ab1b   ; por la derecha, 20 pixeles
	call nz,media_vuelta		;ab1e
	call clases_abajo		;ab21
	call nz,vuelve_y		;ab24   ; arriba y abajo, solo no pasa
	call clases_arriba		;ab27
	call nz,vuelve_y		;ab2a
	ld a,(ix+001h)		;ab2d   ; la y
	cp 008h		;ab30
	call c,vuelve_y		;ab32   ; por arriba, se queda
	ld a,(ix+000h)		;ab35   ; la x
	cp 008h		;ab38
	call c,media_vuelta		;ab3a   ; en los bordes, media vuelta
	cp 0e8h		;ab3d
	jp nc,media_vuelta		;ab3f   ; y en el otro
	ret			;ab42
vuelve_y:
	ld a,(ix+003h)		;ab43   ; la y de antes
	ld (ix+001h),a		;ab46   ; la y
	ret			;ab49
media_vuelta:
	ld a,(ix+006h)		;ab4a   ; mira a la derecha
	xor 001h		;ab4d
	ld (ix+006h),a		;ab4f   ; mira a la derecha
	ld a,(ix+005h)		;ab52   ; el movimiento en x
	neg		;ab55
	ld (ix+005h),a		;ab57   ; el movimiento en x
	ld a,(ix+000h)		;ab5a   ; la x
	add a,(ix+005h)		;ab5d   ; el movimiento en x
	ld (ix+000h),a		;ab60   ; la x
	ret			;ab63

; ----------------------------------------------------------------------
; ===== TOCAR A HUNDRA =====
; ----------------------------------------------------------------------
toca_hundra:		; Mira si el enemigo o el objeto IX toca a Hundra
	ld a,(ix+00ah)		;ab64   ; esta
	and a			;ab67
	ret z			;ab68   ; vuelve si es cero: esta
	ld a,(08fb6h)		;ab69   ; la x de Hundra
	ld b,a			;ab6c
	ld a,(08fb7h)		;ab6d   ; la y de Hundra
	ld c,a			;ab70
	ld a,(ix+000h)		;ab71   ; la x
	add a,008h		;ab74   ; menos de ocho pixeles a cada lado
	cp b			;ab76
	ret c			;ab77
	sub 010h		;ab78   ; de +8 a -8
	cp b			;ab7a
	ret nc			;ab7b
	ld a,(ix+001h)		;ab7c   ; la y
	add a,008h		;ab7f   ; y en vertical, de ocho por encima a 36 por debajo de su cabeza
	cp c			;ab81
	ret c			;ab82
	sub 02ch		;ab83   ; de +8 a -36
	cp c			;ab85
	ret nc			;ab86
	ld a,(ix+00bh)		;ab87   ; es un objeto
	and a			;ab8a
	jp nz,coge		;ab8b   ; salta si no es cero: es un objeto
	ld a,(ix+00ch)		;ab8e   ; el tipo
	and a			;ab91
	ret z			;ab92   ; la plataforma no hace dano
	ld a,(ix+00eh)		;ab93   ; revienta
	and a			;ab96
	ret nz			;ab97   ; reventando no hace dano
	ld a,(ix+010h)		;ab98   ; aparece
	and a			;ab9b
	ret nz			;ab9c   ; ni apareciendo
	ld a,(08ff9h)		;ab9d   ; vueltas de invulnerable
	and a			;aba0
	ret nz			;aba1   ; ni si es invulnerable
	ld a,001h		;aba2
	ld (08fefh),a		;aba4   ; hay dano
	ld a,(08ff0h)		;aba7   ; el dano que queda por cobrar
	inc a			;abaa   ; un punto mas por cobrar en cada vuelta que la toque
	ld (08ff0h),a		;abab   ; el dano que queda por cobrar
	ret			;abae
coge:		; Que objeto es
	ld hl,(08ff1h)		;abaf   ; la casilla del mapa de enemigos y objetos
	ld a,(hl)			;abb2
	and 007h		;abb3   ; los bits 0-2
	sla a		;abb5   ; dos bytes por rutina
	ld c,a			;abb7
	ld b,000h		;abb8
	ld hl,0937ch		;abba   ; son los datos de rutinas_objetos
	add hl,bc			;abbd
	ld a,(hl)			;abbe
	inc hl			;abbf
	ld h,(hl)			;abc0
	ld l,a			;abc1
	jp (hl)			;abc2
coge_calavera:		; Objeto 0: 255 vueltas sin que le hagan dano
	ld a,0ffh		;abc3
	ld (08ff9h),a		;abc5   ; vueltas de invulnerable
	jp coge_quita		;abc8
coge_energia:		; Objeto 1, el corazon con alas: la barra llena
	ld a,0e5h		;abcb
	ld (08feeh),a		;abcd   ; la energia
	call llena_barra		;abd0
	jp coge_quita		;abd3
coge_hacha:		; Objeto 2: 255 vueltas sin poder tirar
	ld a,0ffh		;abd6
	ld (08ff8h),a		;abd8   ; vueltas desarmada
	jp coge_quita		;abdb
coge_racimo:		; Objeto 3: la proxima vez que se hunda no pierde vida
	ld a,(08ff6h)		;abde   ; los racimos guardados
	inc a			;abe1
	ld (08ff6h),a		;abe2   ; los racimos guardados
	jp coge_quita		;abe5
coge_llave_2:		; Objeto 4: abre la segunda puerta, pero solo si la primera ya esta abierta
	ld a,(0753ah)		;abe8   ; la primera puerta
	cp 002h		;abeb
	ret nz			;abed   ; si no, no se coge
	ld a,002h		;abee
	ld (07c8fh),a		;abf0   ; la pieza de la habitacion 6,30 deja de ser pared
coge_llave_1:		; Objeto 5: abre la primera puerta
	ld a,002h		;abf3
	ld (0753ah),a		;abf5   ; la pieza de la habitacion 6,6 deja de ser pared
	jp coge_quita		;abf8
coge_reliquia:		; Objeto 6: una de las tres reliquias
	ld a,(08ff7h)		;abfb   ; las reliquias
	inc a			;abfe
	ld (08ff7h),a		;abff   ; las reliquias
	scf			;ac02   ; y se enciende en el panel
	call pinta_reliquia		;ac03
	jp coge_quita		;ac06
coge_corazon_roto:		; Objeto 7: cincuenta puntos de dano, y no se quita
	ld a,001h		;ac09
	ld (08fefh),a		;ac0b   ; hay dano
	ld a,032h		;ac0e
	ld (08ff0h),a		;ac10   ; el dano que queda por cobrar
	jp coge_ruido		;ac13
coge_quita:		; Lo quita del mapa y lo apunta para la partida siguiente
	ld de,(08ff1h)		;ac16   ; la casilla del mapa de enemigos y objetos
	ld hl,(08ffah)		;ac1a   ; el final de la lista de objetos cogidos
	ld (hl),e			;ac1d
	inc hl			;ac1e
	ld (hl),d			;ac1f
	inc hl			;ac20
	ld a,(de)			;ac21
	ld (hl),a			;ac22   ; el byte de la casilla, todavia con el objeto
	inc hl			;ac23
	ld (08ffah),hl		;ac24   ; el final de la lista de objetos cogidos
	ld hl,(08ff1h)		;ac27   ; la casilla del mapa de enemigos y objetos
	res 3,(hl)		;ac2a   ; el bit 3: ya no hay objeto
	ld (ix+00bh),000h		;ac2c   ; es un objeto
	ld (ix+00eh),001h		;ac30   ; y revienta como un enemigo: detras sale un enemigo de verdad
	ld (ix+00fh),000h		;ac34   ; por donde va reventando
coge_ruido:		; El ruido de coger, por el canal B
	ld hl,0d3d6h		;ac38   ; son los datos de ef_coger
	ld (08fa5h),hl		;ac3b   ; la lista del canal B
	ret			;ac3e
revienta:		; Seis dibujos, dos vueltas cada uno
	ld c,(ix+00fh)		;ac3f   ; por donde va reventando
	res 0,c		;ac42   ; dos vueltas por dibujo
	ld b,000h		;ac44
	ld hl,09326h		;ac46   ; son los datos de dibujos_revienta
	add hl,bc			;ac49
	ld a,(hl)			;ac4a
	ld (ix+008h),a		;ac4b   ; el dibujo, byte bajo
	inc hl			;ac4e
	ld a,(hl)			;ac4f
	ld (ix+009h),a		;ac50   ; el dibujo, byte alto
	ld a,(ix+002h)		;ac53   ; la x de antes
	ld (ix+000h),a		;ac56   ; la x
	ld a,(ix+003h)		;ac59   ; la y de antes
	ld (ix+001h),a		;ac5c   ; la y
	ld a,(ix+00fh)		;ac5f   ; por donde va reventando
	inc a			;ac62
	ld (ix+00fh),a		;ac63   ; por donde va reventando
	cp 00ch		;ac66   ; doce vueltas y se acabo
	ret nz			;ac68
	ld (ix+00eh),000h		;ac69   ; revienta
	ld (ix+00fh),000h		;ac6d   ; por donde va reventando
	ld de,(08ff1h)		;ac71   ; la casilla del mapa de enemigos y objetos
	call reaparece		;ac75   ; sale otro en su sitio
	ld (ix+010h),000h		;ac78   ; aparece
	ld a,(ix+00ch)		;ac7c   ; el tipo
	dec a			;ac7f   ; los que saltan del agua no hacen humo al aparecer
	ret z			;ac80
	ld (ix+010h),001h		;ac81   ; aparece
	ld (ix+011h),000h		;ac85   ; por donde va apareciendo
	ld hl,0d354h		;ac89   ; el ruido de aparecer, por el canal A
	ld (08fa3h),hl		;ac8c   ; la lista del canal A
	ret			;ac8f
aparece:		; Otras doce vueltas: el humo del que sale otro
	ld c,(ix+011h)		;ac90   ; por donde va apareciendo
	res 0,c		;ac93   ; dos vueltas por dibujo
	ld b,000h		;ac95
	ld hl,09332h		;ac97   ; son los datos de dibujos_aparece
	add hl,bc			;ac9a
	ld a,(hl)			;ac9b
	ld (ix+008h),a		;ac9c   ; el dibujo, byte bajo
	inc hl			;ac9f
	ld a,(hl)			;aca0
	ld (ix+009h),a		;aca1   ; el dibujo, byte alto
	ld a,(ix+002h)		;aca4   ; la x de antes
	ld (ix+000h),a		;aca7   ; la x
	ld a,(ix+003h)		;acaa   ; la y de antes
	ld (ix+001h),a		;acad   ; la y
	inc (ix+011h)		;acb0   ; por donde va apareciendo
	ld a,(ix+011h)		;acb3   ; por donde va apareciendo
	cp 00ch		;acb6
	ret nz			;acb8
	ld (ix+010h),000h		;acb9   ; aparece
	ld (ix+011h),000h		;acbd   ; por donde va apareciendo
	ret			;acc1
parpadea_escudo:		; Mientras es invulnerable, la calavera del panel cambia de color en cada vuelta
	ld a,(08ff9h)		;acc2   ; vueltas de invulnerable
	and a			;acc5
	ret z			;acc6   ; vuelve si es cero: vueltas de invulnerable
	dec a			;acc7
	ld (08ff9h),a		;acc8   ; vueltas de invulnerable
	jp z,apaga_escudo		;accb
	rra			;acce
	jp nc,escudo_b		;accf
	ld hl,0938ch		;acd2   ; son los datos de escudo_1
	jp pinta_escudo		;acd5
escudo_b:
	ld hl,09395h		;acd8   ; son los datos de escudo_2
	jp pinta_escudo		;acdb
apaga_escudo:
	xor a			;acde
	ld (08ff9h),a		;acdf   ; vueltas de invulnerable
	ld hl,09395h		;ace2   ; son los datos de escudo_2
pinta_escudo:
	ld de,075a8h		;ace5   ; fila 21, columna 21
colorea_3x3:		; Pone nueve atributos (HL) en un cuadro de 3 x 3 casillas de la tabla de colores (DE)
	ld b,003h		;ace8
	di			;acea
colorea_3x3_fila:
	ld c,003h		;aceb
	ld a,e			;aced
	out (099h),a		;acee   ; VDP: el byte bajo de la direccion
	ld a,d			;acf0
	out (099h),a		;acf1   ; VDP: el byte alto
colorea_3x3_casilla:
	ld a,(hl)			;acf3
	call color_msx		;acf4   ; a color del MSX
	push bc			;acf7
	ld b,008h		;acf8
colorea_3x3_linea:
	out (098h),a		;acfa
	nop			;acfc   ; la espera que pide el VDP
	nop			;acfd
	nop			;acfe
	nop			;acff
	djnz colorea_3x3_linea		;ad00
	inc hl			;ad02
	pop bc			;ad03
	dec c			;ad04
	jp nz,colorea_3x3_casilla		;ad05
	inc d			;ad08   ; la fila de casillas de abajo
	djnz colorea_3x3_fila		;ad09
	ei			;ad0b
	ret			;ad0c
pinta_reliquia:		; La reliquia A (1-3) del panel: con acarreo, con sus colores; sin el, en azul
	jp c,reliquia_color		;ad0d
	ld hl,093a7h		;ad10   ; son los datos de reliquia_apagada
	jp reliquia_donde		;ad13
reliquia_color:
	ld hl,0939eh		;ad16   ; son los datos de reliquia_encendida
reliquia_donde:
	dec a			;ad19
	rrca			;ad1a   ; el numero por 32: cuatro casillas mas alla cada una
	rrca			;ad1b
	rrca			;ad1c
	add a,088h		;ad1d
	ld e,a			;ad1f
	ld d,072h		;ad20   ; fila 18, columna 17
	jp colorea_3x3		;ad22
gesto:		; El gesto de tirar: ocho dibujos, y en cada uno intenta soltar un arma
	ld a,(ix+011h)		;ad25   ; tirando
	and a			;ad28
	ret z			;ad29   ; vuelve si es cero: tirando
	ld a,(ix+005h)		;ad2a   ; en el aire
	and a			;ad2d
	jp z,gesto_suelo		;ad2e   ; en el suelo hay otros ocho dibujos
	ld a,(ix+012h)		;ad31   ; el dibujo del gesto
	ld (ix+007h),a		;ad34   ; el dibujo
	inc a			;ad37
	ld (ix+012h),a		;ad38   ; el dibujo del gesto
	ld a,001h		;ad3b
	ld (08ff5h),a		;ad3d   ; hay que tirar
gesto_fin:
	ld a,(ix+012h)		;ad40   ; el dibujo del gesto
	cp 016h		;ad43   ; el ultimo
	ret nz			;ad45
	ld (ix+011h),000h		;ad46   ; tirando
	ld a,(08f9fh)		;ad4a   ; el control: 0 teclado, 1 mando
	and a			;ad4d
	jp nz,gesto_fin_mando		;ad4e   ; salta si no es cero: el control: 0 teclado, 1 mando
	ld a,(08eech)		;ad51   ; la tecla de disparo
	call tecla		;ad54   ; si la tecla sigue apretada, habra que soltarla
	ret c			;ad57
	ld a,001h		;ad58
	ld (09057h),a		;ad5a   ; hay que soltar el disparo
	ret			;ad5d
gesto_fin_mando:
	ld a,001h		;ad5e
	call 000d8h		;ad60   ; BIOS GTTRIG - Returns current trigger status | BIOS GTTRIG
	inc a			;ad63
	ret nz			;ad64
	ld a,001h		;ad65
	ld (09057h),a		;ad67   ; hay que soltar el disparo
	ret			;ad6a
gesto_suelo:
	ld a,(ix+012h)		;ad6b   ; el dibujo del gesto
	add a,008h		;ad6e   ; los dibujos del suelo, ocho mas alla
	ld (ix+007h),a		;ad70   ; el dibujo
	sub 007h		;ad73
	ld (ix+012h),a		;ad75   ; el dibujo del gesto
	ld a,001h		;ad78
	ld (08ff5h),a		;ad7a   ; hay que tirar
	ld a,(ix+002h)		;ad7d   ; tirando no se mueve del sitio
	ld (ix+000h),a		;ad80   ; la x
	ld a,(ix+003h)		;ad83   ; la y de antes
	ld (ix+001h),a		;ad86   ; la y
	jp gesto_fin		;ad89
dibujo_arma:		; Apunta en IX+5 un dibujo segun la x. Nadie lo lee: el arma la pinta 0x8E7A con los sprites
	ld a,(ix+000h)		;ad8c
	and 030h		;ad8f   ; los bits 4 y 5 de la x
	srl a		;ad91   ; entre ocho: la columna de casillas
	srl a		;ad93
	srl a		;ad95
	ld c,a			;ad97
	ld b,000h		;ad98
	ld hl,0933eh		;ad9a   ; son los datos de dibujos_arma
	add hl,bc			;ad9d
	ld a,(hl)			;ad9e
	ld (ix+005h),a		;ad9f
	inc hl			;ada2
	ld a,(hl)			;ada3
	ld (ix+006h),a		;ada4
	ret			;ada7

; ----------------------------------------------------------------------
; DATOS resto_ada8: Codigo de otra cosa: 0x162A y 0x1735 no son nada en este
;   juego. Nadie llega aqui
;   0xada8..0xadd4  (44 bytes)
DATA_resto_ada8:
	defb 077h,006h,0c9h,0c9h,0cdh,05fh,016h,0b8h,020h,00dh,01bh,07ah,0b3h,0c8h,0cdh,035h	; ada8  w...._.. ..z...5
	defb 017h,030h,0f1h,011h,000h,000h,0c9h,0cdh,0d1h,019h,0d5h,0cdh,051h,016h,022h,042h	; adb8  .0..........Q."B
	defb 0f9h,032h,044h,0f9h,011h,000h,000h,013h,0cdh,035h,017h,038h	; adc8  .2D......5.8

; ----------------------------------------------------------------------
; DATOS cancion: La cancion, siete pasos: canal A, B, C y envolventes. 0xFFFF,
;   vuelta a empezar
;   0xadd4..0xae14  (64 bytes)
DATA_cancion:
	defw 0ae48h,0b0fah,0b3ach,0ae2ah	; add4  -> DATA_notas_a1 DATA_notas_b1 DATA_notas_c1 DATA_envolventes_origen
	defw 0aed5h,0b187h,0b430h,0ae2ah	; addc  -> DATA_notas_a2 DATA_notas_b2 DATA_notas_c2 DATA_envolventes_origen
	defw 0ae48h,0b0fah,0b3ach,0ae2ah	; ade4  -> DATA_notas_a1 DATA_notas_b1 DATA_notas_c1 DATA_envolventes_origen
	defw 0aed5h,0b187h,0b442h,0ae2ah	; adec  -> DATA_notas_a2 DATA_notas_b2 DATA_notas_c3 DATA_envolventes_origen
	defw 0aedeh,0b190h,0b454h,0ae2ah	; adf4  -> DATA_notas_a3 DATA_notas_b3 DATA_notas_c4 DATA_envolventes_origen
	defw 0aedeh,0b190h,0b454h,0ae2ah	; adfc  -> DATA_notas_a3 DATA_notas_b3 DATA_notas_c4 DATA_envolventes_origen
	defw 0b0ebh,0b39dh,0b5aah,0ae2ah	; ae04  -> DATA_notas_a4 DATA_notas_b4 DATA_notas_c5 DATA_envolventes_origen
	defw 0ffffh,0ffffh,0ffffh,0ffffh	; ae0c

; ----------------------------------------------------------------------
; DATOS relleno_ae14: Ceros
;   0xae14..0xae2a  (22 bytes)
DATA_relleno_ae14:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae14  ................
	defb 000h,000h,000h,000h,000h,000h	; ae24

; ----------------------------------------------------------------------
; DATOS envolventes_origen: Las tres envolventes de volumen: canales A, B y C
;   0xae2a..0xae48  (30 bytes)
DATA_envolventes_origen:
	defb 00fh,00fh,00fh,00dh,00dh,00dh,00ah,00ah,007h,005h	; ae2a  ..........
	defb 00fh,00fh,00fh,00dh,00dh,00dh,00ah,00ah,008h,006h	; ae34  ..........
	defb 00fh,00eh,00dh,00ch,00bh,00ah,009h,008h,007h,006h	; ae3e  ..........

; ----------------------------------------------------------------------
; DATOS notas_a1: Canal A, pasos 1 y 3: duracion en cuadros y periodo
;   0xae48..0xaed5  (141 bytes)
DATA_notas_a1:
	defb 00eh,028h,000h	; ae48
	defb 007h,022h,000h	; ae4b
	defb 007h,024h,000h	; ae4e
	defb 00eh,022h,000h	; ae51
	defb 007h,028h,000h	; ae54
	defb 007h,035h,000h	; ae57
	defb 00eh,024h,000h	; ae5a
	defb 007h,02ah,000h	; ae5d
	defb 007h,035h,000h	; ae60
	defb 01ch,028h,000h	; ae63
	defb 00eh,032h,000h	; ae66
	defb 007h,03ch,000h	; ae69
	defb 007h,047h,000h	; ae6c
	defb 00eh,035h,000h	; ae6f
	defb 007h,043h,000h	; ae72
	defb 007h,050h,000h	; ae75
	defb 007h,03ch,000h	; ae78
	defb 007h,047h,000h	; ae7b
	defb 00eh,035h,000h	; ae7e
	defb 00eh,043h,000h	; ae81
	defb 007h,047h,000h	; ae84
	defb 007h,050h,000h	; ae87
	defb 00eh,028h,000h	; ae8a
	defb 007h,022h,000h	; ae8d
	defb 007h,024h,000h	; ae90
	defb 00eh,022h,000h	; ae93
	defb 007h,028h,000h	; ae96
	defb 007h,035h,000h	; ae99
	defb 00eh,03ch,000h	; ae9c
	defb 007h,02ah,000h	; ae9f
	defb 007h,035h,000h	; aea2
	defb 00eh,028h,000h	; aea5
	defb 007h,028h,000h	; aea8
	defb 007h,02dh,000h	; aeab
	defb 007h,032h,000h	; aeae
	defb 007h,035h,000h	; aeb1
	defb 007h,03ch,000h	; aeb4
	defb 007h,043h,000h	; aeb7
	defb 007h,024h,000h	; aeba
	defb 007h,022h,000h	; aebd
	defb 007h,035h,000h	; aec0
	defb 007h,032h,000h	; aec3
	defb 007h,02dh,000h	; aec6
	defb 007h,03ch,000h	; aec9
	defb 00eh,035h,000h	; aecc
	defb 007h,000h,000h	; aecf
	defb 0ffh,000h,000h	; aed2

; ----------------------------------------------------------------------
; DATOS notas_a2: Canal A, pasos 2 y 4
;   0xaed5..0xaede  (9 bytes)
DATA_notas_a2:
	defb 01ch,043h,000h	; aed5
	defb 007h,000h,000h	; aed8
	defb 0ffh,000h,000h	; aedb

; ----------------------------------------------------------------------
; DATOS notas_a3: Canal A, pasos 5 y 6
;   0xaede..0xb0eb  (525 bytes)
DATA_notas_a3:
	defb 00eh,035h,000h	; aede
	defb 007h,02dh,000h	; aee1
	defb 007h,032h,000h	; aee4
	defb 00eh,02dh,000h	; aee7
	defb 007h,035h,000h	; aeea
	defb 007h,043h,000h	; aeed
	defb 00eh,028h,000h	; aef0
	defb 007h,032h,000h	; aef3
	defb 007h,043h,000h	; aef6
	defb 01ch,02dh,000h	; aef9
	defb 007h,022h,000h	; aefc
	defb 007h,024h,000h	; aeff
	defb 007h,028h,000h	; af02
	defb 007h,024h,000h	; af05
	defb 007h,022h,000h	; af08
	defb 007h,028h,000h	; af0b
	defb 007h,02fh,000h	; af0e
	defb 007h,03ch,000h	; af11
	defb 007h,022h,000h	; af14
	defb 007h,024h,000h	; af17
	defb 007h,028h,000h	; af1a
	defb 007h,024h,000h	; af1d
	defb 007h,022h,000h	; af20
	defb 007h,024h,000h	; af23
	defb 007h,028h,000h	; af26
	defb 007h,02dh,000h	; af29
	defb 007h,028h,000h	; af2c
	defb 007h,02dh,000h	; af2f
	defb 007h,02fh,000h	; af32
	defb 007h,02dh,000h	; af35
	defb 007h,028h,000h	; af38
	defb 007h,02fh,000h	; af3b
	defb 007h,038h,000h	; af3e
	defb 007h,047h,000h	; af41
	defb 007h,028h,000h	; af44
	defb 007h,02dh,000h	; af47
	defb 007h,02fh,000h	; af4a
	defb 007h,02dh,000h	; af4d
	defb 007h,028h,000h	; af50
	defb 007h,02dh,000h	; af53
	defb 007h,02fh,000h	; af56
	defb 007h,035h,000h	; af59
	defb 00eh,024h,000h	; af5c
	defb 00eh,024h,000h	; af5f
	defb 038h,024h,000h	; af62
	defb 007h,024h,000h	; af65
	defb 007h,02dh,000h	; af68
	defb 007h,028h,000h	; af6b
	defb 007h,024h,000h	; af6e
	defb 007h,022h,000h	; af71
	defb 007h,024h,000h	; af74
	defb 007h,028h,000h	; af77
	defb 007h,02dh,000h	; af7a
	defb 007h,02fh,000h	; af7d
	defb 007h,035h,000h	; af80
	defb 007h,038h,000h	; af83
	defb 007h,035h,000h	; af86
	defb 007h,028h,000h	; af89
	defb 007h,02dh,000h	; af8c
	defb 007h,032h,000h	; af8f
	defb 007h,02dh,000h	; af92
	defb 01ch,035h,000h	; af95
	defb 00eh,035h,000h	; af98
	defb 007h,02dh,000h	; af9b
	defb 007h,032h,000h	; af9e
	defb 00eh,02dh,000h	; afa1
	defb 007h,035h,000h	; afa4
	defb 007h,03fh,000h	; afa7
	defb 00eh,024h,000h	; afaa
	defb 007h,02dh,000h	; afad
	defb 007h,035h,000h	; afb0
	defb 00eh,032h,000h	; afb3
	defb 007h,03ch,000h	; afb6
	defb 007h,050h,000h	; afb9
	defb 00eh,028h,000h	; afbc
	defb 007h,032h,000h	; afbf
	defb 007h,03ch,000h	; afc2
	defb 00eh,035h,000h	; afc5
	defb 007h,043h,000h	; afc8
	defb 007h,050h,000h	; afcb
	defb 00eh,028h,000h	; afce
	defb 007h,035h,000h	; afd1
	defb 007h,043h,000h	; afd4
	defb 00eh,03ch,000h	; afd7
	defb 007h,047h,000h	; afda
	defb 007h,054h,000h	; afdd
	defb 00eh,022h,000h	; afe0
	defb 007h,03ch,000h	; afe3
	defb 007h,047h,000h	; afe6
	defb 00eh,035h,000h	; afe9
	defb 007h,043h,000h	; afec
	defb 007h,050h,000h	; afef
	defb 007h,03ch,000h	; aff2
	defb 007h,047h,000h	; aff5
	defb 007h,043h,000h	; aff8
	defb 007h,050h,000h	; affb
	defb 007h,047h,000h	; affe
	defb 007h,06ah,000h	; b001
	defb 007h,05fh,000h	; b004
	defb 007h,054h,000h	; b007
	defb 007h,050h,000h	; b00a
	defb 007h,047h,000h	; b00d
	defb 007h,043h,000h	; b010
	defb 007h,050h,000h	; b013
	defb 007h,032h,000h	; b016
	defb 007h,03ch,000h	; b019
	defb 007h,035h,000h	; b01c
	defb 007h,043h,000h	; b01f
	defb 007h,03ch,000h	; b022
	defb 007h,047h,000h	; b025
	defb 007h,043h,000h	; b028
	defb 007h,050h,000h	; b02b
	defb 00eh,047h,000h	; b02e
	defb 00eh,06ah,000h	; b031
	defb 00eh,050h,000h	; b034
	defb 007h,043h,000h	; b037
	defb 007h,047h,000h	; b03a
	defb 007h,043h,000h	; b03d
	defb 007h,054h,000h	; b040
	defb 007h,050h,000h	; b043
	defb 007h,06ah,000h	; b046
	defb 007h,03fh,000h	; b049
	defb 007h,059h,000h	; b04c
	defb 007h,050h,000h	; b04f
	defb 007h,06ah,000h	; b052
	defb 007h,03ch,000h	; b055
	defb 007h,06ah,000h	; b058
	defb 007h,064h,000h	; b05b
	defb 007h,050h,000h	; b05e
	defb 007h,03ch,000h	; b061
	defb 007h,050h,000h	; b064
	defb 007h,035h,000h	; b067
	defb 007h,050h,000h	; b06a
	defb 007h,032h,000h	; b06d
	defb 007h,020h,000h	; b070
	defb 007h,03ch,000h	; b073
	defb 007h,050h,000h	; b076
	defb 007h,02fh,000h	; b079
	defb 007h,043h,000h	; b07c
	defb 007h,03ch,000h	; b07f
	defb 007h,028h,000h	; b082
	defb 007h,02dh,000h	; b085
	defb 007h,050h,000h	; b088
	defb 007h,047h,000h	; b08b
	defb 007h,03ch,000h	; b08e
	defb 007h,02ah,000h	; b091
	defb 007h,03ch,000h	; b094
	defb 007h,028h,000h	; b097
	defb 007h,03ch,000h	; b09a
	defb 007h,024h,000h	; b09d
	defb 007h,02fh,000h	; b0a0
	defb 007h,02ah,000h	; b0a3
	defb 007h,035h,000h	; b0a6
	defb 007h,022h,000h	; b0a9
	defb 007h,02dh,000h	; b0ac
	defb 007h,028h,000h	; b0af
	defb 007h,035h,000h	; b0b2
	defb 007h,01eh,000h	; b0b5
	defb 007h,024h,000h	; b0b8
	defb 007h,035h,000h	; b0bb
	defb 007h,01eh,000h	; b0be
	defb 007h,022h,000h	; b0c1
	defb 007h,024h,000h	; b0c4
	defb 007h,028h,000h	; b0c7
	defb 007h,02ah,000h	; b0ca
	defb 007h,028h,000h	; b0cd
	defb 007h,035h,000h	; b0d0
	defb 007h,032h,000h	; b0d3
	defb 007h,03ch,000h	; b0d6
	defb 00eh,043h,000h	; b0d9
	defb 007h,047h,000h	; b0dc
	defb 007h,050h,000h	; b0df
	defb 01ch,050h,000h	; b0e2
	defb 007h,000h,000h	; b0e5
	defb 0ffh,000h,000h	; b0e8

; ----------------------------------------------------------------------
; DATOS notas_a4: Canal A, paso 7: silencio
;   0xb0eb..0xb0fa  (15 bytes)
DATA_notas_a4:
	defb 038h,000h,000h	; b0eb
	defb 038h,000h,000h	; b0ee
	defb 007h,000h,000h	; b0f1
	defb 0ffh,000h,000h	; b0f4
	defb 0ffh,0ffh,0ffh	; b0f7

; ----------------------------------------------------------------------
; DATOS notas_b1: Canal B, pasos 1 y 3: la misma melodia dos octavas mas abajo
;   0xb0fa..0xb187  (141 bytes)
DATA_notas_b1:
	defb 00eh,09fh,000h	; b0fa
	defb 007h,086h,000h	; b0fd
	defb 007h,08eh,000h	; b100
	defb 00eh,086h,000h	; b103
	defb 007h,09fh,000h	; b106
	defb 007h,0d5h,000h	; b109
	defb 00eh,08eh,000h	; b10c
	defb 007h,0a9h,000h	; b10f
	defb 007h,0d5h,000h	; b112
	defb 01ch,09fh,000h	; b115
	defb 00eh,0c9h,000h	; b118
	defb 007h,0efh,000h	; b11b
	defb 007h,01ch,001h	; b11e
	defb 00eh,0d5h,000h	; b121
	defb 007h,00ch,001h	; b124
	defb 007h,03fh,001h	; b127
	defb 007h,0efh,000h	; b12a
	defb 007h,01ch,001h	; b12d
	defb 00eh,0d5h,000h	; b130
	defb 00eh,00ch,001h	; b133
	defb 007h,01ch,001h	; b136
	defb 007h,03fh,001h	; b139
	defb 00eh,09fh,000h	; b13c
	defb 007h,086h,000h	; b13f
	defb 007h,08eh,000h	; b142
	defb 00eh,086h,000h	; b145
	defb 007h,09fh,000h	; b148
	defb 007h,0d5h,000h	; b14b
	defb 00eh,0efh,000h	; b14e
	defb 007h,0a9h,000h	; b151
	defb 007h,0d5h,000h	; b154
	defb 00eh,09fh,000h	; b157
	defb 007h,09fh,000h	; b15a
	defb 007h,0b3h,000h	; b15d
	defb 007h,0c9h,000h	; b160
	defb 007h,0d5h,000h	; b163
	defb 007h,0efh,000h	; b166
	defb 007h,00ch,001h	; b169
	defb 007h,08eh,000h	; b16c
	defb 007h,086h,000h	; b16f
	defb 007h,0d5h,000h	; b172
	defb 007h,0c9h,000h	; b175
	defb 007h,0b3h,000h	; b178
	defb 007h,0efh,000h	; b17b
	defb 00eh,0d5h,000h	; b17e
	defb 007h,000h,000h	; b181
	defb 0ffh,000h,000h	; b184

; ----------------------------------------------------------------------
; DATOS notas_b2: Canal B, pasos 2 y 4
;   0xb187..0xb190  (9 bytes)
DATA_notas_b2:
	defb 01ch,00ch,001h	; b187
	defb 007h,000h,000h	; b18a
	defb 0ffh,000h,000h	; b18d

; ----------------------------------------------------------------------
; DATOS notas_b3: Canal B, pasos 5 y 6
;   0xb190..0xb39d  (525 bytes)
DATA_notas_b3:
	defb 00eh,0d5h,000h	; b190
	defb 007h,0b3h,000h	; b193
	defb 007h,0c9h,000h	; b196
	defb 00eh,0b3h,000h	; b199
	defb 007h,0d5h,000h	; b19c
	defb 007h,00ch,001h	; b19f
	defb 00eh,09fh,000h	; b1a2
	defb 007h,0c9h,000h	; b1a5
	defb 007h,00ch,001h	; b1a8
	defb 01ch,0b3h,000h	; b1ab
	defb 007h,086h,000h	; b1ae
	defb 007h,08eh,000h	; b1b1
	defb 007h,09fh,000h	; b1b4
	defb 007h,08eh,000h	; b1b7
	defb 007h,086h,000h	; b1ba
	defb 007h,09fh,000h	; b1bd
	defb 007h,0beh,000h	; b1c0
	defb 007h,0efh,000h	; b1c3
	defb 007h,086h,000h	; b1c6
	defb 007h,08eh,000h	; b1c9
	defb 007h,09fh,000h	; b1cc
	defb 007h,08eh,000h	; b1cf
	defb 007h,086h,000h	; b1d2
	defb 007h,08eh,000h	; b1d5
	defb 007h,09fh,000h	; b1d8
	defb 007h,0b3h,000h	; b1db
	defb 007h,09fh,000h	; b1de
	defb 007h,0b3h,000h	; b1e1
	defb 007h,0beh,000h	; b1e4
	defb 007h,0b3h,000h	; b1e7
	defb 007h,09fh,000h	; b1ea
	defb 007h,0beh,000h	; b1ed
	defb 007h,0e1h,000h	; b1f0
	defb 007h,01ch,001h	; b1f3
	defb 007h,09fh,000h	; b1f6
	defb 007h,0b3h,000h	; b1f9
	defb 007h,0beh,000h	; b1fc
	defb 007h,0b3h,000h	; b1ff
	defb 007h,09fh,000h	; b202
	defb 007h,0b3h,000h	; b205
	defb 007h,0beh,000h	; b208
	defb 007h,0d5h,000h	; b20b
	defb 00eh,08eh,000h	; b20e
	defb 00eh,08eh,000h	; b211
	defb 038h,08eh,000h	; b214
	defb 007h,08eh,000h	; b217
	defb 007h,0b3h,000h	; b21a
	defb 007h,09fh,000h	; b21d
	defb 007h,08eh,000h	; b220
	defb 007h,086h,000h	; b223
	defb 007h,08eh,000h	; b226
	defb 007h,09fh,000h	; b229
	defb 007h,0b3h,000h	; b22c
	defb 007h,0beh,000h	; b22f
	defb 007h,0d5h,000h	; b232
	defb 007h,0e1h,000h	; b235
	defb 007h,0d5h,000h	; b238
	defb 007h,09fh,000h	; b23b
	defb 007h,0b3h,000h	; b23e
	defb 007h,0c9h,000h	; b241
	defb 007h,0b3h,000h	; b244
	defb 01ch,0d5h,000h	; b247
	defb 00eh,0d5h,000h	; b24a
	defb 007h,0b3h,000h	; b24d
	defb 007h,0c9h,000h	; b250
	defb 00eh,0b3h,000h	; b253
	defb 007h,0d5h,000h	; b256
	defb 007h,0fdh,000h	; b259
	defb 00eh,08eh,000h	; b25c
	defb 007h,0b3h,000h	; b25f
	defb 007h,0d5h,000h	; b262
	defb 00eh,0c9h,000h	; b265
	defb 007h,0efh,000h	; b268
	defb 007h,03fh,001h	; b26b
	defb 00eh,09fh,000h	; b26e
	defb 007h,0c9h,000h	; b271
	defb 007h,0efh,000h	; b274
	defb 00eh,0d5h,000h	; b277
	defb 007h,00ch,001h	; b27a
	defb 007h,03fh,001h	; b27d
	defb 00eh,09fh,000h	; b280
	defb 007h,0d5h,000h	; b283
	defb 007h,00ch,001h	; b286
	defb 00eh,0efh,000h	; b289
	defb 007h,01ch,001h	; b28c
	defb 007h,052h,001h	; b28f
	defb 00eh,086h,000h	; b292
	defb 007h,0efh,000h	; b295
	defb 007h,01ch,001h	; b298
	defb 00eh,0d5h,000h	; b29b
	defb 007h,00ch,001h	; b29e
	defb 007h,03fh,001h	; b2a1
	defb 007h,0efh,000h	; b2a4
	defb 007h,01ch,001h	; b2a7
	defb 007h,00ch,001h	; b2aa
	defb 007h,03fh,001h	; b2ad
	defb 007h,01ch,001h	; b2b0
	defb 007h,0aah,001h	; b2b3
	defb 007h,07bh,001h	; b2b6
	defb 007h,052h,001h	; b2b9
	defb 007h,03fh,001h	; b2bc
	defb 007h,01ch,001h	; b2bf
	defb 007h,00ch,001h	; b2c2
	defb 007h,03fh,001h	; b2c5
	defb 007h,0c9h,000h	; b2c8
	defb 007h,0efh,000h	; b2cb
	defb 007h,0d5h,000h	; b2ce
	defb 007h,00ch,001h	; b2d1
	defb 007h,0efh,000h	; b2d4
	defb 007h,01ch,001h	; b2d7
	defb 007h,00ch,001h	; b2da
	defb 007h,03fh,001h	; b2dd
	defb 00eh,01ch,001h	; b2e0
	defb 00eh,0aah,001h	; b2e3
	defb 00eh,03fh,001h	; b2e6
	defb 007h,00ch,001h	; b2e9
	defb 007h,01ch,001h	; b2ec
	defb 007h,00ch,001h	; b2ef
	defb 007h,052h,001h	; b2f2
	defb 007h,03fh,001h	; b2f5
	defb 007h,0aah,001h	; b2f8
	defb 007h,0fdh,000h	; b2fb
	defb 007h,066h,001h	; b2fe
	defb 007h,03fh,001h	; b301
	defb 007h,0aah,001h	; b304
	defb 007h,0efh,000h	; b307
	defb 007h,0aah,001h	; b30a
	defb 007h,092h,001h	; b30d
	defb 007h,03fh,001h	; b310
	defb 007h,0efh,000h	; b313
	defb 007h,03fh,001h	; b316
	defb 007h,0d5h,000h	; b319
	defb 007h,03fh,001h	; b31c
	defb 007h,0c9h,000h	; b31f
	defb 007h,07fh,000h	; b322
	defb 007h,0efh,000h	; b325
	defb 007h,03fh,001h	; b328
	defb 007h,0beh,000h	; b32b
	defb 007h,00ch,001h	; b32e
	defb 007h,0efh,000h	; b331
	defb 007h,09fh,000h	; b334
	defb 007h,0b3h,000h	; b337
	defb 007h,03fh,001h	; b33a
	defb 007h,01ch,001h	; b33d
	defb 007h,0efh,000h	; b340
	defb 007h,0a9h,000h	; b343
	defb 007h,0efh,000h	; b346
	defb 007h,09fh,000h	; b349
	defb 007h,0efh,000h	; b34c
	defb 007h,08eh,000h	; b34f
	defb 007h,0beh,000h	; b352
	defb 007h,0a9h,000h	; b355
	defb 007h,0d5h,000h	; b358
	defb 007h,086h,000h	; b35b
	defb 007h,0b3h,000h	; b35e
	defb 007h,09fh,000h	; b361
	defb 007h,0d5h,000h	; b364
	defb 007h,077h,000h	; b367
	defb 007h,08eh,000h	; b36a
	defb 007h,0d5h,000h	; b36d
	defb 007h,077h,000h	; b370
	defb 007h,086h,000h	; b373
	defb 007h,08eh,000h	; b376
	defb 007h,09fh,000h	; b379
	defb 007h,0a9h,000h	; b37c
	defb 007h,09fh,000h	; b37f
	defb 007h,0d5h,000h	; b382
	defb 007h,0c9h,000h	; b385
	defb 007h,0efh,000h	; b388
	defb 00eh,00ch,001h	; b38b
	defb 007h,01ch,001h	; b38e
	defb 007h,03fh,001h	; b391
	defb 01ch,03fh,001h	; b394
	defb 007h,000h,000h	; b397
	defb 0ffh,000h,000h	; b39a

; ----------------------------------------------------------------------
; DATOS notas_b4: Canal B, paso 7: silencio
;   0xb39d..0xb3ac  (15 bytes)
DATA_notas_b4:
	defb 038h,000h,000h	; b39d
	defb 038h,000h,000h	; b3a0
	defb 007h,000h,000h	; b3a3
	defb 0ffh,000h,000h	; b3a6
	defb 0ffh,0ffh,0ffh	; b3a9

; ----------------------------------------------------------------------
; DATOS notas_c1: Canal C, pasos 1 y 3: el bajo
;   0xb3ac..0xb430  (132 bytes)
DATA_notas_c1:
	defb 00eh,07eh,002h	; b3ac
	defb 00eh,053h,003h	; b3af
	defb 00eh,03fh,001h	; b3b2
	defb 00eh,00ch,001h	; b3b5
	defb 00eh,0efh,000h	; b3b8
	defb 00eh,0d5h,000h	; b3bb
	defb 007h,0c9h,000h	; b3be
	defb 007h,0b3h,000h	; b3c1
	defb 007h,0c9h,000h	; b3c4
	defb 007h,0d5h,000h	; b3c7
	defb 007h,0efh,000h	; b3ca
	defb 007h,00ch,001h	; b3cd
	defb 007h,01ch,001h	; b3d0
	defb 007h,0efh,000h	; b3d3
	defb 007h,00ch,001h	; b3d6
	defb 007h,01ch,001h	; b3d9
	defb 007h,03fh,001h	; b3dc
	defb 007h,00ch,001h	; b3df
	defb 007h,01ch,001h	; b3e2
	defb 007h,03fh,001h	; b3e5
	defb 007h,052h,001h	; b3e8
	defb 007h,0aah,001h	; b3eb
	defb 00eh,03fh,001h	; b3ee
	defb 00eh,0aah,001h	; b3f1
	defb 00eh,00ch,001h	; b3f4
	defb 00eh,0aah,001h	; b3f7
	defb 00eh,03fh,001h	; b3fa
	defb 00eh,00ch,001h	; b3fd
	defb 00eh,0efh,000h	; b400
	defb 00eh,0d5h,000h	; b403
	defb 007h,0c9h,000h	; b406
	defb 007h,0b3h,000h	; b409
	defb 007h,0c9h,000h	; b40c
	defb 007h,0d5h,000h	; b40f
	defb 007h,0efh,000h	; b412
	defb 007h,00ch,001h	; b415
	defb 007h,01ch,001h	; b418
	defb 007h,03fh,001h	; b41b
	defb 00eh,066h,001h	; b41e
	defb 00eh,03fh,001h	; b421
	defb 00eh,092h,001h	; b424
	defb 00eh,066h,001h	; b427
	defb 007h,000h,000h	; b42a
	defb 0ffh,000h,000h	; b42d

; ----------------------------------------------------------------------
; DATOS notas_c2: Canal C, paso 2
;   0xb430..0xb442  (18 bytes)
DATA_notas_c2:
	defb 007h,018h,002h	; b430
	defb 007h,0efh,000h	; b433
	defb 007h,00ch,001h	; b436
	defb 007h,01ch,001h	; b439
	defb 007h,000h,000h	; b43c
	defb 0ffh,000h,000h	; b43f

; ----------------------------------------------------------------------
; DATOS notas_c3: Canal C, paso 4
;   0xb442..0xb454  (18 bytes)
DATA_notas_c3:
	defb 007h,018h,002h	; b442
	defb 007h,066h,001h	; b445
	defb 007h,03fh,001h	; b448
	defb 007h,01ch,001h	; b44b
	defb 007h,000h,000h	; b44e
	defb 0ffh,000h,000h	; b451

; ----------------------------------------------------------------------
; DATOS notas_c4: Canal C, pasos 5 y 6
;   0xb454..0xb5aa  (342 bytes)
DATA_notas_c4:
	defb 00eh,00ch,001h	; b454
	defb 00eh,0efh,000h	; b457
	defb 00eh,0d5h,000h	; b45a
	defb 00eh,00ch,001h	; b45d
	defb 00eh,0c9h,000h	; b460
	defb 00eh,0efh,000h	; b463
	defb 007h,0d5h,000h	; b466
	defb 007h,0efh,000h	; b469
	defb 007h,00ch,001h	; b46c
	defb 007h,01ch,001h	; b46f
	defb 00eh,03fh,001h	; b472
	defb 00eh,066h,001h	; b475
	defb 00eh,07bh,001h	; b478
	defb 00eh,0deh,001h	; b47b
	defb 00eh,0aah,001h	; b47e
	defb 00eh,092h,001h	; b481
	defb 00eh,066h,001h	; b484
	defb 007h,03fh,001h	; b487
	defb 007h,01ch,001h	; b48a
	defb 00eh,00ch,001h	; b48d
	defb 00eh,03fh,001h	; b490
	defb 00eh,07bh,001h	; b493
	defb 00eh,038h,002h	; b496
	defb 00eh,0fah,001h	; b499
	defb 00eh,0c3h,001h	; b49c
	defb 00eh,0aah,001h	; b49f
	defb 00eh,053h,003h	; b4a2
	defb 00eh,0d5h,000h	; b4a5
	defb 007h,0b3h,000h	; b4a8
	defb 007h,0beh,000h	; b4ab
	defb 00eh,0b3h,000h	; b4ae
	defb 007h,0d5h,000h	; b4b1
	defb 007h,01ch,001h	; b4b4
	defb 00eh,0beh,000h	; b4b7
	defb 007h,0e1h,000h	; b4ba
	defb 007h,01ch,001h	; b4bd
	defb 01ch,0d5h,000h	; b4c0
	defb 00eh,03fh,001h	; b4c3
	defb 00eh,01ch,001h	; b4c6
	defb 00eh,00ch,001h	; b4c9
	defb 00eh,03fh,001h	; b4cc
	defb 00eh,01ch,001h	; b4cf
	defb 00eh,038h,002h	; b4d2
	defb 007h,053h,003h	; b4d5
	defb 007h,0aah,001h	; b4d8
	defb 007h,092h,001h	; b4db
	defb 007h,066h,001h	; b4de
	defb 00eh,03fh,001h	; b4e1
	defb 00eh,03fh,001h	; b4e4
	defb 038h,03fh,001h	; b4e7
	defb 01ch,03fh,001h	; b4ea
	defb 00eh,03fh,001h	; b4ed
	defb 00eh,03fh,001h	; b4f0
	defb 01ch,03fh,001h	; b4f3
	defb 00eh,03fh,001h	; b4f6
	defb 00eh,03fh,001h	; b4f9
	defb 01ch,03fh,001h	; b4fc
	defb 007h,03fh,001h	; b4ff
	defb 007h,03fh,001h	; b502
	defb 007h,03fh,001h	; b505
	defb 007h,03fh,001h	; b508
	defb 007h,03fh,001h	; b50b
	defb 007h,03fh,001h	; b50e
	defb 007h,03fh,001h	; b511
	defb 007h,03fh,001h	; b514
	defb 007h,03fh,001h	; b517
	defb 007h,052h,001h	; b51a
	defb 00eh,03fh,001h	; b51d
	defb 00eh,0aah,001h	; b520
	defb 00eh,0deh,001h	; b523
	defb 00eh,018h,002h	; b526
	defb 00eh,0aah,001h	; b529
	defb 00eh,0a4h,002h	; b52c
	defb 00eh,0aah,001h	; b52f
	defb 00eh,07eh,002h	; b532
	defb 00eh,0aah,001h	; b535
	defb 00eh,053h,003h	; b538
	defb 007h,0aah,001h	; b53b
	defb 007h,0deh,001h	; b53e
	defb 00eh,018h,002h	; b541
	defb 00eh,038h,002h	; b544
	defb 00eh,07eh,002h	; b547
	defb 00eh,000h,000h	; b54a
	defb 00eh,0a4h,002h	; b54d
	defb 00eh,000h,000h	; b550
	defb 00eh,024h,003h	; b553
	defb 007h,03fh,001h	; b556
	defb 007h,066h,001h	; b559
	defb 00eh,092h,001h	; b55c
	defb 00eh,0aah,001h	; b55f
	defb 00eh,0deh,001h	; b562
	defb 00eh,000h,000h	; b565
	defb 00eh,018h,002h	; b568
	defb 00eh,000h,000h	; b56b
	defb 00eh,038h,002h	; b56e
	defb 007h,0efh,000h	; b571
	defb 007h,00ch,001h	; b574
	defb 00eh,01ch,001h	; b577
	defb 00eh,03fh,001h	; b57a
	defb 00eh,052h,001h	; b57d
	defb 00eh,000h,000h	; b580
	defb 00eh,07bh,001h	; b583
	defb 00eh,000h,000h	; b586
	defb 00eh,0aah,001h	; b589
	defb 00eh,052h,001h	; b58c
	defb 00eh,03fh,001h	; b58f
	defb 00eh,01ch,001h	; b592
	defb 00eh,00ch,001h	; b595
	defb 00eh,0efh,000h	; b598
	defb 00eh,0d5h,000h	; b59b
	defb 00eh,0aah,001h	; b59e
	defb 01ch,03fh,001h	; b5a1
	defb 007h,000h,000h	; b5a4
	defb 007h,000h,000h	; b5a7

; ----------------------------------------------------------------------
; DATOS notas_c5: Canal C, paso 7: la cancion apunta al 0xFF que cierra lo de
;   antes, que se lee como una nota muda de 255 cuadros. El paso lo acaba el
;   canal A
;   0xb5aa..0xb5be  (20 bytes)
DATA_notas_c5:
	defb 0ffh	; b5aa
	defb 000h,000h,038h	; b5ab
	defb 000h,000h,038h	; b5ae
	defb 000h,000h,007h	; b5b1
	defb 000h,000h,0ffh	; b5b4
	defb 000h,000h,0ffh	; b5b7
	defb 0ffh,0ffh,018h	; b5ba
	defb 008h	; b5bd

; ----------------------------------------------------------------------
; DATOS dib_rotulo: El rotulo HUNDRA del menu, 8 x 3 casillas: por fila, una
;   linea de dibujo, los ocho atributos y las otras siete lineas. Y un byte de
;   mas
;   0xb5be..0xb697  (217 bytes)
DATA_dib_rotulo:
	defb 000h,010h,000h,03ah,000h,000h,003h,0c0h	; b5be  ...:....
	defb 006h,047h,044h,004h,004h,044h,004h,044h	; b5c6  .GD..D.D
	defb 000h,000h,005h,07ch,060h,000h,015h,0f0h	; b5ce  ...|`...
	defb 010h,010h,00ah,0fah,0f5h,005h,0abh,0e0h	; b5d6  ........
	defb 038h,010h,01dh,0f5h,0ebh,0abh,0d7h,0d4h	; b5de  8.......
	defb 069h,07dh,03ah,0ebh,0f7h,0f7h,0a9h,0aah	; b5e6  i}:.....
	defb 078h,010h,03ch,015h,0ebh,0ebh,0c0h,056h	; b5ee  x.<....V
	defb 068h,010h,031h,001h,0d7h,0d6h,001h,02fh	; b5f6  h.1..../
	defb 028h,010h,010h,080h,02ah,0c0h,001h,08eh	; b5fe  (...*...
	defb 038h,004h,002h,0c1h,000h,03fh,083h,0cdh	; b606  8....?..
	defb 006h,006h,006h,006h,006h,006h,006h,006h	; b60e  ........
	defb 028h,016h,006h,0e3h,07eh,02fh,0e3h,0e2h	; b616  (...~/..
	defb 028h,007h,00eh,0b3h,07fh,039h,0f3h,061h	; b61e  (....9.a
	defb 02bh,005h,00eh,0fbh,05fh,0a8h,0f7h,030h	; b626  +..._..0
	defb 02fh,0c7h,00eh,0bfh,073h,0b8h,075h,018h	; b62e  /...s.u.
	defb 02bh,085h,00eh,0fdh,051h,0a8h,077h,018h	; b636  +...Q.w.
	defb 005h,055h,00eh,0bdh,051h,0a8h,069h,014h	; b63e  .U..Q.i.
	defb 028h,021h,00ch,0ach,000h,0a8h,0e4h,004h	; b646  (!......
	defb 00ch,055h,00ah,005h,050h,081h,049h,00ch	; b64e  .U..P.I.
	defb 046h,046h,046h,046h,046h,046h,046h,046h	; b656  FFFFFFFF
	defb 028h,030h,004h,0a2h,000h,02ah,097h,01ah	; b65e  (0...*..
	defb 028h,035h,00ah,001h,050h,08fh,00ah,036h	; b666  (5..P..6
	defb 038h,037h,00eh,0a3h,051h,0abh,0ddh,042h	; b66e  87..Q..B
	defb 028h,033h,09ch,0a3h,071h,0b9h,0ebh,0c7h	; b676  (3..q...
	defb 038h,02bh,0fdh,0e3h,053h,0a8h,0e5h,085h	; b67e  8+..S...
	defb 030h,01ah,0f4h,0a3h,03dh,030h,052h,002h	; b686  0...=0R.
	defb 028h,029h,058h,041h,05ah,020h,029h,005h	; b68e  ()XAZ ).
	defb 018h	; b696

; ----------------------------------------------------------------------
; DATOS dib_vidas: Los numeros de las vidas, del 0 al 4: 3 x 24, por lineas, y
;   un byte de mas entre uno y otro
;   0xb697..0xb803  (364 bytes)
DATA_dib_vidas:
	defb 000h,000h,000h	; b697
	defb 000h,000h,000h	; b69a
	defb 000h,000h,000h	; b69d
	defb 000h,020h,000h	; b6a0
	defb 000h,020h,000h	; b6a3
	defb 000h,000h,000h	; b6a6
	defb 000h,078h,000h	; b6a9
	defb 000h,08ch,000h	; b6ac
	defb 002h,026h,000h	; b6af
	defb 006h,003h,000h	; b6b2
	defb 004h,023h,000h	; b6b5
	defb 00ch,030h,080h	; b6b8
	defb 06dh,07dh,0d4h	; b6bb
	defb 00ch,020h,080h	; b6be
	defb 00ah,023h,080h	; b6c1
	defb 002h,003h,080h	; b6c4
	defb 00ah,023h,000h	; b6c7
	defb 005h,007h,000h	; b6ca
	defb 005h,024h,000h	; b6cd
	defb 002h,08ah,000h	; b6d0
	defb 001h,0ech,000h	; b6d3
	defb 000h,0f8h,000h	; b6d6
	defb 000h,000h,000h	; b6d9
	defb 000h,020h,000h	; b6dc
	defb 018h,000h,000h	; b6df
	defb 000h,001h,000h	; b6e2
	defb 000h,000h,000h	; b6e5
	defb 000h,001h,000h	; b6e8
	defb 000h,001h,000h	; b6eb
	defb 000h,000h,000h	; b6ee
	defb 000h,003h,006h	; b6f1
	defb 000h,02fh,0eah	; b6f4
	defb 000h,001h,086h	; b6f7
	defb 000h,001h,032h	; b6fa
	defb 000h,000h,072h	; b6fd
	defb 000h,001h,01ah	; b700
	defb 000h,001h,01ah	; b703
	defb 000h,000h,01ah	; b706
	defb 000h,001h,01eh	; b709
	defb 000h,000h,01ah	; b70c
	defb 000h,000h,01ah	; b70f
	defb 000h,000h,01eh	; b712
	defb 000h,000h,01ah	; b715
	defb 000h,000h,00eh	; b718
	defb 000h,000h,006h	; b71b
	defb 000h,000h,002h	; b71e
	defb 000h,000h,000h	; b721
	defb 000h,000h,000h	; b724
	defb 000h,018h,000h	; b727
	defb 000h,000h,000h	; b72a
	defb 000h,000h,000h	; b72d
	defb 000h,000h,000h	; b730
	defb 000h,000h,000h	; b733
	defb 000h,000h,000h	; b736
	defb 000h,000h,000h	; b739
	defb 07fh,000h,001h	; b73c
	defb 0d0h,080h,000h	; b73f
	defb 0fch,040h,001h	; b742
	defb 066h,020h,000h	; b745
	defb 003h,0a0h,001h	; b748
	defb 001h,0e0h,000h	; b74b
	defb 001h,0a0h,001h	; b74e
	defb 003h,0c0h,001h	; b751
	defb 003h,080h,05bh	; b754
	defb 0d5h,000h,001h	; b757
	defb 08eh,000h,001h	; b75a
	defb 038h,000h,001h	; b75d
	defb 070h,040h,002h	; b760
	defb 03fh,020h,005h	; b763
	defb 07ah,030h,004h	; b766
	defb 07fh,0f8h,001h	; b769
	defb 000h,000h,000h	; b76c
	defb 000h,000h,018h	; b76f
	defb 000h,000h,000h	; b772
	defb 000h,000h,000h	; b775
	defb 000h,000h,000h	; b778
	defb 000h,000h,000h	; b77b
	defb 000h,000h,000h	; b77e
	defb 000h,000h,000h	; b781
	defb 001h,0f0h,080h	; b784
	defb 003h,0a4h,000h	; b787
	defb 007h,0f2h,080h	; b78a
	defb 007h,08ah,000h	; b78d
	defb 003h,006h,080h	; b790
	defb 000h,006h,080h	; b793
	defb 000h,00bh,000h	; b796
	defb 001h,0f6h,080h	; b799
	defb 000h,080h,0c0h	; b79c
	defb 000h,057h,0eah	; b79f
	defb 000h,001h,080h	; b7a2
	defb 00eh,006h,080h	; b7a5
	defb 00fh,00ah,000h	; b7a8
	defb 007h,0b2h,080h	; b7ab
	defb 003h,0e4h,080h	; b7ae
	defb 000h,0f0h,000h	; b7b1
	defb 000h,000h,080h	; b7b4
	defb 000h,000h,000h	; b7b7
	defb 018h,000h,000h	; b7ba
	defb 000h,000h,000h	; b7bd
	defb 080h,000h,000h	; b7c0
	defb 000h,000h,000h	; b7c3
	defb 080h,000h,000h	; b7c6
	defb 000h,000h,000h	; b7c9
	defb 080h,000h,000h	; b7cc
	defb 0c0h,000h,05bh	; b7cf
	defb 0eah,000h,000h	; b7d2
	defb 080h,000h,0e4h	; b7d5
	defb 000h,000h,0e6h	; b7d8
	defb 080h,001h,0c6h	; b7db
	defb 080h,001h,047h	; b7de
	defb 000h,002h,076h	; b7e1
	defb 0b8h,002h,037h	; b7e4
	defb 030h,003h,0f7h	; b7e7
	defb 0a0h,000h,005h	; b7ea
	defb 080h,000h,004h	; b7ed
	defb 080h,000h,004h	; b7f0
	defb 080h,000h,005h	; b7f3
	defb 000h,000h,002h	; b7f6
	defb 000h,000h,004h	; b7f9
	defb 000h,000h,000h	; b7fc
	defb 000h,000h,000h	; b7ff
	defb 000h	; b802

; ----------------------------------------------------------------------
; DATOS letras: El tipo de letra: 96 letras de ocho bytes, del codigo 32 al
;   127. El 33 es la flecha del menu y el 127, el signo de copyright
;   0xb803..0xbb03  (768 bytes)
DATA_letras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b803  ........
	defb 008h,00ch,00eh,07fh,07fh,00eh,00ch,008h	; b80b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b813  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b81b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b823  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b82b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b833  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b83b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b843  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b84b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b853  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b85b  ........
	defb 000h,000h,000h,000h,018h,018h,030h,000h	; b863  ......0.
	defb 000h,000h,000h,03eh,07ch,000h,000h,000h	; b86b  ...>|...
	defb 000h,000h,000h,000h,000h,018h,018h,000h	; b873  ........
	defb 006h,00ch,018h,030h,060h,0c0h,080h,000h	; b87b  ...0`...
	defb 03ch,07eh,0ceh,0dah,0f2h,0e6h,07ch,000h	; b883  <~....|.
	defb 018h,038h,078h,018h,018h,018h,010h,000h	; b88b  .8x.....
	defb 078h,0fch,0c6h,00eh,03ch,070h,0feh,000h	; b893  x...<p..
	defb 07ch,0eeh,0c6h,01ch,00eh,0c6h,07ch,000h	; b89b  |.....|.
	defb 01ch,03ch,06ch,0cch,0eeh,00ch,008h,000h	; b8a3  .<l.....
	defb 0feh,0fch,0e0h,07ch,01eh,0ceh,07ch,000h	; b8ab  ...|..|.
	defb 038h,07ch,0e0h,0dch,0ceh,0c6h,07ch,000h	; b8b3  8|....|.
	defb 0feh,07eh,006h,00ch,018h,030h,030h,000h	; b8bb  .~...00.
	defb 07ch,0eeh,0c6h,05ch,0c6h,0ceh,07ch,000h	; b8c3  |..\..|.
	defb 03ch,06eh,0c6h,0e6h,076h,00ch,038h,000h	; b8cb  <n..v.8.
	defb 000h,018h,018h,008h,000h,018h,018h,008h	; b8d3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b8db  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b8e3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b8eb  ........
	defb 000h,000h,000h,07ch,03eh,000h,000h,000h	; b8f3  ...|>...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b8fb  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b903  ........
	defb 038h,07ch,0ceh,0c6h,0f6h,0e6h,0c6h,000h	; b90b  8|......
	defb 0fch,0eeh,0c6h,0dch,0ceh,0c6h,0dch,000h	; b913  ........
	defb 03ch,07eh,0e6h,0c0h,0c2h,066h,03ch,000h	; b91b  <~...f<.
	defb 0d8h,0cch,0c6h,0c2h,0c6h,0ceh,0fch,000h	; b923  ........
	defb 07ch,0e6h,0c0h,0fch,0f0h,0e6h,07ch,000h	; b92b  |.....|.
	defb 07eh,0fch,0c0h,0fch,0f8h,0c0h,040h,000h	; b933  ~.....@.
	defb 03ch,066h,0c0h,0ceh,0c6h,0eeh,07ch,000h	; b93b  <f....|.
	defb 044h,0c6h,0c6h,0deh,0ceh,0c6h,044h,000h	; b943  D.....D.
	defb 07ch,03eh,018h,018h,018h,03ch,07eh,000h	; b94b  |>...<~.
	defb 01ch,00eh,006h,006h,0c6h,0eeh,07ch,000h	; b953  ......|.
	defb 046h,0ceh,0fch,0f8h,0dch,0ceh,086h,000h	; b95b  F.......
	defb 080h,0c0h,0c0h,0c0h,0c0h,0fch,0feh,000h	; b963  ........
	defb 044h,0eeh,0feh,0d6h,0c6h,0c6h,044h,000h	; b96b  D.....D.
	defb 042h,0e6h,0f6h,0feh,0deh,0ceh,044h,000h	; b973  B.....D.
	defb 03ch,076h,0e2h,0c2h,0c6h,0eeh,07ch,000h	; b97b  <v....|.
	defb 07ch,0eeh,0c6h,0ceh,0dch,0c0h,080h,000h	; b983  |.......
	defb 03ch,076h,0e2h,0cah,0dah,0deh,07ch,000h	; b98b  <v....|.
	defb 07ch,0eeh,0c6h,0c6h,0dch,0ceh,046h,000h	; b993  |.....F.
	defb 07ch,0f6h,0e0h,078h,01ch,0ceh,07ch,000h	; b99b  |..x..|.
	defb 03ch,07eh,018h,018h,018h,018h,010h,000h	; b9a3  <~......
	defb 044h,0c6h,0c6h,0c6h,0c6h,0eeh,07ch,000h	; b9ab  D.....|.
	defb 044h,0c6h,0c6h,0c6h,0c6h,06ch,038h,000h	; b9b3  D....l8.
	defb 044h,0c6h,0d6h,0d6h,0f6h,0feh,06ch,000h	; b9bb  D.....l.
	defb 0c6h,0eeh,07ch,038h,07ch,0eeh,0c6h,000h	; b9c3  ..|8|...
	defb 082h,0c6h,06ch,038h,038h,038h,018h,000h	; b9cb  ..l888..
	defb 0feh,07eh,00ch,018h,030h,07ch,0feh,000h	; b9d3  .~..0|..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b9db  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b9e3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b9eb  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b9f3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b9fb  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ba03  ........
	defb 000h,000h,03ch,006h,036h,066h,07eh,000h	; ba0b  ..<.6f~.
	defb 000h,020h,060h,06ch,066h,066h,07ch,000h	; ba13  . `lff|.
	defb 000h,000h,03ch,064h,060h,07ch,03ch,000h	; ba1b  ..<d`|<.
	defb 000h,004h,006h,036h,066h,066h,03eh,000h	; ba23  ...6ff>.
	defb 000h,000h,03ch,066h,06eh,060h,03ch,000h	; ba2b  ..<fn`<.
	defb 000h,000h,00eh,018h,01ch,018h,018h,008h	; ba33  ........
	defb 000h,000h,03ch,06eh,066h,076h,006h,03ch	; ba3b  ..<nfv.<
	defb 020h,060h,060h,07ch,07eh,066h,022h,000h	; ba43   ``|~f".
	defb 000h,018h,008h,000h,018h,018h,018h,000h	; ba4b  ........
	defb 000h,00ch,008h,004h,00ch,02ch,03ch,018h	; ba53  .....,<.
	defb 000h,020h,068h,070h,070h,068h,024h,000h	; ba5b  . hpph$.
	defb 000h,010h,030h,030h,030h,038h,01ch,000h	; ba63  ..0008..
	defb 000h,000h,06ch,0feh,0d6h,0d6h,044h,000h	; ba6b  ..l...D.
	defb 000h,000h,0f0h,0d8h,0cch,0cch,0cch,000h	; ba73  ........
	defb 000h,000h,01ch,06eh,066h,066h,03ch,000h	; ba7b  ...nff<.
	defb 000h,000h,07ch,06eh,066h,06eh,060h,060h	; ba83  ..|nfn``
	defb 000h,000h,03ch,076h,066h,036h,006h,004h	; ba8b  ..<vf6..
	defb 000h,000h,01ch,03ch,030h,030h,010h,000h	; ba93  ...<00..
	defb 000h,000h,03ch,060h,03ch,00eh,07ch,000h	; ba9b  ..<`<.|.
	defb 000h,030h,07ch,070h,030h,03ch,01ch,000h	; baa3  .0|p0<..
	defb 000h,000h,024h,066h,066h,066h,03ch,000h	; baab  ..$fff<.
	defb 000h,000h,024h,066h,066h,02ch,018h,000h	; bab3  ..$ff,..
	defb 000h,000h,044h,0c6h,0d6h,05ch,038h,000h	; babb  ..D..\8.
	defb 000h,000h,0e6h,07ch,038h,06ch,0c6h,000h	; bac3  ...|8l..
	defb 000h,000h,042h,066h,066h,03eh,006h,03ch	; bacb  ..Bff>.<
	defb 000h,000h,07eh,06ch,018h,036h,07eh,000h	; bad3  ..~l.6~.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; badb  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bae3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; baeb  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; baf3  ........
	defb 038h,062h,0d9h,0a0h,0a1h,0dbh,066h,038h	; bafb  8b....f8

; ----------------------------------------------------------------------
; DATOS pieza_00_copa: Pieza 0, la copa del arbol: 10 x 5 casillas. Lineas y
;   columnas, y luego el dibujo con los atributos detras de la primera linea
;   de cada fila de casillas
;   0xbb03..0xbcc7  (452 bytes)
DATA_pieza_00_copa:
	defb 028h,00ah	; bb03
	defb 000h,000h,000h,000h,000h,000h,005h,038h,000h,000h	; bb05  .......8..
	defb 007h,004h,004h,004h,004h,004h,004h,004h,004h,007h	; bb0f  ..........
	defb 000h,000h,000h,000h,000h,000h,09bh,0fch,000h,000h	; bb19  ..........
	defb 000h,000h,000h,000h,000h,002h,07dh,039h,000h,000h	; bb23  ......}9..
	defb 000h,000h,000h,000h,083h,045h,0eah,04ch,080h,000h	; bb2d  .....E.L..
	defb 000h,000h,000h,001h,0efh,0abh,09dh,01eh,040h,000h	; bb37  ........@.
	defb 000h,000h,000h,02fh,05dh,07fh,05fh,0aeh,080h,000h	; bb41  .../]._...
	defb 000h,000h,000h,094h,0f9h,0bfh,0ffh,0d7h,0e0h,000h	; bb4b  ..........
	defb 000h,035h,083h,0eah,0e6h,0eeh,0fbh,0abh,0b4h,000h	; bb55  .5........
	defb 000h,0beh,0efh,0d1h,0edh,0c5h,07ch,0c7h,0c8h,000h	; bb5f  ......|...
	defb 004h,004h,004h,004h,004h,044h,044h,044h,044h,007h	; bb69  .....DDDD.
	defb 001h,053h,07fh,0eah,025h,000h,0fdh,02bh,0a0h,000h	; bb73  .S..%..+..
	defb 014h,04dh,0fdh,0c0h,040h,011h,07eh,003h,000h,000h	; bb7d  .M..@.~...
	defb 00fh,0ffh,0cah,040h,000h,08ah,0bch,091h,080h,000h	; bb87  ...@......
	defb 007h,01dh,025h,002h,085h,0d5h,0ffh,02bh,000h,000h	; bb91  ..%....+..
	defb 000h,0a8h,080h,027h,0cbh,0feh,0ffh,0bdh,0a0h,000h	; bb9b  ...'......
	defb 000h,005h,054h,01bh,031h,0f7h,0ffh,0efh,0d4h,000h	; bba5  ..T.1.....
	defb 000h,000h,0fah,0b6h,057h,0efh,0bfh,0ffh,0edh,000h	; bbaf  ....W.....
	defb 000h,01ah,07ch,07dh,03ah,08dh,01fh,0ffh,0fah,000h	; bbb9  ..|}:.....
	defb 004h,004h,004h,044h,044h,006h,044h,044h,044h,004h	; bbc3  ...DD.DDD.
	defb 000h,07fh,0d0h,0ffh,0f4h,016h,0aeh,0ffh,0fch,080h	; bbcd  ..........
	defb 001h,0feh,0a1h,07fh,0f9h,084h,01bh,0ffh,0f8h,008h	; bbd7  ..........
	defb 00dh,0aeh,006h,0ffh,0fch,0f1h,047h,0ffh,0f4h,068h	; bbe1  ......G..h
	defb 066h,0c4h,04fh,0dfh,0f8h,05eh,0afh,0ffh,0b9h,05ch	; bbeb  f.O..^...\
	defb 028h,02bh,007h,0ffh,0fch,02bh,04fh,0f7h,088h,0b8h	; bbf5  (+...+O...
	defb 09ch,084h,027h,07fh,0ffh,081h,017h,0cfh,0ddh,0feh	; bbff  ..'.......
	defb 00fh,0c0h,036h,03dh,0feh,000h,043h,06fh,0d0h,0f4h	; bc09  ..6=..Co..
	defb 006h,0f2h,0edh,0fah,0feh,0a6h,0eeh,0dfh,085h,0e8h	; bc13  ..........
	defb 006h,004h,044h,044h,044h,004h,004h,004h,004h,004h	; bc1d  ..DDD.....
	defb 040h,079h,0ffh,0fch,07fh,07eh,0c5h,0ffh,0c2h,0d0h	; bc27  @y...~....
	defb 021h,0d7h,07fh,0fch,0afh,0ffh,0e1h,0ffh,0e5h,0e8h	; bc31  !.........
	defb 030h,08ah,03fh,0feh,01fh,0ffh,0f6h,0ffh,0dfh,0c0h	; bc3b  0.?.......
	defb 098h,040h,0ffh,0fdh,037h,0fbh,0ffh,0ffh,0ffh,0a0h	; bc45  .@..7.....
	defb 07eh,00bh,07fh,0fah,00ah,092h,02eh,0dfh,0f9h,0c8h	; bc4f  ~.........
	defb 015h,03fh,0feh,0ech,0e5h,0aeh,084h,07fh,0fch,09ch	; bc59  .?........
	defb 002h,06eh,039h,0b1h,071h,057h,058h,0b7h,0fbh,0c8h	; bc63  .n9.qWX...
	defb 000h,09eh,0d4h,006h,0f8h,0a2h,000h,065h,0f2h,0adh	; bc6d  .......e..
	defb 047h,004h,006h,006h,006h,004h,006h,004h,004h,004h	; bc77  G.........
	defb 000h,035h,088h,00fh,0bch,055h,000h,093h,0d9h,01eh	; bc81  .5...U....
	defb 000h,002h,040h,03dh,03ah,0a8h,020h,00ah,0a8h,078h	; bc8b  ..@=:. ..x
	defb 000h,000h,000h,0f6h,01ch,044h,049h,054h,0c2h,0fch	; bc95  .....DIT..
	defb 000h,000h,006h,0f2h,00eh,000h,0b4h,081h,060h,0b4h	; bc9f  ........`.
	defb 000h,000h,01fh,021h,00dh,001h,061h,000h,000h,060h	; bca9  ...!..a..`
	defb 000h,000h,004h,040h,01eh,003h,0f2h,000h,000h,010h	; bcb3  ...@......
	defb 000h,000h,010h,080h,01eh,04dh,0e0h,000h,000h,000h	; bcbd  .....M....

; ----------------------------------------------------------------------
; DATOS pieza_01_tronco: Pieza 1, el tronco del arbol: 3 x 5 casillas
;   0xbcc7..0xbd50  (137 bytes)
DATA_pieza_01_tronco:
	defb 028h,003h	; bcc7
	defb 02fh,097h,088h	; bcc9
	defb 006h,006h,006h	; bccc
	defb 05eh,043h,050h	; bccf
	defb 07ch,087h,0c0h	; bcd2
	defb 0dch,0cbh,080h	; bcd5
	defb 09eh,026h,001h	; bcd8
	defb 0bfh,09ch,043h	; bcdb
	defb 057h,0c6h,034h	; bcde
	defb 04bh,0e3h,01ah	; bce1
	defb 021h,0d7h,098h	; bce4
	defb 046h,006h,006h	; bce7
	defb 012h,06bh,030h	; bcea
	defb 00dh,073h,0a0h	; bced
	defb 004h,0ffh,0f0h	; bcf0
	defb 003h,06fh,0e0h	; bcf3
	defb 000h,0a7h,0e0h	; bcf6
	defb 000h,075h,0f0h	; bcf9
	defb 000h,03bh,0f8h	; bcfc
	defb 000h,03eh,0f4h	; bcff
	defb 007h,046h,006h	; bd02
	defb 000h,00fh,0fah	; bd05
	defb 000h,007h,0aeh	; bd08
	defb 000h,007h,09dh	; bd0b
	defb 000h,003h,0ceh	; bd0e
	defb 000h,003h,0afh	; bd11
	defb 000h,001h,0c6h	; bd14
	defb 000h,001h,0a5h	; bd17
	defb 000h,001h,04fh	; bd1a
	defb 007h,046h,006h	; bd1d
	defb 000h,003h,08eh	; bd20
	defb 000h,003h,059h	; bd23
	defb 000h,003h,095h	; bd26
	defb 000h,004h,0bah	; bd29
	defb 000h,005h,0eah	; bd2c
	defb 000h,00bh,0b2h	; bd2f
	defb 000h,01fh,0d4h	; bd32
	defb 000h,06fh,094h	; bd35
	defb 046h,046h,006h	; bd38
	defb 000h,0beh,044h	; bd3b
	defb 000h,07fh,048h	; bd3e
	defb 003h,0efh,088h	; bd41
	defb 005h,0feh,050h	; bd44
	defb 013h,0bbh,010h	; bd47
	defb 04fh,079h,0a0h	; bd4a
	defb 0bch,0fch,020h	; bd4d

; ----------------------------------------------------------------------
; DATOS pieza_02_raices: Pieza 2, las raices del arbol, con rocas: 8 x 3
;   casillas
;   0xbd50..0xbe2a  (218 bytes)
DATA_pieza_02_raices:
	defb 018h,008h	; bd50
	defb 000h,000h,006h,08dh,072h,040h,017h,040h	; bd52  ....r@.@
	defb 006h,006h,046h,006h,006h,006h,007h,047h	; bd5a  ..F....G
	defb 000h,000h,05dh,028h,0fdh,040h,02fh,0a0h	; bd62  ..](.@/.
	defb 000h,001h,027h,03ah,0e4h,040h,07fh,0c0h	; bd6a  ..':.@..
	defb 000h,002h,00dh,051h,0e8h,080h,07fh,0d0h	; bd72  ...Q....
	defb 000h,004h,0b7h,062h,0f1h,080h,0bfh,0e8h	; bd7a  ...b....
	defb 000h,002h,043h,0d1h,0aah,000h,07fh,0d4h	; bd82  ..C.....
	defb 000h,017h,037h,0ebh,0b1h,000h,0ffh,0f8h	; bd8a  ..7.....
	defb 000h,03fh,0ebh,0a2h,0c8h,001h,0ffh,0f4h	; bd92  .?......
	defb 000h,077h,0f7h,0cch,083h,051h,0ffh,0fah	; bd9a  .w...Q..
	defb 006h,006h,006h,006h,007h,007h,007h,047h	; bda2  .......G
	defb 000h,0ffh,0b7h,0c7h,0a7h,0a9h,0ffh,0fch	; bdaa  ........
	defb 007h,0d3h,0ffh,0cbh,00fh,0f3h,0bdh,0feh	; bdb2  ........
	defb 00bh,0abh,0efh,0e7h,05fh,0ebh,0f3h,0fch	; bdba  ...._...
	defb 017h,00fh,0ffh,0a5h,09fh,0f3h,075h,074h	; bdc2  ......ut
	defb 01eh,0d6h,0fdh,0f3h,017h,0e2h,0aah,0aah	; bdca  ........
	defb 03ch,08bh,0bah,0f1h,0aeh,097h,004h,014h	; bdd2  <.......
	defb 03ah,000h,02ch,060h,038h,006h,0a0h,002h	; bdda  :.,`8...
	defb 038h,00dh,015h,074h,072h,073h,047h,0a0h	; bde2  8..trsG.
	defb 006h,007h,006h,006h,007h,047h,047h,047h	; bdea  .....GGG
	defb 04ch,03eh,0c0h,0f8h,02ch,0e8h,01bh,0d8h	; bdf2  L>..,...
	defb 0d6h,05fh,0a3h,03ch,048h,0f5h,02fh,0f4h	; bdfa  ._.<H./.
	defb 02eh,03fh,0d1h,05eh,001h,0fch,05fh,0feh	; be02  .?.^.._.
	defb 03ch,07fh,089h,02ch,079h,0fah,07fh,0f5h	; be0a  <..,y...
	defb 064h,0feh,0c8h,01ah,0fch,0ech,0ffh,0a2h	; be12  d.......
	defb 058h,0b5h,094h,02dh,0fdh,0f2h,07dh,055h	; be1a  X..-..}U
	defb 015h,008h,008h,045h,062h,0d4h,09ah,00ah	; be22  ...Eb...

; ----------------------------------------------------------------------
; DATOS pieza_03_hierba: Pieza 3, la tierra con hierba: 4 x 2 casillas
;   0xbe2a..0xbe74  (74 bytes)
DATA_pieza_03_hierba:
	defb 010h,004h	; be2a
	defb 069h,006h,02ah,03bh	; be2c
	defb 044h,044h,044h,044h	; be30
	defb 0b4h,0ach,0ddh,05fh	; be34
	defb 0ffh,07fh,07fh,0dfh	; be38
	defb 0ffh,0ffh,0ffh,0ffh	; be3c
	defb 0edh,0ebh,0fah,0bah	; be40
	defb 0a2h,0c5h,054h,045h	; be44
	defb 045h,020h,00ah,002h	; be48
	defb 000h,000h,000h,000h	; be4c
	defb 0a0h,015h,040h,0aah	; be50
	defb 006h,006h,006h,006h	; be54
	defb 014h,0a8h,091h,045h	; be58
	defb 03ah,0f1h,0e3h,08eh	; be5c
	defb 070h,0ebh,0c7h,05bh	; be60
	defb 069h,0c2h,0e6h,014h	; be64
	defb 0d3h,0a5h,08bh,038h	; be68
	defb 0e7h,046h,0c6h,0b4h	; be6c
	defb 000h,000h,000h,000h	; be70

; ----------------------------------------------------------------------
; DATOS pieza_04_estalactitas: Pieza 4, el techo de roca: 3 x 2 casillas
;   0xbe74..0xbeac  (56 bytes)
DATA_pieza_04_estalactitas:
	defb 010h,003h	; be74
	defb 000h,000h,000h	; be76
	defb 046h,046h,046h	; be79
	defb 055h,055h,055h	; be7c
	defb 0abh,0aah,0eah	; be7f
	defb 05fh,057h,0c7h	; be82
	defb 01eh,08bh,0ceh	; be85
	defb 02eh,087h,097h	; be88
	defb 017h,04ah,08dh	; be8b
	defb 02eh,0c7h,01ah	; be8e
	defb 01fh,0abh,07ch	; be91
	defb 046h,046h,046h	; be94
	defb 08eh,0a7h,03ah	; be97
	defb 097h,012h,074h	; be9a
	defb 08fh,00ch,038h	; be9d
	defb 055h,001h,014h	; bea0
	defb 04eh,000h,0b8h	; bea3
	defb 024h,000h,070h	; bea6
	defb 03ch,000h,000h	; bea9

; ----------------------------------------------------------------------
; DATOS resto_beac: 34 bytes entre dos piezas. Ninguna direccion de la tabla
;   cae aqui y la pieza de antes acaba justo delante
;   0xbeac..0xbece  (34 bytes)
DATA_resto_beac:
	defb 00ah,072h,048h,007h,007h,006h,050h,0adh,048h,02ah,086h,018h,054h,032h,058h,021h,0adh	; beac  .rH...P.H*..T2X!.
	defb 030h,00fh,05ch,038h,01fh,0d6h,058h,01fh,08bh,008h,01bh,006h,010h,007h,007h,007h,008h	; bebd  0.\8..X..........

; ----------------------------------------------------------------------
; DATOS pieza_05_pilar: Pieza 5, la columna de piedra: 3 x 6 casillas
;   0xbece..0xbf72  (164 bytes)
DATA_pieza_05_pilar:
	defb 030h,003h	; bece
	defb 000h,000h,000h	; bed0
	defb 046h,046h,006h	; bed3
	defb 001h,0feh,080h	; bed6
	defb 007h,0ddh,060h	; bed9
	defb 00dh,098h,0b0h	; bedc
	defb 00eh,0ach,010h	; bedf
	defb 01ch,0dah,0a8h	; bee2
	defb 01dh,09dh,048h	; bee5
	defb 015h,058h,0a8h	; bee8
	defb 01fh,035h,004h	; beeb
	defb 046h,046h,006h	; beee
	defb 02eh,062h,0ach	; bef1
	defb 03ch,0b6h,054h	; bef4
	defb 035h,06ch,08ah	; bef7
	defb 03bh,0feh,092h	; befa
	defb 076h,0d5h,02ah	; befd
	defb 06bh,08eh,056h	; bf00
	defb 075h,0d6h,0a2h	; bf03
	defb 068h,0cfh,04ah	; bf06
	defb 046h,046h,006h	; bf09
	defb 055h,06eh,052h	; bf0c
	defb 07ah,0d6h,0a2h	; bf0f
	defb 06dh,0afh,016h	; bf12
	defb 03bh,01ah,0aeh	; bf15
	defb 075h,0afh,056h	; bf18
	defb 05fh,0d6h,0a2h	; bf1b
	defb 037h,08dh,02ah	; bf1e
	defb 06bh,016h,052h	; bf21
	defb 046h,046h,006h	; bf24
	defb 07bh,08eh,066h	; bf27
	defb 05ah,0dbh,0aah	; bf2a
	defb 07bh,09fh,056h	; bf2d
	defb 05dh,0b6h,0a2h	; bf30
	defb 029h,0e4h,052h	; bf33
	defb 054h,0e8h,0a2h	; bf36
	defb 038h,0c4h,046h	; bf39
	defb 055h,0aah,0aah	; bf3c
	defb 046h,046h,006h	; bf3f
	defb 03bh,015h,04ah	; bf42
	defb 077h,0a2h,092h	; bf45
	defb 057h,054h,016h	; bf48
	defb 07eh,00ch,0aah	; bf4b
	defb 06fh,049h,052h	; bf4e
	defb 045h,0a8h,02ah	; bf51
	defb 069h,044h,054h	; bf54
	defb 032h,028h,0aah	; bf57
	defb 046h,006h,006h	; bf5a
	defb 065h,054h,055h	; bf5d
	defb 046h,08ah,02bh	; bf60
	defb 02bh,054h,051h	; bf63
	defb 056h,0a2h,02bh	; bf66
	defb 06ah,055h,045h	; bf69
	defb 045h,02ah,0a8h	; bf6c
	defb 02ah,055h,055h	; bf6f

; ----------------------------------------------------------------------
; DATOS pieza_06_esqueleto: Pieza 6, el esqueleto tumbado: 10 x 2 casillas
;   0xbf72..0xc028  (182 bytes)
DATA_pieza_06_esqueleto:
	defb 010h,00ah	; bf72
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf74  ..........
	defb 087h,087h,087h,087h,087h,087h,087h,047h,087h,087h	; bf7e  .......G..
	defb 000h,000h,000h,000h,000h,000h,000h,060h,000h,000h	; bf88  .......`..
	defb 000h,000h,000h,000h,000h,000h,000h,0e0h,000h,000h	; bf92  ..........
	defb 000h,000h,001h,0b0h,000h,000h,003h,050h,000h,000h	; bf9c  .......P..
	defb 000h,000h,006h,054h,000h,000h,006h,028h,000h,000h	; bfa6  ...T...(..
	defb 036h,000h,00ah,053h,083h,050h,007h,018h,000h,000h	; bfb0  6..S.P....
	defb 063h,080h,02ah,053h,00fh,0ach,00eh,028h,000h,000h	; bfba  c.*S...(..
	defb 0e3h,090h,052h,094h,00fh,0f6h,01ah,018h,000h,000h	; bfc4  ..R.......
	defb 0f7h,0a8h,052h,0a4h,00fh,03eh,034h,018h,000h,015h	; bfce  ..R..>4...
	defb 047h,047h,047h,047h,047h,047h,007h,047h,007h,007h	; bfd8  GGGGGG.G..
	defb 07fh,019h,092h,0a8h,016h,01ah,028h,008h,000h,00ah	; bfe2  ......(...
	defb 0aeh,0bah,066h,0abh,06ah,034h,070h,00ch,000h,00eh	; bfec  ..f.j4p...
	defb 077h,032h,0f4h,08bh,0f0h,009h,0e0h,00ch,000h,01ch	; bff6  w2........
	defb 0feh,0e3h,03ch,030h,000h,0c1h,0d8h,018h,000h,038h	; c000  ..<0.....8
	defb 0fch,056h,0d7h,0ebh,0f7h,03ah,01eh,094h,007h,0f4h	; c00a  .V...:....
	defb 06ah,0aeh,0aah,0ddh,0d8h,0e5h,087h,05bh,0d3h,0a8h	; c014  j......[..
	defb 014h,05dh,070h,000h,000h,03ah,080h,00eh,0a8h,030h	; c01e  .]p..:...0

; ----------------------------------------------------------------------
; DATOS pieza_07_matas: Pieza 7, un poco de hierba: 4 x 1 casillas
;   0xc028..0xc04e  (38 bytes)
DATA_pieza_07_matas:
	defb 008h,004h	; c028
	defb 000h,000h,000h,000h	; c02a
	defb 004h,004h,004h,004h	; c02e
	defb 000h,000h,000h,000h	; c032
	defb 000h,000h,000h,000h	; c036
	defb 02ch,028h,089h,020h	; c03a
	defb 029h,03ah,099h,091h	; c03e
	defb 052h,052h,054h,0abh	; c042
	defb 0dbh,059h,0dbh,0dah	; c046
	defb 0f6h,0efh,0beh,0b7h	; c04a

; ----------------------------------------------------------------------
; DATOS pieza_08_nube_1: Pieza 8, nube: 3 x 2 casillas
;   0xc04e..0xc086  (56 bytes)
DATA_pieza_08_nube_1:
	defb 010h,003h	; c04e
	defb 000h,000h,000h	; c050
	defb 007h,007h,007h	; c053
	defb 000h,00ah,000h	; c056
	defb 000h,055h,040h	; c059
	defb 000h,0aah,0aah	; c05c
	defb 015h,050h,054h	; c05f
	defb 02ah,0a6h,081h	; c062
	defb 005h,01fh,04ah	; c065
	defb 000h,06fh,0b7h	; c068
	defb 016h,0ffh,0ffh	; c06b
	defb 007h,007h,007h	; c06e
	defb 06dh,0ffh,0ffh	; c071
	defb 0ffh,0d5h,0eah	; c074
	defb 039h,003h,010h	; c077
	defb 00eh,000h,000h	; c07a
	defb 000h,0a0h,00ah	; c07d
	defb 000h,015h,054h	; c080
	defb 000h,000h,000h	; c083

; ----------------------------------------------------------------------
; DATOS pieza_09_nube_2: Pieza 9, nube: 4 x 3 casillas
;   0xc086..0xc0f4  (110 bytes)
DATA_pieza_09_nube_2:
	defb 018h,004h	; c086
	defb 000h,0f0h,000h,000h	; c088
	defb 047h,047h,007h,007h	; c08c
	defb 001h,0e4h,000h,000h	; c090
	defb 003h,0fah,000h,000h	; c094
	defb 007h,0fdh,003h,000h	; c098
	defb 007h,0ffh,00dh,0c0h	; c09c
	defb 003h,0feh,017h,0b0h	; c0a0
	defb 00dh,0fdh,02dh,0f0h	; c0a4
	defb 007h,0ffh,0bdh,0f8h	; c0a8
	defb 003h,0ffh,07eh,0e4h	; c0ac
	defb 047h,047h,047h,007h	; c0b0
	defb 01bh,0ffh,0bdh,0f0h	; c0b4
	defb 065h,0ffh,0ffh,0fah	; c0b8
	defb 073h,0ffh,0ffh,0feh	; c0bc
	defb 0f7h,0ffh,0feh,0ffh	; c0c0
	defb 07fh,0ffh,0fdh,07fh	; c0c4
	defb 0ffh,07fh,0feh,0ffh	; c0c8
	defb 0bfh,0bfh,0fdh,07fh	; c0cc
	defb 05fh,07dh,0f8h,07eh	; c0d0
	defb 007h,007h,007h,007h	; c0d4
	defb 0bbh,0ebh,023h,0fch	; c0d8
	defb 051h,0b4h,0c8h,0d2h	; c0dc
	defb 022h,092h,081h,068h	; c0e0
	defb 000h,000h,000h,000h	; c0e4
	defb 0a8h,020h,028h,002h	; c0e8
	defb 015h,055h,045h,055h	; c0ec
	defb 000h,000h,000h,000h	; c0f0

; ----------------------------------------------------------------------
; DATOS pieza_10_nube_3: Pieza 10, nube: 4 x 3 casillas
;   0xc0f4..0xc162  (110 bytes)
DATA_pieza_10_nube_3:
	defb 018h,004h	; c0f4
	defb 000h,000h,000h,050h	; c0f6
	defb 007h,047h,047h,007h	; c0fa
	defb 000h,000h,000h,0aah	; c0fe
	defb 000h,000h,014h,054h	; c102
	defb 000h,01ch,0f8h,00ah	; c106
	defb 028h,09fh,0a0h,055h	; c10a
	defb 055h,03fh,0d2h,0eah	; c10e
	defb 00ah,08fh,0fch,0f4h	; c112
	defb 021h,05fh,0ffh,0cah	; c116
	defb 000h,08fh,0ffh,0c4h	; c11a
	defb 007h,047h,047h,007h	; c11e
	defb 001h,03fh,0ffh,0aah	; c122
	defb 00ah,07fh,0feh,0c5h	; c126
	defb 055h,03fh,02fh,0a2h	; c12a
	defb 02ah,07ch,0ddh,0c0h	; c12e
	defb 000h,0f4h,02bh,0e6h	; c132
	defb 0c7h,0aah,007h,077h	; c136
	defb 0beh,0c0h,00ah,0feh	; c13a
	defb 05dh,090h,005h,075h	; c13e
	defb 007h,007h,007h,007h	; c142
	defb 032h,080h,000h,09ah	; c146
	defb 024h,000h,000h,000h	; c14a
	defb 000h,000h,000h,000h	; c14e
	defb 000h,005h,050h,000h	; c152
	defb 0aah,0a8h,02ah,0aah	; c156
	defb 050h,000h,000h,000h	; c15a
	defb 000h,000h,000h,000h	; c15e

; ----------------------------------------------------------------------
; DATOS pieza_11_nube_4: Pieza 11, nube: 4 x 3 casillas
;   0xc162..0xc1d0  (110 bytes)
DATA_pieza_11_nube_4:
	defb 018h,004h	; c162
	defb 000h,050h,000h,000h	; c164
	defb 007h,007h,047h,007h	; c168
	defb 00ah,0aah,0e0h,000h	; c16c
	defb 015h,055h,0d4h,000h	; c170
	defb 0a8h,029h,0bbh,028h	; c174
	defb 050h,04fh,0feh,095h	; c178
	defb 085h,0ffh,0bch,06ah	; c17c
	defb 01eh,0feh,0ffh,079h	; c180
	defb 0ffh,0f9h,07eh,0fch	; c184
	defb 03fh,0feh,0ffh,0f9h	; c188
	defb 047h,047h,047h,007h	; c18c
	defb 05fh,0e7h,0ffh,0fch	; c190
	defb 03fh,0abh,0ffh,0adh	; c194
	defb 08ah,005h,0f5h,050h	; c198
	defb 045h,01fh,0eah,005h	; c19c
	defb 00ah,0ffh,0ffh,040h	; c1a0
	defb 03fh,0ffh,0ffh,0abh	; c1a4
	defb 0efh,0ffh,07eh,0f5h	; c1a8
	defb 073h,0f7h,0a5h,0ffh	; c1ac
	defb 007h,007h,007h,007h	; c1b0
	defb 0c2h,0adh,010h,09fh	; c1b4
	defb 005h,042h,0c1h,026h	; c1b8
	defb 002h,000h,000h,000h	; c1bc
	defb 000h,000h,000h,000h	; c1c0
	defb 0a8h,000h,00ah,08ah	; c1c4
	defb 055h,005h,050h,054h	; c1c8
	defb 000h,0aah,000h,000h	; c1cc

; ----------------------------------------------------------------------
; DATOS pieza_12_nube_5: Pieza 12, nube: 4 x 3 casillas
;   0xc1d0..0xc23e  (110 bytes)
DATA_pieza_12_nube_5:
	defb 018h,004h	; c1d0
	defb 000h,000h,000h,000h	; c1d2
	defb 007h,007h,007h,007h	; c1d6
	defb 000h,000h,000h,000h	; c1da
	defb 000h,054h,000h,000h	; c1de
	defb 00ah,0aah,0a0h,000h	; c1e2
	defb 055h,055h,054h,000h	; c1e6
	defb 0aah,0aah,080h,000h	; c1ea
	defb 055h,050h,000h,000h	; c1ee
	defb 0aah,086h,000h,000h	; c1f2
	defb 054h,0ffh,000h,000h	; c1f6
	defb 047h,047h,047h,007h	; c1fa
	defb 0a2h,07fh,090h,000h	; c1fe
	defb 00bh,07fh,03ah,000h	; c202
	defb 09eh,0ffh,05ch,000h	; c206
	defb 02fh,0ffh,0bch,000h	; c20a
	defb 05fh,0ffh,0feh,000h	; c20e
	defb 06fh,0ffh,0f6h,050h	; c212
	defb 0ffh,0fdh,0feh,0aah	; c216
	defb 0fbh,0abh,06bh,014h	; c21a
	defb 007h,007h,007h,007h	; c21e
	defb 0d5h,045h,0d7h,0aah	; c222
	defb 00ah,08ah,0a2h,0f4h	; c226
	defb 000h,000h,050h,060h	; c22a
	defb 000h,000h,000h,030h	; c22e
	defb 0aah,0aah,000h,0a0h	; c232
	defb 000h,005h,055h,040h	; c236
	defb 000h,000h,000h,000h	; c23a

; ----------------------------------------------------------------------
; DATOS pieza_13_nube_6: Pieza 13, nube: 5 x 2 casillas
;   0xc23e..0xc29a  (92 bytes)
DATA_pieza_13_nube_6:
	defb 010h,005h	; c23e
	defb 000h,000h,000h,000h,000h	; c240
	defb 007h,047h,047h,047h,007h	; c245
	defb 000h,000h,000h,000h,000h	; c24a
	defb 000h,001h,0d0h,000h,000h	; c24f
	defb 000h,002h,0ech,001h,000h	; c254
	defb 001h,041h,07dh,018h,0a0h	; c259
	defb 000h,0aah,0fbh,076h,054h	; c25e
	defb 055h,047h,0d7h,0bfh,020h	; c263
	defb 02ah,01bh,0e7h,07eh,080h	; c268
	defb 000h,0ddh,0ffh,0ffh,040h	; c26d
	defb 007h,007h,007h,047h,007h	; c272
	defb 00dh,0efh,0ffh,0fbh,0f4h	; c277
	defb 03fh,0ffh,0ddh,0f5h,0feh	; c27c
	defb 04eh,09ch,066h,058h,09dh	; c281
	defb 001h,000h,080h,010h,000h	; c286
	defb 002h,080h,000h,005h,054h	; c28b
	defb 001h,055h,015h,052h,0aah	; c290
	defb 000h,002h,0aah,0a0h,000h	; c295

; ----------------------------------------------------------------------
; DATOS pieza_14_nube_7: Pieza 14, nube: 4 x 3 casillas
;   0xc29a..0xc308  (110 bytes)
DATA_pieza_14_nube_7:
	defb 018h,004h	; c29a
	defb 000h,09eh,000h,000h	; c29c
	defb 047h,047h,047h,007h	; c2a0
	defb 001h,07dh,000h,000h	; c2a4
	defb 000h,0ffh,040h,000h	; c2a8
	defb 00dh,07eh,0f0h,000h	; c2ac
	defb 01fh,0bfh,0fah,028h	; c2b0
	defb 07fh,0ffh,0f9h,050h	; c2b4
	defb 03fh,0ffh,0fch,0a8h	; c2b8
	defb 00ah,0ffh,0f8h,014h	; c2bc
	defb 014h,07fh,0f2h,0c0h	; c2c0
	defb 007h,007h,007h,007h	; c2c4
	defb 029h,0ffh,0edh,0f8h	; c2c8
	defb 014h,0fbh,0ffh,0feh	; c2cc
	defb 001h,055h,075h,0ech	; c2d0
	defb 007h,0c8h,0e2h,050h	; c2d4
	defb 03eh,000h,080h,000h	; c2d8
	defb 008h,000h,000h,0a0h	; c2dc
	defb 015h,054h,005h,040h	; c2e0
	defb 000h,0aah,0aah,000h	; c2e4
	defb 007h,007h,007h,007h	; c2e8
	defb 000h,001h,050h,000h	; c2ec
	defb 000h,000h,000h,000h	; c2f0
	defb 000h,000h,000h,000h	; c2f4
	defb 000h,000h,000h,000h	; c2f8
	defb 000h,000h,000h,000h	; c2fc
	defb 000h,000h,000h,000h	; c300
	defb 000h,000h,000h,000h	; c304

; ----------------------------------------------------------------------
; DATOS pieza_15_nube_8: Pieza 15, nube: 6 x 2 casillas
;   0xc308..0xc376  (110 bytes)
DATA_pieza_15_nube_8:
	defb 010h,006h	; c308
	defb 000h,07eh,080h,000h,000h,000h	; c30a
	defb 007h,047h,047h,007h,007h,007h	; c310
	defb 000h,0ffh,05ah,010h,000h,000h	; c316
	defb 002h,057h,0ffh,0c8h,02ah,000h	; c31c
	defb 005h,00ah,0ffh,0e5h,055h,040h	; c322
	defb 000h,077h,0fch,08ah,0aah,0a0h	; c328
	defb 00ah,07fh,0d1h,054h,004h,000h	; c32e
	defb 03dh,0ffh,0a4h,028h,0e0h,000h	; c334
	defb 07fh,0f7h,0fbh,083h,0fch,000h	; c33a
	defb 015h,08fh,0ffh,0efh,0ffh,0c0h	; c340
	defb 007h,007h,007h,007h,007h,007h	; c346
	defb 001h,05fh,0ffh,0ffh,067h,0ech	; c34c
	defb 008h,02ah,0c5h,0fah,08dh,03fh	; c352
	defb 01ch,079h,002h,0a4h,000h,008h	; c358
	defb 007h,0e0h,000h,000h,005h,050h	; c35e
	defb 00ah,082h,0a8h,00ah,0aah,080h	; c364
	defb 000h,055h,055h,054h,000h,000h	; c36a
	defb 000h,000h,000h,000h,000h,000h	; c370

; ----------------------------------------------------------------------
; DATOS pieza_16_agua: Pieza 16, el agua: 4 x 1 casillas
;   0xc376..0xc39c  (38 bytes)
DATA_pieza_16_agua:
	defb 008h,004h	; c376
	defb 04dh,033h,092h,05ah	; c378
	defb 04fh,04fh,04fh,04fh	; c37c
	defb 0dbh,0cdh,0e9h,085h	; c380
	defb 069h,032h,05eh,06bh	; c384
	defb 086h,089h,0a9h,0b9h	; c388
	defb 049h,036h,00ch,066h	; c38c
	defb 0b0h,001h,010h,098h	; c390
	defb 026h,05ah,04bh,044h	; c394
	defb 000h,000h,000h,000h	; c398

; ----------------------------------------------------------------------
; DATOS pieza_17_tablas: Pieza 17, las tablas del puente: 2 x 2 casillas
;   0xc39c..0xc3c2  (38 bytes)
DATA_pieza_17_tablas:
	defb 010h,002h	; c39c
	defb 038h,038h	; c39e
	defb 042h,042h	; c3a0
	defb 05ch,064h	; c3a2
	defb 0beh,0deh	; c3a4
	defb 0fah,0a6h	; c3a6
	defb 0b6h,0eah	; c3a8
	defb 09ah,0b6h	; c3aa
	defb 054h,06ch	; c3ac
	defb 038h,038h	; c3ae
	defb 081h,082h	; c3b0
	defb 004h,004h	; c3b2
	defb 0dah,0bbh	; c3b4
	defb 06dh,055h	; c3b6
	defb 0a4h,048h	; c3b8
	defb 000h,000h	; c3ba
	defb 000h,000h	; c3bc
	defb 000h,000h	; c3be
	defb 000h,000h	; c3c0

; ----------------------------------------------------------------------
; DATOS pieza_18_poste: Pieza 18, el poste del puente: 1 x 4 casillas
;   0xc3c2..0xc3e8  (38 bytes)
DATA_pieza_18_poste:
	defb 020h,001h	; c3c2
	defb 074h	; c3c4
	defb 042h	; c3c5
	defb 07ah	; c3c6
	defb 06ch	; c3c7
	defb 07ah	; c3c8
	defb 074h	; c3c9
	defb 07ah	; c3ca
	defb 074h	; c3cb
	defb 002h	; c3cc
	defb 0f9h	; c3cd
	defb 042h	; c3ce
	defb 0dfh	; c3cf
	defb 02eh	; c3d0
	defb 05ch	; c3d1
	defb 03ah	; c3d2
	defb 038h	; c3d3
	defb 07ah	; c3d4
	defb 070h	; c3d5
	defb 06ah	; c3d6
	defb 042h	; c3d7
	defb 034h	; c3d8
	defb 04ah	; c3d9
	defb 074h	; c3da
	defb 05ah	; c3db
	defb 074h	; c3dc
	defb 07ah	; c3dd
	defb 06ch	; c3de
	defb 07ah	; c3df
	defb 042h	; c3e0
	defb 06ch	; c3e1
	defb 07ah	; c3e2
	defb 07ch	; c3e3
	defb 06ah	; c3e4
	defb 064h	; c3e5
	defb 052h	; c3e6
	defb 000h	; c3e7

; ----------------------------------------------------------------------
; DATOS pieza_19_cuerda: Pieza 19, la cuerda del puente: 4 x 1 casillas
;   0xc3e8..0xc40e  (38 bytes)
DATA_pieza_19_cuerda:
	defb 008h,004h	; c3e8
	defb 000h,000h,000h,000h	; c3ea
	defb 002h,002h,002h,002h	; c3ee
	defb 0e0h,000h,000h,000h	; c3f2
	defb 0f6h,000h,000h,000h	; c3f6
	defb 01fh,0f0h,000h,000h	; c3fa
	defb 001h,0bfh,080h,000h	; c3fe
	defb 000h,00dh,0eeh,000h	; c402
	defb 000h,000h,07fh,0ddh	; c406
	defb 000h,000h,000h,0f7h	; c40a

; ----------------------------------------------------------------------
; DATOS pieza_20_tablas_caidas: Pieza 20, el puente roto: 4 x 3 casillas
;   0xc40e..0xc47c  (110 bytes)
DATA_pieza_20_tablas_caidas:
	defb 018h,004h	; c40e
	defb 038h,000h,000h,000h	; c410
	defb 042h,002h,082h,087h	; c414
	defb 00ch,030h,000h,000h	; c418
	defb 0bah,048h,000h,000h	; c41c
	defb 05ch,0a4h,000h,000h	; c420
	defb 0feh,0fch,030h,000h	; c424
	defb 0b6h,04eh,058h,000h	; c428
	defb 09ah,0bah,0b0h,000h	; c42c
	defb 054h,05ch,078h,000h	; c430
	defb 038h,0a6h,0b5h,000h	; c434
	defb 002h,042h,002h,082h	; c438
	defb 000h,0eah,079h,080h	; c43c
	defb 000h,0b6h,0bdh,040h	; c440
	defb 000h,06ch,05dh,080h	; c444
	defb 000h,038h,0b5h,0c0h	; c448
	defb 000h,001h,071h,080h	; c44c
	defb 000h,001h,0f9h,040h	; c450
	defb 000h,001h,04bh,080h	; c454
	defb 000h,000h,091h,040h	; c458
	defb 002h,002h,042h,082h	; c45c
	defb 000h,000h,066h,080h	; c460
	defb 000h,000h,00bh,000h	; c464
	defb 000h,000h,017h,080h	; c468
	defb 000h,000h,01ch,080h	; c46c
	defb 000h,000h,009h,000h	; c470
	defb 000h,000h,006h,000h	; c474
	defb 000h,000h,000h,000h	; c478

; ----------------------------------------------------------------------
; DATOS pieza_21_lena: Pieza 21, los maderos que asoman del agua: 5 x 3
;   casillas
;   0xc47c..0xc505  (137 bytes)
DATA_pieza_21_lena:
	defb 018h,005h	; c47c
	defb 000h,000h,034h,000h,000h	; c47e
	defb 087h,087h,002h,087h,087h	; c483
	defb 000h,000h,04ah,000h,000h	; c488
	defb 000h,000h,05eh,000h,000h	; c48d
	defb 000h,000h,005h,000h,000h	; c492
	defb 000h,000h,033h,000h,000h	; c497
	defb 000h,000h,049h,000h,000h	; c49c
	defb 000h,000h,05ch,000h,000h	; c4a1
	defb 000h,000h,0b4h,000h,000h	; c4a6
	defb 000h,018h,09ah,018h,000h	; c4ab
	defb 087h,002h,042h,002h,087h	; c4b0
	defb 000h,074h,072h,024h,000h	; c4b5
	defb 000h,09ah,005h,056h,000h	; c4ba
	defb 000h,0b2h,02ah,00eh,000h	; c4bf
	defb 000h,049h,03ch,0ach,000h	; c4c4
	defb 000h,075h,019h,018h,000h	; c4c9
	defb 000h,03ch,09eh,054h,000h	; c4ce
	defb 000h,03ah,08fh,048h,000h	; c4d3
	defb 035h,01dh,02eh,0a0h,048h	; c4d8
	defb 002h,002h,042h,042h,042h	; c4dd
	defb 05ah,098h,047h,022h,094h	; c4e2
	defb 099h,00ch,097h,055h,06eh	; c4e7
	defb 063h,0c1h,033h,092h,0feh	; c4ec
	defb 0d7h,0f2h,06ah,0a9h,0fah	; c4f1
	defb 0e2h,0a5h,078h,0c8h,05ch	; c4f6
	defb 055h,049h,0b1h,022h,0a0h	; c4fb
	defb 000h,000h,000h,000h,000h	; c500

; ----------------------------------------------------------------------
; DATOS pieza_22_ladrillos: Pieza 22, los ladrillos del castillo: 2 x 2
;   casillas
;   0xc505..0xc52b  (38 bytes)
DATA_pieza_22_ladrillos:
	defb 010h,002h	; c505
	defb 0eah,0ddh	; c507
	defb 002h,042h	; c509
	defb 0f4h,077h	; c50b
	defb 0eah,0ffh	; c50d
	defb 0e4h,07fh	; c50f
	defb 0d2h,0bfh	; c511
	defb 0f4h,07ah	; c513
	defb 06ah,0adh	; c515
	defb 000h,000h	; c517
	defb 0a5h,056h	; c519
	defb 042h,002h	; c51b
	defb 0fbh,0eah	; c51d
	defb 07fh,0fch	; c51f
	defb 09fh,0fah	; c521
	defb 0afh,0f4h	; c523
	defb 05fh,072h	; c525
	defb 0aah,0eah	; c527
	defb 000h,000h	; c529

; ----------------------------------------------------------------------
; DATOS pieza_23_violeta: Pieza 23, una losa violeta: no la pone ninguna
;   habitacion: 2 x 1 casillas
;   0xc52b..0xc53f  (20 bytes)
DATA_pieza_23_violeta:
	defb 008h,002h	; c52b
	defb 0afh,056h	; c52d
	defb 043h,003h	; c52f
	defb 0fbh,0eah	; c531
	defb 07fh,0fch	; c533
	defb 09fh,0fah	; c535
	defb 0afh,0f4h	; c537
	defb 05fh,072h	; c539
	defb 0aah,0eah	; c53b
	defb 000h,000h	; c53d

; ----------------------------------------------------------------------
; DATOS pieza_24_roca_vertical: Pieza 24, la pared de roca: 1 x 4 casillas
;   0xc53f..0xc565  (38 bytes)
DATA_pieza_24_roca_vertical:
	defb 020h,001h	; c53f
	defb 09fh	; c541
	defb 046h	; c542
	defb 06fh	; c543
	defb 0beh	; c544
	defb 055h	; c545
	defb 08ah	; c546
	defb 056h	; c547
	defb 0bbh	; c548
	defb 05eh	; c549
	defb 0adh	; c54a
	defb 046h	; c54b
	defb 04eh	; c54c
	defb 09dh	; c54d
	defb 056h	; c54e
	defb 0ach	; c54f
	defb 057h	; c550
	defb 0beh	; c551
	defb 05fh	; c552
	defb 08fh	; c553
	defb 046h	; c554
	defb 05ah	; c555
	defb 08dh	; c556
	defb 066h	; c557
	defb 08fh	; c558
	defb 056h	; c559
	defb 0adh	; c55a
	defb 056h	; c55b
	defb 09dh	; c55c
	defb 046h	; c55d
	defb 05eh	; c55e
	defb 0bfh	; c55f
	defb 06eh	; c560
	defb 0a6h	; c561
	defb 057h	; c562
	defb 0abh	; c563
	defb 04fh	; c564

; ----------------------------------------------------------------------
; DATOS pieza_25_roca_repisa: Pieza 25, la repisa de roca: 3 x 2 casillas
;   0xc565..0xc59d  (56 bytes)
DATA_pieza_25_roca_repisa:
	defb 010h,003h	; c565
	defb 01bh,022h,056h	; c567
	defb 046h,046h,006h	; c56a
	defb 0afh,097h,061h	; c56d
	defb 055h,0beh,0bah	; c570
	defb 0efh,0ffh,0f5h	; c573
	defb 07fh,0ffh,0feh	; c576
	defb 0aeh,0bch,0fdh	; c579
	defb 01fh,07eh,0deh	; c57c
	defb 07eh,03dh,06dh	; c57f
	defb 07dh,07ch,0c4h	; c582
	defb 086h,086h,086h	; c585
	defb 0bch,0dch,0e8h	; c588
	defb 038h,0ddh,0a0h	; c58b
	defb 0f5h,0b6h,0a0h	; c58e
	defb 0d8h,095h,020h	; c591
	defb 0b4h,006h,000h	; c594
	defb 050h,002h,000h	; c597
	defb 080h,000h,000h	; c59a

; ----------------------------------------------------------------------
; DATOS pieza_26_roca_suelo: Pieza 26, el suelo de roca: 4 x 1 casillas
;   0xc59d..0xc5c3  (38 bytes)
DATA_pieza_26_roca_suelo:
	defb 008h,004h	; c59d
	defb 0d4h,03ch,05ah,016h	; c59f
	defb 046h,046h,046h,046h	; c5a3
	defb 0eah,08eh,0bfh,04fh	; c5a7
	defb 0bdh,057h,0ffh,0ffh	; c5ab
	defb 0dfh,0eeh,0f6h,0ddh	; c5af
	defb 0cfh,07dh,08fh,019h	; c5b3
	defb 03ah,0b8h,0e7h,0a6h	; c5b7
	defb 051h,015h,051h,055h	; c5bb
	defb 0aah,0aah,0aah,0aah	; c5bf

; ----------------------------------------------------------------------
; DATOS pieza_27_roca_cuna: Pieza 27, la cuna de roca: 4 x 2 casillas
;   0xc5c3..0xc60d  (74 bytes)
DATA_pieza_27_roca_cuna:
	defb 010h,004h	; c5c3
	defb 051h,0a0h,0aah,02eh	; c5c5
	defb 046h,046h,046h,046h	; c5c9
	defb 0ach,065h,0e5h,01dh	; c5cd
	defb 04fh,0dbh,0cfh,0ffh	; c5d1
	defb 09bh,0ffh,0ffh,077h	; c5d5
	defb 05dh,0ffh,0bah,0f7h	; c5d9
	defb 0adh,0bfh,07ch,0a2h	; c5dd
	defb 07eh,077h,075h,055h	; c5e1
	defb 09dh,06ah,0c8h,0aah	; c5e5
	defb 05ch,0c6h,075h,000h	; c5e9
	defb 046h,006h,006h,006h	; c5ed
	defb 0b2h,0d8h,0a8h,000h	; c5f1
	defb 07ch,0d5h,040h,000h	; c5f5
	defb 0beh,00ah,000h,000h	; c5f9
	defb 04fh,054h,000h,000h	; c5fd
	defb 09eh,020h,000h,000h	; c601
	defb 05dh,040h,000h,000h	; c605
	defb 0b6h,000h,000h,000h	; c609

; ----------------------------------------------------------------------
; DATOS pieza_28_capitel: Pieza 28, el capitel de la columna: 4 x 2 casillas
;   0xc60d..0xc657  (74 bytes)
DATA_pieza_28_capitel:
	defb 010h,004h	; c60d
	defb 000h,000h,000h,000h	; c60f
	defb 047h,047h,007h,007h	; c613
	defb 000h,0adh,0c1h,000h	; c617
	defb 001h,05eh,090h,080h	; c61b
	defb 001h,0fdh,044h,080h	; c61f
	defb 003h,0f8h,080h,040h	; c623
	defb 003h,0fdh,020h,040h	; c627
	defb 006h,0eah,0d4h,020h	; c62b
	defb 005h,05dh,068h,0a0h	; c62f
	defb 000h,000h,000h,000h	; c633
	defb 047h,047h,007h,007h	; c637
	defb 01bh,0ffh,0d5h,0a8h	; c63b
	defb 01dh,0feh,0eeh,0d8h	; c63f
	defb 000h,000h,000h,000h	; c643
	defb 05ah,0ffh,07ah,0aah	; c647
	defb 07dh,0feh,0d5h,0c4h	; c64b
	defb 07fh,0d7h,0eah,0aeh	; c64f
	defb 000h,000h,000h,000h	; c653

; ----------------------------------------------------------------------
; DATOS pieza_29_basa: Pieza 29, la basa de la columna: 4 x 2 casillas
;   0xc657..0xc6a1  (74 bytes)
DATA_pieza_29_basa:
	defb 010h,004h	; c657
	defb 000h,000h,000h,000h	; c659
	defb 047h,047h,007h,007h	; c65d
	defb 07fh,0d7h,0eah,0aeh	; c661
	defb 07dh,0feh,0d5h,0c4h	; c665
	defb 05ah,0ffh,07ah,0aah	; c669
	defb 000h,000h,000h,000h	; c66d
	defb 01dh,0feh,0eeh,0d8h	; c671
	defb 01bh,0ffh,0d5h,0a8h	; c675
	defb 000h,000h,000h,000h	; c679
	defb 005h,05dh,068h,0a0h	; c67d
	defb 047h,047h,007h,007h	; c681
	defb 006h,0eah,0d4h,020h	; c685
	defb 003h,0fdh,020h,040h	; c689
	defb 003h,0f8h,080h,040h	; c68d
	defb 001h,0fdh,044h,080h	; c691
	defb 001h,05eh,090h,080h	; c695
	defb 000h,0adh,0c1h,000h	; c699
	defb 000h,000h,000h,000h	; c69d

; ----------------------------------------------------------------------
; DATOS pieza_30_fuste: Pieza 30, el fuste de la columna: 2 x 2 casillas
;   0xc6a1..0xc6c7  (38 bytes)
DATA_pieza_30_fuste:
	defb 010h,002h	; c6a1
	defb 05dh,042h	; c6a3
	defb 047h,007h	; c6a5
	defb 06eh,090h	; c6a7
	defb 05dh,002h	; c6a9
	defb 07eh,020h	; c6ab
	defb 05dh,092h	; c6ad
	defb 07fh,040h	; c6af
	defb 06ah,082h	; c6b1
	defb 07dh,040h	; c6b3
	defb 07fh,082h	; c6b5
	defb 047h,007h	; c6b7
	defb 07eh,090h	; c6b9
	defb 05dh,042h	; c6bb
	defb 06ah,080h	; c6bd
	defb 07dh,002h	; c6bf
	defb 076h,080h	; c6c1
	defb 06dh,052h	; c6c3
	defb 07eh,0a0h	; c6c5

; ----------------------------------------------------------------------
; DATOS pieza_31_suelo_castillo: Pieza 31, el suelo del castillo: 4 x 1
;   casillas
;   0xc6c7..0xc6ed  (38 bytes)
DATA_pieza_31_suelo_castillo:
	defb 008h,004h	; c6c7
	defb 000h,000h,000h,000h	; c6c9
	defb 046h,046h,046h,006h	; c6cd
	defb 03fh,0f7h,0ffh,0e4h	; c6d1
	defb 0f7h,0ffh,0f7h,082h	; c6d5
	defb 0beh,0ddh,0bdh,06ah	; c6d9
	defb 04dh,03ah,06ah,050h	; c6dd
	defb 0a0h,085h,013h,028h	; c6e1
	defb 094h,008h,000h,012h	; c6e5
	defb 066h,0a6h,074h,0c4h	; c6e9

; ----------------------------------------------------------------------
; DATOS pieza_32_trono: Pieza 32, el trono: 3 x 8 casillas
;   0xc6ed..0xc7c7  (218 bytes)
DATA_pieza_32_trono:
	defb 040h,003h	; c6ed
	defb 020h,000h,004h	; c6ef
	defb 083h,0c3h,083h	; c6f2
	defb 050h,000h,00ah	; c6f5
	defb 020h,000h,004h	; c6f8
	defb 040h,000h,00ah	; c6fb
	defb 030h,02ch,004h	; c6fe
	defb 051h,057h,00ah	; c701
	defb 00fh,0bdh,0f0h	; c704
	defb 05dh,0c2h,0bah	; c707
	defb 027h,03ch,064h	; c70a
	defb 0c3h,0c6h,0c3h	; c70d
	defb 054h,0d5h,02ah	; c710
	defb 032h,0abh,04ch	; c713
	defb 054h,015h,02eh	; c716
	defb 032h,0abh,04ah	; c719
	defb 056h,055h,02eh	; c71c
	defb 076h,0a8h,06ch	; c71f
	defb 036h,045h,06ah	; c722
	defb 076h,0abh,06ch	; c725
	defb 0c3h,0c6h,0c3h	; c728
	defb 056h,055h,06ah	; c72b
	defb 036h,0aah,06eh	; c72e
	defb 056h,0d5h,06ch	; c731
	defb 032h,0a9h,06eh	; c734
	defb 076h,095h,04ah	; c737
	defb 054h,0abh,06ch	; c73a
	defb 076h,055h,02ah	; c73d
	defb 032h,0abh,06ch	; c740
	defb 0c3h,0c6h,0c3h	; c743
	defb 054h,015h,04ah	; c746
	defb 032h,0a8h,020h	; c749
	defb 054h,055h,04ah	; c74c
	defb 032h,0eah,02ch	; c74f
	defb 054h,057h,04ah	; c752
	defb 03ah,038h,03ch	; c755
	defb 057h,000h,0eah	; c758
	defb 000h,000h,000h	; c75b
	defb 006h,006h,006h	; c75e
	defb 05bh,0ffh,0dah	; c761
	defb 07fh,0ffh,0ffh	; c764
	defb 0bfh,0ffh,0feh	; c767
	defb 06fh,0ffh,0edh	; c76a
	defb 0bah,0bah,0fah	; c76d
	defb 054h,054h,051h	; c770
	defb 02ah,0aah,0aah	; c773
	defb 000h,000h,000h	; c776
	defb 003h,043h,003h	; c779
	defb 028h,000h,014h	; c77c
	defb 014h,000h,028h	; c77f
	defb 028h,000h,014h	; c782
	defb 014h,000h,028h	; c785
	defb 028h,000h,014h	; c788
	defb 014h,000h,028h	; c78b
	defb 028h,000h,034h	; c78e
	defb 034h,0bah,0b8h	; c791
	defb 043h,003h,043h	; c794
	defb 039h,055h,034h	; c797
	defb 038h,000h,038h	; c79a
	defb 034h,000h,03ch	; c79d
	defb 038h,000h,038h	; c7a0
	defb 034h,0edh,014h	; c7a3
	defb 029h,05ah,0b8h	; c7a6
	defb 034h,000h,034h	; c7a9
	defb 028h,000h,038h	; c7ac
	defb 043h,043h,043h	; c7af
	defb 030h,000h,034h	; c7b2
	defb 06ah,000h,03ah	; c7b5
	defb 074h,000h,076h	; c7b8
	defb 07ah,000h,07ah	; c7bb
	defb 016h,000h,014h	; c7be
	defb 028h,000h,028h	; c7c1
	defb 034h,000h,034h	; c7c4

; ----------------------------------------------------------------------
; DATOS pieza_33_arena: Pieza 33, la arena: 4 x 2 casillas
;   0xc7c7..0xc811  (74 bytes)
DATA_pieza_33_arena:
	defb 010h,004h	; c7c7
	defb 0f2h,0ceh,097h,04bh	; c7c9
	defb 086h,086h,086h,086h	; c7cd
	defb 0e3h,035h,0e2h,020h	; c7d1
	defb 09eh,008h,05ch,0f7h	; c7d5
	defb 0e0h,096h,0f1h,0a3h	; c7d9
	defb 0f4h,0f7h,09ch,018h	; c7dd
	defb 023h,082h,046h,073h	; c7e1
	defb 0f6h,079h,03ch,09fh	; c7e5
	defb 0ffh,0ffh,0f3h,0c6h	; c7e9
	defb 0cbh,0c8h,0e8h,02fh	; c7ed
	defb 046h,046h,046h,046h	; c7f1
	defb 071h,07ch,033h,083h	; c7f5
	defb 0ffh,0feh,0ffh,0ffh	; c7f9
	defb 07fh,0ffh,08fh,0fch	; c7fd
	defb 09fh,0d0h,0e1h,0ebh	; c801
	defb 0f2h,027h,0ffh,0c5h	; c805
	defb 0e5h,0ffh,0ffh,0ffh	; c809
	defb 0bfh,046h,0a0h,0afh	; c80d

; ----------------------------------------------------------------------
; DATOS pieza_34_cabeza: Pieza 34, la cabeza de piedra: 3 x 8 casillas
;   0xc811..0xc8eb  (218 bytes)
DATA_pieza_34_cabeza:
	defb 040h,003h	; c811
	defb 000h,000h,000h	; c813
	defb 046h,046h,006h	; c816
	defb 00fh,0eah,0a8h	; c819
	defb 01fh,0ffh,054h	; c81c
	defb 03fh,0feh,02ah	; c81f
	defb 06bh,0ffh,054h	; c822
	defb 055h,0feh,0a2h	; c825
	defb 060h,000h,004h	; c828
	defb 000h,010h,000h	; c82b
	defb 000h,038h,000h	; c82e
	defb 046h,046h,006h	; c831
	defb 000h,038h,000h	; c834
	defb 000h,038h,000h	; c837
	defb 000h,07ch,000h	; c83a
	defb 000h,07ah,000h	; c83d
	defb 051h,0f1h,00ah	; c840
	defb 00fh,0fah,0d4h	; c843
	defb 05fh,0fch,06ah	; c846
	defb 03fh,0fah,0f4h	; c849
	defb 046h,046h,006h	; c84c
	defb 05fh,001h,062h	; c84f
	defb 03eh,000h,0f6h	; c852
	defb 07eh,000h,0aah	; c855
	defb 07ch,000h,056h	; c858
	defb 07ch,000h,022h	; c85b
	defb 03ch,000h,056h	; c85e
	defb 03ah,0a0h,0aeh	; c861
	defb 01dh,007h,056h	; c864
	defb 046h,046h,006h	; c867
	defb 018h,0bfh,0ceh	; c86a
	defb 005h,0c6h,0aeh	; c86d
	defb 002h,001h,05eh	; c870
	defb 000h,000h,03eh	; c873
	defb 00dh,05fh,07eh	; c876
	defb 002h,0afh,0eeh	; c879
	defb 000h,040h,05eh	; c87c
	defb 000h,000h,0aeh	; c87f
	defb 006h,006h,006h	; c882
	defb 000h,000h,01eh	; c885
	defb 000h,008h,0beh	; c888
	defb 000h,009h,07eh	; c88b
	defb 000h,03fh,0feh	; c88e
	defb 000h,07fh,0feh	; c891
	defb 001h,07fh,0feh	; c894
	defb 000h,0ffh,0feh	; c897
	defb 001h,07fh,0feh	; c89a
	defb 006h,006h,006h	; c89d
	defb 002h,03fh,0feh	; c8a0
	defb 005h,07fh,0feh	; c8a3
	defb 002h,0ffh,0fch	; c8a6
	defb 005h,07fh,0fch	; c8a9
	defb 008h,0efh,0f8h	; c8ac
	defb 015h,047h,0e0h	; c8af
	defb 002h,0afh,000h	; c8b2
	defb 000h,000h,014h	; c8b5
	defb 006h,006h,006h	; c8b8
	defb 000h,000h,00ch	; c8bb
	defb 000h,000h,054h	; c8be
	defb 000h,000h,020h	; c8c1
	defb 080h,004h,054h	; c8c4
	defb 050h,02ah,08ah	; c8c7
	defb 0a9h,055h,0d6h	; c8ca
	defb 072h,08bh,0a2h	; c8cd
	defb 0a5h,05fh,016h	; c8d0
	defb 006h,006h,006h	; c8d3
	defb 0bbh,0f6h,0aah	; c8d6
	defb 07fh,0bfh,046h	; c8d9
	defb 0bfh,0feh,0aah	; c8dc
	defb 01fh,0ffh,050h	; c8df
	defb 0bfh,0fah,0aah	; c8e2
	defb 0dfh,0f5h,046h	; c8e5
	defb 0ffh,0eah,0aah	; c8e8

; ----------------------------------------------------------------------
; DATOS pieza_35_palmera: Pieza 35, las hojas de la palmera: 7 x 7 casillas
;   0xc8eb..0xcaa6  (443 bytes)
DATA_pieza_35_palmera:
	defb 038h,007h	; c8eb
	defb 000h,000h,000h,060h,000h,000h,000h	; c8ed
	defb 087h,087h,084h,044h,044h,087h,087h	; c8f4
	defb 000h,000h,000h,0d0h,003h,000h,000h	; c8fb
	defb 000h,000h,000h,0e8h,00ah,000h,000h	; c902
	defb 000h,000h,001h,0f0h,017h,000h,000h	; c909
	defb 000h,000h,001h,0e8h,02fh,000h,000h	; c910
	defb 000h,000h,000h,0d0h,01bh,000h,000h	; c917
	defb 000h,000h,001h,0e8h,037h,000h,000h	; c91e
	defb 000h,000h,000h,0d4h,05eh,000h,000h	; c925
	defb 000h,000h,003h,0cch,036h,000h,060h	; c92c
	defb 087h,087h,084h,044h,044h,044h,084h	; c933
	defb 000h,000h,002h,0d4h,05ch,002h,0e0h	; c93a
	defb 000h,000h,003h,0e8h,0bch,005h,0c0h	; c941
	defb 000h,000h,002h,0d4h,078h,00fh,080h	; c948
	defb 000h,000h,003h,0c8h,0b8h,017h,000h	; c94f
	defb 000h,000h,002h,0d1h,078h,02eh,000h	; c956
	defb 000h,000h,001h,0e8h,0b0h,07ch,000h	; c95d
	defb 000h,000h,001h,0d1h,070h,0ach,000h	; c964
	defb 00fh,0e0h,000h,0eah,0a1h,058h,000h	; c96b
	defb 044h,044h,044h,004h,004h,044h,087h	; c972
	defb 03fh,0ffh,080h,0d1h,0e2h,0f8h,000h	; c979
	defb 06ah,0ffh,0f0h,04ah,0c5h,070h,000h	; c980
	defb 005h,05fh,0f8h,059h,0cch,0e0h,000h	; c987
	defb 000h,0aah,0beh,06ah,0cah,0e0h,000h	; c98e
	defb 000h,005h,01fh,055h,095h,080h,000h	; c995
	defb 000h,000h,0abh,06bh,09ah,080h,000h	; c99c
	defb 000h,000h,015h,041h,0b5h,000h,000h	; c9a3
	defb 000h,000h,00ah,0abh,02bh,000h,000h	; c9aa
	defb 044h,044h,004h,004h,004h,004h,004h	; c9b1
	defb 000h,00ah,0a1h,0f5h,056h,055h,040h	; c9b8
	defb 000h,055h,075h,0a8h,0a6h,0bbh,0a0h	; c9bf
	defb 002h,0afh,086h,0d4h,01dh,07fh,0f0h	; c9c6
	defb 005h,0f8h,07dh,042h,0bah,0e5h,066h	; c9cd
	defb 02fh,0c1h,062h,0a5h,0c5h,080h,03fh	; c9d4
	defb 05eh,00ah,0bdh,044h,098h,000h,003h	; c9db
	defb 038h,005h,038h,01bh,056h,000h,000h	; c9e2
	defb 050h,0aeh,0e3h,02ah,0abh,080h,000h	; c9e9
	defb 044h,004h,044h,044h,044h,044h,044h	; c9f0
	defb 030h,059h,0dbh,059h,055h,0f0h,000h	; c9f7
	defb 002h,0bbh,0b6h,0b2h,03bh,01eh,000h	; c9fe
	defb 005h,073h,06ch,07dh,055h,0afh,080h	; ca05
	defb 002h,0c3h,05ah,0bah,0a0h,0c5h,0e0h	; ca0c
	defb 005h,0ceh,0f4h,077h,015h,0a8h,0f8h	; ca13
	defb 00bh,08ch,0a8h,0fah,0aeh,055h,058h	; ca1a
	defb 007h,09bh,0b4h,077h,016h,0ach,0ach	; ca21
	defb 00bh,039h,028h,0fah,00fh,01eh,01eh	; ca28
	defb 044h,044h,044h,044h,044h,004h,084h	; ca2f
	defb 017h,037h,075h,07dh,017h,02eh,00ah	; ca36
	defb 02eh,062h,068h,0fah,08fh,01eh,000h	; ca3d
	defb 01ch,066h,0ddh,07dh,087h,00eh,000h	; ca44
	defb 028h,062h,0aah,0fah,08bh,017h,000h	; ca4b
	defb 018h,0ceh,0d4h,0fdh,007h,00fh,000h	; ca52
	defb 030h,0c6h,0aah,0fah,00bh,007h,000h	; ca59
	defb 001h,0cch,0d6h,0f4h,007h,00bh,000h	; ca60
	defb 000h,086h,0aah,0fah,00fh,007h,000h	; ca67
	defb 044h,044h,044h,004h,044h,004h,087h	; ca6e
	defb 001h,09ch,0d4h,0fch,016h,00bh,000h	; ca75
	defb 000h,08ch,06ch,0aah,00eh,017h,000h	; ca7c
	defb 001h,098h,054h,054h,014h,00ah,000h	; ca83
	defb 000h,088h,06ch,0b8h,02ch,016h,000h	; ca8a
	defb 000h,01ch,054h,054h,05ch,00eh,000h	; ca91
	defb 000h,008h,06ch,028h,038h,004h,000h	; ca98
	defb 000h,000h,078h,010h,000h,000h,000h	; ca9f

; ----------------------------------------------------------------------
; DATOS pieza_36_palmera_tronco: Pieza 36, el tronco de la palmera: 1 x 4
;   casillas
;   0xcaa6..0xcacc  (38 bytes)
DATA_pieza_36_palmera_tronco:
	defb 020h,001h	; caa6
	defb 05eh	; caa8
	defb 006h	; caa9
	defb 03eh	; caaa
	defb 05eh	; caab
	defb 03eh	; caac
	defb 05eh	; caad
	defb 02ch	; caae
	defb 042h	; caaf
	defb 02eh	; cab0
	defb 05eh	; cab1
	defb 006h	; cab2
	defb 03eh	; cab3
	defb 05eh	; cab4
	defb 02ch	; cab5
	defb 042h	; cab6
	defb 03eh	; cab7
	defb 05eh	; cab8
	defb 03eh	; cab9
	defb 05ch	; caba
	defb 006h	; cabb
	defb 002h	; cabc
	defb 05eh	; cabd
	defb 03eh	; cabe
	defb 05eh	; cabf
	defb 03eh	; cac0
	defb 05ch	; cac1
	defb 002h	; cac2
	defb 05eh	; cac3
	defb 006h	; cac4
	defb 03eh	; cac5
	defb 05eh	; cac6
	defb 03eh	; cac7
	defb 05eh	; cac8
	defb 02ch	; cac9
	defb 042h	; caca
	defb 02eh	; cacb

; ----------------------------------------------------------------------
; DATOS pieza_37_mesa_pata: Pieza 37, la mesa, un extremo: 3 x 5 casillas
;   0xcacc..0xcb55  (137 bytes)
DATA_pieza_37_mesa_pata:
	defb 028h,003h	; cacc
	defb 03fh,0ffh,0ffh	; cace
	defb 043h,043h,043h	; cad1
	defb 05bh,0ffh,0ffh	; cad4
	defb 0afh,0ffh,0ffh	; cad7
	defb 05dh,0ffh,0ffh	; cada
	defb 08fh,0b7h,0bfh	; cadd
	defb 055h,01dh,014h	; cae0
	defb 0aah,0aah,0aah	; cae3
	defb 05fh,0ffh,0ffh	; cae6
	defb 000h,000h,000h	; cae9
	defb 003h,043h,043h	; caec
	defb 015h,055h,054h	; caef
	defb 008h,0aah,0aah	; caf2
	defb 015h,054h,055h	; caf5
	defb 01ah,03eh,0efh	; caf8
	defb 00dh,07fh,0ffh	; cafb
	defb 000h,000h,000h	; cafe
	defb 000h,000h,000h	; cb01
	defb 000h,02ah,000h	; cb04
	defb 043h,003h,043h	; cb07
	defb 000h,050h,000h	; cb0a
	defb 000h,02ah,0aah	; cb0d
	defb 000h,044h,054h	; cb10
	defb 000h,02ah,000h	; cb13
	defb 000h,054h,000h	; cb16
	defb 000h,02ah,000h	; cb19
	defb 000h,07ch,000h	; cb1c
	defb 000h,03eh,000h	; cb1f
	defb 043h,043h,043h	; cb22
	defb 000h,03ch,000h	; cb25
	defb 000h,05eh,055h	; cb28
	defb 000h,0b5h,022h	; cb2b
	defb 000h,0fbh,055h	; cb2e
	defb 000h,0bdh,03fh	; cb31
	defb 000h,0fah,07fh	; cb34
	defb 000h,0bdh,0e0h	; cb37
	defb 000h,05ah,000h	; cb3a
	defb 043h,043h,043h	; cb3d
	defb 000h,02ch,000h	; cb40
	defb 000h,01ch,000h	; cb43
	defb 000h,02ch,000h	; cb46
	defb 000h,018h,000h	; cb49
	defb 000h,076h,000h	; cb4c
	defb 000h,0ebh,000h	; cb4f
	defb 000h,0f5h,000h	; cb52

; ----------------------------------------------------------------------
; DATOS pieza_38_mesa_centro: Pieza 38, la mesa, el centro: 1 x 4 casillas
;   0xcb55..0xcb7b  (38 bytes)
DATA_pieza_38_mesa_centro:
	defb 020h,001h	; cb55
	defb 0ffh	; cb57
	defb 043h	; cb58
	defb 0ffh	; cb59
	defb 0ffh	; cb5a
	defb 0ffh	; cb5b
	defb 0ffh	; cb5c
	defb 055h	; cb5d
	defb 0aah	; cb5e
	defb 0ffh	; cb5f
	defb 000h	; cb60
	defb 043h	; cb61
	defb 045h	; cb62
	defb 0aah	; cb63
	defb 055h	; cb64
	defb 0ffh	; cb65
	defb 0ffh	; cb66
	defb 000h	; cb67
	defb 000h	; cb68
	defb 000h	; cb69
	defb 043h	; cb6a
	defb 000h	; cb6b
	defb 0aah	; cb6c
	defb 055h	; cb6d
	defb 000h	; cb6e
	defb 000h	; cb6f
	defb 000h	; cb70
	defb 000h	; cb71
	defb 000h	; cb72
	defb 043h	; cb73
	defb 000h	; cb74
	defb 055h	; cb75
	defb 0aah	; cb76
	defb 055h	; cb77
	defb 0ffh	; cb78
	defb 0ffh	; cb79
	defb 000h	; cb7a

; ----------------------------------------------------------------------
; DATOS pieza_39_barco_proa: Pieza 39, la proa del barco: 5 x 8 casillas
;   0xcb7b..0xcce5  (362 bytes)
DATA_pieza_39_barco_proa:
	defb 040h,005h	; cb7b
	defb 000h,020h,080h,000h,000h	; cb7d
	defb 006h,006h,006h,006h,006h	; cb82
	defb 000h,045h,0c0h,000h,000h	; cb87
	defb 000h,077h,020h,000h,000h	; cb8c
	defb 003h,00fh,080h,000h,000h	; cb91
	defb 017h,0bch,090h,000h,000h	; cb96
	defb 009h,0d8h,008h,000h,000h	; cb9b
	defb 003h,078h,058h,000h,000h	; cba0
	defb 000h,0fch,030h,000h,000h	; cba5
	defb 000h,05eh,070h,000h,000h	; cbaa
	defb 007h,006h,006h,006h,006h	; cbaf
	defb 000h,02fh,0e0h,000h,000h	; cbb4
	defb 000h,01bh,080h,000h,000h	; cbb9
	defb 000h,00ch,000h,000h,000h	; cbbe
	defb 000h,006h,020h,000h,000h	; cbc3
	defb 000h,007h,0a0h,000h,000h	; cbc8
	defb 000h,003h,0f0h,000h,000h	; cbcd
	defb 000h,001h,0d8h,040h,000h	; cbd2
	defb 000h,008h,0f8h,0b2h,080h	; cbd7
	defb 047h,047h,006h,047h,047h	; cbdc
	defb 003h,09ch,0f4h,0e5h,0c4h	; cbe1
	defb 02fh,0bch,076h,04fh,0b8h	; cbe6
	defb 0dfh,0fch,07ah,07fh,0b0h	; cbeb
	defb 07ah,0cah,039h,07fh,0fch	; cbf0
	defb 001h,010h,03ah,035h,05fh	; cbf5
	defb 080h,000h,03dh,002h,08ah	; cbfa
	defb 054h,000h,01ch,000h,010h	; cbff
	defb 0aah,082h,09eh,080h,082h	; cc04
	defb 007h,007h,006h,006h,007h	; cc09
	defb 0d1h,055h,04eh,0c5h,055h	; cc0e
	defb 0fah,0aah,08bh,04ah,0aah	; cc13
	defb 077h,0f5h,04bh,0c5h,050h	; cc18
	defb 0bfh,0feh,0a7h,0a2h,0a8h	; cc1d
	defb 04ah,0e0h,047h,045h,040h	; cc22
	defb 001h,03ah,0a5h,022h,000h	; cc27
	defb 050h,011h,003h,0a4h,000h	; cc2c
	defb 0aah,0aah,003h,080h,000h	; cc31
	defb 007h,007h,006h,006h,007h	; cc36
	defb 0d5h,054h,003h,0d0h,000h	; cc3b
	defb 0eah,0aah,002h,0f0h,000h	; cc40
	defb 0f5h,050h,001h,0e0h,000h	; cc45
	defb 07ah,0a8h,003h,0d0h,000h	; cc4a
	defb 03ch,050h,021h,080h,000h	; cc4f
	defb 09ah,0a0h,023h,0d0h,000h	; cc54
	defb 046h,054h,063h,0b0h,000h	; cc59
	defb 0adh,0aah,043h,0f0h,000h	; cc5e
	defb 007h,007h,006h,006h,007h	; cc63
	defb 01bh,0d4h,0c7h,0a0h,000h	; cc68
	defb 079h,0eah,087h,0a0h,000h	; cc6d
	defb 0b0h,0f4h,087h,070h,000h	; cc72
	defb 06ah,079h,087h,060h,000h	; cc77
	defb 0f5h,03dh,00eh,0d0h,000h	; cc7c
	defb 0eah,09eh,00eh,0e2h,000h	; cc81
	defb 095h,04fh,00dh,0e1h,000h	; cc86
	defb 02ah,0a6h,09fh,0d2h,000h	; cc8b
	defb 007h,007h,006h,006h,007h	; cc90
	defb 055h,053h,05fh,0d1h,040h	; cc95
	defb 0aah,0a8h,017h,0a0h,0a0h	; cc9a
	defb 055h,056h,037h,0d1h,000h	; cc9f
	defb 0aah,0a4h,02fh,0e0h,080h	; cca4
	defb 055h,04ch,03eh,0f1h,040h	; cca9
	defb 0aah,0a8h,07eh,0a0h,0a8h	; ccae
	defb 055h,010h,07dh,0a1h,054h	; ccb3
	defb 0aah,060h,07bh,050h,080h	; ccb8
	defb 006h,006h,006h,006h,007h	; ccbd
	defb 054h,0c0h,0ffh,071h,000h	; ccc2
	defb 0a9h,081h,0deh,0e0h,0a0h	; ccc7
	defb 056h,001h,0fdh,0c1h,050h	; cccc
	defb 08dh,003h,0b9h,0c0h,0aah	; ccd1
	defb 01eh,003h,0bah,0a1h,055h	; ccd6
	defb 0afh,007h,07dh,0c2h,0aah	; ccdb
	defb 097h,087h,0fbh,081h,050h	; cce0

; ----------------------------------------------------------------------
; DATOS pieza_40_barco_casco: Pieza 40, el casco del barco: 7 x 5 casillas
;   0xcce5..0xce22  (317 bytes)
DATA_pieza_40_barco_casco:
	defb 028h,007h	; cce5
	defb 08fh,0cfh,0f7h,0c2h,028h,000h,000h	; cce7
	defb 006h,006h,006h,007h,007h,007h,007h	; ccee
	defb 0c7h,04fh,07eh,081h,071h,000h,000h	; ccf5
	defb 0c2h,096h,0fdh,003h,0c2h,0a8h,000h	; ccfc
	defb 0a1h,02fh,0eeh,083h,0dfh,050h,000h	; cd03
	defb 0c0h,0bdh,0e3h,043h,0bfh,0fah,000h	; cd0a
	defb 0e0h,07bh,0d7h,007h,0fdh,0d4h,000h	; cd11
	defb 0d0h,06bh,0aeh,086h,0e0h,00ah,000h	; cd18
	defb 0e0h,09dh,09fh,007h,0d5h,054h,000h	; cd1f
	defb 0d1h,03bh,05bh,00eh,00bh,0aah,000h	; cd26
	defb 006h,006h,006h,047h,047h,007h,007h	; cd2d
	defb 0a9h,0f7h,0bah,00fh,057h,07ch,000h	; cd34
	defb 0d3h,0e7h,0f6h,00fh,0b7h,0ffh,0a0h	; cd3b
	defb 087h,08eh,0fch,017h,0e7h,0d5h,0f4h	; cd42
	defb 04bh,05fh,0d8h,00fh,0ffh,020h,020h	; cd49
	defb 097h,039h,0d0h,01fh,07fh,085h,008h	; cd50
	defb 03eh,067h,0a8h,02ah,0afh,0aah,000h	; cd57
	defb 07dh,0ebh,078h,011h,055h,0f4h,000h	; cd5e
	defb 078h,0c7h,0f0h,048h,022h,0feh,040h	; cd65
	defb 006h,006h,006h,007h,007h,007h,007h	; cd6c
	defb 0fdh,0afh,0c0h,000h,000h,01dh,000h	; cd73
	defb 0abh,03bh,0a0h,000h,000h,030h,000h	; cd7a
	defb 016h,077h,0c0h,000h,005h,054h,000h	; cd81
	defb 0b5h,0feh,0c0h,00ah,0aah,0a8h,000h	; cd88
	defb 069h,0deh,081h,055h,055h,055h,000h	; cd8f
	defb 0ceh,0bdh,002h,02ah,0aah,0aah,080h	; cd96
	defb 069h,077h,003h,055h,055h,055h,050h	; cd9d
	defb 0e8h,07eh,007h,0eah,0aah,0aah,0a8h	; cda4
	defb 007h,006h,047h,047h,007h,007h,007h	; cdab
	defb 0b2h,0dch,007h,007h,055h,055h,050h	; cdb2
	defb 0c5h,038h,00dh,05eh,02ah,0a8h,000h	; cdb9
	defb 016h,050h,015h,07fh,0fdh,005h,000h	; cdc0
	defb 0a0h,0e0h,00ah,095h,08ah,0aah,0aah	; cdc7
	defb 01ah,040h,010h,022h,015h,055h,050h	; cdce
	defb 015h,000h,000h,000h,0aah,0a2h,000h	; cdd5
	defb 026h,000h,040h,015h,054h,050h,000h	; cddc
	defb 047h,080h,0aah,0aah,0a8h,000h,020h	; cde3
	defb 007h,007h,007h,007h,007h,007h,007h	; cdea
	defb 019h,051h,055h,055h,000h,054h,054h	; cdf1
	defb 04ah,0b2h,0aah,0aah,0aah,0aah,0a0h	; cdf8
	defb 097h,0b9h,005h,055h,055h,055h,040h	; cdff
	defb 08bh,0feh,050h,0aah,02ah,0aah,0a8h	; ce06
	defb 00fh,0f7h,029h,011h,041h,040h,055h	; ce0d
	defb 057h,06fh,0d6h,0e3h,0b4h,0d6h,08ah	; ce14
	defb 0eeh,096h,07bh,075h,0dbh,0afh,07dh	; ce1b

; ----------------------------------------------------------------------
; DATOS pieza_41_roca_grande: Pieza 41, una roca: 4 x 3 casillas
;   0xce22..0xce90  (110 bytes)
DATA_pieza_41_roca_grande:
	defb 018h,004h	; ce22
	defb 000h,000h,000h,000h	; ce24
	defb 087h,087h,047h,087h	; ce28
	defb 000h,000h,000h,000h	; ce2c
	defb 000h,000h,0b4h,000h	; ce30
	defb 000h,001h,07eh,000h	; ce34
	defb 000h,002h,0fch,000h	; ce38
	defb 000h,007h,0feh,080h	; ce3c
	defb 000h,00fh,07fh,040h	; ce40
	defb 000h,00dh,0ffh,0c0h	; ce44
	defb 000h,01eh,0efh,0a0h	; ce48
	defb 087h,007h,047h,047h	; ce4c
	defb 000h,01eh,0f7h,0c0h	; ce50
	defb 000h,03eh,07fh,050h	; ce54
	defb 000h,03eh,03fh,0f0h	; ce58
	defb 000h,03fh,07fh,0e8h	; ce5c
	defb 000h,07fh,07fh,0f8h	; ce60
	defb 000h,07fh,02fh,0fch	; ce64
	defb 000h,03fh,09bh,0ech	; ce68
	defb 01fh,02fh,0abh,0f6h	; ce6c
	defb 007h,007h,007h,047h	; ce70
	defb 02eh,087h,0d5h,0e6h	; ce74
	defb 05fh,00fh,0c3h,0f2h	; ce78
	defb 0ffh,0a7h,0f6h,0ebh	; ce7c
	defb 0ffh,0d5h,0fah,055h	; ce80
	defb 0feh,0aah,0b5h,029h	; ce84
	defb 05ch,041h,062h,042h	; ce88
	defb 08ah,000h,000h,000h	; ce8c

; ----------------------------------------------------------------------
; DATOS pieza_42_antorcha: Pieza 42, la antorcha: 3 x 4 casillas
;   0xce90..0xcefe  (110 bytes)
DATA_pieza_42_antorcha:
	defb 020h,003h	; ce90
	defb 000h,01ah,000h	; ce92
	defb 047h,042h,042h	; ce95
	defb 000h,00fh,000h	; ce98
	defb 000h,006h,000h	; ce9b
	defb 000h,02eh,000h	; ce9e
	defb 000h,067h,000h	; cea1
	defb 000h,075h,000h	; cea4
	defb 000h,0efh,080h	; cea7
	defb 000h,0ffh,000h	; ceaa
	defb 001h,0ffh,080h	; cead
	defb 042h,072h,002h	; ceb0
	defb 001h,0fbh,080h	; ceb3
	defb 003h,0d1h,040h	; ceb6
	defb 003h,0ebh,0c0h	; ceb9
	defb 001h,0e3h,080h	; cebc
	defb 001h,0c7h,000h	; cebf
	defb 001h,0e3h,000h	; cec2
	defb 000h,0d5h,000h	; cec5
	defb 000h,000h,000h	; cec8
	defb 007h,007h,007h	; cecb
	defb 000h,0ddh,080h	; cece
	defb 001h,07eh,080h	; ced1
	defb 001h,0f5h,000h	; ced4
	defb 000h,000h,000h	; ced7
	defb 000h,0cbh,000h	; ceda
	defb 000h,08dh,000h	; cedd
	defb 000h,056h,000h	; cee0
	defb 000h,04eh,000h	; cee3
	defb 007h,047h,007h	; cee6
	defb 000h,05eh,000h	; cee9
	defb 000h,04ch,000h	; ceec
	defb 000h,02ch,000h	; ceef
	defb 000h,02ch,000h	; cef2
	defb 000h,018h,000h	; cef5
	defb 000h,000h,000h	; cef8
	defb 000h,000h,000h	; cefb

; ----------------------------------------------------------------------
; DATOS pieza_43_ladrillos_fondo: Pieza 43, los ladrillos del fondo: 4 x 3
;   casillas
;   0xcefe..0xcf6c  (110 bytes)
DATA_pieza_43_ladrillos_fondo:
	defb 018h,004h	; cefe
	defb 000h,000h,000h,000h	; cf00
	defb 002h,002h,002h,002h	; cf04
	defb 056h,0aah,0dah,094h	; cf08
	defb 00ch,034h,0adh,068h	; cf0c
	defb 002h,062h,0dbh,080h	; cf10
	defb 000h,034h,091h,010h	; cf14
	defb 002h,07eh,0c8h,000h	; cf18
	defb 048h,01ch,0e5h,020h	; cf1c
	defb 027h,06ah,0dah,090h	; cf20
	defb 000h,000h,000h,000h	; cf24
	defb 002h,002h,002h,002h	; cf28
	defb 016h,0b6h,055h,0a0h	; cf2c
	defb 002h,062h,0adh,040h	; cf30
	defb 00ch,0f4h,044h,080h	; cf34
	defb 00ah,021h,0e9h,040h	; cf38
	defb 004h,09dh,05ch,080h	; cf3c
	defb 05eh,0aah,035h,0d6h	; cf40
	defb 000h,000h,000h,000h	; cf44
	defb 015h,0b6h,055h,0a8h	; cf48
	defb 002h,002h,002h,002h	; cf4c
	defb 00eh,04ah,0b8h,0c0h	; cf50
	defb 005h,002h,056h,000h	; cf54
	defb 000h,026h,084h,080h	; cf58
	defb 001h,062h,0a8h,000h	; cf5c
	defb 04bh,094h,075h,000h	; cf60
	defb 014h,04ah,04eh,0c0h	; cf64
	defb 049h,0dah,0ebh,080h	; cf68

; ----------------------------------------------------------------------
; DATOS pieza_44_ladrillos_repisa: Pieza 44, la repisa de ladrillo: 3 x 2
;   casillas
;   0xcf6c..0xcfa4  (56 bytes)
DATA_pieza_44_ladrillos_repisa:
	defb 010h,003h	; cf6c
	defb 000h,000h,000h	; cf6e
	defb 002h,042h,002h	; cf71
	defb 0f4h,055h,054h	; cf74
	defb 0eah,0bah,0bah	; cf77
	defb 0e4h,07fh,0fch	; cf7a
	defb 0d2h,0bfh,0fah	; cf7d
	defb 0f4h,07bh,0a8h	; cf80
	defb 06ah,0a5h,054h	; cf83
	defb 000h,000h,000h	; cf86
	defb 0a5h,052h,0a8h	; cf89
	defb 042h,002h,042h	; cf8c
	defb 0fah,0a5h,0d0h	; cf8f
	defb 07fh,0c3h,0e0h	; cf92
	defb 09fh,055h,0c0h	; cf95
	defb 0beh,0a3h,000h	; cf98
	defb 05dh,000h,000h	; cf9b
	defb 0a0h,000h,000h	; cf9e
	defb 000h,000h,000h	; cfa1

; ----------------------------------------------------------------------
; DATOS pieza_45_roca_media: Pieza 45, una roca: 3 x 2 casillas
;   0xcfa4..0xcfdc  (56 bytes)
DATA_pieza_45_roca_media:
	defb 010h,003h	; cfa4
	defb 000h,01ch,040h	; cfa6
	defb 087h,007h,047h	; cfa9
	defb 000h,05eh,0b0h	; cfac
	defb 000h,03ah,078h	; cfaf
	defb 001h,07ch,0b8h	; cfb2
	defb 001h,0feh,07ch	; cfb5
	defb 001h,0fch,0fch	; cfb8
	defb 002h,0feh,07eh	; cfbb
	defb 001h,0bch,0beh	; cfbe
	defb 01eh,01ch,03eh	; cfc1
	defb 047h,007h,047h	; cfc4
	defb 03dh,02dh,07dh	; cfc7
	defb 07eh,086h,03eh	; cfca
	defb 07fh,0cbh,05fh	; cfcd
	defb 0ffh,046h,03fh	; cfd0
	defb 0efh,0adh,016h	; cfd3
	defb 0b5h,044h,023h	; cfd6
	defb 052h,02ah,055h	; cfd9

; ----------------------------------------------------------------------
; DATOS pieza_46_piedra: Pieza 46, una piedra pequena: 2 x 1 casillas
;   0xcfdc..0xcff0  (20 bytes)
DATA_pieza_46_piedra:
	defb 008h,002h	; cfdc
	defb 000h,000h	; cfde
	defb 007h,047h	; cfe0
	defb 000h,000h	; cfe2
	defb 00fh,070h	; cfe4
	defb 03eh,0fch	; cfe6
	defb 07eh,0feh	; cfe8
	defb 07dh,07fh	; cfea
	defb 0a8h,0fah	; cfec
	defb 044h,059h	; cfee

; ----------------------------------------------------------------------
; DATOS pieza_47_piedras: Pieza 47, piedras: 2 x 1 casillas
;   0xcff0..0xd004  (20 bytes)
DATA_pieza_47_piedras:
	defb 008h,002h	; cff0
	defb 000h,000h	; cff2
	defb 007h,007h	; cff4
	defb 0feh,0fbh	; cff6
	defb 0dbh,0beh	; cff8
	defb 0eeh,037h	; cffa
	defb 047h,04eh	; cffc
	defb 08ah,095h	; cffe
	defb 024h,04ah	; d000
	defb 000h,090h	; d002

; ----------------------------------------------------------------------
; DATOS pieza_48_puerta: Pieza 48, el arco de la puerta: 4 x 7 casillas
;   0xd004..0xd102  (254 bytes)
DATA_pieza_48_puerta:
	defb 038h,004h	; d004
	defb 0eah,0d5h,0eah,0ddh	; d006
	defb 082h,082h,042h,042h	; d00a
	defb 0f4h,06fh,0f4h,077h	; d00e
	defb 0eah,0ffh,06ah,0bfh	; d012
	defb 0e4h,07eh,080h,05bh	; d016
	defb 0d2h,09eh,006h,087h	; d01a
	defb 0f4h,05ah,013h,082h	; d01e
	defb 06ah,0ach,019h,001h	; d022
	defb 000h,000h,016h,000h	; d026
	defb 0a5h,050h,038h,000h	; d02a
	defb 082h,0c2h,082h,087h	; d02e
	defb 0fah,0a8h,050h,000h	; d032
	defb 07ch,0f8h,0a0h,000h	; d036
	defb 09eh,0f0h,0e0h,000h	; d03a
	defb 0afh,0f0h,040h,000h	; d03e
	defb 05fh,050h,040h,000h	; d042
	defb 0aah,0a0h,0c0h,000h	; d046
	defb 000h,001h,040h,000h	; d04a
	defb 0aah,0c3h,080h,000h	; d04e
	defb 0c2h,082h,082h,087h	; d052
	defb 0c4h,062h,080h,000h	; d056
	defb 0fah,0c2h,080h,000h	; d05a
	defb 0fch,045h,000h,000h	; d05e
	defb 0dah,08fh,000h,000h	; d062
	defb 0f4h,045h,000h,000h	; d066
	defb 06ah,086h,000h,000h	; d06a
	defb 000h,002h,000h,000h	; d06e
	defb 0a5h,006h,000h,000h	; d072
	defb 0c2h,082h,087h,087h	; d076
	defb 0fbh,08ah,000h,000h	; d07a
	defb 07fh,084h,000h,000h	; d07e
	defb 09fh,08ch,000h,000h	; d082
	defb 0beh,084h,000h,000h	; d086
	defb 051h,008h,000h,000h	; d08a
	defb 0aah,084h,000h,000h	; d08e
	defb 000h,004h,000h,000h	; d092
	defb 0aah,00ch,000h,000h	; d096
	defb 082h,082h,087h,087h	; d09a
	defb 0c4h,008h,000h,000h	; d09e
	defb 0fah,008h,000h,000h	; d0a2
	defb 0f4h,010h,000h,000h	; d0a6
	defb 0f2h,008h,000h,000h	; d0aa
	defb 0f4h,010h,000h,000h	; d0ae
	defb 06ah,030h,000h,000h	; d0b2
	defb 000h,038h,000h,000h	; d0b6
	defb 0a4h,0a8h,000h,000h	; d0ba
	defb 0c2h,082h,087h,087h	; d0be
	defb 0f8h,0d8h,000h,000h	; d0c2
	defb 07ch,010h,000h,000h	; d0c6
	defb 09ch,030h,000h,000h	; d0ca
	defb 0ach,090h,000h,000h	; d0ce
	defb 05ch,050h,000h,000h	; d0d2
	defb 0a8h,030h,000h,000h	; d0d6
	defb 000h,050h,000h,000h	; d0da
	defb 0e8h,030h,000h,000h	; d0de
	defb 0c2h,082h,087h,087h	; d0e2
	defb 0f4h,010h,000h,000h	; d0e6
	defb 0e8h,070h,000h,000h	; d0ea
	defb 0e4h,030h,000h,000h	; d0ee
	defb 0d0h,010h,000h,000h	; d0f2
	defb 0f4h,010h,000h,000h	; d0f6
	defb 068h,000h,000h,000h	; d0fa
	defb 000h,000h,000h,000h	; d0fe

; ----------------------------------------------------------------------
; DATOS pieza_49_telarana: Pieza 49, la telarana: 3 x 3 casillas
;   0xd102..0xd155  (83 bytes)
DATA_pieza_49_telarana:
	defb 018h,003h	; d102
	defb 000h,000h,001h	; d104
	defb 047h,047h,047h	; d107
	defb 09ah,044h,02dh	; d10a
	defb 076h,04ch,047h	; d10d
	defb 0c7h,054h,042h	; d110
	defb 06ch,0a7h,0beh	; d113
	defb 057h,072h,023h	; d116
	defb 052h,0aeh,011h	; d119
	defb 04eh,063h,011h	; d11c
	defb 031h,052h,0d1h	; d11f
	defb 047h,047h,047h	; d122
	defb 049h,04ah,031h	; d125
	defb 049h,08ah,01bh	; d128
	defb 047h,086h,025h	; d12b
	defb 07ch,045h,023h	; d12e
	defb 022h,05dh,022h	; d131
	defb 022h,0f0h,0e2h	; d134
	defb 07fh,0a1h,084h	; d137
	defb 051h,013h,04ch	; d13a
	defb 047h,047h,047h	; d13d
	defb 061h,012h,058h	; d140
	defb 051h,012h,050h	; d143
	defb 03fh,00eh,030h	; d146
	defb 051h,0f0h,060h	; d149
	defb 0d0h,088h,0c0h	; d14c
	defb 050h,087h,000h	; d14f
	defb 0adh,07ch,000h	; d152

; ----------------------------------------------------------------------
; DATOS pieza_50_huesos: Pieza 50, medio esqueleto: 2 x 4 casillas
;   0xd155..0xd19f  (74 bytes)
DATA_pieza_50_huesos:
	defb 020h,002h	; d155
	defb 035h,080h	; d157
	defb 047h,087h	; d159
	defb 07bh,0c0h	; d15b
	defb 077h,0e0h	; d15d
	defb 0fbh,020h	; d15f
	defb 0f6h,000h	; d161
	defb 0ffh,020h	; d163
	defb 0dfh,0e0h	; d165
	defb 00bh,0c0h	; d167
	defb 055h,0c0h	; d169
	defb 007h,087h	; d16b
	defb 030h,000h	; d16d
	defb 05dh,000h	; d16f
	defb 04eh,080h	; d171
	defb 027h,000h	; d173
	defb 040h,000h	; d175
	defb 06ch,000h	; d177
	defb 092h,000h	; d179
	defb 06ah,000h	; d17b
	defb 047h,087h	; d17d
	defb 0adh,080h	; d17f
	defb 0dch,040h	; d181
	defb 0bbh,080h	; d183
	defb 050h,060h	; d185
	defb 03ch,010h	; d187
	defb 067h,0f0h	; d189
	defb 020h,008h	; d18b
	defb 06fh,088h	; d18d
	defb 047h,087h	; d18f
	defb 060h,070h	; d191
	defb 037h,008h	; d193
	defb 050h,0f8h	; d195
	defb 06eh,000h	; d197
	defb 041h,090h	; d199
	defb 02ch,060h	; d19b
	defb 0c0h,000h	; d19d

; ----------------------------------------------------------------------
; DATOS pieza_51_arena_canto: Pieza 51, el canto de la arena: 4 x 1 casillas
;   0xd19f..0xd1c5  (38 bytes)
DATA_pieza_51_arena_canto:
	defb 008h,004h	; d19f
	defb 05ah,054h,0d4h,0cbh	; d1a1
	defb 046h,046h,046h,046h	; d1a5
	defb 0f6h,0ebh,0e9h,0ffh	; d1a9
	defb 0fch,07fh,0fah,0ffh	; d1ad
	defb 07ch,0bfh,0d1h,0ffh	; d1b1
	defb 0fdh,07fh,0f5h,07fh	; d1b5
	defb 0fah,02fh,0bah,0feh	; d1b9
	defb 055h,055h,055h,055h	; d1bd
	defb 0aah,0aah,0aah,0aah	; d1c1

; ----------------------------------------------------------------------
; DATOS pieza_52_estalactitas_2: Pieza 52, el techo de roca, otro trozo: 5 x 2
;   casillas
;   0xd1c5..0xd221  (92 bytes)
DATA_pieza_52_estalactitas_2:
	defb 010h,005h	; d1c5
	defb 000h,000h,000h,000h,000h	; d1c7
	defb 046h,046h,046h,046h,046h	; d1cc
	defb 055h,055h,055h,055h,055h	; d1d1
	defb 0aeh,08ah,0abh,0aah,0eah	; d1d6
	defb 057h,0d3h,05fh,057h,0c7h	; d1db
	defb 08fh,0eah,01eh,08bh,0ceh	; d1e0
	defb 045h,0d5h,02eh,087h,097h	; d1e5
	defb 062h,0edh,017h,04ah,08dh	; d1ea
	defb 023h,0f9h,02eh,0c7h,01ah	; d1ef
	defb 011h,0e9h,01fh,0abh,07ch	; d1f4
	defb 046h,046h,046h,046h,046h	; d1f9
	defb 012h,0d0h,08eh,0a7h,03ah	; d1fe
	defb 009h,070h,097h,012h,074h	; d203
	defb 008h,0a0h,08fh,00ch,038h	; d208
	defb 005h,0e0h,055h,001h,014h	; d20d
	defb 003h,0c0h,04eh,000h,0b8h	; d212
	defb 000h,000h,024h,000h,070h	; d217
	defb 000h,000h,03ch,000h,000h	; d21c

; ----------------------------------------------------------------------
; DATOS pieza_53_estalactitas_3: Pieza 53, el techo de roca, otro trozo: 5 x 2
;   casillas
;   0xd221..0xd27d  (92 bytes)
DATA_pieza_53_estalactitas_3:
	defb 010h,005h	; d221
	defb 000h,000h,000h,000h,000h	; d223
	defb 046h,046h,046h,046h,046h	; d228
	defb 055h,055h,055h,055h,055h	; d22d
	defb 0aah,0aah,0aah,0aah,0aah	; d232
	defb 055h,0f5h,07dh,05dh,055h	; d237
	defb 082h,0e8h,0bah,03ah,03eh	; d23c
	defb 045h,0dch,075h,012h,01dh	; d241
	defb 043h,0e8h,0bah,039h,03eh	; d246
	defb 045h,0d8h,075h,05dh,01dh	; d24b
	defb 043h,0ach,0f9h,039h,01ah	; d250
	defb 046h,046h,046h,046h,046h	; d255
	defb 027h,0d4h,075h,034h,08ch	; d25a
	defb 02bh,0e4h,0f9h,01ah,08eh	; d25f
	defb 026h,0d2h,054h,09dh,044h	; d264
	defb 011h,062h,028h,08dh,026h	; d269
	defb 010h,0e1h,010h,047h,03ch	; d26e
	defb 00ch,040h,0e0h,066h,000h	; d273
	defb 003h,080h,000h,03ch,000h	; d278

; ----------------------------------------------------------------------
; DATOS pieza_54_atado: Pieza 54, la figura del arbol, junto al tronco: 3 x 6
;   casillas
;   0xd27d..0xd321  (164 bytes)
DATA_pieza_54_atado:
	defb 030h,003h	; d27d
	defb 000h,000h,050h	; d27f
	defb 007h,007h,046h	; d282
	defb 000h,000h,030h	; d285
	defb 000h,000h,050h	; d288
	defb 000h,000h,038h	; d28b
	defb 000h,000h,058h	; d28e
	defb 000h,000h,018h	; d291
	defb 000h,000h,048h	; d294
	defb 000h,000h,028h	; d297
	defb 000h,000h,058h	; d29a
	defb 007h,007h,046h	; d29d
	defb 03ah,000h,018h	; d2a0
	defb 05dh,080h,048h	; d2a3
	defb 027h,040h,018h	; d2a6
	defb 078h,0a0h,038h	; d2a9
	defb 02ah,0c0h,050h	; d2ac
	defb 0feh,0a8h,018h	; d2af
	defb 01dh,05ch,038h	; d2b2
	defb 00ah,072h,048h	; d2b5
	defb 007h,007h,006h	; d2b8
	defb 050h,0adh,048h	; d2bb
	defb 02ah,086h,018h	; d2be
	defb 054h,032h,058h	; d2c1
	defb 021h,0adh,030h	; d2c4
	defb 00fh,05ch,038h	; d2c7
	defb 01fh,0d6h,058h	; d2ca
	defb 01fh,08bh,008h	; d2cd
	defb 01bh,006h,010h	; d2d0
	defb 007h,007h,007h	; d2d3
	defb 008h,023h,080h	; d2d6
	defb 004h,0c9h,0d0h	; d2d9
	defb 00fh,010h,0e8h	; d2dc
	defb 00fh,0d2h,02eh	; d2df
	defb 006h,081h,017h	; d2e2
	defb 005h,0a0h,00ch	; d2e5
	defb 004h,040h,024h	; d2e8
	defb 001h,0a0h,050h	; d2eb
	defb 045h,005h,006h	; d2ee
	defb 00eh,0f0h,008h	; d2f1
	defb 007h,0e0h,018h	; d2f4
	defb 002h,0d0h,058h	; d2f7
	defb 000h,0e0h,038h	; d2fa
	defb 004h,060h,038h	; d2fd
	defb 002h,040h,010h	; d300
	defb 004h,010h,058h	; d303
	defb 007h,028h,010h	; d306
	defb 007h,006h,004h	; d309
	defb 002h,094h,048h	; d30c
	defb 003h,01ch,020h	; d30f
	defb 003h,08eh,028h	; d312
	defb 001h,087h,01ah	; d315
	defb 001h,0c3h,04ch	; d318
	defb 003h,0c3h,07ch	; d31b
	defb 00fh,08eh,02ah	; d31e

; ----------------------------------------------------------------------
; DATOS ef_hundirse: Efecto de hundirse (0xA090): volumen, tono y periodo en
;   dos bytes por paso
;   0xd321..0xd354  (51 bytes)
DATA_ef_hundirse:
	defb 074h,000h	; d321
	defb 084h,000h	; d323
	defb 094h,000h	; d325
	defb 0a4h,000h	; d327
	defb 0b4h,000h	; d329
	defb 0c4h,000h	; d32b
	defb 0d4h,000h	; d32d
	defb 0e4h,000h	; d32f
	defb 0f4h,000h	; d331
	defb 0f4h,000h	; d333
	defb 0e4h,000h	; d335
	defb 0d4h,000h	; d337
	defb 0c4h,000h	; d339
	defb 0b4h,000h	; d33b
	defb 0a4h,000h	; d33d
	defb 094h,000h	; d33f
	defb 084h,000h	; d341
	defb 074h,000h	; d343
	defb 064h,000h	; d345
	defb 054h,000h	; d347
	defb 044h,000h	; d349
	defb 034h,000h	; d34b
	defb 024h,000h	; d34d
	defb 014h,000h	; d34f
	defb 004h,000h	; d351
	defb 0ffh	; d353

; ----------------------------------------------------------------------
; DATOS ef_aparece: Efecto de salir un enemigo nuevo (0xAC89)
;   0xd354..0xd36d  (25 bytes)
DATA_ef_aparece:
	defb 0c4h,032h	; d354
	defb 0b4h,028h	; d356
	defb 0a4h,01eh	; d358
	defb 094h,014h	; d35a
	defb 084h,00ah	; d35c
	defb 074h,014h	; d35e
	defb 064h,01eh	; d360
	defb 054h,014h	; d362
	defb 044h,00ah	; d364
	defb 034h,014h	; d366
	defb 024h,01eh	; d368
	defb 000h,000h	; d36a
	defb 0ffh	; d36c

; ----------------------------------------------------------------------
; DATOS ef_golpe: Efecto de caer de muy alto (0xA377)
;   0xd36d..0xd38e  (33 bytes)
DATA_ef_golpe:
	defb 0f4h,000h	; d36d
	defb 0e4h,000h	; d36f
	defb 0d4h,000h	; d371
	defb 0c4h,000h	; d373
	defb 0b4h,000h	; d375
	defb 0a4h,000h	; d377
	defb 094h,000h	; d379
	defb 084h,000h	; d37b
	defb 074h,000h	; d37d
	defb 064h,000h	; d37f
	defb 054h,000h	; d381
	defb 044h,000h	; d383
	defb 034h,000h	; d385
	defb 024h,000h	; d387
	defb 014h,000h	; d389
	defb 004h,000h	; d38b
	defb 0ffh	; d38d

; ----------------------------------------------------------------------
; DATOS ef_tirar: Efecto de tirar el arma (0x972A y 0x97D0)
;   0xd38e..0xd3a5  (23 bytes)
DATA_ef_tirar:
	defb 0a4h,00fh	; d38e
	defb 094h,00eh	; d390
	defb 084h,00dh	; d392
	defb 074h,00ch	; d394
	defb 064h,00bh	; d396
	defb 054h,00ah	; d398
	defb 044h,009h	; d39a
	defb 034h,008h	; d39c
	defb 024h,007h	; d39e
	defb 014h,006h	; d3a0
	defb 004h,005h	; d3a2
	defb 0ffh	; d3a4

; ----------------------------------------------------------------------
; DATOS ef_resto: El final de otra lista, con su 0xFF: nadie la toca
;   0xd3a5..0xd3af  (10 bytes)
DATA_ef_resto:
	defb 000h,034h	; d3a5
	defb 000h,024h	; d3a7
	defb 000h,014h	; d3a9
	defb 000h,004h	; d3ab
	defb 000h,0ffh	; d3ad

; ----------------------------------------------------------------------
; DATOS ef_revienta: Efecto de reventar un enemigo (0xA583)
;   0xd3af..0xd3d6  (39 bytes)
DATA_ef_revienta:
	defb 0c4h,028h	; d3af
	defb 0c4h,02ah	; d3b1
	defb 0c4h,02ch	; d3b3
	defb 0c4h,02eh	; d3b5
	defb 0c4h,030h	; d3b7
	defb 0c4h,032h	; d3b9
	defb 0b4h,02eh	; d3bb
	defb 0a4h,02ah	; d3bd
	defb 094h,026h	; d3bf
	defb 084h,022h	; d3c1
	defb 074h,01eh	; d3c3
	defb 064h,01ah	; d3c5
	defb 054h,016h	; d3c7
	defb 044h,012h	; d3c9
	defb 034h,00eh	; d3cb
	defb 024h,00ah	; d3cd
	defb 014h,006h	; d3cf
	defb 004h,002h	; d3d1
	defb 004h,002h	; d3d3
	defb 0ffh	; d3d5

; ----------------------------------------------------------------------
; DATOS ef_coger: Efecto de coger un objeto (0xAC38) y del final (0xA32F)
;   0xd3d6..0xd415  (63 bytes)
DATA_ef_coger:
	defb 0f0h,032h	; d3d6
	defb 0f0h,033h	; d3d8
	defb 0e0h,032h	; d3da
	defb 0e0h,033h	; d3dc
	defb 0d0h,032h	; d3de
	defb 0d0h,033h	; d3e0
	defb 0c0h,032h	; d3e2
	defb 0c0h,033h	; d3e4
	defb 0b0h,032h	; d3e6
	defb 0b0h,033h	; d3e8
	defb 0a0h,032h	; d3ea
	defb 0a0h,033h	; d3ec
	defb 090h,032h	; d3ee
	defb 090h,033h	; d3f0
	defb 080h,032h	; d3f2
	defb 080h,033h	; d3f4
	defb 070h,032h	; d3f6
	defb 070h,033h	; d3f8
	defb 060h,032h	; d3fa
	defb 060h,033h	; d3fc
	defb 050h,032h	; d3fe
	defb 050h,033h	; d400
	defb 040h,032h	; d402
	defb 040h,033h	; d404
	defb 030h,032h	; d406
	defb 030h,033h	; d408
	defb 020h,032h	; d40a
	defb 020h,033h	; d40c
	defb 010h,032h	; d40e
	defb 010h,033h	; d410
	defb 000h,032h	; d412
	defb 0ffh	; d414

; ----------------------------------------------------------------------
; DATOS ef_pisoton: El pisoton (0x99D4): un solo paso
;   0xd415..0xd418  (3 bytes)
DATA_ef_pisoton:
	defb 035h,0ffh	; d415
	defb 0ffh	; d417

; ----------------------------------------------------------------------
; DATOS panel_dibujo: El panel de abajo: 256 casillas de ocho bytes. En la
;   partida esta memoria es de los fondos de los munecos (0xD6B4-0xD7BB), el
;   dibujo de Hundra (0xD8C4), las tablas de lineas (0xD9B4 y 0xDB1A) y el
;   mapa de clases (0xDB40); al salir se vuelve a leer del VDP
;   0xd418..0xdc18  (2048 bytes)
DATA_panel_dibujo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,002h,049h,035h,01fh,000h	; d418  ............................I5..
	defb 000h,080h,0c0h,078h,0bfh,053h,004h,0e1h,000h,000h,000h,000h,0a0h,007h,07ch,0d0h,000h,000h,000h,003h,07ch,0c1h,0aeh,074h,000h,02fh,0c2h,00ch,050h,061h,0f2h,058h	; d438  ...x.S........|.....|..t./..Pa.X
	defb 000h,000h,08fh,03dh,0f6h,040h,085h,038h,000h,000h,0c0h,0feh,05fh,005h,0e1h,018h,000h,000h,000h,000h,080h,0dch,0cfh,0e3h,000h,000h,000h,000h,000h,000h,080h,0f4h	; d458  ...=.@.8...._...................
	defb 000h,000h,000h,000h,000h,000h,003h,00dh,000h,000h,000h,007h,03eh,0ffh,0efh,0fch,000h,000h,00dh,07fh,0ffh,02ah,06dh,0d9h,000h,07dh,0efh,0feh,066h,02eh,05ah,08dh	; d478  ............>........*m..}..f.Z.
	defb 000h,080h,03fh,07fh,07fh,03fh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h	; d498  ..?..?..........................
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h	; d4b8  ................................
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h	; d4d8  ................................
	defb 000h,000h,0fch,0fch,0fch,0fch,000h,000h,000h,0f8h,0a8h,070h,0b0h,070h,05ch,08ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d4f8  ...........p.p\.................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,007h,01ch,029h,036h,048h	; d518  .............................)6H
	defb 00fh,07ch,0e8h,0a3h,04ch,010h,0b4h,0a6h,085h,018h,0b2h,000h,046h,001h,080h,080h,083h,020h,0f8h,05eh,02ah,084h,030h,00dh,008h,0dch,026h,00ah,085h,031h,064h,083h	; d538  .|..L.......F.... .^*.0...&..1d.
	defb 040h,09eh,00bh,042h,099h,086h,0c1h,060h,005h,002h,0e1h,0f8h,02ch,07ch,09ah,02eh,055h,070h,01bh,0a8h,098h,04ch,006h,022h,07bh,01eh,02fh,0c1h,032h,00ch,006h,000h	; d558  @..B...`....,|..Up...L."{./.2...
	defb 01fh,0bdh,03bh,07fh,0d6h,0f4h,0e2h,014h,0e9h,0c1h,0aah,044h,018h,02ah,011h,072h,000h,014h,009h,05fh,0bfh,0fch,07ah,0f4h,0f1h,004h,0c1h,080h,01ah,024h,041h,0d7h	; d578  ..;........D.*.r..._..z......$A.
	defb 02dh,09fh,07eh,03ah,074h,0d8h,0f0h,0c0h,05eh,033h,000h,019h,08fh,062h,018h,007h,09ah,031h,079h,0d2h,08ch,030h,0c0h,000h,09dh,03ch,06ah,011h,00ch,006h,001h,000h	; d598  -.~:t...^3...b...1y..0...<j.....
	defb 07fh,0a2h,001h,0d0h,07fh,012h,080h,07fh,0fdh,0a7h,00fh,074h,0e8h,0c7h,038h,0c0h,0dch,0f0h,058h,020h,0c0h,000h,000h,000h,0f7h,05dh,016h,000h,009h,004h,005h,002h	; d5b8  ...........t..8...X .....]......
	defb 0ffh,08bh,000h,080h,0c0h,0a0h,0e0h,0c0h,0f7h,00fh,00dh,000h,000h,000h,000h,000h,0dbh,0beh,020h,000h,000h,000h,000h,000h,0bfh,0fbh,035h,000h,000h,000h,000h,000h	; d5d8  .................. .......5.....
	defb 05bh,0feh,0d5h,00ch,000h,000h,000h,000h,094h,0c8h,0d8h,098h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d5f8  [...............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,052h,062h,0b3h,023h,002h,006h,005h,006h	; d618  ........................Rb.#....
	defb 08ch,02dh,008h,04dh,058h,012h,024h,034h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d638  .-.MX.$4........................
	defb 080h,002h,006h,00bh,009h,012h,016h,014h,09eh,04ch,054h,009h,043h,062h,0c5h,08ah,016h,013h,049h,0c4h,085h,082h,082h,001h,000h,003h,004h,088h,092h,0d7h,02bh,026h	; d658  .........LT.Cb....I...........+&
	defb 0c0h,018h,0aah,07ch,0dah,07ch,0d0h,080h,0a1h,04bh,095h,00bh,01fh,0abh,09fh,033h,0f0h,0e2h,0e6h,054h,0d9h,0f6h,070h,0a1h,0adh,01eh,05ah,0bch,02ch,098h,0a8h,004h	; d678  ...|.|...K.....3...T..p...Z.,...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,000h,008h,01ch,02ah,047h,0f7h,06dh,0ech,000h,020h,000h,020h,020h,080h,020h,020h	; d698  ...................*G.m.. .  .  
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,000h,008h,01ch,03ah,071h,0afh,0ddh,0ech,000h,000h,020h,000h,020h,080h,020h,020h	; d6b8  ...................:q..... . .  
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,000h,008h,01ch,02eh,065h,09bh,0ddh,0ech,000h,020h,000h,000h,020h,0a0h,020h,020h	; d6d8  ....................e.... .. .  
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d6f8  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00dh,00eh,00ah,000h,007h,01ah,020h,04bh	; d718  .............................. K
	defb 068h,044h,080h,014h,08ah,046h,064h,022h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d738  hD...Fd"........................
	defb 006h,012h,015h,013h,009h,008h,004h,002h,011h,012h,0a6h,0d4h,0e8h,0e0h,030h,090h,000h,000h,000h,000h,000h,000h,000h,001h,054h,04eh,054h,074h,029h,003h,02eh,078h	; d758  ..............0.........TNTt)..x
	defb 022h,01ah,0beh,07ch,0e4h,049h,013h,055h,0b9h,06bh,0ffh,0deh,0ech,070h,0e2h,087h,099h,0abh,013h,0b7h,095h,075h,001h,072h,094h,00ch,03ah,03eh,07ah,0f6h,0f6h,0cah	; d778  "..|.I.U.k...p.......u.r..:>z...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,00bh,011h,02eh,01ch,00eh,005h,002h,05ah,010h,06bh,0f0h,072h,0edh,01eh,0e6h,020h,0b0h,0edh,050h,020h,0a0h,000h,0a0h	; d798  ................Z.k.r... ..P ...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,00eh,016h,038h,01fh,00eh,005h,003h,0dah,090h,07bh,070h,062h,09dh,0ech,0f2h,020h,0b0h,0edh,050h,020h,0a0h,000h,0a0h	; d7b8  ...........8......{pb... ..P ...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,005h,00dh,01dh,020h,01dh,00bh,007h,003h,0dah,0d0h,06bh,020h,052h,0b5h,036h,00ah,020h,0b0h,0efh,050h,020h,0a0h,020h,0a0h	; d7d8  ........... ......k R.6. ..P . .
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d7f8  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,076h,045h,086h,00dh,008h,004h,000h,000h	; d818  ........................vE......
	defb 010h,030h,058h,02ch,08ch,046h,04eh,014h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d838  .0X,.FN.........................
	defb 002h,031h,024h,074h,024h,068h,068h,0d2h,058h,00ch,0ach,046h,046h,096h,08ch,04ch,007h,03fh,0cdh,014h,061h,0dbh,007h,000h,0c0h,004h,017h,01eh,078h,0f0h,002h,00ch	; d858  .1$t$hh.X..FF..L.?..a.......x...
	defb 020h,0cch,01eh,07eh,02eh,0b7h,06fh,067h,0beh,01eh,09fh,0c3h,067h,073h,03bh,07dh,0f7h,0f7h,0f1h,0f0h,025h,08fh,0e7h,097h,026h,05ah,0d4h,0ech,08ch,0a4h,058h,020h	; d878   ..~..og....gs;}....%...&Z....X 
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,0f0h,0e6h,05dh,03ah,01ch,008h,000h,000h,020h,080h,020h,000h,000h,000h,000h,000h	; d898  ..................]:.... . .....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,0e4h,0dah,059h,03ah,014h,008h,000h,000h,000h,080h,020h,000h,000h,000h,000h,000h	; d8b8  ..................Y:...... .....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,0e4h,0eeh,05dh,03ah,01ch,008h,000h,000h,020h,080h,020h,000h,000h,000h,000h,000h	; d8d8  ..................]:.... . .....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d8f8  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,074h,0c0h,02ch,000h,000h,000h	; d918  ..........................t.,...
	defb 006h,0aeh,004h,025h,04ch,058h,048h,09eh,000h,0f8h,02fh,005h,0d0h,00eh,000h,000h,000h,000h,003h,0ceh,019h,0b4h,021h,072h,002h,01dh,0f6h,0a9h,014h,040h,007h,00fh	; d938  ...%LXH.../...........!r.....@..
	defb 095h,0a6h,048h,014h,071h,0a2h,0cch,010h,054h,04eh,02bh,025h,093h,009h,015h,018h,002h,002h,003h,003h,081h,081h,0c0h,060h,058h,03ch,0b9h,096h,01ch,0d8h,0d1h,0c0h	; d958  ..H.q...TN+%...........`X<......
	defb 09bh,0afh,0ebh,0c3h,007h,0e7h,06fh,0cfh,0f7h,0feh,0ffh,0dfh,0e7h,0f1h,0fch,0feh,0e3h,0f6h,032h,090h,0cch,033h,0f4h,090h,058h,0b0h,0d0h,050h,030h,060h,060h,0c0h	; d978  ......o...........2..3..X..P0``.
	defb 000h,001h,007h,01eh,03ch,070h,057h,0abh,000h,0c0h,030h,058h,03ch,016h,0c3h,0a5h,000h,002h,00dh,016h,028h,000h,05dh,02fh,000h,0c0h,0f0h,068h,014h,000h,0f1h,0a3h	; d998  ....<pW...0X<.......(.]/...h....
	defb 000h,000h,00ch,03eh,066h,0c8h,0e3h,05dh,000h,001h,002h,005h,00bh,00eh,014h,00ch,06ch,0ffh,0bdh,07fh,0f7h,028h,010h,010h,000h,000h,080h,040h,0a0h,0e0h,050h,060h	; d9b8  ...>f..]........l....(.....@..P`
	defb 000h,003h,00fh,03ah,0e4h,048h,0a7h,06bh,000h,0c0h,0b0h,058h,03ch,016h,0c3h,0a5h,000h,003h,00fh,016h,028h,000h,05dh,02fh,000h,0c0h,0f0h,068h,014h,000h,0f1h,0a3h	; d9d8  ...:.H.k...X<.......(.]/...h....
	defb 000h,000h,000h,01ch,076h,0a0h,0cfh,095h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d9f8  ....v...........................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,078h,065h,090h,0c0h,040h,000h,000h	; da18  .........................xe..@..
	defb 0f7h,0c3h,014h,001h,000h,000h,000h,000h,0f0h,06eh,041h,032h,000h,000h,001h,001h,044h,065h,048h,060h,04bh,0a8h,016h,04ch,0fah,075h,080h,032h,0c7h,002h,001h,000h	; da38  .........nA2....DeH`K..L.u.2....
	defb 090h,020h,020h,0a0h,010h,04eh,0a4h,078h,012h,026h,039h,040h,000h,000h,000h,000h,0a0h,050h,010h,068h,000h,000h,000h,000h,04bh,06fh,02dh,013h,00fh,007h,007h,001h	; da58  .  ..N.x.&9@.....P.h....Ko-.....
	defb 04fh,0dfh,08fh,0afh,007h,027h,0b1h,0f8h,07bh,0b7h,096h,0c4h,0ceh,09eh,02ch,013h,063h,0d5h,06bh,06dh,001h,0dah,016h,0a4h,0c0h,080h,080h,000h,000h,000h,000h,000h	; da78  O....'..{.....,.c.km............
	defb 08eh,0a0h,046h,02bh,044h,003h,001h,000h,0d2h,000h,001h,014h,06ah,018h,0f0h,000h,09bh,0c0h,078h,09fh,042h,010h,007h,000h,0e6h,00dh,072h,0c4h,088h,060h,080h,000h	; da98  ..F+D.......j.....x.B.....r..`..
	defb 02fh,000h,040h,026h,0bdh,04eh,02ch,000h,004h,014h,00eh,01bh,01fh,00dh,001h,000h,038h,038h,054h,093h,093h,0a7h,0ffh,07eh,040h,050h,0c0h,070h,0f0h,060h,000h,000h	; dab8  /.@&.N,.........88T....~@P.p.`..
	defb 016h,000h,006h,00bh,005h,003h,001h,000h,0d2h,000h,001h,014h,0eah,0d8h,0f0h,000h,09bh,0c0h,078h,09fh,042h,010h,007h,000h,0e6h,00dh,072h,0c4h,088h,060h,080h,000h	; dad8  ..................x.B.....r..`..
	defb 02eh,000h,040h,026h,0bdh,07eh,02ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; daf8  ..@&.~,.........................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db18  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,004h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db38  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db58  ................................
	defb 058h,0fdh,02ah,01ah,006h,000h,000h,000h,00bh,03dh,0e0h,049h,055h,0feh,000h,000h,038h,0b0h,060h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db78  X.*......=.IU...8.`.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; db98  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,053h,0bah,0d4h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbb8  ................S...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbd8  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dbf8  ................................

; ----------------------------------------------------------------------
; DATOS panel_color: Los colores del panel, uno por casilla
;   0xdc18..0xdd18  (256 bytes)
DATA_panel_color:
	defb 0e1h,0e1h,0e1h,0a1h,0a1h,0f1h,0f1h,0f1h,0b1h,0b1h,0e1h,0e1h,0a1h,0b1h,0b1h,0b1h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,081h,0f1h,0e1h,0e1h	; dc18  ................................
	defb 0e1h,0e1h,0e1h,0f1h,0f1h,0f1h,0b1h,0f1h,0b1h,0b1h,0a1h,0f1h,0b1h,0b1h,0e1h,0a1h,0b1h,0b1h,0e1h,0b1h,0b1h,0f1h,0f1h,0e1h,0f1h,0f1h,0e1h,0f1h,0f1h,0e1h,0e1h,0e1h	; dc38  ................................
	defb 0e1h,0e1h,0e1h,0a1h,0e1h,0f1h,0b1h,0f1h,0e1h,0a1h,0b1h,0e1h,0e1h,0f1h,0f1h,0a1h,051h,0b1h,051h,0b1h,0e1h,0b1h,051h,0b1h,0e1h,0b1h,051h,0b1h,0e1h,0e1h,0e1h,0e1h	; dc58  ................Q.Q...Q...Q.....
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0b1h,071h,0b1h,0e1h,0f1h,0e1h,0e1h,0b1h,0f1h,0f1h,0b1h,051h,051h,071h,0f1h,0e1h,051h,071h,0f1h,0e1h,051h,071h,0f1h,0e1h,0e1h,0e1h,0e1h	; dc78  ......q.........QQq..Qq..Qq.....
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0b1h,0f1h,0e1h,0f1h,0a1h,0b1h,0f1h,0f1h,0f1h,0b1h,051h,0b1h,051h,0b1h,0e1h,0b1h,051h,0b1h,0e1h,0b1h,051h,0b1h,0e1h,0e1h,0e1h,0e1h	; dc98  ................Q.Q...Q...Q.....
	defb 0e1h,0e1h,0e1h,0a1h,0f1h,0a1h,0f1h,0f1h,0b1h,0f1h,0b1h,0f1h,0f1h,0f1h,0f1h,0a1h,0b1h,0b1h,0c1h,021h,0a1h,0a1h,0e1h,0a1h,0b1h,0b1h,0c1h,021h,0a1h,0a1h,0e1h,0e1h	; dcb8  ...................!.......!....
	defb 0e1h,0e1h,0e1h,0f1h,0f1h,0e1h,0f1h,0a1h,0b1h,0f1h,0b1h,0b1h,0f1h,0f1h,0a1h,0a1h,0a1h,021h,0b1h,0b1h,0c1h,0e1h,0e1h,0e1h,0a1h,021h,0b1h,0b1h,0c1h,0e1h,0e1h,0e1h	; dcd8  .................!.......!......
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0e1h,0e1h,0e1h,0f1h,0e1h,0a1h,0a1h,0a1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0b1h,0f1h,0a1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; dcf8  ................................

; ----------------------------------------------------------------------
; DATOS dib_hundra_otra_vez: El mismo dibujo de 0x4000. 0x95D9 lo copia a
;   0x8200
;   0xdd18..0xde0a  (242 bytes)
DATA_dib_hundra_otra_vez:
	defb 028h	; dd18
	defb 000h,000h,000h	; dd19
	defb 000h,000h,000h	; dd1c
	defb 001h,000h,000h	; dd1f
	defb 008h,0b8h,000h	; dd22
	defb 003h,05bh,000h	; dd25
	defb 025h,095h,000h	; dd28
	defb 01ah,0feh,000h	; dd2b
	defb 04ch,0b4h,000h	; dd2e
	defb 02dh,03eh,000h	; dd31
	defb 056h,0beh,000h	; dd34
	defb 03ch,01ch,000h	; dd37
	defb 010h,060h,000h	; dd3a
	defb 003h,0ech,000h	; dd3d
	defb 007h,0feh,000h	; dd40
	defb 007h,0b9h,000h	; dd43
	defb 00eh,023h,080h	; dd46
	defb 00ch,06fh,0a0h	; dd49
	defb 01ch,01bh,030h	; dd4c
	defb 018h,080h,070h	; dd4f
	defb 018h,04eh,080h	; dd52
	defb 03ch,0fch,000h	; dd55
	defb 035h,0f0h,000h	; dd58
	defb 011h,0d4h,000h	; dd5b
	defb 001h,0feh,000h	; dd5e
	defb 000h,0ffh,000h	; dd61
	defb 000h,0f8h,000h	; dd64
	defb 000h,069h,000h	; dd67
	defb 019h,0f3h,080h	; dd6a
	defb 03ch,083h,0c0h	; dd6d
	defb 03eh,021h,0e0h	; dd70
	defb 077h,051h,0e0h	; dd73
	defb 063h,0f2h,0c0h	; dd76
	defb 040h,0e3h,080h	; dd79
	defb 000h,007h,000h	; dd7c
	defb 000h,00eh,000h	; dd7f
	defb 000h,01ch,000h	; dd82
	defb 000h,01eh,000h	; dd85
	defb 000h,00fh,000h	; dd88
	defb 000h,003h,080h	; dd8b
	defb 000h,000h,000h	; dd8e
	defb 028h,0ffh,0ffh	; dd91
	defb 0ffh,0feh,0ffh	; dd94
	defb 0ffh,0f4h,047h	; dd97
	defb 0ffh,0e0h,000h	; dd9a
	defb 0ffh,0c0h,000h	; dd9d
	defb 07fh,080h,000h	; dda0
	defb 07fh,080h,000h	; dda3
	defb 0ffh,000h,000h	; dda6
	defb 0ffh,000h,000h	; dda9
	defb 0ffh,000h,000h	; ddac
	defb 0ffh,080h,001h	; ddaf
	defb 0ffh,0c0h,001h	; ddb2
	defb 0ffh,0e0h,001h	; ddb5
	defb 0ffh,0f0h,000h	; ddb8
	defb 0ffh,0f0h,000h	; ddbb
	defb 07fh,0e0h,000h	; ddbe
	defb 01fh,0e0h,000h	; ddc1
	defb 00fh,0c0h,000h	; ddc4
	defb 007h,0c0h,000h	; ddc7
	defb 007h,0c0h,000h	; ddca
	defb 00fh,080h,000h	; ddcd
	defb 07fh,080h,001h	; ddd0
	defb 0ffh,0c0h,001h	; ddd3
	defb 0ffh,0ech,000h	; ddd6
	defb 0ffh,0fch,000h	; ddd9
	defb 07fh,0feh,000h	; dddc
	defb 07fh,0e4h,000h	; dddf
	defb 07fh,0c0h,000h	; dde2
	defb 03fh,080h,000h	; dde5
	defb 01fh,080h,004h	; dde8
	defb 00fh,000h,004h	; ddeb
	defb 00fh,008h,000h	; ddee
	defb 01fh,01ch,000h	; ddf1
	defb 03fh,03fh,000h	; ddf4
	defb 07fh,0ffh,0e0h	; ddf7
	defb 0ffh,0ffh,0c1h	; ddfa
	defb 0ffh,0ffh,0c0h	; ddfd
	defb 0ffh,0ffh,0e0h	; de00
	defb 07fh,0ffh,0f0h	; de03
	defb 03fh,0ffh,0fch	; de06
	defb 07fh	; de09
