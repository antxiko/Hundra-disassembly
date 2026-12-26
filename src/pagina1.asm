; ==========================================================================
; HUNDRA - MSX (Dinamic) - los datos que van en la RAM de la pagina 1
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS hundra_00: Hundra 0, a la derecha. Este no se usa: la prueba de RAM le
;   pisa los 16 primeros bytes, y el juego usa la copia de 0x8200. 0x28, 3 x
;   40 bytes de dibujo, 0x28 y 3 x 40 de mascara
;   0x4000..0x40f2  (242 bytes)

; ----------------------------------------------------------------------
; ===== LOS DIBUJOS Y LAS HABITACIONES =====
; El fichero h3 de la cinta. Se carga en 0x8CA0 y monta1 (h4) lo baja aqui, a la RAM que haya en la pagina 1.
; ----------------------------------------------------------------------
DATA_hundra_00:
	defb 028h	; 4000
	defb 000h,000h,000h	; 4001
	defb 000h,000h,000h	; 4004
	defb 001h,000h,000h	; 4007
	defb 008h,0b8h,000h	; 400a
	defb 003h,05bh,000h	; 400d
	defb 025h,095h,000h	; 4010
	defb 01ah,0feh,000h	; 4013
	defb 04ch,0b4h,000h	; 4016
	defb 02dh,03eh,000h	; 4019
	defb 056h,0beh,000h	; 401c
	defb 03ch,01ch,000h	; 401f
	defb 010h,060h,000h	; 4022
	defb 003h,0ech,000h	; 4025
	defb 007h,0feh,000h	; 4028
	defb 007h,0b9h,000h	; 402b
	defb 00eh,023h,080h	; 402e
	defb 00ch,06fh,0a0h	; 4031
	defb 01ch,01bh,030h	; 4034
	defb 018h,080h,070h	; 4037
	defb 018h,04eh,080h	; 403a
	defb 03ch,0fch,000h	; 403d
	defb 035h,0f0h,000h	; 4040
	defb 011h,0d4h,000h	; 4043
	defb 001h,0feh,000h	; 4046
	defb 000h,0ffh,000h	; 4049
	defb 000h,0f8h,000h	; 404c
	defb 000h,069h,000h	; 404f
	defb 019h,0f3h,080h	; 4052
	defb 03ch,083h,0c0h	; 4055
	defb 03eh,021h,0e0h	; 4058
	defb 077h,051h,0e0h	; 405b
	defb 063h,0f2h,0c0h	; 405e
	defb 040h,0e3h,080h	; 4061
	defb 000h,007h,000h	; 4064
	defb 000h,00eh,000h	; 4067
	defb 000h,01ch,000h	; 406a
	defb 000h,01eh,000h	; 406d
	defb 000h,00fh,000h	; 4070
	defb 000h,003h,080h	; 4073
	defb 000h,000h,000h	; 4076
	defb 028h	; 4079
	defb 0ffh,0ffh,0ffh	; 407a
	defb 0feh,0ffh,0ffh	; 407d
	defb 0f4h,047h,0ffh	; 4080
	defb 0e0h,000h,0ffh	; 4083
	defb 0c0h,000h,07fh	; 4086
	defb 080h,000h,07fh	; 4089
	defb 080h,000h,0ffh	; 408c
	defb 000h,000h,0ffh	; 408f
	defb 000h,000h,0ffh	; 4092
	defb 000h,000h,0ffh	; 4095
	defb 080h,001h,0ffh	; 4098
	defb 0c0h,001h,0ffh	; 409b
	defb 0e0h,001h,0ffh	; 409e
	defb 0f0h,000h,0ffh	; 40a1
	defb 0f0h,000h,07fh	; 40a4
	defb 0e0h,000h,01fh	; 40a7
	defb 0e0h,000h,00fh	; 40aa
	defb 0c0h,000h,007h	; 40ad
	defb 0c0h,000h,007h	; 40b0
	defb 0c0h,000h,00fh	; 40b3
	defb 080h,000h,07fh	; 40b6
	defb 080h,001h,0ffh	; 40b9
	defb 0c0h,001h,0ffh	; 40bc
	defb 0ech,000h,0ffh	; 40bf
	defb 0fch,000h,07fh	; 40c2
	defb 0feh,000h,07fh	; 40c5
	defb 0e4h,000h,07fh	; 40c8
	defb 0c0h,000h,03fh	; 40cb
	defb 080h,000h,01fh	; 40ce
	defb 080h,004h,00fh	; 40d1
	defb 000h,004h,00fh	; 40d4
	defb 008h,000h,01fh	; 40d7
	defb 01ch,000h,03fh	; 40da
	defb 03fh,000h,07fh	; 40dd
	defb 0ffh,0e0h,0ffh	; 40e0
	defb 0ffh,0c1h,0ffh	; 40e3
	defb 0ffh,0c0h,0ffh	; 40e6
	defb 0ffh,0e0h,07fh	; 40e9
	defb 0ffh,0f0h,03fh	; 40ec
	defb 0ffh,0fch,07fh	; 40ef

; ----------------------------------------------------------------------
; DATOS hundra_01: Hundra 1, a la derecha: dibujos 2, 3 de la tabla
;   0x40f2..0x41e4  (242 bytes)
DATA_hundra_01:
	defb 028h	; 40f2
	defb 000h,000h,000h	; 40f3
	defb 001h,034h,000h	; 40f6
	defb 000h,0fah,000h	; 40f9
	defb 00bh,054h,000h	; 40fc
	defb 007h,09eh,000h	; 40ff
	defb 012h,0f8h,000h	; 4102
	defb 00ch,0beh,000h	; 4105
	defb 00fh,05eh,000h	; 4108
	defb 02ah,08ch,000h	; 410b
	defb 05ch,020h,000h	; 410e
	defb 030h,0e8h,000h	; 4111
	defb 003h,0fch,000h	; 4114
	defb 003h,0feh,000h	; 4117
	defb 007h,0e9h,000h	; 411a
	defb 007h,067h,080h	; 411d
	defb 00eh,05bh,0a0h	; 4120
	defb 00eh,0b3h,060h	; 4123
	defb 00eh,000h,0a0h	; 4126
	defb 006h,09eh,000h	; 4129
	defb 007h,06ch,000h	; 412c
	defb 003h,0c8h,000h	; 412f
	defb 003h,0f4h,000h	; 4132
	defb 000h,0e4h,000h	; 4135
	defb 003h,00eh,000h	; 4138
	defb 001h,082h,000h	; 413b
	defb 00dh,098h,000h	; 413e
	defb 007h,03ch,000h	; 4141
	defb 000h,03ch,000h	; 4144
	defb 002h,09ch,000h	; 4147
	defb 007h,05eh,000h	; 414a
	defb 006h,08eh,000h	; 414d
	defb 006h,01ch,000h	; 4150
	defb 00ch,078h,000h	; 4153
	defb 008h,0f0h,000h	; 4156
	defb 000h,0e0h,000h	; 4159
	defb 001h,0c0h,000h	; 415c
	defb 003h,080h,000h	; 415f
	defb 003h,0e0h,000h	; 4162
	defb 000h,0f0h,000h	; 4165
	defb 000h,000h,000h	; 4168
	defb 028h	; 416b
	defb 0feh,0cbh,0ffh	; 416c
	defb 0fch,001h,0ffh	; 416f
	defb 0f4h,000h,0ffh	; 4172
	defb 0e0h,000h,0ffh	; 4175
	defb 0e0h,000h,0ffh	; 4178
	defb 0c0h,000h,0ffh	; 417b
	defb 0e0h,000h,0ffh	; 417e
	defb 0c0h,000h,0ffh	; 4181
	defb 080h,001h,0ffh	; 4184
	defb 000h,003h,0ffh	; 4187
	defb 080h,001h,0ffh	; 418a
	defb 0c8h,000h,0ffh	; 418d
	defb 0f8h,000h,0ffh	; 4190
	defb 0f0h,000h,07fh	; 4193
	defb 0f0h,000h,01fh	; 4196
	defb 0e0h,000h,00fh	; 4199
	defb 0e0h,000h,00fh	; 419c
	defb 0e0h,000h,00fh	; 419f
	defb 0f0h,000h,01fh	; 41a2
	defb 0f0h,001h,0ffh	; 41a5
	defb 0f8h,003h,0ffh	; 41a8
	defb 0f8h,001h,0ffh	; 41ab
	defb 0f8h,001h,0ffh	; 41ae
	defb 0f8h,000h,0ffh	; 41b1
	defb 0f0h,000h,0ffh	; 41b4
	defb 0e0h,001h,0ffh	; 41b7
	defb 0f0h,001h,0ffh	; 41ba
	defb 0f8h,001h,0ffh	; 41bd
	defb 0f8h,001h,0ffh	; 41c0
	defb 0f0h,000h,0ffh	; 41c3
	defb 0f0h,000h,0ffh	; 41c6
	defb 0f0h,001h,0ffh	; 41c9
	defb 0e0h,003h,0ffh	; 41cc
	defb 0e2h,007h,0ffh	; 41cf
	defb 0f2h,00fh,0ffh	; 41d2
	defb 0fch,01fh,0ffh	; 41d5
	defb 0f8h,01fh,0ffh	; 41d8
	defb 0f8h,00fh,0ffh	; 41db
	defb 0fch,007h,0ffh	; 41de
	defb 0ffh,00fh,0ffh	; 41e1

; ----------------------------------------------------------------------
; DATOS hundra_02: Hundra 2, a la derecha: dibujos 4, 5 de la tabla
;   0x41e4..0x42d6  (242 bytes)
DATA_hundra_02:
	defb 028h	; 41e4
	defb 000h,000h,000h	; 41e5
	defb 002h,064h,000h	; 41e8
	defb 001h,0f8h,000h	; 41eb
	defb 00eh,0b4h,000h	; 41ee
	defb 003h,03ch,000h	; 41f1
	defb 035h,058h,000h	; 41f4
	defb 019h,07eh,000h	; 41f7
	defb 00fh,0bch,000h	; 41fa
	defb 055h,02ch,000h	; 41fd
	defb 03ah,070h,000h	; 4200
	defb 020h,0f8h,000h	; 4203
	defb 001h,0c4h,000h	; 4206
	defb 002h,0dah,000h	; 4209
	defb 006h,0bbh,000h	; 420c
	defb 006h,09bh,000h	; 420f
	defb 003h,05eh,000h	; 4212
	defb 001h,05ch,080h	; 4215
	defb 000h,06eh,0c0h	; 4218
	defb 000h,0e7h,0c0h	; 421b
	defb 000h,0f3h,000h	; 421e
	defb 001h,0f8h,000h	; 4221
	defb 001h,0deh,000h	; 4224
	defb 001h,0b2h,000h	; 4227
	defb 00ch,0c0h,000h	; 422a
	defb 00fh,08ch,080h	; 422d
	defb 003h,03dh,040h	; 4230
	defb 000h,07ch,0e0h	; 4233
	defb 000h,079h,0e0h	; 4236
	defb 000h,079h,0c0h	; 4239
	defb 000h,0f3h,080h	; 423c
	defb 001h,0f3h,000h	; 423f
	defb 003h,067h,000h	; 4242
	defb 007h,08eh,000h	; 4245
	defb 01fh,00fh,000h	; 4248
	defb 03ch,003h,080h	; 424b
	defb 030h,000h,0c0h	; 424e
	defb 038h,000h,000h	; 4251
	defb 018h,000h,000h	; 4254
	defb 00ch,000h,000h	; 4257
	defb 000h,000h,000h	; 425a
	defb 028h	; 425d
	defb 0fdh,09bh,0ffh	; 425e
	defb 0f8h,001h,0ffh	; 4261
	defb 0f0h,001h,0ffh	; 4264
	defb 0e0h,001h,0ffh	; 4267
	defb 0c0h,001h,0ffh	; 426a
	defb 080h,001h,0ffh	; 426d
	defb 0c0h,000h,0ffh	; 4270
	defb 080h,001h,0ffh	; 4273
	defb 000h,001h,0ffh	; 4276
	defb 080h,003h,0ffh	; 4279
	defb 084h,003h,0ffh	; 427c
	defb 0dch,001h,0ffh	; 427f
	defb 0f8h,000h,0ffh	; 4282
	defb 0f0h,000h,07fh	; 4285
	defb 0f0h,000h,07fh	; 4288
	defb 0f8h,000h,07fh	; 428b
	defb 0fch,000h,03fh	; 428e
	defb 0feh,000h,01fh	; 4291
	defb 0feh,000h,01fh	; 4294
	defb 0feh,000h,03fh	; 4297
	defb 0fch,000h,0ffh	; 429a
	defb 0fch,000h,0ffh	; 429d
	defb 0f0h,000h,0ffh	; 42a0
	defb 0e0h,000h,07fh	; 42a3
	defb 0e0h,000h,03fh	; 42a6
	defb 0f0h,000h,01fh	; 42a9
	defb 0fch,000h,00fh	; 42ac
	defb 0feh,000h,00fh	; 42af
	defb 0feh,000h,01fh	; 42b2
	defb 0feh,000h,03fh	; 42b5
	defb 0fch,000h,07fh	; 42b8
	defb 0f8h,000h,07fh	; 42bb
	defb 0e0h,000h,0ffh	; 42be
	defb 0c0h,060h,07fh	; 42c1
	defb 080h,0f0h,03fh	; 42c4
	defb 083h,0fch,01fh	; 42c7
	defb 083h,0ffh,03fh	; 42ca
	defb 0c3h,0ffh,0ffh	; 42cd
	defb 0e1h,0ffh,0ffh	; 42d0
	defb 0f3h,0ffh,0ffh	; 42d3

; ----------------------------------------------------------------------
; DATOS hundra_03: Hundra 3, a la derecha: dibujos 6, 7 de la tabla
;   0x42d6..0x43c8  (242 bytes)
DATA_hundra_03:
	defb 028h	; 42d6
	defb 000h,000h,000h	; 42d7
	defb 000h,000h,000h	; 42da
	defb 008h,048h,000h	; 42dd
	defb 006h,0b2h,000h	; 42e0
	defb 013h,0dch,000h	; 42e3
	defb 00ch,09ah,000h	; 42e6
	defb 01ah,0aeh,000h	; 42e9
	defb 007h,03ch,000h	; 42ec
	defb 012h,05fh,000h	; 42ef
	defb 00dh,01eh,000h	; 42f2
	defb 000h,026h,000h	; 42f5
	defb 000h,0f8h,000h	; 42f8
	defb 001h,0f4h,000h	; 42fb
	defb 000h,0c6h,000h	; 42fe
	defb 004h,0aeh,030h	; 4301
	defb 00ah,0cfh,070h	; 4304
	defb 00eh,067h,060h	; 4307
	defb 00ch,053h,0e0h	; 430a
	defb 00ch,0e1h,0c0h	; 430d
	defb 004h,0f4h,000h	; 4310
	defb 03ch,0fch,000h	; 4313
	defb 019h,0fch,000h	; 4316
	defb 001h,0f6h,000h	; 4319
	defb 01ah,0cah,000h	; 431c
	defb 03dh,086h,000h	; 431f
	defb 00fh,024h,000h	; 4322
	defb 003h,050h,000h	; 4325
	defb 000h,0f9h,000h	; 4328
	defb 018h,0fah,080h	; 432b
	defb 03ch,0f3h,0c0h	; 432e
	defb 03eh,071h,0c0h	; 4331
	defb 077h,0e3h,0c0h	; 4334
	defb 063h,0e7h,080h	; 4337
	defb 040h,0c7h,000h	; 433a
	defb 000h,00eh,000h	; 433d
	defb 000h,00ch,000h	; 4340
	defb 000h,01ch,000h	; 4343
	defb 000h,01fh,000h	; 4346
	defb 000h,007h,080h	; 4349
	defb 000h,000h,000h	; 434c
	defb 028h	; 434f
	defb 0ffh,0ffh,0ffh	; 4350
	defb 0f7h,0b7h,0ffh	; 4353
	defb 0e1h,001h,0ffh	; 4356
	defb 0e0h,000h,0ffh	; 4359
	defb 0c0h,001h,0ffh	; 435c
	defb 0e0h,000h,0ffh	; 435f
	defb 0c0h,000h,0ffh	; 4362
	defb 0e0h,000h,0ffh	; 4365
	defb 0c0h,000h,07fh	; 4368
	defb 0e0h,000h,0ffh	; 436b
	defb 0f2h,000h,0ffh	; 436e
	defb 0feh,001h,0ffh	; 4371
	defb 0fch,001h,0ffh	; 4374
	defb 0f8h,000h,0cfh	; 4377
	defb 0f0h,000h,087h	; 437a
	defb 0e0h,000h,007h	; 437d
	defb 0e0h,000h,00fh	; 4380
	defb 0e0h,000h,00fh	; 4383
	defb 0e0h,000h,01fh	; 4386
	defb 0c0h,000h,03fh	; 4389
	defb 080h,001h,0ffh	; 438c
	defb 0c0h,001h,0ffh	; 438f
	defb 0c0h,000h,0ffh	; 4392
	defb 0c0h,000h,0ffh	; 4395
	defb 080h,000h,0ffh	; 4398
	defb 0c0h,001h,0ffh	; 439b
	defb 0f0h,000h,0ffh	; 439e
	defb 0e4h,000h,07fh	; 43a1
	defb 0c2h,000h,03fh	; 43a4
	defb 080h,000h,01fh	; 43a7
	defb 080h,004h,01fh	; 43aa
	defb 000h,008h,01fh	; 43ad
	defb 008h,000h,03fh	; 43b0
	defb 01ch,010h,07fh	; 43b3
	defb 0bfh,020h,0ffh	; 43b6
	defb 0ffh,0e1h,0ffh	; 43b9
	defb 0ffh,0c0h,0ffh	; 43bc
	defb 0ffh,0c0h,07fh	; 43bf
	defb 0ffh,0e0h,03fh	; 43c2
	defb 0ffh,0f8h,07fh	; 43c5

; ----------------------------------------------------------------------
; DATOS hundra_04: Hundra 4, a la derecha: dibujos 8, 9 de la tabla
;   0x43c8..0x44ba  (242 bytes)
DATA_hundra_04:
	defb 028h	; 43c8
	defb 000h,000h,000h	; 43c9
	defb 001h,034h,000h	; 43cc
	defb 006h,09ah,000h	; 43cf
	defb 003h,0d4h,000h	; 43d2
	defb 014h,0beh,000h	; 43d5
	defb 00ah,0f8h,000h	; 43d8
	defb 01dh,0beh,000h	; 43db
	defb 00fh,05eh,000h	; 43de
	defb 02ah,08ch,000h	; 43e1
	defb 05ch,020h,000h	; 43e4
	defb 030h,0f8h,000h	; 43e7
	defb 003h,0fch,000h	; 43ea
	defb 003h,072h,000h	; 43ed
	defb 006h,0ebh,000h	; 43f0
	defb 006h,0ddh,080h	; 43f3
	defb 003h,05dh,080h	; 43f6
	defb 001h,04dh,060h	; 43f9
	defb 000h,06eh,0e0h	; 43fc
	defb 000h,0cfh,0c0h	; 43ff
	defb 000h,0e7h,000h	; 4402
	defb 001h,0d0h,000h	; 4405
	defb 001h,0fah,000h	; 4408
	defb 001h,0ffh,000h	; 440b
	defb 003h,067h,000h	; 440e
	defb 019h,0c2h,000h	; 4411
	defb 01fh,098h,000h	; 4414
	defb 002h,03ch,000h	; 4417
	defb 000h,03ch,000h	; 441a
	defb 000h,01eh,000h	; 441d
	defb 00ch,0aeh,000h	; 4420
	defb 01fh,0deh,000h	; 4423
	defb 01fh,0feh,000h	; 4426
	defb 03ch,01ch,000h	; 4429
	defb 038h,080h,000h	; 442c
	defb 031h,040h,000h	; 442f
	defb 011h,0c0h,000h	; 4432
	defb 003h,080h,000h	; 4435
	defb 007h,080h,000h	; 4438
	defb 007h,0c0h,000h	; 443b
	defb 001h,0f0h,000h	; 443e
	defb 028h	; 4441
	defb 0feh,0cbh,0ffh	; 4442
	defb 0f8h,001h,0ffh	; 4445
	defb 0f0h,000h,0ffh	; 4448
	defb 0e0h,000h,0ffh	; 444b
	defb 0c0h,000h,0ffh	; 444e
	defb 0e0h,000h,0ffh	; 4451
	defb 0c0h,000h,0ffh	; 4454
	defb 0c0h,000h,0ffh	; 4457
	defb 080h,001h,0ffh	; 445a
	defb 000h,003h,0ffh	; 445d
	defb 080h,001h,0ffh	; 4460
	defb 0c8h,001h,0ffh	; 4463
	defb 0f8h,000h,0ffh	; 4466
	defb 0f0h,000h,07fh	; 4469
	defb 0f0h,000h,03fh	; 446c
	defb 0f8h,000h,01fh	; 446f
	defb 0fch,000h,00fh	; 4472
	defb 0feh,000h,00fh	; 4475
	defb 0feh,000h,01fh	; 4478
	defb 0feh,000h,03fh	; 447b
	defb 0fch,000h,0ffh	; 447e
	defb 0fch,000h,0ffh	; 4481
	defb 0fch,000h,07fh	; 4484
	defb 0e0h,000h,07fh	; 4487
	defb 0c0h,000h,0ffh	; 448a
	defb 0c0h,001h,0ffh	; 448d
	defb 0e0h,001h,0ffh	; 4490
	defb 0fdh,081h,0ffh	; 4493
	defb 0f3h,000h,0ffh	; 4496
	defb 0e0h,000h,0ffh	; 4499
	defb 0c0h,000h,0ffh	; 449c
	defb 0c0h,000h,0ffh	; 449f
	defb 080h,001h,0ffh	; 44a2
	defb 080h,003h,0ffh	; 44a5
	defb 084h,01fh,0ffh	; 44a8
	defb 0c4h,01fh,0ffh	; 44ab
	defb 0c8h,03fh,0ffh	; 44ae
	defb 0f0h,03fh,0ffh	; 44b1
	defb 0f0h,00fh,0ffh	; 44b4
	defb 0f8h,007h,0ffh	; 44b7

; ----------------------------------------------------------------------
; DATOS hundra_05: Hundra 5, a la derecha: dibujos 10, 11 de la tabla
;   0x44ba..0x45ac  (242 bytes)
DATA_hundra_05:
	defb 028h	; 44ba
	defb 000h,000h,000h	; 44bb
	defb 005h,034h,000h	; 44be
	defb 003h,05bh,000h	; 44c1
	defb 015h,095h,000h	; 44c4
	defb 03ah,0feh,000h	; 44c7
	defb 00ch,0b4h,000h	; 44ca
	defb 00dh,03eh,000h	; 44cd
	defb 056h,0beh,000h	; 44d0
	defb 03ch,01ch,000h	; 44d3
	defb 010h,020h,000h	; 44d6
	defb 001h,0e8h,000h	; 44d9
	defb 003h,0fch,000h	; 44dc
	defb 007h,0feh,000h	; 44df
	defb 00fh,0b9h,000h	; 44e2
	defb 00eh,023h,080h	; 44e5
	defb 01ch,06fh,080h	; 44e8
	defb 01dh,03bh,000h	; 44eb
	defb 019h,080h,040h	; 44ee
	defb 018h,00ch,060h	; 44f1
	defb 01dh,0deh,0a0h	; 44f4
	defb 00fh,09ch,000h	; 44f7
	defb 007h,0ech,000h	; 44fa
	defb 001h,0c8h,000h	; 44fd
	defb 002h,014h,000h	; 4500
	defb 019h,0b9h,080h	; 4503
	defb 01fh,0e3h,0c0h	; 4506
	defb 006h,007h,0e0h	; 4509
	defb 001h,040h,0e0h	; 450c
	defb 002h,083h,0c0h	; 450f
	defb 003h,0c7h,080h	; 4512
	defb 003h,0c7h,000h	; 4515
	defb 007h,0c7h,000h	; 4518
	defb 00ch,086h,000h	; 451b
	defb 01eh,00eh,000h	; 451e
	defb 07ch,00fh,000h	; 4521
	defb 070h,007h,080h	; 4524
	defb 060h,001h,0c0h	; 4527
	defb 078h,000h,000h	; 452a
	defb 03ch,000h,000h	; 452d
	defb 000h,000h,000h	; 4530
	defb 028h	; 4533
	defb 0fah,0cbh,0ffh	; 4534
	defb 0f0h,000h,0ffh	; 4537
	defb 0e0h,000h,07fh	; 453a
	defb 0c0h,000h,07fh	; 453d
	defb 080h,000h,0ffh	; 4540
	defb 0c0h,000h,0ffh	; 4543
	defb 0a0h,000h,0ffh	; 4546
	defb 000h,000h,0ffh	; 4549
	defb 081h,001h,0ffh	; 454c
	defb 0c2h,003h,0ffh	; 454f
	defb 0ech,001h,0ffh	; 4552
	defb 0f8h,001h,0ffh	; 4555
	defb 0f0h,000h,0ffh	; 4558
	defb 0e0h,000h,07fh	; 455b
	defb 0e0h,000h,03fh	; 455e
	defb 0c0h,000h,03fh	; 4561
	defb 0c0h,000h,03fh	; 4564
	defb 0c0h,000h,01fh	; 4567
	defb 0c0h,000h,00fh	; 456a
	defb 0c0h,000h,00fh	; 456d
	defb 0e0h,000h,01fh	; 4570
	defb 0f0h,001h,0ffh	; 4573
	defb 0f8h,001h,0ffh	; 4576
	defb 0e6h,000h,07fh	; 4579
	defb 0c0h,000h,03fh	; 457c
	defb 0c0h,000h,01fh	; 457f
	defb 0e0h,000h,00fh	; 4582
	defb 0f8h,008h,00fh	; 4585
	defb 0f8h,018h,01fh	; 4588
	defb 0fch,010h,03fh	; 458b
	defb 0f8h,010h,07fh	; 458e
	defb 0f0h,010h,07fh	; 4591
	defb 0e0h,030h,0ffh	; 4594
	defb 080h,060h,0ffh	; 4597
	defb 001h,0e0h,07fh	; 459a
	defb 003h,0f0h,03fh	; 459d
	defb 007h,0f8h,01fh	; 45a0
	defb 003h,0feh,03fh	; 45a3
	defb 081h,0ffh,0ffh	; 45a6
	defb 0c3h,0ffh,0ffh	; 45a9

; ----------------------------------------------------------------------
; DATOS hundra_06: Hundra 6, a la derecha: dibujos 12 de la tabla
;   0x45ac..0x469e  (242 bytes)
DATA_hundra_06:
	defb 005h	; 45ac
	defb 000h,000h,000h	; 45ad
	defb 000h,0d0h,000h	; 45b0
	defb 003h,0ech,000h	; 45b3
	defb 005h,054h,000h	; 45b6
	defb 006h,078h,000h	; 45b9
	defb 00bh,0d0h,000h	; 45bc
	defb 006h,0f8h,000h	; 45bf
	defb 01ch,0f8h,000h	; 45c2
	defb 01ah,070h,000h	; 45c5
	defb 034h,080h,000h	; 45c8
	defb 053h,0a0h,000h	; 45cb
	defb 02fh,0f0h,000h	; 45ce
	defb 04fh,0f8h,000h	; 45d1
	defb 01fh,0a4h,000h	; 45d4
	defb 01dh,09eh,000h	; 45d7
	defb 039h,06eh,000h	; 45da
	defb 03ah,0cch,000h	; 45dd
	defb 038h,000h,000h	; 45e0
	defb 03ah,078h,000h	; 45e3
	defb 019h,0f0h,000h	; 45e6
	defb 01dh,0a4h,000h	; 45e9
	defb 01dh,0d2h,000h	; 45ec
	defb 00eh,0f7h,000h	; 45ef
	defb 00eh,0dbh,000h	; 45f2
	defb 001h,018h,000h	; 45f5
	defb 006h,0c8h,000h	; 45f8
	defb 00dh,0e0h,000h	; 45fb
	defb 00dh,0f0h,000h	; 45fe
	defb 008h,0f0h,000h	; 4601
	defb 000h,078h,000h	; 4604
	defb 000h,0b8h,000h	; 4607
	defb 001h,070h,000h	; 460a
	defb 003h,070h,000h	; 460d
	defb 002h,0e0h,000h	; 4610
	defb 006h,0e0h,000h	; 4613
	defb 006h,0c0h,000h	; 4616
	defb 00dh,0c0h,000h	; 4619
	defb 00dh,0f0h,000h	; 461c
	defb 006h,0f8h,000h	; 461f
	defb 000h,000h,000h	; 4622
	defb 005h	; 4625
	defb 0ffh,00fh,0ffh	; 4626
	defb 0fch,003h,0ffh	; 4629
	defb 0f8h,001h,0ffh	; 462c
	defb 0f0h,001h,0ffh	; 462f
	defb 0f0h,003h,0ffh	; 4632
	defb 0e0h,003h,0ffh	; 4635
	defb 0e0h,003h,0ffh	; 4638
	defb 0c0h,003h,0ffh	; 463b
	defb 080h,007h,0ffh	; 463e
	defb 000h,00fh,0ffh	; 4641
	defb 000h,00fh,0ffh	; 4644
	defb 000h,007h,0ffh	; 4647
	defb 000h,003h,0ffh	; 464a
	defb 000h,001h,0ffh	; 464d
	defb 0c0h,000h,0ffh	; 4650
	defb 080h,000h,0ffh	; 4653
	defb 080h,000h,0ffh	; 4656
	defb 080h,001h,0ffh	; 4659
	defb 080h,003h,0ffh	; 465c
	defb 0c0h,001h,0ffh	; 465f
	defb 0c0h,001h,0ffh	; 4662
	defb 0c0h,000h,0ffh	; 4665
	defb 0e0h,000h,07fh	; 4668
	defb 0e0h,000h,07fh	; 466b
	defb 0e0h,000h,0ffh	; 466e
	defb 0e0h,003h,0ffh	; 4671
	defb 0e0h,003h,0ffh	; 4674
	defb 0e0h,003h,0ffh	; 4677
	defb 0e0h,007h,0ffh	; 467a
	defb 0e6h,003h,0ffh	; 467d
	defb 0feh,003h,0ffh	; 4680
	defb 0fch,007h,0ffh	; 4683
	defb 0f8h,007h,0ffh	; 4686
	defb 0f8h,00fh,0ffh	; 4689
	defb 0f0h,00fh,0ffh	; 468c
	defb 0f0h,01fh,0ffh	; 468f
	defb 0e0h,00fh,0ffh	; 4692
	defb 0e0h,007h,0ffh	; 4695
	defb 0f0h,003h,0ffh	; 4698
	defb 0f8h,007h,0ffh	; 469b

; ----------------------------------------------------------------------
; DATOS hundra_07: Hundra 7, a la derecha: dibujos 13 de la tabla
;   0x469e..0x4790  (242 bytes)
DATA_hundra_07:
	defb 005h	; 469e
	defb 000h,000h,000h	; 469f
	defb 002h,0b0h,000h	; 46a2
	defb 001h,0f8h,000h	; 46a5
	defb 006h,0d4h,000h	; 46a8
	defb 003h,098h,000h	; 46ab
	defb 00eh,0f0h,000h	; 46ae
	defb 007h,07ch,000h	; 46b1
	defb 02eh,078h,000h	; 46b4
	defb 019h,030h,000h	; 46b7
	defb 036h,080h,000h	; 46ba
	defb 053h,0a0h,000h	; 46bd
	defb 02fh,0f0h,000h	; 46c0
	defb 04fh,0f8h,000h	; 46c3
	defb 01fh,0a4h,000h	; 46c6
	defb 01dh,09eh,000h	; 46c9
	defb 039h,06eh,000h	; 46cc
	defb 03ah,0cch,000h	; 46cf
	defb 038h,000h,000h	; 46d2
	defb 01ah,078h,000h	; 46d5
	defb 01dh,0f0h,000h	; 46d8
	defb 00eh,0a0h,000h	; 46db
	defb 00eh,0d4h,000h	; 46de
	defb 007h,076h,000h	; 46e1
	defb 007h,05ah,000h	; 46e4
	defb 000h,018h,000h	; 46e7
	defb 006h,0c8h,000h	; 46ea
	defb 00dh,0e0h,000h	; 46ed
	defb 00dh,0f0h,000h	; 46f0
	defb 008h,0f0h,000h	; 46f3
	defb 000h,078h,000h	; 46f6
	defb 000h,0b8h,000h	; 46f9
	defb 001h,070h,000h	; 46fc
	defb 003h,070h,000h	; 46ff
	defb 002h,0e0h,000h	; 4702
	defb 006h,0e0h,000h	; 4705
	defb 006h,0c0h,000h	; 4708
	defb 00dh,0c0h,000h	; 470b
	defb 00dh,0f0h,000h	; 470e
	defb 006h,0f8h,000h	; 4711
	defb 000h,000h,000h	; 4714
	defb 005h	; 4717
	defb 0fch,007h,0ffh	; 4718
	defb 0f8h,003h,0ffh	; 471b
	defb 0f0h,003h,0ffh	; 471e
	defb 0f0h,001h,0ffh	; 4721
	defb 0e0h,001h,0ffh	; 4724
	defb 0e0h,001h,0ffh	; 4727
	defb 0c0h,001h,0ffh	; 472a
	defb 080h,003h,0ffh	; 472d
	defb 080h,007h,0ffh	; 4730
	defb 000h,00fh,0ffh	; 4733
	defb 000h,00fh,0ffh	; 4736
	defb 000h,007h,0ffh	; 4739
	defb 000h,003h,0ffh	; 473c
	defb 080h,001h,0ffh	; 473f
	defb 080h,000h,0ffh	; 4742
	defb 080h,000h,0ffh	; 4745
	defb 080h,001h,0ffh	; 4748
	defb 080h,003h,0ffh	; 474b
	defb 0c0h,003h,0ffh	; 474e
	defb 0c0h,003h,0ffh	; 4751
	defb 0e0h,003h,0ffh	; 4754
	defb 0e0h,001h,0ffh	; 4757
	defb 0f0h,000h,0ffh	; 475a
	defb 0f0h,000h,0ffh	; 475d
	defb 0f8h,001h,0ffh	; 4760
	defb 0f0h,003h,0ffh	; 4763
	defb 0e0h,003h,0ffh	; 4766
	defb 0e0h,007h,0ffh	; 4769
	defb 0e2h,007h,0ffh	; 476c
	defb 0c3h,003h,0ffh	; 476f
	defb 0eeh,003h,0ffh	; 4772
	defb 0fch,007h,0ffh	; 4775
	defb 0f8h,007h,0ffh	; 4778
	defb 0f8h,00fh,0ffh	; 477b
	defb 0f0h,00fh,0ffh	; 477e
	defb 0f0h,01fh,0ffh	; 4781
	defb 0e0h,00fh,0ffh	; 4784
	defb 0e0h,007h,0ffh	; 4787
	defb 0f0h,003h,0ffh	; 478a
	defb 0f8h,007h,0ffh	; 478d

; ----------------------------------------------------------------------
; DATOS hundra_08: Hundra 8, a la izquierda: dibujos 0, 1 de la tabla
;   0x4790..0x4882  (242 bytes)
DATA_hundra_08:
	defb 028h	; 4790
	defb 000h,000h,000h	; 4791
	defb 000h,000h,000h	; 4794
	defb 000h,008h,000h	; 4797
	defb 001h,0d1h,000h	; 479a
	defb 00dh,0ach,000h	; 479d
	defb 00ah,09ah,040h	; 47a0
	defb 007h,0f5h,080h	; 47a3
	defb 002h,0d3h,020h	; 47a6
	defb 007h,0cbh,040h	; 47a9
	defb 007h,0d6h,0a0h	; 47ac
	defb 003h,083h,0c0h	; 47af
	defb 000h,060h,080h	; 47b2
	defb 003h,07ch,000h	; 47b5
	defb 007h,0feh,000h	; 47b8
	defb 009h,0deh,000h	; 47bb
	defb 01ch,047h,000h	; 47be
	defb 05fh,063h,000h	; 47c1
	defb 0cdh,083h,080h	; 47c4
	defb 0e0h,011h,080h	; 47c7
	defb 017h,021h,080h	; 47ca
	defb 003h,0f3h,0c0h	; 47cd
	defb 000h,0fah,0c0h	; 47d0
	defb 002h,0b8h,080h	; 47d3
	defb 007h,0f8h,000h	; 47d6
	defb 00fh,0f0h,000h	; 47d9
	defb 001h,0f0h,000h	; 47dc
	defb 009h,060h,000h	; 47df
	defb 01ch,0f9h,080h	; 47e2
	defb 03ch,013h,0c0h	; 47e5
	defb 078h,047h,0c0h	; 47e8
	defb 078h,0aeh,0e0h	; 47eb
	defb 034h,0fch,060h	; 47ee
	defb 01ch,070h,020h	; 47f1
	defb 00eh,000h,000h	; 47f4
	defb 007h,000h,000h	; 47f7
	defb 003h,080h,000h	; 47fa
	defb 007h,080h,000h	; 47fd
	defb 00fh,000h,000h	; 4800
	defb 01ch,000h,000h	; 4803
	defb 000h,000h,000h	; 4806
	defb 028h	; 4809
	defb 0ffh,0ffh,0ffh	; 480a
	defb 0ffh,0f7h,0ffh	; 480d
	defb 0feh,022h,0ffh	; 4810
	defb 0f0h,000h,07fh	; 4813
	defb 0e0h,000h,03fh	; 4816
	defb 0e0h,000h,01fh	; 4819
	defb 0f0h,000h,01fh	; 481c
	defb 0f0h,000h,00fh	; 481f
	defb 0f0h,000h,01fh	; 4822
	defb 0f0h,000h,00fh	; 4825
	defb 0f8h,000h,01fh	; 4828
	defb 0f8h,000h,03fh	; 482b
	defb 0f8h,000h,07fh	; 482e
	defb 0f0h,000h,0ffh	; 4831
	defb 0e0h,000h,0ffh	; 4834
	defb 080h,000h,07fh	; 4837
	defb 000h,000h,07fh	; 483a
	defb 000h,000h,03fh	; 483d
	defb 000h,000h,03fh	; 4840
	defb 000h,000h,03fh	; 4843
	defb 0e0h,000h,01fh	; 4846
	defb 0f8h,000h,01fh	; 4849
	defb 0f8h,000h,03fh	; 484c
	defb 0f0h,003h,07fh	; 484f
	defb 0e0h,003h,0ffh	; 4852
	defb 0e0h,007h,0ffh	; 4855
	defb 0e0h,002h,07fh	; 4858
	defb 0c0h,000h,03fh	; 485b
	defb 080h,000h,01fh	; 485e
	defb 002h,000h,01fh	; 4861
	defb 002h,000h,00fh	; 4864
	defb 080h,001h,00fh	; 4867
	defb 0c0h,003h,08fh	; 486a
	defb 0e0h,00fh,0dfh	; 486d
	defb 0f0h,07fh,0ffh	; 4870
	defb 0f8h,03fh,0ffh	; 4873
	defb 0f0h,03fh,0ffh	; 4876
	defb 0e0h,07fh,0ffh	; 4879
	defb 0c0h,0ffh,0ffh	; 487c
	defb 0e3h,0ffh,0ffh	; 487f

; ----------------------------------------------------------------------
; DATOS hundra_09: Hundra 9, a la izquierda: dibujos 2, 3 de la tabla
;   0x4882..0x4974  (242 bytes)
DATA_hundra_09:
	defb 028h	; 4882
	defb 000h,000h,000h	; 4883
	defb 002h,0c8h,000h	; 4886
	defb 005h,0f0h,000h	; 4889
	defb 002h,0adh,000h	; 488c
	defb 007h,09eh,000h	; 488f
	defb 001h,0f4h,080h	; 4892
	defb 007h,0d3h,000h	; 4895
	defb 007h,0afh,000h	; 4898
	defb 003h,015h,040h	; 489b
	defb 000h,043h,0a0h	; 489e
	defb 001h,070h,0c0h	; 48a1
	defb 003h,0fch,000h	; 48a4
	defb 007h,0fch,000h	; 48a7
	defb 009h,07eh,000h	; 48aa
	defb 01eh,06eh,000h	; 48ad
	defb 05dh,0a7h,000h	; 48b0
	defb 06ch,0d7h,000h	; 48b3
	defb 050h,007h,000h	; 48b6
	defb 007h,096h,000h	; 48b9
	defb 003h,06eh,000h	; 48bc
	defb 001h,03ch,000h	; 48bf
	defb 002h,0fch,000h	; 48c2
	defb 002h,070h,000h	; 48c5
	defb 007h,00ch,000h	; 48c8
	defb 004h,018h,000h	; 48cb
	defb 001h,09bh,000h	; 48ce
	defb 003h,0ceh,000h	; 48d1
	defb 003h,0c0h,000h	; 48d4
	defb 003h,094h,000h	; 48d7
	defb 007h,0aeh,000h	; 48da
	defb 007h,016h,000h	; 48dd
	defb 003h,086h,000h	; 48e0
	defb 001h,0e3h,000h	; 48e3
	defb 000h,0f1h,000h	; 48e6
	defb 000h,070h,000h	; 48e9
	defb 000h,038h,000h	; 48ec
	defb 000h,01ch,000h	; 48ef
	defb 000h,07ch,000h	; 48f2
	defb 000h,0f0h,000h	; 48f5
	defb 000h,000h,000h	; 48f8
	defb 028h	; 48fb
	defb 0fdh,037h,0ffh	; 48fc
	defb 0f8h,003h,0ffh	; 48ff
	defb 0f0h,002h,0ffh	; 4902
	defb 0f0h,000h,07fh	; 4905
	defb 0f0h,000h,07fh	; 4908
	defb 0f0h,000h,03fh	; 490b
	defb 0f0h,000h,07fh	; 490e
	defb 0f0h,000h,03fh	; 4911
	defb 0f8h,000h,01fh	; 4914
	defb 0fch,000h,00fh	; 4917
	defb 0f8h,000h,01fh	; 491a
	defb 0f0h,001h,03fh	; 491d
	defb 0f0h,001h,0ffh	; 4920
	defb 0e0h,000h,0ffh	; 4923
	defb 080h,000h,0ffh	; 4926
	defb 000h,000h,07fh	; 4929
	defb 000h,000h,07fh	; 492c
	defb 000h,000h,07fh	; 492f
	defb 080h,000h,0ffh	; 4932
	defb 0f8h,000h,0ffh	; 4935
	defb 0fch,001h,0ffh	; 4938
	defb 0f8h,001h,0ffh	; 493b
	defb 0f8h,001h,0ffh	; 493e
	defb 0f0h,001h,0ffh	; 4941
	defb 0f0h,000h,0ffh	; 4944
	defb 0f8h,000h,07fh	; 4947
	defb 0f8h,000h,0ffh	; 494a
	defb 0f8h,001h,0ffh	; 494d
	defb 0f8h,001h,0ffh	; 4950
	defb 0f0h,000h,0ffh	; 4953
	defb 0f0h,000h,0ffh	; 4956
	defb 0f8h,000h,0ffh	; 4959
	defb 0fch,000h,07fh	; 495c
	defb 0feh,004h,07fh	; 495f
	defb 0ffh,004h,0ffh	; 4962
	defb 0ffh,083h,0ffh	; 4965
	defb 0ffh,081h,0ffh	; 4968
	defb 0ffh,001h,0ffh	; 496b
	defb 0feh,003h,0ffh	; 496e
	defb 0ffh,00fh,0ffh	; 4971

; ----------------------------------------------------------------------
; DATOS hundra_10: Hundra 10, a la izquierda: dibujos 4, 5 de la tabla
;   0x4974..0x4a66  (242 bytes)
DATA_hundra_10:
	defb 028h	; 4974
	defb 000h,000h,000h	; 4975
	defb 002h,064h,000h	; 4978
	defb 001h,0f8h,000h	; 497b
	defb 002h,0d7h,000h	; 497e
	defb 003h,0cch,000h	; 4981
	defb 001h,0aah,0c0h	; 4984
	defb 007h,0e9h,080h	; 4987
	defb 003h,0dfh,000h	; 498a
	defb 003h,04ah,0a0h	; 498d
	defb 000h,0e5h,0c0h	; 4990
	defb 001h,0f0h,040h	; 4993
	defb 002h,078h,000h	; 4996
	defb 005h,0b4h,000h	; 4999
	defb 00dh,0d6h,000h	; 499c
	defb 00dh,096h,000h	; 499f
	defb 007h,0ach,000h	; 49a2
	defb 013h,0a8h,000h	; 49a5
	defb 037h,060h,000h	; 49a8
	defb 03eh,070h,000h	; 49ab
	defb 00ch,0f0h,000h	; 49ae
	defb 001h,0f8h,000h	; 49b1
	defb 007h,0b8h,000h	; 49b4
	defb 004h,0d8h,000h	; 49b7
	defb 000h,033h,000h	; 49ba
	defb 013h,01fh,000h	; 49bd
	defb 02bh,0cch,000h	; 49c0
	defb 073h,0e0h,000h	; 49c3
	defb 079h,0e0h,000h	; 49c6
	defb 039h,0e0h,000h	; 49c9
	defb 01ch,0f0h,000h	; 49cc
	defb 00ch,0f8h,000h	; 49cf
	defb 00eh,06ch,000h	; 49d2
	defb 007h,01eh,000h	; 49d5
	defb 00fh,00fh,080h	; 49d8
	defb 01ch,003h,0c0h	; 49db
	defb 030h,000h,0c0h	; 49de
	defb 000h,001h,0c0h	; 49e1
	defb 000h,001h,080h	; 49e4
	defb 000h,003h,000h	; 49e7
	defb 000h,000h,000h	; 49ea
	defb 028h	; 49ed
	defb 0fdh,09bh,0ffh	; 49ee
	defb 0f8h,001h,0ffh	; 49f1
	defb 0f8h,000h,0ffh	; 49f4
	defb 0f8h,000h,07fh	; 49f7
	defb 0f8h,000h,03fh	; 49fa
	defb 0f8h,000h,01fh	; 49fd
	defb 0f0h,000h,03fh	; 4a00
	defb 0f8h,000h,01fh	; 4a03
	defb 0f8h,000h,00fh	; 4a06
	defb 0fch,000h,01fh	; 4a09
	defb 0fch,002h,01fh	; 4a0c
	defb 0f8h,003h,0bfh	; 4a0f
	defb 0f0h,001h,0ffh	; 4a12
	defb 0e0h,000h,0ffh	; 4a15
	defb 0e0h,000h,0ffh	; 4a18
	defb 0e0h,001h,0ffh	; 4a1b
	defb 0c0h,003h,0ffh	; 4a1e
	defb 080h,007h,0ffh	; 4a21
	defb 080h,007h,0ffh	; 4a24
	defb 0c0h,007h,0ffh	; 4a27
	defb 0f0h,003h,0ffh	; 4a2a
	defb 0f0h,003h,0ffh	; 4a2d
	defb 0f0h,000h,0ffh	; 4a30
	defb 0e0h,000h,07fh	; 4a33
	defb 0c0h,000h,07fh	; 4a36
	defb 080h,000h,0ffh	; 4a39
	defb 000h,003h,0ffh	; 4a3c
	defb 000h,007h,0ffh	; 4a3f
	defb 080h,007h,0ffh	; 4a42
	defb 0c0h,007h,0ffh	; 4a45
	defb 0e0h,003h,0ffh	; 4a48
	defb 0e0h,001h,0ffh	; 4a4b
	defb 0f0h,000h,07fh	; 4a4e
	defb 0e0h,060h,03fh	; 4a51
	defb 0c0h,0f0h,01fh	; 4a54
	defb 083h,0fch,01fh	; 4a57
	defb 0cfh,0fch,01fh	; 4a5a
	defb 0ffh,0fch,03fh	; 4a5d
	defb 0ffh,0f8h,07fh	; 4a60
	defb 0ffh,0fch,0ffh	; 4a63

; ----------------------------------------------------------------------
; DATOS hundra_11: Hundra 11, a la izquierda: dibujos 6, 7 de la tabla
;   0x4a66..0x4b58  (242 bytes)
DATA_hundra_11:
	defb 028h	; 4a66
	defb 000h,000h,000h	; 4a67
	defb 000h,000h,000h	; 4a6a
	defb 001h,021h,000h	; 4a6d
	defb 004h,0d6h,000h	; 4a70
	defb 003h,0bch,080h	; 4a73
	defb 005h,093h,000h	; 4a76
	defb 007h,055h,080h	; 4a79
	defb 003h,0ceh,000h	; 4a7c
	defb 00fh,0a4h,080h	; 4a7f
	defb 007h,08bh,000h	; 4a82
	defb 006h,040h,000h	; 4a85
	defb 001h,0f0h,000h	; 4a88
	defb 002h,0f8h,000h	; 4a8b
	defb 006h,030h,000h	; 4a8e
	defb 0c7h,052h,000h	; 4a91
	defb 0efh,035h,000h	; 4a94
	defb 06eh,067h,000h	; 4a97
	defb 07ch,0a3h,000h	; 4a9a
	defb 038h,073h,000h	; 4a9d
	defb 002h,0f2h,000h	; 4aa0
	defb 003h,0f3h,0c0h	; 4aa3
	defb 003h,0f9h,080h	; 4aa6
	defb 006h,0f8h,000h	; 4aa9
	defb 005h,035h,080h	; 4aac
	defb 006h,01bh,0c0h	; 4aaf
	defb 002h,04fh,000h	; 4ab2
	defb 000h,0ach,000h	; 4ab5
	defb 009h,0f0h,000h	; 4ab8
	defb 015h,0f1h,080h	; 4abb
	defb 03ch,0f3h,0c0h	; 4abe
	defb 038h,0e7h,0c0h	; 4ac1
	defb 03ch,07eh,0e0h	; 4ac4
	defb 01eh,07ch,060h	; 4ac7
	defb 00eh,030h,020h	; 4aca
	defb 007h,000h,000h	; 4acd
	defb 003h,000h,000h	; 4ad0
	defb 003h,080h,000h	; 4ad3
	defb 00fh,080h,000h	; 4ad6
	defb 01eh,000h,000h	; 4ad9
	defb 000h,000h,000h	; 4adc
	defb 028h	; 4adf
	defb 0ffh,0ffh,0ffh	; 4ae0
	defb 0feh,0deh,0ffh	; 4ae3
	defb 0f8h,008h,07fh	; 4ae6
	defb 0f0h,000h,07fh	; 4ae9
	defb 0f8h,000h,03fh	; 4aec
	defb 0f0h,000h,07fh	; 4aef
	defb 0f0h,000h,03fh	; 4af2
	defb 0f0h,000h,07fh	; 4af5
	defb 0e0h,000h,03fh	; 4af8
	defb 0f0h,000h,07fh	; 4afb
	defb 0f0h,004h,0ffh	; 4afe
	defb 0f8h,007h,0ffh	; 4b01
	defb 0f8h,003h,0ffh	; 4b04
	defb 030h,001h,0ffh	; 4b07
	defb 010h,000h,0ffh	; 4b0a
	defb 000h,000h,07fh	; 4b0d
	defb 000h,000h,07fh	; 4b10
	defb 000h,000h,07fh	; 4b13
	defb 080h,000h,07fh	; 4b16
	defb 0c0h,000h,03fh	; 4b19
	defb 0f8h,000h,01fh	; 4b1c
	defb 0f8h,000h,03fh	; 4b1f
	defb 0f0h,000h,03fh	; 4b22
	defb 0f0h,000h,03fh	; 4b25
	defb 0f0h,000h,01fh	; 4b28
	defb 0f8h,000h,03fh	; 4b2b
	defb 0f0h,000h,0ffh	; 4b2e
	defb 0e0h,002h,07fh	; 4b31
	defb 0c0h,004h,03fh	; 4b34
	defb 080h,000h,01fh	; 4b37
	defb 082h,000h,01fh	; 4b3a
	defb 081h,000h,00fh	; 4b3d
	defb 0c0h,001h,00fh	; 4b40
	defb 0e0h,083h,08fh	; 4b43
	defb 0f0h,04fh,0dfh	; 4b46
	defb 0f8h,07fh,0ffh	; 4b49
	defb 0f0h,03fh,0ffh	; 4b4c
	defb 0e0h,03fh,0ffh	; 4b4f
	defb 0c0h,07fh,0ffh	; 4b52
	defb 0e1h,0ffh,0ffh	; 4b55

; ----------------------------------------------------------------------
; DATOS hundra_12: Hundra 12, a la izquierda: dibujos 8, 9 de la tabla
;   0x4b58..0x4c4a  (242 bytes)
DATA_hundra_12:
	defb 028h	; 4b58
	defb 000h,000h,000h	; 4b59
	defb 002h,0c8h,000h	; 4b5c
	defb 005h,096h,000h	; 4b5f
	defb 002h,0bch,000h	; 4b62
	defb 007h,0d2h,080h	; 4b65
	defb 001h,0f5h,000h	; 4b68
	defb 007h,0dbh,080h	; 4b6b
	defb 007h,0afh,000h	; 4b6e
	defb 003h,015h,040h	; 4b71
	defb 000h,043h,0a0h	; 4b74
	defb 001h,0f0h,0c0h	; 4b77
	defb 003h,0fch,000h	; 4b7a
	defb 004h,0ech,000h	; 4b7d
	defb 00dh,076h,000h	; 4b80
	defb 01bh,0b6h,000h	; 4b83
	defb 01bh,0ach,000h	; 4b86
	defb 06bh,028h,000h	; 4b89
	defb 077h,060h,000h	; 4b8c
	defb 03fh,030h,000h	; 4b8f
	defb 00eh,070h,000h	; 4b92
	defb 000h,0b8h,000h	; 4b95
	defb 005h,0f8h,000h	; 4b98
	defb 00fh,0f8h,000h	; 4b9b
	defb 00eh,06ch,000h	; 4b9e
	defb 004h,039h,080h	; 4ba1
	defb 001h,09fh,080h	; 4ba4
	defb 003h,0c4h,000h	; 4ba7
	defb 003h,0c0h,000h	; 4baa
	defb 007h,080h,000h	; 4bad
	defb 007h,053h,000h	; 4bb0
	defb 007h,0bfh,080h	; 4bb3
	defb 007h,0ffh,080h	; 4bb6
	defb 003h,083h,0c0h	; 4bb9
	defb 000h,011h,0c0h	; 4bbc
	defb 000h,028h,0c0h	; 4bbf
	defb 000h,038h,080h	; 4bc2
	defb 000h,01ch,000h	; 4bc5
	defb 000h,01eh,000h	; 4bc8
	defb 000h,03eh,000h	; 4bcb
	defb 000h,0f8h,000h	; 4bce
	defb 028h	; 4bd1
	defb 0fdh,037h,0ffh	; 4bd2
	defb 0f8h,001h,0ffh	; 4bd5
	defb 0f0h,000h,0ffh	; 4bd8
	defb 0f0h,000h,07fh	; 4bdb
	defb 0f0h,000h,03fh	; 4bde
	defb 0f0h,000h,07fh	; 4be1
	defb 0f0h,000h,03fh	; 4be4
	defb 0f0h,000h,03fh	; 4be7
	defb 0f8h,000h,01fh	; 4bea
	defb 0fch,000h,00fh	; 4bed
	defb 0f8h,000h,01fh	; 4bf0
	defb 0f8h,001h,03fh	; 4bf3
	defb 0f0h,001h,0ffh	; 4bf6
	defb 0e0h,000h,0ffh	; 4bf9
	defb 0c0h,000h,0ffh	; 4bfc
	defb 080h,001h,0ffh	; 4bff
	defb 000h,003h,0ffh	; 4c02
	defb 000h,007h,0ffh	; 4c05
	defb 080h,007h,0ffh	; 4c08
	defb 0c0h,007h,0ffh	; 4c0b
	defb 0f0h,003h,0ffh	; 4c0e
	defb 0f0h,003h,0ffh	; 4c11
	defb 0e0h,003h,0ffh	; 4c14
	defb 0e0h,000h,07fh	; 4c17
	defb 0f0h,000h,03fh	; 4c1a
	defb 0f8h,000h,03fh	; 4c1d
	defb 0f8h,000h,07fh	; 4c20
	defb 0f8h,01bh,0ffh	; 4c23
	defb 0f0h,00ch,0ffh	; 4c26
	defb 0f0h,000h,07fh	; 4c29
	defb 0f0h,000h,03fh	; 4c2c
	defb 0f0h,000h,03fh	; 4c2f
	defb 0f8h,000h,01fh	; 4c32
	defb 0fch,000h,01fh	; 4c35
	defb 0ffh,082h,01fh	; 4c38
	defb 0ffh,082h,03fh	; 4c3b
	defb 0ffh,0c1h,03fh	; 4c3e
	defb 0ffh,0c0h,0ffh	; 4c41
	defb 0ffh,000h,0ffh	; 4c44
	defb 0feh,001h,0ffh	; 4c47

; ----------------------------------------------------------------------
; DATOS hundra_13: Hundra 13, a la izquierda: dibujos 10, 11 de la tabla
;   0x4c4a..0x4d3c  (242 bytes)
DATA_hundra_13:
	defb 028h	; 4c4a
	defb 000h,000h,000h	; 4c4b
	defb 002h,0cah,000h	; 4c4e
	defb 00dh,0ach,000h	; 4c51
	defb 00ah,09ah,080h	; 4c54
	defb 007h,0f5h,0c0h	; 4c57
	defb 002h,0d3h,000h	; 4c5a
	defb 007h,0cbh,000h	; 4c5d
	defb 007h,0d6h,0a0h	; 4c60
	defb 003h,083h,0c0h	; 4c63
	defb 000h,040h,080h	; 4c66
	defb 001h,078h,000h	; 4c69
	defb 003h,0fch,000h	; 4c6c
	defb 007h,0feh,000h	; 4c6f
	defb 009h,0dfh,000h	; 4c72
	defb 01ch,047h,000h	; 4c75
	defb 01fh,063h,080h	; 4c78
	defb 00dh,0cbh,080h	; 4c7b
	defb 020h,019h,080h	; 4c7e
	defb 063h,001h,080h	; 4c81
	defb 057h,0bbh,080h	; 4c84
	defb 003h,09fh,000h	; 4c87
	defb 003h,07eh,000h	; 4c8a
	defb 001h,038h,000h	; 4c8d
	defb 002h,080h,000h	; 4c90
	defb 019h,0d9h,080h	; 4c93
	defb 03ch,07fh,080h	; 4c96
	defb 07eh,006h,000h	; 4c99
	defb 070h,028h,000h	; 4c9c
	defb 03ch,014h,000h	; 4c9f
	defb 01eh,03ch,000h	; 4ca2
	defb 00eh,03ch,000h	; 4ca5
	defb 00eh,03eh,000h	; 4ca8
	defb 006h,013h,000h	; 4cab
	defb 007h,007h,080h	; 4cae
	defb 00fh,003h,0e0h	; 4cb1
	defb 01eh,000h,0e0h	; 4cb4
	defb 038h,000h,060h	; 4cb7
	defb 000h,001h,0e0h	; 4cba
	defb 000h,003h,0c0h	; 4cbd
	defb 000h,000h,000h	; 4cc0
	defb 028h	; 4cc3
	defb 0fdh,035h,0ffh	; 4cc4
	defb 0f0h,000h,0ffh	; 4cc7
	defb 0e0h,000h,07fh	; 4cca
	defb 0e0h,000h,03fh	; 4ccd
	defb 0f0h,000h,01fh	; 4cd0
	defb 0f0h,000h,03fh	; 4cd3
	defb 0f0h,000h,05fh	; 4cd6
	defb 0f0h,000h,00fh	; 4cd9
	defb 0f8h,008h,01fh	; 4cdc
	defb 0fch,004h,03fh	; 4cdf
	defb 0f8h,003h,07fh	; 4ce2
	defb 0f8h,001h,0ffh	; 4ce5
	defb 0f0h,000h,0ffh	; 4ce8
	defb 0e0h,000h,07fh	; 4ceb
	defb 0c0h,000h,07fh	; 4cee
	defb 0c0h,000h,03fh	; 4cf1
	defb 0c0h,000h,03fh	; 4cf4
	defb 080h,000h,03fh	; 4cf7
	defb 000h,000h,03fh	; 4cfa
	defb 000h,000h,03fh	; 4cfd
	defb 080h,000h,07fh	; 4d00
	defb 0f8h,000h,0ffh	; 4d03
	defb 0f8h,001h,0ffh	; 4d06
	defb 0e0h,006h,07fh	; 4d09
	defb 0c0h,000h,03fh	; 4d0c
	defb 080h,000h,03fh	; 4d0f
	defb 000h,000h,07fh	; 4d12
	defb 001h,001h,0ffh	; 4d15
	defb 081h,081h,0ffh	; 4d18
	defb 0c0h,083h,0ffh	; 4d1b
	defb 0e0h,081h,0ffh	; 4d1e
	defb 0e0h,080h,0ffh	; 4d21
	defb 0f0h,0c0h,07fh	; 4d24
	defb 0f0h,060h,01fh	; 4d27
	defb 0e0h,078h,00fh	; 4d2a
	defb 0c0h,0fch,00fh	; 4d2d
	defb 081h,0feh,00fh	; 4d30
	defb 0c7h,0fch,00fh	; 4d33
	defb 0ffh,0f8h,01fh	; 4d36
	defb 0ffh,0fch,03fh	; 4d39

; ----------------------------------------------------------------------
; DATOS hundra_14: Hundra 14, a la izquierda: dibujos 12 de la tabla
;   0x4d3c..0x4e2e  (242 bytes)
DATA_hundra_14:
	defb 005h	; 4d3c
	defb 000h,000h,000h	; 4d3d
	defb 005h,080h,000h	; 4d40
	defb 01bh,0e0h,000h	; 4d43
	defb 015h,050h,000h	; 4d46
	defb 00fh,030h,000h	; 4d49
	defb 005h,0e8h,000h	; 4d4c
	defb 00fh,0b0h,000h	; 4d4f
	defb 00fh,09ch,000h	; 4d52
	defb 007h,02ch,000h	; 4d55
	defb 000h,096h,000h	; 4d58
	defb 002h,0e5h,000h	; 4d5b
	defb 007h,0fah,000h	; 4d5e
	defb 00fh,0f9h,000h	; 4d61
	defb 012h,0fch,000h	; 4d64
	defb 03ch,0dch,000h	; 4d67
	defb 03bh,04eh,000h	; 4d6a
	defb 019h,0aeh,000h	; 4d6d
	defb 000h,00eh,000h	; 4d70
	defb 00fh,02eh,000h	; 4d73
	defb 007h,0cch,000h	; 4d76
	defb 012h,0dch,000h	; 4d79
	defb 025h,0dch,000h	; 4d7c
	defb 077h,0b8h,000h	; 4d7f
	defb 06dh,0b8h,000h	; 4d82
	defb 00ch,040h,000h	; 4d85
	defb 009h,0b0h,000h	; 4d88
	defb 003h,0d8h,000h	; 4d8b
	defb 007h,0d8h,000h	; 4d8e
	defb 007h,088h,000h	; 4d91
	defb 00fh,000h,000h	; 4d94
	defb 00eh,080h,000h	; 4d97
	defb 007h,040h,000h	; 4d9a
	defb 007h,060h,000h	; 4d9d
	defb 003h,0a0h,000h	; 4da0
	defb 003h,0b0h,000h	; 4da3
	defb 001h,0b0h,000h	; 4da6
	defb 001h,0d8h,000h	; 4da9
	defb 007h,0d8h,000h	; 4dac
	defb 00fh,0b0h,000h	; 4daf
	defb 000h,000h,000h	; 4db2
	defb 005h	; 4db5
	defb 0f8h,07fh,0ffh	; 4db6
	defb 0e0h,01fh,0ffh	; 4db9
	defb 0c0h,00fh,0ffh	; 4dbc
	defb 0c0h,007h,0ffh	; 4dbf
	defb 0e0h,007h,0ffh	; 4dc2
	defb 0e0h,003h,0ffh	; 4dc5
	defb 0e0h,003h,0ffh	; 4dc8
	defb 0e0h,001h,0ffh	; 4dcb
	defb 0f0h,000h,0ffh	; 4dce
	defb 0f8h,000h,07fh	; 4dd1
	defb 0f8h,000h,07fh	; 4dd4
	defb 0f0h,000h,07fh	; 4dd7
	defb 0e0h,000h,07fh	; 4dda
	defb 0c0h,000h,07fh	; 4ddd
	defb 080h,001h,0ffh	; 4de0
	defb 080h,000h,0ffh	; 4de3
	defb 080h,000h,0ffh	; 4de6
	defb 0c0h,000h,0ffh	; 4de9
	defb 0e0h,000h,0ffh	; 4dec
	defb 0c0h,001h,0ffh	; 4def
	defb 0c0h,001h,0ffh	; 4df2
	defb 080h,001h,0ffh	; 4df5
	defb 000h,003h,0ffh	; 4df8
	defb 000h,003h,0ffh	; 4dfb
	defb 080h,003h,0ffh	; 4dfe
	defb 0e0h,003h,0ffh	; 4e01
	defb 0e0h,003h,0ffh	; 4e04
	defb 0e0h,003h,0ffh	; 4e07
	defb 0f0h,003h,0ffh	; 4e0a
	defb 0e0h,033h,0ffh	; 4e0d
	defb 0e0h,03fh,0ffh	; 4e10
	defb 0f0h,01fh,0ffh	; 4e13
	defb 0f0h,00fh,0ffh	; 4e16
	defb 0f8h,00fh,0ffh	; 4e19
	defb 0f8h,007h,0ffh	; 4e1c
	defb 0fch,007h,0ffh	; 4e1f
	defb 0f8h,003h,0ffh	; 4e22
	defb 0f0h,003h,0ffh	; 4e25
	defb 0e0h,007h,0ffh	; 4e28
	defb 0f0h,00fh,0ffh	; 4e2b

; ----------------------------------------------------------------------
; DATOS hundra_15: Hundra 15, a la izquierda: dibujos 13 de la tabla
;   0x4e2e..0x4f20  (242 bytes)
DATA_hundra_15:
	defb 005h	; 4e2e
	defb 000h,000h,000h	; 4e2f
	defb 00dh,040h,000h	; 4e32
	defb 01fh,080h,000h	; 4e35
	defb 02bh,060h,000h	; 4e38
	defb 019h,0c0h,000h	; 4e3b
	defb 00fh,070h,000h	; 4e3e
	defb 03eh,0e0h,000h	; 4e41
	defb 01eh,074h,000h	; 4e44
	defb 00ch,098h,000h	; 4e47
	defb 001h,06ch,000h	; 4e4a
	defb 005h,0cah,000h	; 4e4d
	defb 00fh,0f4h,000h	; 4e50
	defb 01fh,0f2h,000h	; 4e53
	defb 025h,0f8h,000h	; 4e56
	defb 079h,0b8h,000h	; 4e59
	defb 076h,09ch,000h	; 4e5c
	defb 033h,05ch,000h	; 4e5f
	defb 000h,01ch,000h	; 4e62
	defb 01eh,058h,000h	; 4e65
	defb 00fh,0b8h,000h	; 4e68
	defb 005h,070h,000h	; 4e6b
	defb 02bh,070h,000h	; 4e6e
	defb 06eh,0e0h,000h	; 4e71
	defb 05ah,0e0h,000h	; 4e74
	defb 018h,000h,000h	; 4e77
	defb 013h,060h,000h	; 4e7a
	defb 007h,0b0h,000h	; 4e7d
	defb 00fh,0b0h,000h	; 4e80
	defb 00fh,010h,000h	; 4e83
	defb 01eh,000h,000h	; 4e86
	defb 01dh,000h,000h	; 4e89
	defb 00eh,080h,000h	; 4e8c
	defb 00eh,0c0h,000h	; 4e8f
	defb 007h,040h,000h	; 4e92
	defb 007h,060h,000h	; 4e95
	defb 003h,060h,000h	; 4e98
	defb 003h,0b0h,000h	; 4e9b
	defb 00fh,0b0h,000h	; 4e9e
	defb 01fh,060h,000h	; 4ea1
	defb 000h,000h,000h	; 4ea4
	defb 005h	; 4ea7
	defb 0e0h,03fh,0ffh	; 4ea8
	defb 0c0h,01fh,0ffh	; 4eab
	defb 0c0h,00fh,0ffh	; 4eae
	defb 080h,00fh,0ffh	; 4eb1
	defb 080h,00fh,0ffh	; 4eb4
	defb 080h,007h,0ffh	; 4eb7
	defb 080h,003h,0ffh	; 4eba
	defb 0c0h,001h,0ffh	; 4ebd
	defb 0e0h,001h,0ffh	; 4ec0
	defb 0f0h,000h,0ffh	; 4ec3
	defb 0f0h,000h,0ffh	; 4ec6
	defb 0e0h,000h,0ffh	; 4ec9
	defb 0c0h,000h,0ffh	; 4ecc
	defb 080h,001h,0ffh	; 4ecf
	defb 000h,001h,0ffh	; 4ed2
	defb 000h,001h,0ffh	; 4ed5
	defb 080h,001h,0ffh	; 4ed8
	defb 0c0h,001h,0ffh	; 4edb
	defb 0c0h,003h,0ffh	; 4ede
	defb 0c0h,003h,0ffh	; 4ee1
	defb 0c0h,007h,0ffh	; 4ee4
	defb 080h,007h,0ffh	; 4ee7
	defb 000h,00fh,0ffh	; 4eea
	defb 000h,00fh,0ffh	; 4eed
	defb 080h,01fh,0ffh	; 4ef0
	defb 0c0h,00fh,0ffh	; 4ef3
	defb 0c0h,007h,0ffh	; 4ef6
	defb 0e0h,007h,0ffh	; 4ef9
	defb 0e0h,007h,0ffh	; 4efc
	defb 0c0h,0efh,0ffh	; 4eff
	defb 0c0h,07fh,0ffh	; 4f02
	defb 0e0h,03fh,0ffh	; 4f05
	defb 0e0h,01fh,0ffh	; 4f08
	defb 0f0h,01fh,0ffh	; 4f0b
	defb 0f0h,00fh,0ffh	; 4f0e
	defb 0f8h,00fh,0ffh	; 4f11
	defb 0f0h,007h,0ffh	; 4f14
	defb 0e0h,007h,0ffh	; 4f17
	defb 0c0h,00fh,0ffh	; 4f1a
	defb 0e0h,01fh,0ffh	; 4f1d

; ----------------------------------------------------------------------
; DATOS hundra_16: Hundra 16, a la derecha: dibujos 14, 15, 16, 17 de la tabla
;   0x4f20..0x5012  (242 bytes)
DATA_hundra_16:
	defb 028h	; 4f20
	defb 000h,000h,000h	; 4f21
	defb 000h,000h,000h	; 4f24
	defb 002h,040h,000h	; 4f27
	defb 0d9h,06eh,000h	; 4f2a
	defb 063h,0d6h,0c0h	; 4f2d
	defb 0adh,065h,040h	; 4f30
	defb 0deh,0bfh,080h	; 4f33
	defb 01eh,02dh,000h	; 4f36
	defb 00dh,0cfh,080h	; 4f39
	defb 00ch,0afh,080h	; 4f3c
	defb 00eh,007h,000h	; 4f3f
	defb 00eh,018h,000h	; 4f42
	defb 00eh,0fbh,000h	; 4f45
	defb 007h,0ffh,080h	; 4f48
	defb 003h,09eh,040h	; 4f4b
	defb 000h,0d8h,0e0h	; 4f4e
	defb 000h,00bh,0e0h	; 4f51
	defb 000h,006h,0c0h	; 4f54
	defb 000h,020h,000h	; 4f57
	defb 000h,013h,0a0h	; 4f5a
	defb 000h,03fh,030h	; 4f5d
	defb 000h,07ch,070h	; 4f60
	defb 000h,075h,000h	; 4f63
	defb 000h,07fh,080h	; 4f66
	defb 000h,03dh,0c0h	; 4f69
	defb 000h,03eh,000h	; 4f6c
	defb 000h,01eh,040h	; 4f6f
	defb 000h,07dh,020h	; 4f72
	defb 000h,022h,070h	; 4f75
	defb 000h,00fh,0b0h	; 4f78
	defb 000h,067h,0b0h	; 4f7b
	defb 000h,0f3h,0a0h	; 4f7e
	defb 000h,0e1h,080h	; 4f81
	defb 001h,0cbh,080h	; 4f84
	defb 001h,03fh,000h	; 4f87
	defb 000h,0fch,000h	; 4f8a
	defb 001h,0f0h,000h	; 4f8d
	defb 001h,0c0h,000h	; 4f90
	defb 000h,0e0h,000h	; 4f93
	defb 000h,078h,000h	; 4f96
	defb 028h	; 4f99
	defb 0ffh,0ffh,0ffh	; 4f9a
	defb 0fdh,0bfh,0ffh	; 4f9d
	defb 000h,001h,0ffh	; 4fa0
	defb 000h,000h,03fh	; 4fa3
	defb 000h,000h,01fh	; 4fa6
	defb 000h,000h,01fh	; 4fa9
	defb 000h,000h,03fh	; 4fac
	defb 000h,000h,03fh	; 4faf
	defb 0e0h,000h,03fh	; 4fb2
	defb 0e0h,000h,03fh	; 4fb5
	defb 0e0h,000h,07fh	; 4fb8
	defb 0e0h,000h,07fh	; 4fbb
	defb 0e0h,000h,07fh	; 4fbe
	defb 0f0h,000h,03fh	; 4fc1
	defb 0f8h,000h,01fh	; 4fc4
	defb 0fch,000h,00fh	; 4fc7
	defb 0ffh,000h,00fh	; 4fca
	defb 0ffh,080h,01fh	; 4fcd
	defb 0ffh,080h,01fh	; 4fd0
	defb 0ffh,080h,00fh	; 4fd3
	defb 0ffh,080h,00fh	; 4fd6
	defb 0ffh,000h,00fh	; 4fd9
	defb 0ffh,000h,00fh	; 4fdc
	defb 0ffh,000h,03fh	; 4fdf
	defb 0ffh,080h,01fh	; 4fe2
	defb 0ffh,080h,01fh	; 4fe5
	defb 0ffh,000h,01fh	; 4fe8
	defb 0ffh,000h,00fh	; 4feb
	defb 0ffh,080h,00fh	; 4fee
	defb 0ffh,080h,00fh	; 4ff1
	defb 0ffh,000h,00fh	; 4ff4
	defb 0feh,000h,00fh	; 4ff7
	defb 0feh,000h,01fh	; 4ffa
	defb 0fch,000h,03fh	; 4ffd
	defb 0fch,000h,07fh	; 5000
	defb 0fch,000h,0ffh	; 5003
	defb 0fch,003h,0ffh	; 5006
	defb 0fch,00fh,0ffh	; 5009
	defb 0feh,007h,0ffh	; 500c
	defb 0ffh,003h,0ffh	; 500f

; ----------------------------------------------------------------------
; DATOS hundra_17: Hundra 17, a la derecha: dibujos 18, 19, 20, 21 de la tabla
;   0x5012..0x5104  (242 bytes)
DATA_hundra_17:
	defb 028h	; 5012
	defb 000h,000h,000h	; 5013
	defb 002h,000h,000h	; 5016
	defb 001h,0b0h,000h	; 5019
	defb 04ah,0dch,000h	; 501c
	defb 027h,0ach,000h	; 501f
	defb 01ah,0cah,000h	; 5022
	defb 029h,07eh,000h	; 5025
	defb 016h,05ch,000h	; 5028
	defb 003h,09fh,000h	; 502b
	defb 00dh,05eh,020h	; 502e
	defb 000h,02ch,030h	; 5031
	defb 000h,070h,070h	; 5034
	defb 000h,0cch,0e0h	; 5037
	defb 001h,0f9h,0e0h	; 503a
	defb 001h,0feh,0c0h	; 503d
	defb 001h,0ffh,080h	; 5040
	defb 000h,0e0h,000h	; 5043
	defb 002h,01bh,000h	; 5046
	defb 002h,080h,000h	; 5049
	defb 006h,04eh,000h	; 504c
	defb 004h,0fch,000h	; 504f
	defb 009h,0f0h,000h	; 5052
	defb 00dh,0d4h,000h	; 5055
	defb 001h,0feh,000h	; 5058
	defb 000h,0ffh,000h	; 505b
	defb 000h,0f8h,000h	; 505e
	defb 000h,069h,000h	; 5061
	defb 019h,0f3h,080h	; 5064
	defb 03ch,083h,0c0h	; 5067
	defb 03eh,021h,0e0h	; 506a
	defb 077h,051h,0e0h	; 506d
	defb 063h,0f2h,0c0h	; 5070
	defb 040h,0e3h,080h	; 5073
	defb 000h,007h,000h	; 5076
	defb 000h,00eh,000h	; 5079
	defb 000h,01ch,000h	; 507c
	defb 000h,01eh,000h	; 507f
	defb 000h,00fh,000h	; 5082
	defb 000h,003h,080h	; 5085
	defb 000h,000h,000h	; 5088
	defb 028h	; 508b
	defb 0fdh,0ffh,0ffh	; 508c
	defb 0f8h,00fh,0ffh	; 508f
	defb 0b0h,003h,0ffh	; 5092
	defb 000h,001h,0ffh	; 5095
	defb 080h,001h,0ffh	; 5098
	defb 080h,000h,0ffh	; 509b
	defb 080h,000h,0ffh	; 509e
	defb 0c0h,000h,0ffh	; 50a1
	defb 0e0h,000h,04fh	; 50a4
	defb 0e0h,000h,00fh	; 50a7
	defb 0f0h,000h,00fh	; 50aa
	defb 0ffh,000h,00fh	; 50ad
	defb 0feh,000h,00fh	; 50b0
	defb 0fch,000h,00fh	; 50b3
	defb 0fch,000h,01fh	; 50b6
	defb 0fch,000h,03fh	; 50b9
	defb 0fch,000h,07fh	; 50bc
	defb 0f8h,000h,07fh	; 50bf
	defb 0f8h,000h,0ffh	; 50c2
	defb 0f0h,000h,0ffh	; 50c5
	defb 0f0h,001h,0ffh	; 50c8
	defb 0e0h,001h,0ffh	; 50cb
	defb 0e0h,001h,0ffh	; 50ce
	defb 0f0h,000h,0ffh	; 50d1
	defb 0feh,000h,07fh	; 50d4
	defb 0feh,000h,07fh	; 50d7
	defb 0e6h,000h,07fh	; 50da
	defb 0c0h,000h,03fh	; 50dd
	defb 080h,000h,01fh	; 50e0
	defb 080h,000h,00fh	; 50e3
	defb 000h,000h,00fh	; 50e6
	defb 008h,000h,01fh	; 50e9
	defb 01ch,008h,03fh	; 50ec
	defb 0bfh,010h,07fh	; 50ef
	defb 0ffh,0e0h,0ffh	; 50f2
	defb 0ffh,0c1h,0ffh	; 50f5
	defb 0ffh,0c0h,0ffh	; 50f8
	defb 0ffh,0e0h,07fh	; 50fb
	defb 0ffh,0f0h,03fh	; 50fe
	defb 0ffh,0fch,07fh	; 5101

; ----------------------------------------------------------------------
; DATOS hundra_18: Hundra 18, a la izquierda: dibujos 18, 19, 20, 21 de la
;   tabla
;   0x5104..0x51f6  (242 bytes)
DATA_hundra_18:
	defb 028h	; 5104
	defb 000h,000h,000h	; 5105
	defb 000h,004h,000h	; 5108
	defb 000h,0d8h,000h	; 510b
	defb 003h,0b5h,020h	; 510e
	defb 003h,05eh,040h	; 5111
	defb 005h,035h,080h	; 5114
	defb 007h,0e9h,040h	; 5117
	defb 003h,0a6h,080h	; 511a
	defb 00fh,09ch,000h	; 511d
	defb 047h,0abh,000h	; 5120
	defb 0c3h,040h,000h	; 5123
	defb 0e0h,0e0h,000h	; 5126
	defb 073h,030h,000h	; 5129
	defb 079h,0f8h,000h	; 512c
	defb 037h,0f8h,000h	; 512f
	defb 01fh,0f8h,000h	; 5132
	defb 000h,070h,000h	; 5135
	defb 00dh,084h,000h	; 5138
	defb 000h,014h,000h	; 513b
	defb 007h,026h,000h	; 513e
	defb 003h,0f2h,000h	; 5141
	defb 000h,0f9h,000h	; 5144
	defb 002h,0bbh,000h	; 5147
	defb 007h,0f8h,000h	; 514a
	defb 00fh,0f0h,000h	; 514d
	defb 001h,0f0h,000h	; 5150
	defb 009h,060h,000h	; 5153
	defb 01ch,0f9h,080h	; 5156
	defb 03ch,013h,0c0h	; 5159
	defb 078h,047h,0c0h	; 515c
	defb 078h,0aeh,0e0h	; 515f
	defb 034h,0fch,060h	; 5162
	defb 01ch,070h,020h	; 5165
	defb 00eh,000h,000h	; 5168
	defb 007h,000h,000h	; 516b
	defb 003h,080h,000h	; 516e
	defb 007h,080h,000h	; 5171
	defb 00fh,000h,000h	; 5174
	defb 01ch,000h,000h	; 5177
	defb 000h,000h,000h	; 517a
	defb 028h	; 517d
	defb 0ffh,0fbh,0ffh	; 517e
	defb 0ffh,001h,0ffh	; 5181
	defb 0fch,000h,0dfh	; 5184
	defb 0f8h,000h,00fh	; 5187
	defb 0f8h,000h,01fh	; 518a
	defb 0f0h,000h,01fh	; 518d
	defb 0f0h,000h,01fh	; 5190
	defb 0f0h,000h,03fh	; 5193
	defb 020h,000h,07fh	; 5196
	defb 000h,000h,07fh	; 5199
	defb 000h,000h,0ffh	; 519c
	defb 000h,00fh,0ffh	; 519f
	defb 000h,007h,0ffh	; 51a2
	defb 000h,003h,0ffh	; 51a5
	defb 080h,003h,0ffh	; 51a8
	defb 0c0h,003h,0ffh	; 51ab
	defb 0e0h,003h,0ffh	; 51ae
	defb 0e0h,001h,0ffh	; 51b1
	defb 0f0h,001h,0ffh	; 51b4
	defb 0f0h,000h,0ffh	; 51b7
	defb 0f8h,000h,0ffh	; 51ba
	defb 0f8h,000h,07fh	; 51bd
	defb 0f8h,000h,07fh	; 51c0
	defb 0f0h,000h,0ffh	; 51c3
	defb 0e0h,007h,0ffh	; 51c6
	defb 0e0h,007h,0ffh	; 51c9
	defb 0e0h,006h,07fh	; 51cc
	defb 0c0h,000h,03fh	; 51cf
	defb 080h,000h,01fh	; 51d2
	defb 000h,000h,01fh	; 51d5
	defb 000h,000h,00fh	; 51d8
	defb 080h,001h,00fh	; 51db
	defb 0c1h,003h,08fh	; 51de
	defb 0e0h,08fh,0dfh	; 51e1
	defb 0f0h,07fh,0ffh	; 51e4
	defb 0f8h,03fh,0ffh	; 51e7
	defb 0f0h,03fh,0ffh	; 51ea
	defb 0e0h,07fh,0ffh	; 51ed
	defb 0c0h,0ffh,0ffh	; 51f0
	defb 0e3h,0ffh,0ffh	; 51f3

; ----------------------------------------------------------------------
; DATOS hundra_19: Hundra 19, a la izquierda: dibujos 14, 15, 16, 17 de la
;   tabla
;   0x51f6..0x52e8  (242 bytes)
DATA_hundra_19:
	defb 028h	; 51f6
	defb 000h,000h,000h	; 51f7
	defb 000h,000h,000h	; 51fa
	defb 000h,024h,000h	; 51fd
	defb 007h,069h,0b0h	; 5200
	defb 036h,0bch,060h	; 5203
	defb 02ah,06bh,050h	; 5206
	defb 01fh,0d7h,0b0h	; 5209
	defb 00bh,047h,080h	; 520c
	defb 01fh,03bh,000h	; 520f
	defb 01fh,053h,000h	; 5212
	defb 00eh,007h,000h	; 5215
	defb 001h,087h,000h	; 5218
	defb 00dh,0f7h,000h	; 521b
	defb 01fh,0feh,000h	; 521e
	defb 027h,09ch,000h	; 5221
	defb 071h,0b0h,000h	; 5224
	defb 07dh,000h,000h	; 5227
	defb 036h,000h,000h	; 522a
	defb 000h,040h,000h	; 522d
	defb 05ch,080h,000h	; 5230
	defb 0cfh,0c0h,000h	; 5233
	defb 0e3h,0e0h,000h	; 5236
	defb 00ah,0e0h,000h	; 5239
	defb 01fh,0e0h,000h	; 523c
	defb 03bh,0c0h,000h	; 523f
	defb 007h,0c0h,000h	; 5242
	defb 027h,080h,000h	; 5245
	defb 04bh,0e0h,000h	; 5248
	defb 0e4h,040h,000h	; 524b
	defb 0dfh,000h,000h	; 524e
	defb 0deh,060h,000h	; 5251
	defb 05ch,0f0h,000h	; 5254
	defb 018h,070h,000h	; 5257
	defb 01dh,038h,000h	; 525a
	defb 00fh,0c8h,000h	; 525d
	defb 003h,0f0h,000h	; 5260
	defb 000h,0f8h,000h	; 5263
	defb 000h,038h,000h	; 5266
	defb 000h,070h,000h	; 5269
	defb 001h,0e0h,000h	; 526c
	defb 028h	; 526f
	defb 0ffh,0ffh,0ffh	; 5270
	defb 0ffh,0dbh,0ffh	; 5273
	defb 0f8h,000h,00fh	; 5276
	defb 0c0h,000h,00fh	; 5279
	defb 080h,000h,00fh	; 527c
	defb 080h,000h,00fh	; 527f
	defb 0c0h,000h,00fh	; 5282
	defb 0c0h,000h,00fh	; 5285
	defb 0c0h,000h,07fh	; 5288
	defb 0c0h,000h,07fh	; 528b
	defb 0e0h,000h,07fh	; 528e
	defb 0e0h,000h,07fh	; 5291
	defb 0e0h,000h,07fh	; 5294
	defb 0c0h,000h,0ffh	; 5297
	defb 080h,001h,0ffh	; 529a
	defb 000h,003h,0ffh	; 529d
	defb 000h,00fh,0ffh	; 52a0
	defb 080h,01fh,0ffh	; 52a3
	defb 080h,01fh,0ffh	; 52a6
	defb 000h,01fh,0ffh	; 52a9
	defb 000h,01fh,0ffh	; 52ac
	defb 000h,00fh,0ffh	; 52af
	defb 000h,00fh,0ffh	; 52b2
	defb 0c0h,00fh,0ffh	; 52b5
	defb 080h,01fh,0ffh	; 52b8
	defb 080h,01fh,0ffh	; 52bb
	defb 080h,00fh,0ffh	; 52be
	defb 000h,00fh,0ffh	; 52c1
	defb 000h,01fh,0ffh	; 52c4
	defb 000h,01fh,0ffh	; 52c7
	defb 000h,00fh,0ffh	; 52ca
	defb 000h,007h,0ffh	; 52cd
	defb 080h,007h,0ffh	; 52d0
	defb 0c0h,003h,0ffh	; 52d3
	defb 0e0h,003h,0ffh	; 52d6
	defb 0f0h,003h,0ffh	; 52d9
	defb 0fch,003h,0ffh	; 52dc
	defb 0ffh,003h,0ffh	; 52df
	defb 0feh,007h,0ffh	; 52e2
	defb 0fch,00fh,0ffh	; 52e5

; ----------------------------------------------------------------------
; DATOS hundra_20: Hundra 20, a la derecha: dibujos 22, 23, 24, 25 de la tabla
;   0x52e8..0x53da  (242 bytes)
DATA_hundra_20:
	defb 028h	; 52e8
	defb 000h,000h,000h	; 52e9
	defb 000h,056h,000h	; 52ec
	defb 000h,03fh,000h	; 52ef
	defb 020h,0dah,080h	; 52f2
	defb 070h,073h,000h	; 52f5
	defb 021h,0deh,000h	; 52f8
	defb 020h,0efh,080h	; 52fb
	defb 005h,0cfh,000h	; 52fe
	defb 063h,066h,000h	; 5301
	defb 072h,0f0h,000h	; 5304
	defb 060h,054h,000h	; 5307
	defb 043h,09eh,000h	; 530a
	defb 027h,0ffh,000h	; 530d
	defb 057h,074h,080h	; 5310
	defb 03eh,033h,0c0h	; 5313
	defb 019h,02dh,0c0h	; 5316
	defb 000h,099h,090h	; 5319
	defb 000h,080h,030h	; 531c
	defb 000h,04fh,030h	; 531f
	defb 000h,07eh,000h	; 5322
	defb 000h,074h,000h	; 5325
	defb 000h,0fah,000h	; 5328
	defb 000h,0eeh,000h	; 532b
	defb 000h,0ebh,000h	; 532e
	defb 000h,043h,000h	; 5331
	defb 000h,0d9h,000h	; 5334
	defb 001h,0bch,000h	; 5337
	defb 001h,0beh,000h	; 533a
	defb 001h,01eh,000h	; 533d
	defb 000h,00fh,000h	; 5340
	defb 000h,017h,000h	; 5343
	defb 000h,02eh,000h	; 5346
	defb 000h,02eh,000h	; 5349
	defb 000h,05ch,000h	; 534c
	defb 000h,0dch,000h	; 534f
	defb 000h,0d8h,000h	; 5352
	defb 001h,0b8h,000h	; 5355
	defb 001h,0beh,000h	; 5358
	defb 000h,0dfh,000h	; 535b
	defb 000h,000h,000h	; 535e
	defb 028h	; 5361
	defb 0ffh,081h,0ffh	; 5362
	defb 0ffh,000h,0ffh	; 5365
	defb 0dfh,000h,07fh	; 5368
	defb 08eh,000h,03fh	; 536b
	defb 004h,000h,03fh	; 536e
	defb 084h,000h,07fh	; 5371
	defb 088h,000h,03fh	; 5374
	defb 084h,000h,07fh	; 5377
	defb 000h,000h,0ffh	; 537a
	defb 000h,001h,0ffh	; 537d
	defb 008h,001h,0ffh	; 5380
	defb 008h,000h,0ffh	; 5383
	defb 000h,000h,07fh	; 5386
	defb 000h,000h,03fh	; 5389
	defb 080h,000h,01fh	; 538c
	defb 0c0h,000h,00fh	; 538f
	defb 0e4h,000h,00fh	; 5392
	defb 0feh,000h,00fh	; 5395
	defb 0ffh,000h,00fh	; 5398
	defb 0ffh,000h,0cfh	; 539b
	defb 0ffh,000h,0ffh	; 539e
	defb 0feh,000h,0ffh	; 53a1
	defb 0feh,000h,0ffh	; 53a4
	defb 0feh,000h,07fh	; 53a7
	defb 0ffh,000h,07fh	; 53aa
	defb 0feh,000h,07fh	; 53ad
	defb 0fch,000h,0ffh	; 53b0
	defb 0fch,000h,0ffh	; 53b3
	defb 0fch,040h,0ffh	; 53b6
	defb 0feh,0c0h,07fh	; 53b9
	defb 0ffh,0c0h,07fh	; 53bc
	defb 0ffh,080h,0ffh	; 53bf
	defb 0ffh,080h,0ffh	; 53c2
	defb 0ffh,001h,0ffh	; 53c5
	defb 0feh,001h,0ffh	; 53c8
	defb 0feh,003h,0ffh	; 53cb
	defb 0fch,001h,0ffh	; 53ce
	defb 0fch,000h,0ffh	; 53d1
	defb 0feh,000h,07fh	; 53d4
	defb 0ffh,000h,0ffh	; 53d7

; ----------------------------------------------------------------------
; DATOS hundra_21: Hundra 21, a la derecha: dibujos 26, 27, 28, 29 de la tabla
;   0x53da..0x54cc  (242 bytes)
DATA_hundra_21:
	defb 028h	; 53da
	defb 000h,000h,000h	; 53db
	defb 000h,000h,000h	; 53de
	defb 000h,000h,000h	; 53e1
	defb 000h,00dh,080h	; 53e4
	defb 000h,05fh,0c0h	; 53e7
	defb 000h,036h,0a0h	; 53ea
	defb 000h,09ch,0c0h	; 53ed
	defb 000h,077h,080h	; 53f0
	defb 000h,03bh,0e0h	; 53f3
	defb 001h,073h,0c0h	; 53f6
	defb 000h,0c9h,090h	; 53f9
	defb 001h,09ch,070h	; 53fc
	defb 000h,041h,030h	; 53ff
	defb 001h,00ch,030h	; 5402
	defb 002h,0afh,070h	; 5405
	defb 005h,03fh,0b0h	; 5408
	defb 006h,033h,0e0h	; 540b
	defb 00eh,058h,0c0h	; 540e
	defb 00ch,036h,020h	; 5411
	defb 00ch,07ch,0c0h	; 5414
	defb 00eh,0feh,000h	; 5417
	defb 004h,0ffh,000h	; 541a
	defb 001h,0fah,000h	; 541d
	defb 001h,0ech,000h	; 5420
	defb 000h,0f4h,000h	; 5423
	defb 000h,0e2h,000h	; 5426
	defb 000h,06ch,000h	; 5429
	defb 000h,0ddh,000h	; 542c
	defb 001h,0aeh,000h	; 542f
	defb 000h,09fh,000h	; 5432
	defb 000h,00fh,080h	; 5435
	defb 000h,017h,080h	; 5438
	defb 000h,02bh,000h	; 543b
	defb 000h,06eh,000h	; 543e
	defb 000h,0dch,000h	; 5441
	defb 000h,0d8h,000h	; 5444
	defb 001h,0b8h,000h	; 5447
	defb 001h,0beh,000h	; 544a
	defb 000h,0dfh,000h	; 544d
	defb 000h,000h,000h	; 5450
	defb 028h	; 5453
	defb 0ffh,0ffh,0ffh	; 5454
	defb 0ffh,0ffh,0ffh	; 5457
	defb 0ffh,0f0h,07fh	; 545a
	defb 0ffh,0a0h,03fh	; 545d
	defb 0ffh,000h,01fh	; 5460
	defb 0ffh,000h,00fh	; 5463
	defb 0feh,000h,00fh	; 5466
	defb 0feh,000h,01fh	; 5469
	defb 0feh,000h,00fh	; 546c
	defb 0fch,000h,00fh	; 546f
	defb 0fch,000h,00fh	; 5472
	defb 0fch,000h,00fh	; 5475
	defb 0fch,000h,00fh	; 5478
	defb 0fch,000h,00fh	; 547b
	defb 0f8h,000h,00fh	; 547e
	defb 0f0h,000h,00fh	; 5481
	defb 0f0h,000h,00fh	; 5484
	defb 0e0h,000h,00fh	; 5487
	defb 0e0h,000h,00fh	; 548a
	defb 0e0h,000h,01fh	; 548d
	defb 0e0h,000h,03fh	; 5490
	defb 0f0h,000h,07fh	; 5493
	defb 0f8h,000h,0ffh	; 5496
	defb 0fch,001h,0ffh	; 5499
	defb 0feh,001h,0ffh	; 549c
	defb 0feh,000h,0ffh	; 549f
	defb 0ffh,000h,0ffh	; 54a2
	defb 0feh,000h,07fh	; 54a5
	defb 0fch,000h,07fh	; 54a8
	defb 0feh,000h,07fh	; 54ab
	defb 0ffh,040h,03fh	; 54ae
	defb 0ffh,0c0h,03fh	; 54b1
	defb 0ffh,080h,07fh	; 54b4
	defb 0ffh,000h,0ffh	; 54b7
	defb 0feh,001h,0ffh	; 54ba
	defb 0feh,003h,0ffh	; 54bd
	defb 0fch,001h,0ffh	; 54c0
	defb 0fch,000h,0ffh	; 54c3
	defb 0feh,000h,07fh	; 54c6
	defb 0ffh,000h,0ffh	; 54c9

; ----------------------------------------------------------------------
; DATOS hundra_22: Hundra 22, a la izquierda: dibujos 22, 23, 24, 25 de la
;   tabla
;   0x54cc..0x55be  (242 bytes)
DATA_hundra_22:
	defb 028h	; 54cc
	defb 000h,000h,000h	; 54cd
	defb 006h,0a0h,000h	; 54d0
	defb 00fh,0c0h,000h	; 54d3
	defb 015h,0b0h,040h	; 54d6
	defb 00ch,0e0h,0e0h	; 54d9
	defb 007h,0b8h,040h	; 54dc
	defb 01fh,070h,040h	; 54df
	defb 00fh,03ah,000h	; 54e2
	defb 006h,06ch,060h	; 54e5
	defb 000h,0f4h,0e0h	; 54e8
	defb 002h,0a0h,060h	; 54eb
	defb 007h,09ch,020h	; 54ee
	defb 00fh,0feh,040h	; 54f1
	defb 012h,0eeh,0a0h	; 54f4
	defb 03ch,0c7h,0c0h	; 54f7
	defb 03bh,049h,080h	; 54fa
	defb 099h,090h,000h	; 54fd
	defb 0c0h,010h,000h	; 5500
	defb 0cfh,020h,000h	; 5503
	defb 007h,0e0h,000h	; 5506
	defb 002h,0e0h,000h	; 5509
	defb 005h,0f0h,000h	; 550c
	defb 007h,070h,000h	; 550f
	defb 00dh,070h,000h	; 5512
	defb 00ch,020h,000h	; 5515
	defb 009h,0b0h,000h	; 5518
	defb 003h,0d8h,000h	; 551b
	defb 007h,0d8h,000h	; 551e
	defb 007h,088h,000h	; 5521
	defb 00fh,000h,000h	; 5524
	defb 00eh,080h,000h	; 5527
	defb 007h,040h,000h	; 552a
	defb 007h,040h,000h	; 552d
	defb 003h,0a0h,000h	; 5530
	defb 003h,0b0h,000h	; 5533
	defb 001h,0b0h,000h	; 5536
	defb 001h,0d8h,000h	; 5539
	defb 007h,0d8h,000h	; 553c
	defb 00fh,0b0h,000h	; 553f
	defb 000h,000h,000h	; 5542
	defb 028h	; 5545
	defb 0f8h,01fh,0ffh	; 5546
	defb 0f0h,00fh,0ffh	; 5549
	defb 0e0h,00fh,0bfh	; 554c
	defb 0c0h,007h,01fh	; 554f
	defb 0c0h,002h,00fh	; 5552
	defb 0e0h,002h,01fh	; 5555
	defb 0c0h,001h,01fh	; 5558
	defb 0e0h,002h,01fh	; 555b
	defb 0f0h,000h,00fh	; 555e
	defb 0f8h,000h,00fh	; 5561
	defb 0f8h,001h,00fh	; 5564
	defb 0f0h,001h,00fh	; 5567
	defb 0e0h,000h,00fh	; 556a
	defb 0c0h,000h,00fh	; 556d
	defb 080h,000h,01fh	; 5570
	defb 000h,000h,03fh	; 5573
	defb 000h,002h,07fh	; 5576
	defb 000h,007h,0ffh	; 5579
	defb 000h,00fh,0ffh	; 557c
	defb 030h,00fh,0ffh	; 557f
	defb 0f0h,00fh,0ffh	; 5582
	defb 0f0h,007h,0ffh	; 5585
	defb 0f0h,007h,0ffh	; 5588
	defb 0e0h,007h,0ffh	; 558b
	defb 0e0h,00fh,0ffh	; 558e
	defb 0e0h,007h,0ffh	; 5591
	defb 0f0h,003h,0ffh	; 5594
	defb 0f0h,003h,0ffh	; 5597
	defb 0f0h,023h,0ffh	; 559a
	defb 0e0h,037h,0ffh	; 559d
	defb 0e0h,03fh,0ffh	; 55a0
	defb 0f0h,01fh,0ffh	; 55a3
	defb 0f0h,01fh,0ffh	; 55a6
	defb 0f8h,00fh,0ffh	; 55a9
	defb 0f8h,007h,0ffh	; 55ac
	defb 0fch,007h,0ffh	; 55af
	defb 0f8h,003h,0ffh	; 55b2
	defb 0f0h,003h,0ffh	; 55b5
	defb 0e0h,007h,0ffh	; 55b8
	defb 0f0h,00fh,0ffh	; 55bb

; ----------------------------------------------------------------------
; DATOS hundra_23: Hundra 23, a la izquierda: dibujos 26, 27, 28, 29 de la
;   tabla
;   0x55be..0x56b0  (242 bytes)
DATA_hundra_23:
	defb 028h	; 55be
	defb 000h,000h,000h	; 55bf
	defb 000h,000h,000h	; 55c2
	defb 000h,000h,000h	; 55c5
	defb 01bh,000h,000h	; 55c8
	defb 03fh,0a0h,000h	; 55cb
	defb 056h,0c0h,000h	; 55ce
	defb 033h,090h,000h	; 55d1
	defb 01eh,0e0h,000h	; 55d4
	defb 07dh,0c0h,000h	; 55d7
	defb 03ch,0e8h,000h	; 55da
	defb 099h,030h,000h	; 55dd
	defb 0e3h,098h,000h	; 55e0
	defb 0c8h,020h,000h	; 55e3
	defb 0c3h,008h,000h	; 55e6
	defb 0efh,054h,000h	; 55e9
	defb 0dfh,0cah,000h	; 55ec
	defb 07ch,0c6h,000h	; 55ef
	defb 031h,0a7h,000h	; 55f2
	defb 046h,0c3h,000h	; 55f5
	defb 033h,0e3h,000h	; 55f8
	defb 007h,0f7h,000h	; 55fb
	defb 00fh,0f2h,000h	; 55fe
	defb 005h,0f8h,000h	; 5601
	defb 003h,078h,000h	; 5604
	defb 002h,0f0h,000h	; 5607
	defb 004h,070h,000h	; 560a
	defb 003h,060h,000h	; 560d
	defb 00bh,0b0h,000h	; 5610
	defb 007h,058h,000h	; 5613
	defb 00fh,090h,000h	; 5616
	defb 01fh,000h,000h	; 5619
	defb 01eh,080h,000h	; 561c
	defb 00dh,040h,000h	; 561f
	defb 007h,060h,000h	; 5622
	defb 003h,0b0h,000h	; 5625
	defb 001h,0b0h,000h	; 5628
	defb 001h,0d8h,000h	; 562b
	defb 007h,0d8h,000h	; 562e
	defb 00fh,0b0h,000h	; 5631
	defb 000h,000h,000h	; 5634
	defb 028h	; 5637
	defb 0ffh,0ffh,0ffh	; 5638
	defb 0ffh,0ffh,0ffh	; 563b
	defb 0e0h,0ffh,0ffh	; 563e
	defb 0c0h,05fh,0ffh	; 5641
	defb 080h,00fh,0ffh	; 5644
	defb 000h,00fh,0ffh	; 5647
	defb 000h,007h,0ffh	; 564a
	defb 080h,007h,0ffh	; 564d
	defb 000h,007h,0ffh	; 5650
	defb 000h,003h,0ffh	; 5653
	defb 000h,003h,0ffh	; 5656
	defb 000h,003h,0ffh	; 5659
	defb 000h,003h,0ffh	; 565c
	defb 000h,003h,0ffh	; 565f
	defb 000h,001h,0ffh	; 5662
	defb 000h,000h,0ffh	; 5665
	defb 000h,000h,0ffh	; 5668
	defb 000h,000h,07fh	; 566b
	defb 000h,000h,07fh	; 566e
	defb 080h,000h,07fh	; 5671
	defb 0c0h,000h,07fh	; 5674
	defb 0e0h,000h,0ffh	; 5677
	defb 0f0h,001h,0ffh	; 567a
	defb 0f8h,003h,0ffh	; 567d
	defb 0f8h,007h,0ffh	; 5680
	defb 0f0h,007h,0ffh	; 5683
	defb 0f0h,00fh,0ffh	; 5686
	defb 0e0h,007h,0ffh	; 5689
	defb 0e0h,003h,0ffh	; 568c
	defb 0e0h,007h,0ffh	; 568f
	defb 0c0h,02fh,0ffh	; 5692
	defb 0c0h,03fh,0ffh	; 5695
	defb 0e0h,01fh,0ffh	; 5698
	defb 0f0h,00fh,0ffh	; 569b
	defb 0f8h,007h,0ffh	; 569e
	defb 0fch,007h,0ffh	; 56a1
	defb 0f8h,003h,0ffh	; 56a4
	defb 0f0h,003h,0ffh	; 56a7
	defb 0e0h,007h,0ffh	; 56aa
	defb 0f0h,00fh,0ffh	; 56ad

; ----------------------------------------------------------------------
; DATOS enemigo_00: tipo 0 a la izquierda, tipo 0 a la derecha. 3 x 16:
;   mascara y dibujo, byte a byte
;   0x56b0..0x5710  (96 bytes)
DATA_enemigo_00:
	defb 0e0h,000h,001h,000h,0ffh,000h	; 56b0
	defb 0c0h,015h,000h,04ah,07fh,000h	; 56b6
	defb 080h,02fh,000h,0fdh,03fh,080h	; 56bc
	defb 000h,05eh,000h,0dfh,03fh,000h	; 56c2
	defb 000h,074h,000h,026h,03fh,080h	; 56c8
	defb 080h,02ah,000h,08bh,07fh,000h	; 56ce
	defb 080h,001h,000h,020h,07fh,000h	; 56d4
	defb 080h,014h,000h,092h,07fh,000h	; 56da
	defb 080h,029h,000h,0a5h,07fh,000h	; 56e0
	defb 080h,015h,000h,0b2h,07fh,000h	; 56e6
	defb 080h,039h,000h,037h,07fh,000h	; 56ec
	defb 0c0h,01ah,000h,026h,0ffh,000h	; 56f2
	defb 0c0h,011h,000h,04ah,0ffh,000h	; 56f8
	defb 0e0h,00ah,001h,024h,0ffh,000h	; 56fe
	defb 0f0h,000h,003h,000h,0ffh,000h	; 5704
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 570a

; ----------------------------------------------------------------------
; DATOS enemigo_01: tipo 0 a la izquierda, tipo 0 a la derecha
;   0x5710..0x5770  (96 bytes)
DATA_enemigo_01:
	defb 0feh,000h,000h,000h,01fh,000h	; 5710
	defb 0fch,001h,000h,054h,007h,0a0h	; 5716
	defb 0f8h,002h,000h,0ffh,003h,0d8h	; 571c
	defb 0f0h,005h,000h,0edh,003h,0f0h	; 5722
	defb 0f0h,007h,000h,042h,003h,068h	; 5728
	defb 0f0h,002h,000h,0a8h,007h,0b0h	; 572e
	defb 0f8h,000h,000h,012h,007h,000h	; 5734
	defb 0f8h,001h,000h,049h,007h,020h	; 573a
	defb 0f8h,002h,000h,09ah,007h,050h	; 5740
	defb 0f8h,001h,000h,05bh,007h,020h	; 5746
	defb 0f8h,003h,000h,093h,007h,070h	; 574c
	defb 0fch,001h,000h,0a2h,00fh,060h	; 5752
	defb 0fch,001h,000h,014h,00fh,0a0h	; 5758
	defb 0feh,000h,000h,0a2h,01fh,040h	; 575e
	defb 0ffh,000h,000h,000h,03fh,000h	; 5764
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 576a

; ----------------------------------------------------------------------
; DATOS enemigo_02: tipo 1 a la izquierda
;   0x5770..0x57d0  (96 bytes)
DATA_enemigo_02:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5770
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5776
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 577c
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5782
	defb 0f9h,000h,0feh,000h,0ffh,000h	; 5788
	defb 0f0h,006h,07ch,001h,07fh,000h	; 578e
	defb 0c0h,009h,018h,083h,07fh,000h	; 5794
	defb 080h,034h,008h,0e2h,03fh,080h	; 579a
	defb 000h,079h,000h,0f5h,03fh,080h	; 57a0
	defb 000h,017h,000h,078h,03fh,080h	; 57a6
	defb 000h,023h,000h,07ch,03fh,080h	; 57ac
	defb 000h,002h,000h,0dbh,07fh,000h	; 57b2
	defb 000h,056h,004h,031h,07fh,000h	; 57b8
	defb 080h,03dh,00eh,040h,07fh,000h	; 57be
	defb 0c0h,002h,03fh,000h,0ffh,000h	; 57c4
	defb 0fdh,000h,0ffh,000h,0ffh,000h	; 57ca

; ----------------------------------------------------------------------
; DATOS enemigo_03: tipo 1 a la izquierda
;   0x57d0..0x5830  (96 bytes)
DATA_enemigo_03:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 57d0
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 57d6
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 57dc
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 57e2
	defb 0feh,000h,07fh,000h,0bfh,000h	; 57e8
	defb 0f0h,001h,01fh,080h,01fh,040h	; 57ee
	defb 0e0h,00ah,006h,060h,01fh,0c0h	; 57f4
	defb 0c0h,01dh,002h,038h,00fh,0a0h	; 57fa
	defb 0c0h,006h,000h,07dh,00fh,060h	; 5800
	defb 0e0h,009h,000h,0deh,00fh,020h	; 5806
	defb 0e0h,000h,000h,0dfh,00fh,020h	; 580c
	defb 0e0h,000h,000h,0b6h,01fh,0c0h	; 5812
	defb 0e0h,005h,001h,08ch,01fh,040h	; 5818
	defb 0c0h,013h,003h,050h,0bfh,000h	; 581e
	defb 0e0h,00eh,00fh,080h,0ffh,000h	; 5824
	defb 0f0h,000h,07fh,000h,0ffh,000h	; 582a

; ----------------------------------------------------------------------
; DATOS enemigo_04: tipo 1 a la izquierda
;   0x5830..0x5890  (96 bytes)
DATA_enemigo_04:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5830
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5836
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 583c
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5842
	defb 0ffh,000h,09fh,000h,0efh,000h	; 5848
	defb 0fch,000h,007h,060h,0c7h,010h	; 584e
	defb 0f8h,002h,001h,098h,087h,030h	; 5854
	defb 0f0h,007h,000h,04eh,083h,028h	; 585a
	defb 0f8h,001h,000h,09fh,003h,058h	; 5860
	defb 0f8h,002h,000h,077h,003h,088h	; 5866
	defb 0fch,000h,000h,037h,003h,0c8h	; 586c
	defb 0fch,000h,000h,02dh,007h,0b0h	; 5872
	defb 0f8h,001h,000h,063h,047h,010h	; 5878
	defb 0f0h,004h,000h,0d4h,0efh,000h	; 587e
	defb 0f8h,003h,003h,0a0h,0ffh,000h	; 5884
	defb 0fch,000h,01fh,000h,0ffh,000h	; 588a

; ----------------------------------------------------------------------
; DATOS enemigo_05: tipo 1 a la izquierda
;   0x5890..0x58f0  (96 bytes)
DATA_enemigo_05:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5890
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5896
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 589c
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 58a2
	defb 0ffh,000h,0e7h,000h,0fbh,000h	; 58a8
	defb 0ffh,000h,0c1h,018h,0f1h,004h	; 58ae
	defb 0ffh,000h,000h,026h,061h,00ch	; 58b4
	defb 0feh,000h,000h,0d3h,020h,08ah	; 58ba
	defb 0fch,001h,000h,0e7h,000h,0d6h	; 58c0
	defb 0feh,000h,000h,05dh,000h,0e2h	; 58c6
	defb 0feh,000h,000h,08dh,000h,0f2h	; 58cc
	defb 0feh,000h,000h,00bh,001h,06ch	; 58d2
	defb 0fch,001h,000h,058h,011h,0c4h	; 58d8
	defb 0feh,000h,000h,0f5h,03bh,000h	; 58de
	defb 0ffh,000h,000h,008h,0ffh,000h	; 58e4
	defb 0ffh,000h,0f7h,000h,0ffh,000h	; 58ea

; ----------------------------------------------------------------------
; DATOS enemigo_06: tipo 1 a la derecha
;   0x58f0..0x5950  (96 bytes)
DATA_enemigo_06:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 58f0
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 58f6
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 58fc
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5902
	defb 0dfh,000h,0e7h,000h,0ffh,000h	; 5908
	defb 08fh,020h,083h,018h,0ffh,000h	; 590e
	defb 086h,030h,000h,064h,0ffh,000h	; 5914
	defb 004h,051h,000h,0cbh,07fh,000h	; 591a
	defb 000h,06bh,000h,0e7h,03fh,080h	; 5920
	defb 000h,047h,000h,0bah,07fh,000h	; 5926
	defb 000h,04fh,000h,0b1h,07fh,000h	; 592c
	defb 080h,036h,000h,0d0h,07fh,000h	; 5932
	defb 088h,023h,000h,01ah,03fh,080h	; 5938
	defb 0dch,000h,000h,0afh,07fh,000h	; 593e
	defb 0ffh,000h,000h,010h,0ffh,000h	; 5944
	defb 0ffh,000h,0efh,000h,0ffh,000h	; 594a

; ----------------------------------------------------------------------
; DATOS enemigo_07: tipo 1 a la derecha
;   0x5950..0x59b0  (96 bytes)
DATA_enemigo_07:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5950
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5956
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 595c
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5962
	defb 0f7h,000h,0f9h,000h,0ffh,000h	; 5968
	defb 0e3h,008h,0e0h,006h,03fh,000h	; 596e
	defb 0e1h,00ch,080h,019h,01fh,040h	; 5974
	defb 0c1h,014h,000h,072h,00fh,0e0h	; 597a
	defb 0c0h,01ah,000h,0f9h,01fh,080h	; 5980
	defb 0c0h,011h,000h,0eeh,01fh,040h	; 5986
	defb 0c0h,013h,000h,0ech,03fh,000h	; 598c
	defb 0e0h,00dh,000h,0b4h,03fh,000h	; 5992
	defb 0e2h,008h,000h,0c6h,01fh,080h	; 5998
	defb 0f7h,000h,000h,02bh,00fh,020h	; 599e
	defb 0ffh,000h,0c0h,005h,01fh,0c0h	; 59a4
	defb 0ffh,000h,0f8h,000h,03fh,000h	; 59aa

; ----------------------------------------------------------------------
; DATOS enemigo_08: tipo 1 a la derecha
;   0x59b0..0x5a10  (96 bytes)
DATA_enemigo_08:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 59b0
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 59b6
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 59bc
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 59c2
	defb 0fdh,000h,0feh,000h,07fh,000h	; 59c8
	defb 0f8h,002h,0f8h,001h,00fh,080h	; 59ce
	defb 0f8h,003h,060h,006h,007h,050h	; 59d4
	defb 0f0h,005h,040h,01ch,003h,0b8h	; 59da
	defb 0f0h,006h,000h,0beh,003h,060h	; 59e0
	defb 0f0h,004h,000h,07bh,007h,090h	; 59e6
	defb 0f0h,004h,000h,0fbh,007h,000h	; 59ec
	defb 0f8h,003h,000h,06dh,007h,000h	; 59f2
	defb 0f8h,002h,080h,031h,007h,0a0h	; 59f8
	defb 0fdh,000h,0c0h,00ah,003h,0c8h	; 59fe
	defb 0ffh,000h,0f0h,001h,007h,070h	; 5a04
	defb 0ffh,000h,0feh,000h,00fh,000h	; 5a0a

; ----------------------------------------------------------------------
; DATOS enemigo_09: tipo 1 a la derecha
;   0x5a10..0x5a70  (96 bytes)
DATA_enemigo_09:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5a10
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5a16
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5a1c
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5a22
	defb 0ffh,000h,07fh,000h,09fh,000h	; 5a28
	defb 0feh,000h,03eh,080h,00fh,060h	; 5a2e
	defb 0feh,000h,018h,0c1h,003h,090h	; 5a34
	defb 0fch,001h,010h,047h,001h,02ch	; 5a3a
	defb 0fch,001h,000h,0afh,000h,09eh	; 5a40
	defb 0fch,001h,000h,01eh,000h,0e8h	; 5a46
	defb 0fch,001h,000h,03eh,000h,0c4h	; 5a4c
	defb 0feh,000h,000h,0dbh,000h,040h	; 5a52
	defb 0feh,000h,020h,08ch,000h,06ah	; 5a58
	defb 0feh,000h,070h,002h,001h,0bch	; 5a5e
	defb 0ffh,000h,0fch,000h,003h,040h	; 5a64
	defb 0ffh,000h,0ffh,000h,0bfh,000h	; 5a6a

; ----------------------------------------------------------------------
; DATOS enemigo_10: tipo 2 a la izquierda, tipo 2 a la derecha
;   0x5a70..0x5ad0  (96 bytes)
DATA_enemigo_10:
	defb 0feh,000h,00fh,000h,0ffh,000h	; 5a70
	defb 0e0h,001h,000h,050h,0ffh,000h	; 5a76
	defb 0c0h,01eh,000h,0efh,07fh,000h	; 5a7c
	defb 080h,035h,000h,0f5h,03fh,080h	; 5a82
	defb 000h,044h,000h,064h,01fh,040h	; 5a88
	defb 000h,025h,000h,056h,01fh,000h	; 5a8e
	defb 000h,04eh,000h,04dh,01fh,040h	; 5a94
	defb 080h,037h,000h,05eh,03fh,080h	; 5a9a
	defb 080h,023h,000h,099h,03fh,080h	; 5aa0
	defb 0d8h,003h,000h,0f0h,07fh,000h	; 5aa6
	defb 0f0h,005h,001h,0b4h,0ffh,000h	; 5aac
	defb 0e0h,00ch,000h,0a6h,0ffh,000h	; 5ab2
	defb 0e0h,00eh,000h,00eh,0ffh,000h	; 5ab8
	defb 0c0h,014h,0e0h,005h,07fh,000h	; 5abe
	defb 0e0h,002h,0e0h,008h,0ffh,000h	; 5ac4
	defb 0fdh,000h,0f7h,000h,0ffh,000h	; 5aca

; ----------------------------------------------------------------------
; DATOS enemigo_11: tipo 2 a la izquierda, tipo 2 a la derecha
;   0x5ad0..0x5b30  (96 bytes)
DATA_enemigo_11:
	defb 0f1h,000h,083h,000h,01fh,000h	; 5ad0
	defb 0e0h,00eh,000h,054h,00fh,0e0h	; 5ad6
	defb 0c0h,013h,000h,0bbh,007h,090h	; 5adc
	defb 0c0h,001h,000h,07dh,007h,000h	; 5ae2
	defb 0c0h,015h,000h,019h,007h,050h	; 5ae8
	defb 0c0h,01bh,000h,055h,00fh,0a0h	; 5aee
	defb 0e0h,00dh,000h,093h,00fh,060h	; 5af4
	defb 0e0h,009h,000h,0d7h,01fh,000h	; 5afa
	defb 0f6h,000h,000h,0e6h,0ffh,000h	; 5b00
	defb 0feh,000h,000h,0fch,0ffh,000h	; 5b06
	defb 0fch,001h,000h,06dh,07fh,000h	; 5b0c
	defb 0f8h,003h,000h,029h,03fh,080h	; 5b12
	defb 0f8h,003h,000h,083h,03fh,080h	; 5b18
	defb 0f0h,005h,038h,001h,01fh,040h	; 5b1e
	defb 0f8h,000h,038h,082h,03fh,000h	; 5b24
	defb 0ffh,000h,07dh,000h,0ffh,000h	; 5b2a

; ----------------------------------------------------------------------
; DATOS enemigo_12: tipo 2 a la izquierda, tipo 2 a la derecha
;   0x5b30..0x5b90  (96 bytes)
DATA_enemigo_12:
	defb 0fch,000h,060h,000h,0c7h,000h	; 5b30
	defb 0f8h,003h,000h,095h,003h,038h	; 5b36
	defb 0f0h,004h,000h,0eeh,001h,0e4h	; 5b3c
	defb 0f0h,000h,000h,05fh,001h,040h	; 5b42
	defb 0f0h,005h,000h,046h,001h,054h	; 5b48
	defb 0f0h,006h,000h,0d5h,003h,068h	; 5b4e
	defb 0f8h,003h,000h,064h,003h,0d8h	; 5b54
	defb 0f8h,002h,040h,075h,007h,0c0h	; 5b5a
	defb 0fdh,000h,080h,039h,03fh,080h	; 5b60
	defb 0ffh,000h,080h,03fh,03fh,000h	; 5b66
	defb 0ffh,000h,000h,05bh,01fh,040h	; 5b6c
	defb 0feh,000h,000h,0cah,00fh,060h	; 5b72
	defb 0feh,000h,000h,0e0h,00fh,0e0h	; 5b78
	defb 0fch,001h,00eh,040h,007h,050h	; 5b7e
	defb 0feh,000h,00eh,020h,00fh,080h	; 5b84
	defb 0ffh,000h,0dfh,000h,07fh,000h	; 5b8a

; ----------------------------------------------------------------------
; DATOS enemigo_13: tipo 2 a la izquierda, tipo 2 a la derecha
;   0x5b90..0x5bf0  (96 bytes)
DATA_enemigo_13:
	defb 0ffh,000h,0f8h,000h,03fh,000h	; 5b90
	defb 0ffh,000h,080h,005h,003h,040h	; 5b96
	defb 0ffh,000h,000h,07bh,001h,0bch	; 5b9c
	defb 0feh,000h,000h,0d7h,000h,0d6h	; 5ba2
	defb 0fch,001h,000h,011h,000h,091h	; 5ba8
	defb 0fch,000h,000h,095h,000h,058h	; 5bae
	defb 0fch,001h,000h,039h,000h,035h	; 5bb4
	defb 0feh,000h,000h,0ddh,000h,07ah	; 5bba
	defb 0feh,000h,020h,08eh,000h,066h	; 5bc0
	defb 0ffh,000h,060h,00fh,001h,0c0h	; 5bc6
	defb 0ffh,000h,0c0h,016h,007h,0d0h	; 5bcc
	defb 0ffh,000h,080h,032h,003h,098h	; 5bd2
	defb 0ffh,000h,080h,038h,003h,038h	; 5bd8
	defb 0ffh,000h,003h,050h,081h,014h	; 5bde
	defb 0ffh,000h,083h,008h,083h,020h	; 5be4
	defb 0ffh,000h,0f7h,000h,0dfh,000h	; 5bea

; ----------------------------------------------------------------------
; DATOS enemigo_14: tipo 3 a la izquierda
;   0x5bf0..0x5c50  (96 bytes)
DATA_enemigo_14:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5bf0
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5bf6
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5bfc
	defb 0ffh,000h,0feh,000h,0ffh,000h	; 5c02
	defb 0ffh,000h,0fch,001h,03fh,000h	; 5c08
	defb 0bfh,000h,0f0h,002h,01fh,040h	; 5c0e
	defb 01fh,040h,0c0h,00ch,01fh,080h	; 5c14
	defb 00fh,060h,000h,038h,01fh,0c0h	; 5c1a
	defb 006h,010h,000h,0e0h,01fh,040h	; 5c20
	defb 002h,048h,000h,092h,01fh,040h	; 5c26
	defb 080h,02dh,000h,0c3h,03fh,080h	; 5c2c
	defb 0c0h,001h,000h,005h,07fh,000h	; 5c32
	defb 0c0h,00ah,000h,0a3h,07fh,000h	; 5c38
	defb 080h,027h,000h,0d4h,0ffh,000h	; 5c3e
	defb 080h,01fh,003h,060h,0ffh,000h	; 5c44
	defb 0e0h,000h,01fh,000h,0ffh,000h	; 5c4a

; ----------------------------------------------------------------------
; DATOS enemigo_15: tipo 3 a la izquierda
;   0x5c50..0x5cb0  (96 bytes)
DATA_enemigo_15:
	defb 0ffh,000h,0fbh,000h,0ffh,000h	; 5c50
	defb 0f8h,000h,070h,004h,07fh,000h	; 5c56
	defb 0f0h,005h,020h,089h,03fh,080h	; 5c5c
	defb 0f8h,002h,000h,048h,01fh,040h	; 5c62
	defb 0f8h,002h,000h,01ah,00fh,060h	; 5c68
	defb 0f8h,003h,000h,011h,01fh,080h	; 5c6e
	defb 0fch,001h,000h,0b0h,01fh,0c0h	; 5c74
	defb 0fch,001h,000h,030h,01fh,040h	; 5c7a
	defb 0fch,001h,000h,024h,03fh,080h	; 5c80
	defb 0f8h,002h,000h,025h,07fh,000h	; 5c86
	defb 0f8h,002h,000h,06bh,07fh,000h	; 5c8c
	defb 0f8h,000h,000h,044h,0ffh,000h	; 5c92
	defb 0f0h,002h,001h,0a8h,0ffh,000h	; 5c98
	defb 0e0h,009h,001h,0f4h,0ffh,000h	; 5c9e
	defb 0f0h,007h,003h,0d8h,0ffh,000h	; 5ca4
	defb 0f8h,000h,007h,000h,0ffh,000h	; 5caa

; ----------------------------------------------------------------------
; DATOS enemigo_16: tipo 3 a la izquierda
;   0x5cb0..0x5d10  (96 bytes)
DATA_enemigo_16:
	defb 0ffh,000h,0feh,000h,0ffh,000h	; 5cb0
	defb 0feh,000h,01ch,001h,01fh,000h	; 5cb6
	defb 0fch,001h,008h,062h,00fh,060h	; 5cbc
	defb 0feh,000h,000h,092h,007h,010h	; 5cc2
	defb 0feh,000h,000h,086h,003h,098h	; 5cc8
	defb 0feh,000h,000h,0c4h,003h,060h	; 5cce
	defb 0ffh,000h,000h,06ch,007h,030h	; 5cd4
	defb 0ffh,000h,000h,04ch,007h,010h	; 5cda
	defb 0ffh,000h,000h,049h,00fh,020h	; 5ce0
	defb 0feh,000h,000h,089h,01fh,040h	; 5ce6
	defb 0feh,000h,000h,09ah,01fh,0c0h	; 5cec
	defb 0feh,000h,000h,011h,03fh,000h	; 5cf2
	defb 0fch,000h,000h,0aah,07fh,000h	; 5cf8
	defb 0f8h,002h,000h,07dh,07fh,000h	; 5cfe
	defb 0fch,001h,000h,0f6h,0ffh,000h	; 5d04
	defb 0feh,000h,001h,000h,0ffh,000h	; 5d0a

; ----------------------------------------------------------------------
; DATOS enemigo_17: tipo 3 a la izquierda
;   0x5d10..0x5d70  (96 bytes)
DATA_enemigo_17:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5d10
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5d16
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5d1c
	defb 0ffh,000h,0ffh,000h,0fbh,000h	; 5d22
	defb 0ffh,000h,0ffh,000h,0f0h,004h	; 5d28
	defb 0feh,000h,0ffh,000h,0c0h,009h	; 5d2e
	defb 0fch,001h,07fh,000h,000h,032h	; 5d34
	defb 0fch,001h,03ch,080h,000h,0e3h	; 5d3a
	defb 0fch,000h,018h,043h,000h,081h	; 5d40
	defb 0fch,001h,000h,022h,000h,049h	; 5d46
	defb 0feh,000h,000h,0b7h,000h,00eh	; 5d4c
	defb 0ffh,000h,000h,004h,001h,014h	; 5d52
	defb 0ffh,000h,000h,02ah,001h,08ch	; 5d58
	defb 0feh,000h,000h,09fh,003h,050h	; 5d5e
	defb 0ffh,000h,000h,07dh,00fh,080h	; 5d64
	defb 0ffh,000h,080h,000h,07fh,000h	; 5d6a

; ----------------------------------------------------------------------
; DATOS enemigo_18: tipo 3 a la derecha
;   0x5d70..0x5dd0  (96 bytes)
DATA_enemigo_18:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5d70
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5d76
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5d7c
	defb 0dfh,000h,0ffh,000h,0ffh,000h	; 5d82
	defb 00fh,020h,0ffh,000h,0ffh,000h	; 5d88
	defb 003h,090h,0ffh,000h,07fh,000h	; 5d8e
	defb 000h,04ch,0feh,000h,03fh,080h	; 5d94
	defb 000h,0c7h,03ch,001h,03fh,080h	; 5d9a
	defb 000h,081h,018h,0c2h,03fh,000h	; 5da0
	defb 000h,092h,000h,044h,03fh,080h	; 5da6
	defb 000h,070h,000h,0edh,07fh,000h	; 5dac
	defb 080h,028h,000h,020h,0ffh,000h	; 5db2
	defb 080h,031h,000h,054h,0ffh,000h	; 5db8
	defb 0c0h,00ah,000h,0f9h,07fh,000h	; 5dbe
	defb 0f0h,001h,000h,0beh,0ffh,000h	; 5dc4
	defb 0feh,000h,001h,000h,0ffh,000h	; 5dca

; ----------------------------------------------------------------------
; DATOS enemigo_19: tipo 3 a la derecha
;   0x5dd0..0x5e30  (96 bytes)
DATA_enemigo_19:
	defb 0ffh,000h,07fh,000h,0ffh,000h	; 5dd0
	defb 0f8h,000h,038h,080h,07fh,000h	; 5dd6
	defb 0f0h,006h,010h,046h,03fh,080h	; 5ddc
	defb 0e0h,008h,000h,049h,07fh,000h	; 5de2
	defb 0c0h,019h,000h,061h,07fh,000h	; 5de8
	defb 0c0h,006h,000h,023h,07fh,000h	; 5dee
	defb 0e0h,00ch,000h,036h,0ffh,000h	; 5df4
	defb 0e0h,008h,000h,032h,0ffh,000h	; 5dfa
	defb 0f0h,004h,000h,092h,0ffh,000h	; 5e00
	defb 0f8h,002h,000h,091h,07fh,000h	; 5e06
	defb 0f8h,003h,000h,059h,07fh,000h	; 5e0c
	defb 0fch,000h,000h,088h,07fh,000h	; 5e12
	defb 0feh,000h,000h,055h,03fh,000h	; 5e18
	defb 0feh,000h,000h,0beh,01fh,040h	; 5e1e
	defb 0ffh,000h,000h,06fh,03fh,080h	; 5e24
	defb 0ffh,000h,080h,000h,07fh,000h	; 5e2a

; ----------------------------------------------------------------------
; DATOS enemigo_20: tipo 3 a la derecha
;   0x5e30..0x5e90  (96 bytes)
DATA_enemigo_20:
	defb 0ffh,000h,0dfh,000h,0ffh,000h	; 5e30
	defb 0feh,000h,00eh,020h,01fh,000h	; 5e36
	defb 0fch,001h,004h,091h,00fh,0a0h	; 5e3c
	defb 0f8h,002h,000h,012h,01fh,040h	; 5e42
	defb 0f0h,006h,000h,058h,01fh,040h	; 5e48
	defb 0f8h,001h,000h,088h,01fh,0c0h	; 5e4e
	defb 0f8h,003h,000h,00dh,03fh,080h	; 5e54
	defb 0f8h,002h,000h,00ch,03fh,080h	; 5e5a
	defb 0fch,001h,000h,024h,03fh,080h	; 5e60
	defb 0feh,000h,000h,0a4h,01fh,040h	; 5e66
	defb 0feh,000h,000h,0d6h,01fh,040h	; 5e6c
	defb 0ffh,000h,000h,022h,01fh,000h	; 5e72
	defb 0ffh,000h,080h,015h,00fh,040h	; 5e78
	defb 0ffh,000h,080h,02fh,007h,090h	; 5e7e
	defb 0ffh,000h,0c0h,01bh,00fh,0e0h	; 5e84
	defb 0ffh,000h,0e0h,000h,01fh,000h	; 5e8a

; ----------------------------------------------------------------------
; DATOS enemigo_21: tipo 3 a la derecha
;   0x5e90..0x5ef0  (96 bytes)
DATA_enemigo_21:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5e90
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5e96
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 5e9c
	defb 0ffh,000h,07fh,000h,0ffh,000h	; 5ea2
	defb 0fch,000h,03fh,080h,0ffh,000h	; 5ea8
	defb 0f8h,002h,00fh,040h,0fdh,000h	; 5eae
	defb 0f8h,001h,003h,030h,0f8h,002h	; 5eb4
	defb 0f8h,003h,000h,01ch,0f0h,006h	; 5eba
	defb 0f8h,002h,000h,007h,060h,008h	; 5ec0
	defb 0f8h,002h,000h,049h,040h,012h	; 5ec6
	defb 0fch,001h,000h,0c3h,001h,0b4h	; 5ecc
	defb 0feh,000h,000h,0a0h,003h,080h	; 5ed2
	defb 0feh,000h,000h,0c5h,003h,050h	; 5ed8
	defb 0ffh,000h,000h,02bh,001h,0e4h	; 5ede
	defb 0ffh,000h,0c0h,006h,001h,0f8h	; 5ee4
	defb 0ffh,000h,0f8h,000h,007h,000h	; 5eea

; ----------------------------------------------------------------------
; DATOS enemigo_22: tipo 4 a la izquierda, tipo 4 a la derecha
;   0x5ef0..0x5f50  (96 bytes)
DATA_enemigo_22:
	defb 0ffh,000h,01fh,000h,0ffh,000h	; 5ef0
	defb 0feh,000h,00fh,0e0h,0ffh,000h	; 5ef6
	defb 08ch,001h,004h,0f0h,07fh,000h	; 5efc
	defb 004h,071h,000h,053h,03fh,080h	; 5f02
	defb 000h,0a9h,000h,0f5h,01fh,040h	; 5f08
	defb 000h,0dah,000h,0eeh,01fh,0c0h	; 5f0e
	defb 000h,075h,000h,053h,01fh,080h	; 5f14
	defb 000h,0bbh,000h,0fbh,01fh,0c0h	; 5f1a
	defb 000h,05eh,000h,0fah,01fh,080h	; 5f20
	defb 000h,0b8h,000h,067h,01fh,040h	; 5f26
	defb 000h,014h,000h,0f2h,03fh,000h	; 5f2c
	defb 080h,020h,000h,0d1h,07fh,000h	; 5f32
	defb 0d8h,001h,000h,0e0h,0ffh,000h	; 5f38
	defb 0f8h,003h,001h,0f4h,0ffh,000h	; 5f3e
	defb 0fch,001h,003h,0b8h,0ffh,000h	; 5f44
	defb 0feh,000h,007h,000h,0ffh,000h	; 5f4a

; ----------------------------------------------------------------------
; DATOS enemigo_23: tipo 4 a la izquierda, tipo 4 a la derecha
;   0x5f50..0x5fb0  (96 bytes)
DATA_enemigo_23:
	defb 0ffh,000h,0c7h,000h,0ffh,000h	; 5f50
	defb 0ffh,000h,083h,038h,0ffh,000h	; 5f56
	defb 0ffh,000h,001h,07ch,0ffh,000h	; 5f5c
	defb 0ffh,000h,001h,054h,0ffh,000h	; 5f62
	defb 0f1h,000h,001h,07ch,01fh,000h	; 5f68
	defb 0e0h,00eh,002h,038h,00fh,0e0h	; 5f6e
	defb 0c0h,015h,000h,055h,007h,050h	; 5f74
	defb 0c0h,01bh,000h,0feh,007h,0b0h	; 5f7a
	defb 0c0h,00fh,000h,0beh,007h,0f0h	; 5f80
	defb 0c0h,016h,000h,018h,007h,0f0h	; 5f86
	defb 0c0h,00bh,000h,03dh,007h,0a0h	; 5f8c
	defb 0c0h,017h,000h,035h,007h,0d0h	; 5f92
	defb 0e0h,002h,000h,078h,00fh,080h	; 5f98
	defb 0f0h,004h,000h,0fdh,00fh,040h	; 5f9e
	defb 0fbh,000h,000h,06eh,0bfh,000h	; 5fa4
	defb 0ffh,000h,081h,000h,0ffh,000h	; 5faa

; ----------------------------------------------------------------------
; DATOS enemigo_24: tipo 4 a la izquierda, tipo 4 a la derecha
;   0x5fb0..0x6010  (96 bytes)
DATA_enemigo_24:
	defb 0ffh,000h,0f1h,000h,0ffh,000h	; 5fb0
	defb 0ffh,000h,0e0h,00eh,0ffh,000h	; 5fb6
	defb 0ffh,000h,0c0h,01fh,07fh,000h	; 5fbc
	defb 0ffh,000h,0c0h,015h,07fh,000h	; 5fc2
	defb 0fch,000h,040h,01fh,047h,000h	; 5fc8
	defb 0f8h,003h,000h,08eh,003h,038h	; 5fce
	defb 0f0h,005h,000h,055h,001h,054h	; 5fd4
	defb 0f0h,006h,000h,0ffh,001h,0ach	; 5fda
	defb 0f0h,003h,000h,0efh,001h,0bch	; 5fe0
	defb 0f0h,005h,000h,086h,001h,03ch	; 5fe6
	defb 0f0h,002h,000h,0cfh,001h,068h	; 5fec
	defb 0f0h,005h,000h,0cdh,001h,074h	; 5ff2
	defb 0f8h,000h,000h,09eh,003h,020h	; 5ff8
	defb 0fch,001h,000h,03fh,007h,050h	; 5ffe
	defb 0feh,000h,0c0h,01bh,00fh,080h	; 6004
	defb 0ffh,000h,0e0h,000h,07fh,000h	; 600a

; ----------------------------------------------------------------------
; DATOS enemigo_25: tipo 4 a la izquierda, tipo 4 a la derecha
;   0x6010..0x6070  (96 bytes)
DATA_enemigo_25:
	defb 0ffh,000h,0fch,000h,07fh,000h	; 6010
	defb 0ffh,000h,0f8h,003h,03fh,080h	; 6016
	defb 0feh,000h,030h,007h,001h,0c0h	; 601c
	defb 0fch,001h,000h,0c5h,000h,04eh	; 6022
	defb 0f8h,002h,000h,0a7h,000h,0d5h	; 6028
	defb 0f8h,003h,000h,06bh,000h,0bbh	; 602e
	defb 0f8h,001h,000h,0d5h,000h,04eh	; 6034
	defb 0f8h,002h,000h,0efh,000h,0efh	; 603a
	defb 0f8h,001h,000h,07bh,000h,0eah	; 6040
	defb 0f8h,002h,000h,0e1h,000h,09dh	; 6046
	defb 0fch,000h,000h,053h,000h,0c8h	; 604c
	defb 0feh,000h,000h,083h,001h,044h	; 6052
	defb 0ffh,000h,070h,007h,003h,080h	; 6058
	defb 0ffh,000h,0e0h,00fh,007h,0d0h	; 605e
	defb 0ffh,000h,0f0h,006h,007h,0e0h	; 6064
	defb 0ffh,000h,0f8h,000h,01fh,000h	; 606a

; ----------------------------------------------------------------------
; DATOS enemigo_26: tipo 5 a la izquierda
;   0x6070..0x60d0  (96 bytes)
DATA_enemigo_26:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6070
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6076
	defb 0ffh,000h,0e1h,000h,0ffh,000h	; 607c
	defb 0c7h,000h,080h,01eh,0ffh,000h	; 6082
	defb 081h,038h,000h,069h,07fh,000h	; 6088
	defb 000h,06eh,000h,0c0h,03fh,080h	; 608e
	defb 000h,01fh,000h,0a5h,03fh,080h	; 6094
	defb 000h,057h,000h,046h,03fh,080h	; 609a
	defb 008h,063h,000h,015h,07fh,000h	; 60a0
	defb 098h,003h,000h,0b8h,0ffh,000h	; 60a6
	defb 0fch,001h,007h,0d0h,0ffh,000h	; 60ac
	defb 0feh,000h,003h,0e8h,0ffh,000h	; 60b2
	defb 0ffh,000h,001h,074h,0ffh,000h	; 60b8
	defb 0ffh,000h,083h,018h,0ffh,000h	; 60be
	defb 0ffh,000h,0e7h,000h,0ffh,000h	; 60c4
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 60ca

; ----------------------------------------------------------------------
; DATOS enemigo_27: tipo 5 a la izquierda
;   0x60d0..0x6130  (96 bytes)
DATA_enemigo_27:
	defb 0f9h,000h,0f8h,000h,07fh,000h	; 60d0
	defb 0f0h,006h,0f0h,007h,03fh,080h	; 60d6
	defb 0f0h,001h,060h,00ah,01fh,040h	; 60dc
	defb 0e0h,00eh,000h,098h,00fh,020h	; 60e2
	defb 0c0h,01bh,000h,035h,00fh,060h	; 60e8
	defb 0c0h,007h,000h,0a9h,00fh,0a0h	; 60ee
	defb 0c0h,015h,000h,0e5h,01fh,040h	; 60f4
	defb 0c0h,019h,000h,0ceh,0bfh,000h	; 60fa
	defb 0e6h,000h,001h,0d4h,0ffh,000h	; 6100
	defb 0feh,000h,003h,0e0h,0ffh,000h	; 6106
	defb 0ffh,000h,001h,070h,0ffh,000h	; 610c
	defb 0ffh,000h,080h,03ah,0ffh,000h	; 6112
	defb 0ffh,000h,0c0h,01dh,07fh,000h	; 6118
	defb 0ffh,000h,0e0h,006h,0ffh,000h	; 611e
	defb 0ffh,000h,0f9h,000h,0ffh,000h	; 6124
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 612a

; ----------------------------------------------------------------------
; DATOS enemigo_28: tipo 5 a la izquierda
;   0x6130..0x6190  (96 bytes)
DATA_enemigo_28:
	defb 0feh,000h,07eh,000h,01fh,000h	; 6130
	defb 0fch,001h,03ch,081h,00fh,0e0h	; 6136
	defb 0fch,000h,018h,042h,007h,090h	; 613c
	defb 0f8h,003h,000h,0a6h,003h,008h	; 6142
	defb 0f0h,006h,000h,0cdh,003h,058h	; 6148
	defb 0f0h,001h,000h,0eah,003h,068h	; 614e
	defb 0f0h,005h,000h,079h,007h,050h	; 6154
	defb 0f0h,006h,000h,073h,02fh,080h	; 615a
	defb 0f9h,000h,080h,035h,07fh,000h	; 6160
	defb 0ffh,000h,080h,038h,0ffh,000h	; 6166
	defb 0ffh,000h,0c0h,01ch,07fh,000h	; 616c
	defb 0ffh,000h,0e0h,00eh,03fh,080h	; 6172
	defb 0ffh,000h,0f0h,007h,01fh,040h	; 6178
	defb 0ffh,000h,0f8h,001h,03fh,080h	; 617e
	defb 0ffh,000h,0feh,000h,07fh,000h	; 6184
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 618a

; ----------------------------------------------------------------------
; DATOS enemigo_29: tipo 5 a la izquierda
;   0x6190..0x61f0  (96 bytes)
DATA_enemigo_29:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6190
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6196
	defb 0ffh,000h,0ffh,000h,087h,000h	; 619c
	defb 0ffh,000h,01eh,000h,003h,078h	; 61a2
	defb 0feh,000h,000h,0e1h,001h,0a4h	; 61a8
	defb 0fch,001h,000h,0bbh,000h,002h	; 61ae
	defb 0fch,000h,000h,07eh,000h,096h	; 61b4
	defb 0fch,001h,000h,05dh,000h,01ah	; 61ba
	defb 0fch,001h,020h,08ch,001h,054h	; 61c0
	defb 0feh,000h,060h,00eh,00bh,0e0h	; 61c6
	defb 0ffh,000h,0f0h,007h,01fh,040h	; 61cc
	defb 0ffh,000h,0f8h,003h,00fh,0a0h	; 61d2
	defb 0ffh,000h,0fch,001h,007h,0d0h	; 61d8
	defb 0ffh,000h,0feh,000h,00fh,060h	; 61de
	defb 0ffh,000h,0ffh,000h,09fh,000h	; 61e4
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 61ea

; ----------------------------------------------------------------------
; DATOS enemigo_30: tipo 5 a la derecha
;   0x61f0..0x6250  (96 bytes)
DATA_enemigo_30:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 61f0
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 61f6
	defb 0e1h,000h,0ffh,000h,0ffh,000h	; 61fc
	defb 0c0h,01eh,078h,000h,0ffh,000h	; 6202
	defb 080h,025h,020h,087h,07fh,000h	; 6208
	defb 000h,048h,000h,0ddh,03fh,080h	; 620e
	defb 000h,061h,000h,07eh,03fh,000h	; 6214
	defb 000h,058h,000h,0bah,03fh,080h	; 621a
	defb 080h,02ah,004h,031h,03fh,080h	; 6220
	defb 0d0h,007h,006h,070h,07fh,000h	; 6226
	defb 0f8h,002h,00fh,0e0h,0ffh,000h	; 622c
	defb 0f0h,005h,01fh,0c0h,0ffh,000h	; 6232
	defb 0e0h,00bh,03fh,080h,0ffh,000h	; 6238
	defb 0f0h,006h,07fh,000h,0ffh,000h	; 623e
	defb 0f9h,000h,0ffh,000h,0ffh,000h	; 6244
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 624a

; ----------------------------------------------------------------------
; DATOS enemigo_31: tipo 5 a la derecha
;   0x6250..0x62b0  (96 bytes)
DATA_enemigo_31:
	defb 0f8h,000h,07eh,000h,07fh,000h	; 6250
	defb 0f0h,007h,03ch,081h,03fh,080h	; 6256
	defb 0e0h,009h,018h,042h,03fh,000h	; 625c
	defb 0c0h,010h,000h,065h,01fh,0c0h	; 6262
	defb 0c0h,01ah,000h,0b3h,00fh,060h	; 6268
	defb 0c0h,016h,000h,057h,00fh,080h	; 626e
	defb 0e0h,00ah,000h,09eh,00fh,0a0h	; 6274
	defb 0f4h,001h,000h,0ceh,00fh,060h	; 627a
	defb 0feh,000h,001h,0ach,09fh,000h	; 6280
	defb 0ffh,000h,001h,01ch,0ffh,000h	; 6286
	defb 0feh,000h,003h,038h,0ffh,000h	; 628c
	defb 0fch,001h,007h,070h,0ffh,000h	; 6292
	defb 0f8h,002h,00fh,0e0h,0ffh,000h	; 6298
	defb 0fch,001h,01fh,080h,0ffh,000h	; 629e
	defb 0feh,000h,07fh,000h,0ffh,000h	; 62a4
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 62aa

; ----------------------------------------------------------------------
; DATOS enemigo_32: tipo 5 a la derecha
;   0x62b0..0x6310  (96 bytes)
DATA_enemigo_32:
	defb 0feh,000h,01fh,000h,09fh,000h	; 62b0
	defb 0fch,001h,00fh,0e0h,00fh,060h	; 62b6
	defb 0f8h,002h,006h,050h,00fh,080h	; 62bc
	defb 0f0h,004h,000h,019h,007h,070h	; 62c2
	defb 0f0h,006h,000h,0ach,003h,0d8h	; 62c8
	defb 0f0h,005h,000h,095h,003h,0e0h	; 62ce
	defb 0f8h,002h,000h,0a7h,003h,0a8h	; 62d4
	defb 0fdh,000h,000h,073h,003h,098h	; 62da
	defb 0ffh,000h,080h,02bh,067h,000h	; 62e0
	defb 0ffh,000h,0c0h,007h,07fh,000h	; 62e6
	defb 0ffh,000h,080h,00eh,0ffh,000h	; 62ec
	defb 0ffh,000h,001h,05ch,0ffh,000h	; 62f2
	defb 0feh,000h,003h,0b8h,0ffh,000h	; 62f8
	defb 0ffh,000h,007h,060h,0ffh,000h	; 62fe
	defb 0ffh,000h,09fh,000h,0ffh,000h	; 6304
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 630a

; ----------------------------------------------------------------------
; DATOS enemigo_33: tipo 5 a la derecha
;   0x6310..0x6370  (96 bytes)
DATA_enemigo_33:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6310
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6316
	defb 0ffh,000h,087h,000h,0ffh,000h	; 631c
	defb 0ffh,000h,001h,078h,0e3h,000h	; 6322
	defb 0feh,000h,000h,096h,081h,01ch	; 6328
	defb 0fch,001h,000h,003h,000h,076h	; 632e
	defb 0fch,001h,000h,0a5h,000h,0f8h	; 6334
	defb 0fch,001h,000h,062h,000h,0eah	; 633a
	defb 0feh,000h,000h,0a8h,010h,0c6h	; 6340
	defb 0ffh,000h,040h,01dh,019h,0c0h	; 6346
	defb 0ffh,000h,0e0h,00bh,03fh,080h	; 634c
	defb 0ffh,000h,0c0h,017h,07fh,000h	; 6352
	defb 0ffh,000h,080h,02eh,0ffh,000h	; 6358
	defb 0ffh,000h,0c1h,018h,0ffh,000h	; 635e
	defb 0ffh,000h,0e7h,000h,0ffh,000h	; 6364
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 636a

; ----------------------------------------------------------------------
; DATOS enemigo_34: tipo 6 a la izquierda, tipo 6 a la derecha
;   0x6370..0x63d0  (96 bytes)
DATA_enemigo_34:
	defb 0feh,000h,00fh,000h,0ffh,000h	; 6370
	defb 0fch,001h,007h,0f0h,0ffh,000h	; 6376
	defb 0f8h,002h,003h,048h,0ffh,000h	; 637c
	defb 0c8h,003h,000h,038h,0ffh,000h	; 6382
	defb 000h,031h,000h,0f3h,07fh,000h	; 6388
	defb 000h,07eh,000h,0afh,03fh,080h	; 638e
	defb 080h,01dh,000h,0d6h,07fh,000h	; 6394
	defb 080h,023h,000h,0e9h,07fh,000h	; 639a
	defb 0d8h,000h,004h,0c0h,0ffh,000h	; 63a0
	defb 0f8h,003h,007h,0d0h,0ffh,000h	; 63a6
	defb 0f8h,001h,007h,0e0h,0ffh,000h	; 63ac
	defb 0f8h,002h,007h,0d0h,0ffh,000h	; 63b2
	defb 0f8h,003h,007h,030h,0ffh,000h	; 63b8
	defb 0f0h,007h,003h,038h,0ffh,000h	; 63be
	defb 0e0h,00eh,0c1h,01ch,0ffh,000h	; 63c4
	defb 0f1h,000h,0e3h,000h,0ffh,000h	; 63ca

; ----------------------------------------------------------------------
; DATOS enemigo_35: tipo 6 a la izquierda, tipo 6 a la derecha
;   0x63d0..0x6430  (96 bytes)
DATA_enemigo_35:
	defb 0ffh,000h,083h,000h,0ffh,000h	; 63d0
	defb 0ffh,000h,001h,07ch,0ffh,000h	; 63d6
	defb 0feh,000h,000h,092h,0ffh,000h	; 63dc
	defb 0feh,000h,000h,0ceh,0ffh,000h	; 63e2
	defb 0feh,000h,000h,07ch,0ffh,000h	; 63e8
	defb 0f0h,001h,000h,0abh,01fh,000h	; 63ee
	defb 0e0h,00fh,000h,075h,00fh,0e0h	; 63f4
	defb 0c0h,01eh,000h,0fbh,007h,0f0h	; 63fa
	defb 0c0h,014h,000h,030h,007h,050h	; 6400
	defb 0e0h,004h,001h,0f4h,00fh,040h	; 6406
	defb 0f8h,000h,001h,078h,0bfh,000h	; 640c
	defb 0feh,000h,001h,0b4h,0ffh,000h	; 6412
	defb 0feh,000h,001h,0cch,0ffh,000h	; 6418
	defb 0fch,001h,000h,0ceh,0ffh,000h	; 641e
	defb 0f8h,003h,030h,087h,07fh,000h	; 6424
	defb 0fch,000h,078h,000h,0ffh,000h	; 642a

; ----------------------------------------------------------------------
; DATOS enemigo_36: tipo 6 a la izquierda, tipo 6 a la derecha
;   0x6430..0x6490  (96 bytes)
DATA_enemigo_36:
	defb 0ffh,000h,0e0h,000h,0ffh,000h	; 6430
	defb 0ffh,000h,0c0h,01fh,07fh,000h	; 6436
	defb 0ffh,000h,080h,024h,03fh,080h	; 643c
	defb 0ffh,000h,080h,033h,03fh,080h	; 6442
	defb 0ffh,000h,080h,01fh,03fh,000h	; 6448
	defb 0fch,000h,000h,06ah,007h,0c0h	; 644e
	defb 0f8h,003h,000h,0ddh,003h,078h	; 6454
	defb 0f0h,007h,000h,0beh,001h,0fch	; 645a
	defb 0f0h,005h,000h,00ch,001h,014h	; 6460
	defb 0f8h,001h,000h,03dh,003h,010h	; 6466
	defb 0feh,000h,0c0h,01eh,00fh,000h	; 646c
	defb 0ffh,000h,080h,02dh,07fh,000h	; 6472
	defb 0ffh,000h,080h,033h,07fh,000h	; 6478
	defb 0ffh,000h,000h,073h,03fh,080h	; 647e
	defb 0feh,000h,00ch,0e1h,01fh,0c0h	; 6484
	defb 0ffh,000h,01eh,000h,03fh,000h	; 648a

; ----------------------------------------------------------------------
; DATOS enemigo_37: tipo 6 a la izquierda, tipo 6 a la derecha
;   0x6490..0x64f0  (96 bytes)
DATA_enemigo_37:
	defb 0ffh,000h,0f8h,000h,03fh,000h	; 6490
	defb 0ffh,000h,0f0h,007h,01fh,0c0h	; 6496
	defb 0ffh,000h,0e0h,009h,00fh,020h	; 649c
	defb 0ffh,000h,020h,00ch,003h,0e0h	; 64a2
	defb 0feh,000h,000h,0c7h,001h,0cch	; 64a8
	defb 0fch,001h,000h,0fah,000h,0beh	; 64ae
	defb 0feh,000h,000h,077h,001h,058h	; 64b4
	defb 0feh,000h,000h,08fh,001h,0a4h	; 64ba
	defb 0ffh,000h,060h,003h,01bh,000h	; 64c0
	defb 0ffh,000h,0e0h,00fh,01fh,040h	; 64c6
	defb 0ffh,000h,0e0h,007h,01fh,080h	; 64cc
	defb 0ffh,000h,0e0h,00bh,01fh,040h	; 64d2
	defb 0ffh,000h,0e0h,00ch,01fh,0c0h	; 64d8
	defb 0ffh,000h,0c0h,01ch,00fh,0e0h	; 64de
	defb 0ffh,000h,083h,038h,007h,070h	; 64e4
	defb 0ffh,000h,0c7h,000h,08fh,000h	; 64ea

; ----------------------------------------------------------------------
; DATOS enemigo_38: tipo 7 a la izquierda
;   0x64f0..0x6550  (96 bytes)
DATA_enemigo_38:
	defb 0e7h,000h,0f0h,000h,0ffh,000h	; 64f0
	defb 083h,018h,0e0h,00fh,07fh,000h	; 64f6
	defb 001h,06ch,0c0h,01ch,03fh,080h	; 64fc
	defb 001h,0fch,080h,032h,03fh,080h	; 6502
	defb 000h,03eh,000h,063h,03fh,000h	; 6508
	defb 0c0h,01ch,000h,064h,03fh,080h	; 650e
	defb 0c0h,01eh,000h,0d3h,07fh,000h	; 6514
	defb 080h,02dh,000h,085h,07fh,000h	; 651a
	defb 000h,047h,000h,0ceh,07fh,000h	; 6520
	defb 080h,00dh,000h,0a4h,07fh,000h	; 6526
	defb 080h,03bh,000h,0d1h,07fh,000h	; 652c
	defb 0c0h,003h,000h,0f6h,0ffh,000h	; 6532
	defb 0c0h,007h,001h,0fch,0ffh,000h	; 6538
	defb 0c0h,01fh,003h,060h,0ffh,000h	; 653e
	defb 0e0h,00eh,01fh,080h,0ffh,000h	; 6544
	defb 0f0h,000h,03fh,000h,0ffh,000h	; 654a

; ----------------------------------------------------------------------
; DATOS enemigo_39: tipo 7 a la izquierda
;   0x6550..0x65b0  (96 bytes)
DATA_enemigo_39:
	defb 0f9h,000h,0ffh,000h,0ffh,000h	; 6550
	defb 0e0h,006h,0ffh,000h,0ffh,000h	; 6556
	defb 0c0h,01bh,078h,000h,0ffh,000h	; 655c
	defb 080h,03fh,060h,007h,07fh,000h	; 6562
	defb 0c0h,00fh,000h,09ch,03fh,080h	; 6568
	defb 0f0h,007h,000h,032h,03fh,080h	; 656e
	defb 0f0h,007h,000h,0b3h,03fh,000h	; 6574
	defb 0e0h,00bh,000h,064h,03fh,080h	; 657a
	defb 0c0h,011h,000h,0d3h,07fh,000h	; 6580
	defb 0e0h,003h,000h,045h,03fh,000h	; 6586
	defb 0e0h,00eh,000h,0eeh,01fh,040h	; 658c
	defb 0f0h,000h,000h,0f5h,03fh,080h	; 6592
	defb 0f8h,001h,000h,0ffh,07fh,000h	; 6598
	defb 0f0h,007h,000h,0d8h,0ffh,000h	; 659e
	defb 0f8h,003h,007h,0a0h,0ffh,000h	; 65a4
	defb 0fch,000h,01fh,000h,0ffh,000h	; 65aa

; ----------------------------------------------------------------------
; DATOS enemigo_40: tipo 7 a la izquierda
;   0x65b0..0x6610  (96 bytes)
DATA_enemigo_40:
	defb 0feh,000h,07fh,000h,0ffh,000h	; 65b0
	defb 0f8h,001h,03fh,080h,0ffh,000h	; 65b6
	defb 0f0h,006h,01eh,0c0h,03fh,000h	; 65bc
	defb 0e0h,00fh,018h,0c1h,01fh,0c0h	; 65c2
	defb 0f0h,003h,000h,0e7h,00fh,020h	; 65c8
	defb 0fch,001h,000h,0cch,00fh,0a0h	; 65ce
	defb 0fch,001h,000h,0ech,00fh,0c0h	; 65d4
	defb 0f8h,002h,000h,0d9h,00fh,020h	; 65da
	defb 0f0h,004h,000h,074h,01fh,0c0h	; 65e0
	defb 0f8h,000h,000h,0d1h,00fh,040h	; 65e6
	defb 0f8h,003h,000h,0bbh,007h,090h	; 65ec
	defb 0fch,000h,000h,03dh,00fh,060h	; 65f2
	defb 0fch,000h,000h,07fh,01fh,0c0h	; 65f8
	defb 0fch,001h,000h,0f6h,03fh,000h	; 65fe
	defb 0feh,000h,001h,0e8h,0ffh,000h	; 6604
	defb 0ffh,000h,007h,000h,0ffh,000h	; 660a

; ----------------------------------------------------------------------
; DATOS enemigo_41: tipo 7 a la izquierda
;   0x6610..0x6670  (96 bytes)
DATA_enemigo_41:
	defb 0ffh,000h,09fh,000h,0c3h,000h	; 6610
	defb 0feh,000h,00fh,060h,081h,03ch	; 6616
	defb 0fch,001h,007h,0b0h,000h,072h	; 661c
	defb 0f8h,003h,006h,0f0h,000h,0cah	; 6622
	defb 0fch,000h,000h,0f9h,000h,08ch	; 6628
	defb 0ffh,000h,000h,071h,000h,092h	; 662e
	defb 0ffh,000h,000h,07bh,001h,04ch	; 6634
	defb 0feh,000h,000h,0b6h,001h,014h	; 663a
	defb 0fch,001h,000h,01fh,001h,038h	; 6640
	defb 0feh,000h,000h,036h,001h,090h	; 6646
	defb 0feh,000h,000h,0efh,001h,044h	; 664c
	defb 0ffh,000h,000h,00fh,003h,0d8h	; 6652
	defb 0ffh,000h,080h,01fh,007h,0f0h	; 6658
	defb 0ffh,000h,000h,07dh,00fh,080h	; 665e
	defb 0ffh,000h,080h,03ah,07fh,000h	; 6664
	defb 0ffh,000h,0c1h,000h,0ffh,000h	; 666a

; ----------------------------------------------------------------------
; DATOS enemigo_42: tipo 7 a la derecha
;   0x6670..0x66d0  (96 bytes)
DATA_enemigo_42:
	defb 0c3h,000h,0f9h,000h,0ffh,000h	; 6670
	defb 081h,03ch,0f0h,006h,07fh,000h	; 6676
	defb 000h,04eh,0e0h,00dh,03fh,080h	; 667c
	defb 000h,053h,060h,00fh,01fh,0c0h	; 6682
	defb 000h,031h,000h,09fh,03fh,000h	; 6688
	defb 000h,049h,000h,08eh,0ffh,000h	; 668e
	defb 080h,032h,000h,0deh,0ffh,000h	; 6694
	defb 080h,028h,000h,06dh,07fh,000h	; 669a
	defb 080h,01ch,000h,0f8h,03fh,080h	; 66a0
	defb 080h,009h,000h,06ch,07fh,000h	; 66a6
	defb 080h,022h,000h,0f7h,07fh,000h	; 66ac
	defb 0c0h,01bh,000h,0f0h,0ffh,000h	; 66b2
	defb 0e0h,00fh,001h,0f8h,0ffh,000h	; 66b8
	defb 0f0h,001h,000h,0beh,0ffh,000h	; 66be
	defb 0feh,000h,001h,05ch,0ffh,000h	; 66c4
	defb 0ffh,000h,083h,000h,0ffh,000h	; 66ca

; ----------------------------------------------------------------------
; DATOS enemigo_43: tipo 7 a la derecha
;   0x66d0..0x6730  (96 bytes)
DATA_enemigo_43:
	defb 0ffh,000h,0feh,000h,07fh,000h	; 66d0
	defb 0ffh,000h,0fch,001h,01fh,080h	; 66d6
	defb 0fch,000h,078h,003h,00fh,060h	; 66dc
	defb 0f8h,003h,018h,083h,007h,0f0h	; 66e2
	defb 0f0h,004h,000h,0e7h,00fh,0c0h	; 66e8
	defb 0f0h,005h,000h,033h,03fh,080h	; 66ee
	defb 0f0h,003h,000h,037h,03fh,080h	; 66f4
	defb 0f0h,004h,000h,09bh,01fh,040h	; 66fa
	defb 0f8h,003h,000h,02eh,00fh,020h	; 6700
	defb 0f0h,002h,000h,08bh,01fh,000h	; 6706
	defb 0e0h,009h,000h,0ddh,01fh,0c0h	; 670c
	defb 0f0h,006h,000h,0bch,03fh,000h	; 6712
	defb 0f8h,003h,000h,0feh,03fh,000h	; 6718
	defb 0fch,000h,000h,06fh,03fh,080h	; 671e
	defb 0ffh,000h,080h,017h,07fh,000h	; 6724
	defb 0ffh,000h,0e0h,000h,0ffh,000h	; 672a

; ----------------------------------------------------------------------
; DATOS enemigo_44: tipo 7 a la derecha
;   0x6730..0x6790  (96 bytes)
DATA_enemigo_44:
	defb 0ffh,000h,0ffh,000h,09fh,000h	; 6730
	defb 0ffh,000h,0ffh,000h,007h,060h	; 6736
	defb 0ffh,000h,01eh,000h,003h,0d8h	; 673c
	defb 0feh,000h,006h,0e0h,001h,0fch	; 6742
	defb 0fch,001h,000h,039h,003h,0f0h	; 6748
	defb 0fch,001h,000h,04ch,00fh,0e0h	; 674e
	defb 0fch,000h,000h,0cdh,00fh,0e0h	; 6754
	defb 0fch,001h,000h,026h,007h,0d0h	; 675a
	defb 0feh,000h,000h,0cbh,003h,088h	; 6760
	defb 0fch,000h,000h,0a2h,007h,0c0h	; 6766
	defb 0f8h,002h,000h,077h,007h,070h	; 676c
	defb 0fch,001h,000h,0afh,00fh,000h	; 6772
	defb 0feh,000h,000h,0ffh,01fh,080h	; 6778
	defb 0ffh,000h,000h,01bh,00fh,0e0h	; 677e
	defb 0ffh,000h,0e0h,005h,01fh,0c0h	; 6784
	defb 0ffh,000h,0f8h,000h,03fh,000h	; 678a

; ----------------------------------------------------------------------
; DATOS enemigo_45: tipo 7 a la derecha
;   0x6790..0x67f0  (96 bytes)
DATA_enemigo_45:
	defb 0ffh,000h,00fh,000h,0e7h,000h	; 6790
	defb 0feh,000h,007h,0f0h,0c1h,018h	; 6796
	defb 0fch,001h,003h,038h,080h,036h	; 679c
	defb 0fch,001h,001h,04ch,080h,03fh	; 67a2
	defb 0fch,000h,000h,0c6h,000h,07ch	; 67a8
	defb 0fch,001h,000h,026h,003h,038h	; 67ae
	defb 0feh,000h,000h,0cbh,003h,078h	; 67b4
	defb 0feh,000h,000h,0a1h,001h,0b4h	; 67ba
	defb 0feh,000h,000h,073h,000h,0e2h	; 67c0
	defb 0feh,000h,000h,025h,001h,0b0h	; 67c6
	defb 0feh,000h,000h,08bh,001h,0dch	; 67cc
	defb 0ffh,000h,000h,06fh,003h,0c0h	; 67d2
	defb 0ffh,000h,080h,03fh,003h,0e0h	; 67d8
	defb 0ffh,000h,0c0h,006h,003h,0f8h	; 67de
	defb 0ffh,000h,0f8h,001h,007h,070h	; 67e4
	defb 0ffh,000h,0fch,000h,00fh,000h	; 67ea

; ----------------------------------------------------------------------
; DATOS enemigo_46: tipo 8 a la izquierda
;   0x67f0..0x6850  (96 bytes)
DATA_enemigo_46:
	defb 0dfh,000h,0f0h,000h,0ffh,000h	; 67f0
	defb 08fh,020h,0e0h,00fh,07fh,000h	; 67f6
	defb 0c7h,010h,0c0h,01ch,03fh,080h	; 67fc
	defb 0c3h,018h,080h,031h,03fh,080h	; 6802
	defb 0e1h,00ch,000h,06bh,03fh,000h	; 6808
	defb 0f1h,004h,000h,050h,03fh,080h	; 680e
	defb 0f0h,002h,000h,0cbh,07fh,000h	; 6814
	defb 0c0h,00ch,000h,0deh,0ffh,000h	; 681a
	defb 080h,036h,001h,084h,0ffh,000h	; 6820
	defb 000h,06eh,000h,08ah,0ffh,000h	; 6826
	defb 080h,00dh,000h,0a6h,07fh,000h	; 682c
	defb 0f0h,007h,000h,0d8h,03fh,080h	; 6832
	defb 0f8h,003h,000h,0ffh,07fh,000h	; 6838
	defb 0fch,001h,000h,07eh,0ffh,000h	; 683e
	defb 0feh,000h,001h,0a8h,0ffh,000h	; 6844
	defb 0ffh,000h,007h,000h,0ffh,000h	; 684a

; ----------------------------------------------------------------------
; DATOS enemigo_47: tipo 8 a la izquierda
;   0x6850..0x68b0  (96 bytes)
DATA_enemigo_47:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6850
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6856
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 685c
	defb 0f1h,000h,0feh,000h,03fh,000h	; 6862
	defb 0e0h,00eh,0f8h,001h,01fh,0c0h	; 6868
	defb 0f0h,003h,070h,007h,00fh,020h	; 686e
	defb 0fch,000h,020h,08ch,00fh,060h	; 6874
	defb 0f0h,003h,000h,01ah,00fh,0c0h	; 687a
	defb 0e0h,00dh,000h,0b4h,00fh,020h	; 6880
	defb 0c0h,01bh,000h,0a2h,01fh,0c0h	; 6886
	defb 0e0h,003h,000h,069h,01fh,080h	; 688c
	defb 0fch,001h,000h,0f6h,00fh,020h	; 6892
	defb 0feh,000h,000h,0ffh,01fh,0c0h	; 6898
	defb 0ffh,000h,000h,05fh,03fh,080h	; 689e
	defb 0ffh,000h,080h,02ah,07fh,000h	; 68a4
	defb 0ffh,000h,0c1h,000h,0ffh,000h	; 68aa

; ----------------------------------------------------------------------
; DATOS enemigo_48: tipo 8 a la izquierda
;   0x68b0..0x6910  (96 bytes)
DATA_enemigo_48:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 68b0
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 68b6
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 68bc
	defb 0fch,000h,07fh,000h,08fh,000h	; 68c2
	defb 0f8h,003h,03eh,080h,007h,070h	; 68c8
	defb 0fch,000h,01ch,0c1h,003h,0c8h	; 68ce
	defb 0ffh,000h,008h,023h,003h,018h	; 68d4
	defb 0fch,000h,000h,0c6h,003h,0b0h	; 68da
	defb 0f8h,003h,000h,06dh,003h,008h	; 68e0
	defb 0f0h,006h,000h,0e8h,007h,0b0h	; 68e6
	defb 0f8h,000h,000h,0dah,007h,060h	; 68ec
	defb 0ffh,000h,000h,07dh,003h,088h	; 68f2
	defb 0ffh,000h,080h,03fh,007h,0f0h	; 68f8
	defb 0ffh,000h,0c0h,017h,00fh,0e0h	; 68fe
	defb 0ffh,000h,0e0h,00ah,01fh,080h	; 6904
	defb 0ffh,000h,0f0h,000h,07fh,000h	; 690a

; ----------------------------------------------------------------------
; DATOS enemigo_49: tipo 8 a la izquierda
;   0x6910..0x6970  (96 bytes)
DATA_enemigo_49:
	defb 0ffh,000h,07fh,000h,0c3h,000h	; 6910
	defb 0feh,000h,03fh,080h,081h,03ch	; 6916
	defb 0ffh,000h,01fh,040h,000h,072h	; 691c
	defb 0ffh,000h,00eh,060h,000h,0c6h	; 6922
	defb 0ffh,000h,084h,031h,000h,0ach	; 6928
	defb 0ffh,000h,0c4h,011h,000h,042h	; 692e
	defb 0ffh,000h,0c0h,00bh,001h,02ch	; 6934
	defb 0ffh,000h,000h,033h,003h,078h	; 693a
	defb 0feh,000h,000h,0dah,007h,010h	; 6940
	defb 0fch,001h,000h,0bah,003h,028h	; 6946
	defb 0feh,000h,000h,036h,001h,098h	; 694c
	defb 0ffh,000h,0c0h,01fh,000h,062h	; 6952
	defb 0ffh,000h,0e0h,00fh,001h,0fch	; 6958
	defb 0ffh,000h,0f0h,005h,003h,0f8h	; 695e
	defb 0ffh,000h,0f8h,002h,007h,0a0h	; 6964
	defb 0ffh,000h,0fch,000h,01fh,000h	; 696a

; ----------------------------------------------------------------------
; DATOS enemigo_50: tipo 8 a la derecha
;   0x6970..0x69d0  (96 bytes)
DATA_enemigo_50:
	defb 0c3h,000h,0feh,000h,0ffh,000h	; 6970
	defb 081h,03ch,0fch,001h,07fh,000h	; 6976
	defb 000h,04eh,0f8h,002h,0ffh,000h	; 697c
	defb 000h,063h,070h,006h,0ffh,000h	; 6982
	defb 000h,035h,021h,08ch,0ffh,000h	; 6988
	defb 000h,042h,023h,088h,0ffh,000h	; 698e
	defb 080h,034h,003h,0d0h,0ffh,000h	; 6994
	defb 0c0h,01eh,000h,0cch,0ffh,000h	; 699a
	defb 0e0h,008h,000h,05bh,07fh,000h	; 69a0
	defb 0c0h,014h,000h,05dh,03fh,080h	; 69a6
	defb 080h,019h,000h,06ch,07fh,000h	; 69ac
	defb 000h,046h,003h,0f8h,0ffh,000h	; 69b2
	defb 080h,03fh,007h,0f0h,0ffh,000h	; 69b8
	defb 0c0h,01fh,00fh,0a0h,0ffh,000h	; 69be
	defb 0e0h,005h,01fh,040h,0ffh,000h	; 69c4
	defb 0f8h,000h,03fh,000h,0ffh,000h	; 69ca

; ----------------------------------------------------------------------
; DATOS enemigo_51: tipo 8 a la derecha
;   0x69d0..0x6a30  (96 bytes)
DATA_enemigo_51:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 69d0
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 69d6
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 69dc
	defb 0f1h,000h,0feh,000h,03fh,000h	; 69e2
	defb 0e0h,00eh,07ch,001h,01fh,0c0h	; 69e8
	defb 0c0h,013h,038h,083h,03fh,000h	; 69ee
	defb 0c0h,018h,010h,0c4h,0ffh,000h	; 69f4
	defb 0c0h,00dh,000h,063h,03fh,000h	; 69fa
	defb 0c0h,010h,000h,0b6h,01fh,0c0h	; 6a00
	defb 0e0h,00dh,000h,017h,00fh,060h	; 6a06
	defb 0e0h,006h,000h,05bh,01fh,000h	; 6a0c
	defb 0c0h,011h,000h,0beh,0ffh,000h	; 6a12
	defb 0e0h,00fh,001h,0fch,0ffh,000h	; 6a18
	defb 0f0h,007h,003h,0e8h,0ffh,000h	; 6a1e
	defb 0f8h,001h,007h,050h,0ffh,000h	; 6a24
	defb 0feh,000h,00fh,000h,0ffh,000h	; 6a2a

; ----------------------------------------------------------------------
; DATOS enemigo_52: tipo 8 a la derecha
;   0x6a30..0x6a90  (96 bytes)
DATA_enemigo_52:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6a30
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6a36
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6a3c
	defb 0fch,000h,07fh,000h,08fh,000h	; 6a42
	defb 0f8h,003h,01fh,080h,007h,070h	; 6a48
	defb 0f0h,004h,00eh,0e0h,00fh,0c0h	; 6a4e
	defb 0f0h,006h,004h,031h,03fh,000h	; 6a54
	defb 0f0h,003h,000h,058h,00fh,0c0h	; 6a5a
	defb 0f0h,004h,000h,02dh,007h,0b0h	; 6a60
	defb 0f8h,003h,000h,045h,003h,0d8h	; 6a66
	defb 0f8h,001h,000h,096h,007h,0c0h	; 6a6c
	defb 0f0h,004h,000h,06fh,03fh,080h	; 6a72
	defb 0f8h,003h,000h,0ffh,07fh,000h	; 6a78
	defb 0fch,001h,000h,0fah,0ffh,000h	; 6a7e
	defb 0feh,000h,001h,054h,0ffh,000h	; 6a84
	defb 0ffh,000h,083h,000h,0ffh,000h	; 6a8a

; ----------------------------------------------------------------------
; DATOS enemigo_53: tipo 8 a la derecha
;   0x6a90..0x6af0  (96 bytes)
DATA_enemigo_53:
	defb 0ffh,000h,00fh,000h,0fbh,000h	; 6a90
	defb 0feh,000h,007h,0f0h,0f1h,004h	; 6a96
	defb 0fch,001h,003h,038h,0e3h,008h	; 6a9c
	defb 0fch,001h,001h,08ch,0c3h,018h	; 6aa2
	defb 0fch,000h,000h,0d6h,087h,030h	; 6aa8
	defb 0fch,001h,000h,00ah,08fh,020h	; 6aae
	defb 0feh,000h,000h,0d3h,00fh,040h	; 6ab4
	defb 0ffh,000h,000h,07bh,003h,030h	; 6aba
	defb 0ffh,000h,080h,021h,001h,06ch	; 6ac0
	defb 0ffh,000h,000h,051h,000h,076h	; 6ac6
	defb 0feh,000h,000h,065h,001h,0b0h	; 6acc
	defb 0fch,001h,000h,01bh,00fh,0e0h	; 6ad2
	defb 0feh,000h,000h,0ffh,01fh,0c0h	; 6ad8
	defb 0ffh,000h,000h,07eh,03fh,080h	; 6ade
	defb 0ffh,000h,080h,015h,07fh,000h	; 6ae4
	defb 0ffh,000h,0e0h,000h,0ffh,000h	; 6aea

; ----------------------------------------------------------------------
; DATOS enemigo_54: tipo 9 a la izquierda
;   0x6af0..0x6b50  (96 bytes)
DATA_enemigo_54:
	defb 0ffh,000h,0fch,001h,07fh,000h	; 6af0
	defb 0ffh,000h,0f0h,002h,07fh,000h	; 6af6
	defb 0ffh,000h,0e0h,00ch,03fh,080h	; 6afc
	defb 0ffh,000h,0c0h,018h,03fh,080h	; 6b02
	defb 0c7h,000h,080h,031h,03fh,000h	; 6b08
	defb 083h,038h,080h,026h,03fh,080h	; 6b0e
	defb 001h,04ch,000h,031h,03fh,080h	; 6b14
	defb 000h,004h,000h,099h,07fh,000h	; 6b1a
	defb 000h,056h,000h,08ch,07fh,000h	; 6b20
	defb 080h,035h,000h,0d9h,07fh,000h	; 6b26
	defb 080h,022h,000h,0f2h,0ffh,000h	; 6b2c
	defb 0c0h,013h,000h,0f8h,0ffh,000h	; 6b32
	defb 0e0h,001h,000h,0aeh,0ffh,000h	; 6b38
	defb 0feh,000h,000h,051h,07fh,000h	; 6b3e
	defb 0ffh,000h,082h,018h,0ffh,000h	; 6b44
	defb 0ffh,000h,0e7h,000h,0ffh,000h	; 6b4a

; ----------------------------------------------------------------------
; DATOS enemigo_55: tipo 9 a la izquierda
;   0x6b50..0x6bb0  (96 bytes)
DATA_enemigo_55:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6b50
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6b56
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6b5c
	defb 0ffh,000h,0feh,000h,07fh,000h	; 6b62
	defb 0ffh,000h,0f8h,001h,03fh,080h	; 6b68
	defb 0ffh,000h,0f0h,006h,03fh,000h	; 6b6e
	defb 0e1h,000h,0a0h,00ch,01fh,040h	; 6b74
	defb 0c0h,01eh,000h,05dh,00fh,0a0h	; 6b7a
	defb 080h,033h,000h,046h,00fh,060h	; 6b80
	defb 080h,022h,000h,0ech,01fh,040h	; 6b86
	defb 0c0h,015h,000h,079h,03fh,080h	; 6b8c
	defb 0e0h,00dh,000h,0fch,03fh,080h	; 6b92
	defb 0e0h,008h,000h,0d7h,03fh,000h	; 6b98
	defb 0f1h,004h,000h,028h,03fh,080h	; 6b9e
	defb 0f3h,000h,0c0h,00ch,07fh,000h	; 6ba4
	defb 0ffh,000h,0f3h,000h,0ffh,000h	; 6baa

; ----------------------------------------------------------------------
; DATOS enemigo_56: tipo 9 a la izquierda
;   0x6bb0..0x6c10  (96 bytes)
DATA_enemigo_56:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6bb0
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6bb6
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6bbc
	defb 0ffh,000h,0ffh,000h,0cfh,000h	; 6bc2
	defb 0ffh,000h,0ffh,000h,007h,030h	; 6bc8
	defb 0ffh,000h,0fch,000h,007h,0c0h	; 6bce
	defb 0fch,000h,030h,001h,003h,088h	; 6bd4
	defb 0f8h,003h,000h,0cbh,001h,0b4h	; 6bda
	defb 0f0h,006h,000h,068h,001h,0cch	; 6be0
	defb 0f0h,004h,000h,05dh,003h,088h	; 6be6
	defb 0f8h,002h,000h,0afh,007h,030h	; 6bec
	defb 0fch,001h,000h,0bfh,007h,090h	; 6bf2
	defb 0fch,001h,000h,01ah,00fh,0e0h	; 6bf8
	defb 0feh,000h,000h,085h,007h,010h	; 6bfe
	defb 0ffh,000h,078h,001h,00fh,080h	; 6c04
	defb 0ffh,000h,0feh,000h,07fh,000h	; 6c0a

; ----------------------------------------------------------------------
; DATOS enemigo_57: tipo 9 a la izquierda
;   0x6c10..0x6c70  (96 bytes)
DATA_enemigo_57:
	defb 0ffh,000h,0ffh,000h,0f1h,004h	; 6c10
	defb 0ffh,000h,0ffh,000h,0c1h,008h	; 6c16
	defb 0ffh,000h,0ffh,000h,080h,032h	; 6c1c
	defb 0ffh,000h,0ffh,000h,000h,062h	; 6c22
	defb 0ffh,000h,01eh,000h,000h,0c4h	; 6c28
	defb 0feh,000h,00eh,0e0h,000h,09ah	; 6c2e
	defb 0fch,001h,000h,030h,000h,0c6h	; 6c34
	defb 0fch,000h,000h,012h,001h,064h	; 6c3a
	defb 0fch,001h,000h,05ah,001h,030h	; 6c40
	defb 0feh,000h,000h,0d7h,001h,064h	; 6c46
	defb 0feh,000h,000h,08bh,003h,0c8h	; 6c4c
	defb 0ffh,000h,000h,04fh,003h,0e0h	; 6c52
	defb 0ffh,000h,0b0h,006h,003h,0b8h	; 6c58
	defb 0ffh,000h,0f8h,001h,001h,044h	; 6c5e
	defb 0ffh,000h,0feh,000h,00bh,060h	; 6c64
	defb 0ffh,000h,0ffh,000h,09fh,000h	; 6c6a

; ----------------------------------------------------------------------
; DATOS enemigo_58: tipo 9 a la derecha
;   0x6c70..0x6cd0  (96 bytes)
DATA_enemigo_58:
	defb 08fh,020h,0ffh,000h,0ffh,000h	; 6c70
	defb 083h,010h,0ffh,000h,0ffh,000h	; 6c76
	defb 001h,04ch,0ffh,000h,0ffh,000h	; 6c7c
	defb 000h,046h,0ffh,000h,0ffh,000h	; 6c82
	defb 000h,023h,078h,000h,0ffh,000h	; 6c88
	defb 000h,059h,070h,007h,07fh,000h	; 6c8e
	defb 000h,063h,000h,00ch,03fh,080h	; 6c94
	defb 080h,026h,000h,048h,03fh,000h	; 6c9a
	defb 080h,00ch,000h,05ah,03fh,080h	; 6ca0
	defb 080h,026h,000h,0ebh,07fh,000h	; 6ca6
	defb 0c0h,013h,000h,0d1h,07fh,000h	; 6cac
	defb 0c0h,007h,000h,0f2h,0ffh,000h	; 6cb2
	defb 0c0h,01dh,00dh,060h,0ffh,000h	; 6cb8
	defb 080h,022h,01fh,080h,0ffh,000h	; 6cbe
	defb 0d0h,006h,07fh,000h,0ffh,000h	; 6cc4
	defb 0f9h,000h,0ffh,000h,0ffh,000h	; 6cca

; ----------------------------------------------------------------------
; DATOS enemigo_59: tipo 9 a la derecha
;   0x6cd0..0x6d30  (96 bytes)
DATA_enemigo_59:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6cd0
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6cd6
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6cdc
	defb 0f3h,000h,0ffh,000h,0ffh,000h	; 6ce2
	defb 0e0h,00ch,0ffh,000h,0ffh,000h	; 6ce8
	defb 0e0h,003h,03fh,000h,0ffh,000h	; 6cee
	defb 0c0h,011h,00ch,080h,03fh,000h	; 6cf4
	defb 080h,02dh,000h,0d3h,01fh,0c0h	; 6cfa
	defb 080h,033h,000h,016h,00fh,060h	; 6d00
	defb 0c0h,011h,000h,0bah,00fh,020h	; 6d06
	defb 0e0h,00ch,000h,0f5h,01fh,040h	; 6d0c
	defb 0e0h,009h,000h,0fdh,03fh,080h	; 6d12
	defb 0f0h,007h,000h,058h,03fh,080h	; 6d18
	defb 0e0h,008h,000h,0a1h,07fh,000h	; 6d1e
	defb 0f0h,001h,01eh,080h,0ffh,000h	; 6d24
	defb 0feh,000h,07fh,000h,0ffh,000h	; 6d2a

; ----------------------------------------------------------------------
; DATOS enemigo_60: tipo 9 a la derecha
;   0x6d30..0x6d90  (96 bytes)
DATA_enemigo_60:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6d30
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6d36
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6d3c
	defb 0feh,000h,07fh,000h,0ffh,000h	; 6d42
	defb 0fch,001h,01fh,080h,0ffh,000h	; 6d48
	defb 0fch,000h,00fh,060h,0ffh,000h	; 6d4e
	defb 0f8h,002h,005h,030h,087h,000h	; 6d54
	defb 0f0h,005h,000h,0bah,003h,078h	; 6d5a
	defb 0f0h,006h,000h,062h,001h,0cch	; 6d60
	defb 0f8h,002h,000h,037h,001h,044h	; 6d66
	defb 0fch,001h,000h,09eh,003h,0a8h	; 6d6c
	defb 0fch,001h,000h,03fh,007h,0b0h	; 6d72
	defb 0fch,000h,000h,0ebh,007h,010h	; 6d78
	defb 0fch,001h,000h,014h,08fh,020h	; 6d7e
	defb 0feh,000h,003h,030h,0cfh,000h	; 6d84
	defb 0ffh,000h,0cfh,000h,0ffh,000h	; 6d8a

; ----------------------------------------------------------------------
; DATOS enemigo_61: tipo 9 a la derecha
;   0x6d90..0x6df0  (96 bytes)
DATA_enemigo_61:
	defb 0feh,000h,03fh,080h,0ffh,000h	; 6d90
	defb 0feh,000h,00fh,040h,0ffh,000h	; 6d96
	defb 0fch,001h,007h,030h,0ffh,000h	; 6d9c
	defb 0fch,001h,003h,018h,0ffh,000h	; 6da2
	defb 0fch,000h,001h,08ch,0e3h,000h	; 6da8
	defb 0fch,001h,001h,064h,0c1h,01ch	; 6dae
	defb 0fch,001h,000h,08ch,080h,032h	; 6db4
	defb 0feh,000h,000h,099h,000h,020h	; 6dba
	defb 0feh,000h,000h,031h,000h,06ah	; 6dc0
	defb 0feh,000h,000h,09bh,001h,0ach	; 6dc6
	defb 0ffh,000h,000h,04fh,001h,044h	; 6dcc
	defb 0ffh,000h,000h,01fh,003h,0c8h	; 6dd2
	defb 0ffh,000h,000h,075h,007h,080h	; 6dd8
	defb 0feh,000h,000h,08ah,07fh,000h	; 6dde
	defb 0ffh,000h,041h,018h,0ffh,000h	; 6de4
	defb 0ffh,000h,0e7h,000h,0ffh,000h	; 6dea

; ----------------------------------------------------------------------
; DATOS enemigo_62: revienta 0
;   0x6df0..0x6e50  (96 bytes)
DATA_enemigo_62:
	defb 0ffh,000h,0bfh,000h,0ffh,000h	; 6df0
	defb 0f7h,000h,01eh,040h,0ffh,000h	; 6df6
	defb 0e3h,008h,00ch,021h,07fh,000h	; 6dfc
	defb 0f1h,000h,008h,040h,0ffh,000h	; 6e02
	defb 0f8h,002h,001h,074h,0ffh,000h	; 6e08
	defb 0fch,000h,003h,028h,0ffh,000h	; 6e0e
	defb 0f0h,001h,003h,078h,0ffh,000h	; 6e14
	defb 080h,00eh,000h,0f4h,07fh,000h	; 6e1a
	defb 000h,057h,000h,0aeh,03fh,080h	; 6e20
	defb 080h,001h,000h,040h,07fh,000h	; 6e26
	defb 0fch,000h,003h,0a8h,0ffh,000h	; 6e2c
	defb 0fch,001h,001h,074h,0ffh,000h	; 6e32
	defb 0f8h,000h,000h,060h,0ffh,000h	; 6e38
	defb 0f1h,004h,01ch,041h,07fh,000h	; 6e3e
	defb 0fbh,000h,01eh,040h,0ffh,000h	; 6e44
	defb 0ffh,000h,0bfh,000h,0ffh,000h	; 6e4a

; ----------------------------------------------------------------------
; DATOS enemigo_63: revienta 1
;   0x6e50..0x6eb0  (96 bytes)
DATA_enemigo_63:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6e50
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6e56
	defb 0ffh,000h,0bfh,000h,0ffh,000h	; 6e5c
	defb 0ffh,000h,01bh,040h,0ffh,000h	; 6e62
	defb 0f9h,000h,011h,044h,0ffh,000h	; 6e68
	defb 0f8h,002h,003h,000h,0ffh,000h	; 6e6e
	defb 0fch,001h,007h,050h,0ffh,000h	; 6e74
	defb 0f0h,000h,000h,0e0h,0ffh,000h	; 6e7a
	defb 0e0h,00bh,000h,0adh,07fh,000h	; 6e80
	defb 0f0h,001h,000h,070h,0ffh,000h	; 6e86
	defb 0feh,000h,003h,0d8h,0ffh,000h	; 6e8c
	defb 0fch,001h,001h,044h,0ffh,000h	; 6e92
	defb 0f8h,002h,01bh,000h,0ffh,000h	; 6e98
	defb 0fdh,000h,01fh,040h,0ffh,000h	; 6e9e
	defb 0ffh,000h,0bfh,000h,0ffh,000h	; 6ea4
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6eaa

; ----------------------------------------------------------------------
; DATOS enemigo_64: revienta 2
;   0x6eb0..0x6f10  (96 bytes)
DATA_enemigo_64:
	defb 0efh,000h,0bfh,000h,07fh,000h	; 6eb0
	defb 0c7h,010h,01eh,040h,03fh,080h	; 6eb6
	defb 0e3h,000h,00ch,020h,07fh,000h	; 6ebc
	defb 0f1h,004h,008h,042h,0ffh,000h	; 6ec2
	defb 0f8h,002h,001h,074h,0ffh,000h	; 6ec8
	defb 0fch,000h,003h,0a8h,0ffh,000h	; 6ece
	defb 0f0h,001h,003h,078h,0ffh,000h	; 6ed4
	defb 080h,00eh,000h,0f4h,07fh,000h	; 6eda
	defb 000h,057h,000h,0eeh,03fh,080h	; 6ee0
	defb 080h,001h,000h,040h,07fh,000h	; 6ee6
	defb 0fch,000h,003h,0a8h,0ffh,000h	; 6eec
	defb 0fch,001h,001h,074h,0ffh,000h	; 6ef2
	defb 0f8h,000h,008h,062h,0ffh,000h	; 6ef8
	defb 0f1h,004h,01ch,041h,07fh,000h	; 6efe
	defb 0fbh,000h,01eh,040h,0ffh,000h	; 6f04
	defb 0ffh,000h,0bfh,000h,0ffh,000h	; 6f0a

; ----------------------------------------------------------------------
; DATOS enemigo_65: revienta 3, aparece 2
;   0x6f10..0x6f70  (96 bytes)
DATA_enemigo_65:
	defb 0ffh,000h,0bfh,000h,0ffh,000h	; 6f10
	defb 0f7h,000h,01fh,040h,0ffh,000h	; 6f16
	defb 0e2h,008h,00dh,0e0h,0ffh,000h	; 6f1c
	defb 0f7h,000h,008h,042h,0ffh,000h	; 6f22
	defb 0fbh,000h,005h,050h,0ffh,000h	; 6f28
	defb 0f2h,000h,003h,000h,0ffh,000h	; 6f2e
	defb 0f0h,001h,00dh,040h,0ffh,000h	; 6f34
	defb 0a0h,008h,008h,042h,0ffh,000h	; 6f3a
	defb 000h,05ch,000h,0f5h,07fh,000h	; 6f40
	defb 0a0h,009h,000h,062h,0ffh,000h	; 6f46
	defb 0f0h,000h,001h,020h,0ffh,000h	; 6f4c
	defb 0f0h,004h,011h,044h,0ffh,000h	; 6f52
	defb 0f0h,004h,010h,004h,0ffh,000h	; 6f58
	defb 0e0h,00eh,018h,041h,07fh,000h	; 6f5e
	defb 0f0h,004h,01eh,040h,0ffh,000h	; 6f64
	defb 0fah,000h,03fh,000h,0ffh,000h	; 6f6a

; ----------------------------------------------------------------------
; DATOS enemigo_66: revienta 4, aparece 1, aparece 3, aparece 5
;   0x6f70..0x6fd0  (96 bytes)
DATA_enemigo_66:
	defb 0f7h,000h,0ffh,000h,0ffh,000h	; 6f70
	defb 0e3h,008h,0ffh,000h,0ffh,000h	; 6f76
	defb 0e3h,008h,0ffh,000h,0ffh,000h	; 6f7c
	defb 0c1h,01ch,0dfh,000h,0ffh,000h	; 6f82
	defb 0e3h,008h,08fh,020h,0ffh,000h	; 6f88
	defb 0f7h,000h,0c7h,000h,0ffh,000h	; 6f8e
	defb 0f3h,000h,047h,010h,0ffh,000h	; 6f94
	defb 0e0h,008h,005h,0b0h,0ffh,000h	; 6f9a
	defb 0c0h,014h,000h,062h,0ffh,000h	; 6fa0
	defb 0e0h,008h,000h,0a0h,0ffh,000h	; 6fa6
	defb 0f0h,001h,000h,012h,0ffh,000h	; 6fac
	defb 0f0h,004h,000h,047h,07fh,000h	; 6fb2
	defb 0f0h,004h,038h,002h,0ffh,000h	; 6fb8
	defb 0e0h,00eh,0fdh,000h,0ffh,000h	; 6fbe
	defb 0f1h,004h,0ffh,000h,0ffh,000h	; 6fc4
	defb 0fbh,000h,0ffh,000h,0ffh,000h	; 6fca

; ----------------------------------------------------------------------
; DATOS enemigo_67: revienta 5, aparece 0, aparece 4
;   0x6fd0..0x7030  (96 bytes)
DATA_enemigo_67:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6fd0
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6fd6
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 6fdc
	defb 0efh,000h,0ffh,000h,0ffh,000h	; 6fe2
	defb 0c7h,010h,0f7h,000h,0ffh,000h	; 6fe8
	defb 0efh,000h,0a3h,008h,0ffh,000h	; 6fee
	defb 0f7h,000h,017h,040h,0ffh,000h	; 6ff4
	defb 0e0h,008h,009h,040h,0ffh,000h	; 6ffa
	defb 0f0h,002h,000h,0f2h,0ffh,000h	; 7000
	defb 0fdh,000h,009h,040h,0ffh,000h	; 7006
	defb 0fdh,000h,0b3h,000h,0ffh,000h	; 700c
	defb 0f8h,002h,003h,048h,0ffh,000h	; 7012
	defb 0f0h,007h,003h,018h,0ffh,000h	; 7018
	defb 0f8h,002h,0e7h,000h,0ffh,000h	; 701e
	defb 0fdh,000h,0ffh,000h,0ffh,000h	; 7024
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 702a

; ----------------------------------------------------------------------
; DATOS dib_arma: El arma que tira Hundra: cuatro sprites de 8 x 8
;   0x7030..0x7050  (32 bytes)
DATA_dib_arma:
	defb 000h,058h,028h,050h,068h,004h,002h,000h	; 7030  .X(Ph...
	defb 000h,002h,004h,068h,050h,028h,058h,000h	; 7038  ...hP(X.
	defb 000h,040h,020h,016h,00ah,014h,01ah,000h	; 7040  .@ .....
	defb 000h,01ah,014h,00ah,016h,020h,040h,000h	; 7048  ..... @.

; ----------------------------------------------------------------------
; DATOS objeto_0: Objeto 0: la calavera
;   0x7050..0x70b0  (96 bytes)
DATA_objeto_0:
	defb 0fch,000h,00fh,000h,0ffh,000h	; 7050
	defb 0f0h,002h,003h,0b0h,0ffh,000h	; 7056
	defb 0e0h,00dh,001h,0fch,0ffh,000h	; 705c
	defb 0c0h,017h,000h,0feh,0ffh,000h	; 7062
	defb 080h,02fh,000h,0ffh,07fh,000h	; 7068
	defb 080h,02ch,000h,0f9h,07fh,000h	; 706e
	defb 000h,058h,000h,070h,03fh,080h	; 7074
	defb 000h,069h,000h,074h,03fh,080h	; 707a
	defb 000h,05ch,000h,0a9h,03fh,080h	; 7080
	defb 000h,06fh,000h,027h,07fh,000h	; 7086
	defb 000h,047h,000h,027h,07fh,000h	; 708c
	defb 080h,02bh,000h,0cdh,07fh,000h	; 7092
	defb 0c0h,014h,000h,0b6h,0ffh,000h	; 7098
	defb 0e0h,005h,000h,0dah,0ffh,000h	; 709e
	defb 0f8h,000h,001h,090h,0ffh,000h	; 70a4
	defb 0ffh,000h,00fh,000h,0ffh,000h	; 70aa

; ----------------------------------------------------------------------
; DATOS objeto_1: Objeto 1: el corazon con alas
;   0x70b0..0x7110  (96 bytes)
DATA_objeto_1:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 70b0
	defb 0e3h,000h,0ffh,000h,0ffh,000h	; 70b6
	defb 0c1h,01ch,0ffh,000h,0f1h,000h	; 70bc
	defb 080h,036h,0ffh,000h,0e0h,00ch	; 70c2
	defb 080h,021h,047h,000h,0c0h,01ah	; 70c8
	defb 000h,05ah,002h,0b8h,080h,034h	; 70ce
	defb 000h,056h,000h,0fdh,000h,04ah	; 70d4
	defb 000h,06dh,000h,07dh,001h,0ach	; 70da
	defb 080h,036h,000h,0fdh,003h,090h	; 70e0
	defb 0c8h,002h,000h,0fbh,003h,0b8h	; 70e6
	defb 0fch,000h,000h,0ffh,007h,090h	; 70ec
	defb 0ffh,000h,000h,07fh,06fh,000h	; 70f2
	defb 0ffh,000h,000h,05fh,07fh,000h	; 70f8
	defb 0ffh,000h,080h,02eh,0ffh,000h	; 70fe
	defb 0ffh,000h,0c1h,01ch,0ffh,000h	; 7104
	defb 0ffh,000h,0e3h,000h,0ffh,000h	; 710a

; ----------------------------------------------------------------------
; DATOS objeto_2: Objeto 2: el hacha
;   0x7110..0x7170  (96 bytes)
DATA_objeto_2:
	defb 0ffh,000h,0fch,000h,0ffh,000h	; 7110
	defb 0ffh,000h,0f0h,003h,079h,000h	; 7116
	defb 0ffh,000h,0e0h,00fh,020h,086h	; 711c
	defb 0ffh,000h,0e0h,00fh,000h,09eh	; 7122
	defb 0ffh,000h,0f0h,005h,001h,038h	; 7128
	defb 0ffh,000h,0f0h,003h,007h,0c0h	; 712e
	defb 0ffh,000h,0e0h,005h,007h,0e0h	; 7134
	defb 0ffh,000h,080h,018h,003h,0f8h	; 713a
	defb 0feh,000h,000h,079h,001h,0fch	; 7140
	defb 0f8h,001h,000h,0e3h,000h,0fah	; 7146
	defb 0e0h,007h,018h,083h,001h,0f4h	; 714c
	defb 080h,01eh,070h,007h,003h,0a8h	; 7152
	defb 001h,078h,0f0h,005h,007h,050h	; 7158
	defb 007h,060h,0f8h,002h,00fh,080h	; 715e
	defb 09fh,000h,0fch,000h,07fh,000h	; 7164
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 716a

; ----------------------------------------------------------------------
; DATOS objeto_3: Objeto 3: el racimo
;   0x7170..0x71d0  (96 bytes)
DATA_objeto_3:
	defb 0f8h,000h,0f0h,000h,0ffh,000h	; 7170
	defb 0f0h,007h,020h,00fh,07fh,000h	; 7176
	defb 0e0h,008h,002h,0d0h,03fh,080h	; 717c
	defb 0c0h,016h,005h,02ch,01fh,040h	; 7182
	defb 0c0h,014h,08ah,028h,08fh,040h	; 7188
	defb 081h,028h,005h,020h,007h,050h	; 718e
	defb 082h,020h,082h,010h,003h,088h	; 7194
	defb 085h,020h,040h,003h,001h,034h	; 719a
	defb 0cah,010h,080h,038h,041h,014h	; 71a0
	defb 0c5h,010h,000h,044h,0a1h,004h	; 71a6
	defb 0e0h,008h,000h,0b2h,051h,004h	; 71ac
	defb 0c0h,016h,008h,0a2h,0a3h,008h	; 71b2
	defb 088h,020h,010h,082h,047h,010h	; 71b8
	defb 081h,024h,000h,044h,00fh,0e0h	; 71be
	defb 0c3h,018h,083h,038h,01fh,000h	; 71c4
	defb 0e7h,000h,0c7h,000h,0ffh,000h	; 71ca

; ----------------------------------------------------------------------
; DATOS objeto_4: Objeto 4: la segunda llave
;   0x71d0..0x7230  (96 bytes)
DATA_objeto_4:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 71d0
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 71d6
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 71dc
	defb 0fch,000h,0ffh,000h,0ffh,000h	; 71e2
	defb 0f8h,003h,07fh,000h,0ffh,000h	; 71e8
	defb 0f0h,006h,03fh,000h,0ffh,000h	; 71ee
	defb 0e0h,00ch,01fh,0c0h,0ffh,000h	; 71f4
	defb 0e1h,00ch,000h,060h,003h,000h	; 71fa
	defb 0c3h,018h,080h,035h,001h,054h	; 7200
	defb 0c3h,018h,000h,03fh,003h,0f8h	; 7206
	defb 0c1h,018h,000h,068h,007h,0a0h	; 720c
	defb 0e0h,00ch,000h,04ch,01fh,0c0h	; 7212
	defb 0e0h,00ah,001h,0d4h,01fh,040h	; 7218
	defb 0f0h,005h,023h,088h,0bfh,000h	; 721e
	defb 0f8h,003h,037h,000h,0ffh,000h	; 7224
	defb 0fch,000h,0ffh,000h,0ffh,000h	; 722a

; ----------------------------------------------------------------------
; DATOS objeto_5: Objeto 5: la primera llave
;   0x7230..0x7290  (96 bytes)
DATA_objeto_5:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 7230
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 7236
	defb 0f1h,000h,0ffh,000h,0ffh,000h	; 723c
	defb 0e0h,00eh,0ffh,000h,0ffh,000h	; 7242
	defb 0c0h,017h,07fh,000h,0ffh,000h	; 7248
	defb 0c0h,009h,03fh,080h,0ffh,000h	; 724e
	defb 0c0h,010h,000h,0c0h,007h,000h	; 7254
	defb 0c2h,008h,000h,06ah,003h,0a8h	; 725a
	defb 0c3h,018h,000h,037h,007h,0f0h	; 7260
	defb 0c3h,008h,000h,05dh,00fh,040h	; 7266
	defb 0c2h,010h,000h,0c9h,03fh,080h	; 726c
	defb 0c0h,009h,026h,080h,03fh,080h	; 7272
	defb 0c0h,017h,07fh,000h,07fh,000h	; 7278
	defb 0e0h,00ah,0ffh,000h,0ffh,000h	; 727e
	defb 0f1h,000h,0ffh,000h,0ffh,000h	; 7284
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 728a

; ----------------------------------------------------------------------
; DATOS objeto_6: Objeto 6: la reliquia
;   0x7290..0x72f0  (96 bytes)
DATA_objeto_6:
	defb 0ffh,000h,0efh,000h,0ffh,000h	; 7290
	defb 0ffh,000h,0c7h,010h,0bfh,000h	; 7296
	defb 0ffh,000h,083h,038h,01fh,040h	; 729c
	defb 0ffh,000h,001h,054h,01fh,000h	; 72a2
	defb 0feh,000h,000h,0a6h,01fh,040h	; 72a8
	defb 0fch,001h,000h,03bh,01fh,040h	; 72ae
	defb 0f8h,003h,000h,050h,001h,0e0h	; 72b4
	defb 0f0h,004h,000h,0ebh,000h,0fah	; 72ba
	defb 0f0h,006h,000h,0c0h,001h,0c0h	; 72c0
	defb 0f8h,003h,000h,036h,01fh,040h	; 72c6
	defb 0fch,001h,000h,063h,01fh,040h	; 72cc
	defb 0feh,000h,000h,08eh,01fh,000h	; 72d2
	defb 0ffh,000h,001h,054h,01fh,040h	; 72d8
	defb 0ffh,000h,083h,028h,01fh,000h	; 72de
	defb 0ffh,000h,0c7h,010h,01fh,040h	; 72e4
	defb 0ffh,000h,0efh,000h,0bfh,000h	; 72ea

; ----------------------------------------------------------------------
; DATOS objeto_7: Objeto 7: el corazon roto
;   0x72f0..0x7350  (96 bytes)
DATA_objeto_7:
	defb 0ffh,000h,0ffh,000h,0ffh,000h	; 72f0
	defb 0ffh,000h,09ch,000h,0ffh,000h	; 72f6
	defb 0ffh,000h,008h,063h,07fh,000h	; 72fc
	defb 0feh,000h,000h,0f6h,03fh,080h	; 7302
	defb 0fch,001h,000h,0eeh,03fh,000h	; 7308
	defb 0fch,001h,000h,0dch,01fh,0c0h	; 730e
	defb 0f8h,003h,000h,0d9h,01fh,040h	; 7314
	defb 0f8h,003h,000h,0f9h,01fh,0c0h	; 731a
	defb 0f8h,003h,000h,0d2h,01fh,0c0h	; 7320
	defb 0fch,001h,000h,0a1h,03fh,080h	; 7326
	defb 0fch,001h,000h,0cbh,03fh,080h	; 732c
	defb 0feh,000h,000h,097h,07fh,000h	; 7332
	defb 0ffh,000h,000h,03eh,0ffh,000h	; 7338
	defb 0ffh,000h,081h,03ch,0ffh,000h	; 733e
	defb 0ffh,000h,0c3h,018h,0ffh,000h	; 7344
	defb 0ffh,000h,0e7h,000h,0ffh,000h	; 734a

; ----------------------------------------------------------------------
; DATOS hab_6_0: Habitacion 6,0 (fila, columna). Tres bytes por pieza y un
;   0xFF
;   0x7350..0x7375  (37 bytes)

; ----------------------------------------------------------------------
; ===== LAS HABITACIONES =====
; ----------------------------------------------------------------------
DATA_hab_6_0:
	defb 027h,021h,001h	; 7350
	defb 028h,0a1h,001h	; 7353
	defb 010h,0f1h,024h	; 7356
	defb 003h,0e8h,064h	; 7359
	defb 00dh,063h,001h	; 735c
	defb 088h,057h,001h	; 735f
	defb 009h,049h,001h	; 7362
	defb 00ah,04bh,001h	; 7365
	defb 00ch,04dh,001h	; 7368
	defb 0cfh,0d4h,001h	; 736b
	defb 007h,0d8h,002h	; 736e
	defb 0aeh,0dah,061h	; 7371
	defb 0ffh	; 7374

; ----------------------------------------------------------------------
; DATOS hab_6_1: Habitacion 6,1
;   0x7375..0x7391  (28 bytes)
DATA_hab_6_1:
	defb 003h,0e0h,068h	; 7375
	defb 000h,015h,001h	; 7378
	defb 001h,067h,001h	; 737b
	defb 082h,0b5h,001h	; 737e
	defb 0c7h,0d9h,001h	; 7381
	defb 04dh,071h,001h	; 7384
	defb 008h,079h,001h	; 7387
	defb 08bh,06ah,001h	; 738a
	defb 08ch,06ch,001h	; 738d
	defb 0ffh	; 7390

; ----------------------------------------------------------------------
; DATOS hab_6_2: Habitacion 6,2
;   0x7391..0x73bc  (43 bytes)
DATA_hab_6_2:
	defb 003h,0e0h,068h	; 7391
	defb 043h,0c8h,064h	; 7394
	defb 0edh,0c6h,061h	; 7397
	defb 0d8h,00eh,0e3h	; 739a
	defb 087h,0bch,001h	; 739d
	defb 059h,03dh,041h	; 73a0
	defb 005h,06eh,061h	; 73a3
	defb 0d9h,08ch,061h	; 73a6
	defb 008h,043h,001h	; 73a9
	defb 089h,034h,001h	; 73ac
	defb 08ah,036h,001h	; 73af
	defb 08bh,038h,001h	; 73b2
	defb 08ch,03ah,001h	; 73b5
	defb 0ceh,092h,001h	; 73b8
	defb 0ffh	; 73bb

; ----------------------------------------------------------------------
; DATOS hab_5_2: Habitacion 5,2
;   0x73bc..0x73e4  (40 bytes)
DATA_hab_5_2:
	defb 0d8h,00eh,0e4h	; 73bc
	defb 059h,0edh,041h	; 73bf
	defb 059h,03dh,041h	; 73c2
	defb 059h,08dh,041h	; 73c5
	defb 0d9h,0b7h,041h	; 73c8
	defb 019h,0b9h,041h	; 73cb
	defb 007h,0a8h,001h	; 73ce
	defb 0aeh,0a7h,061h	; 73d1
	defb 08bh,05ch,001h	; 73d4
	defb 08ah,05ah,001h	; 73d7
	defb 089h,058h,001h	; 73da
	defb 0cch,056h,001h	; 73dd
	defb 0cdh,0c1h,001h	; 73e0
	defb 0ffh	; 73e3

; ----------------------------------------------------------------------
; DATOS hab_4_2: Habitacion 4,2
;   0x73e4..0x740c  (40 bytes)
DATA_hab_4_2:
	defb 0d8h,00eh,0e4h	; 73e4
	defb 059h,0edh,041h	; 73e7
	defb 059h,09dh,041h	; 73ea
	defb 035h,00dh,061h	; 73ed
	defb 01ah,099h,062h	; 73f0
	defb 005h,039h,061h	; 73f3
	defb 087h,08ah,002h	; 73f6
	defb 0aeh,08ah,061h	; 73f9
	defb 00ah,055h,002h	; 73fc
	defb 0c8h,06ah,001h	; 73ff
	defb 088h,063h,001h	; 7402
	defb 0b5h,0aah,061h	; 7405
	defb 004h,0a9h,061h	; 7408
	defb 0ffh	; 740b

; ----------------------------------------------------------------------
; DATOS hab_3_2: Habitacion 3,2
;   0x740c..0x741c  (16 bytes)
DATA_hab_3_2:
	defb 003h,0eeh,061h	; 740c
	defb 003h,0edh,061h	; 740f
	defb 04dh,021h,001h	; 7412
	defb 04ch,075h,001h	; 7415
	defb 048h,087h,001h	; 7418
	defb 0ffh	; 741b

; ----------------------------------------------------------------------
; DATOS hab_3_3: Habitacion 3,3
;   0x741c..0x7432  (22 bytes)
DATA_hab_3_3:
	defb 003h,0e0h,068h	; 741c
	defb 082h,0b1h,001h	; 741f
	defb 001h,063h,001h	; 7422
	defb 000h,011h,001h	; 7425
	defb 04fh,076h,001h	; 7428
	defb 0c7h,0d5h,002h	; 742b
	defb 00eh,03ch,001h	; 742e
	defb 0ffh	; 7431

; ----------------------------------------------------------------------
; DATOS hab_3_4: Habitacion 3,4
;   0x7432..0x744e  (28 bytes)
DATA_hab_3_4:
	defb 003h,0e0h,068h	; 7432
	defb 008h,072h,001h	; 7435
	defb 089h,063h,001h	; 7438
	defb 08ah,065h,001h	; 743b
	defb 08bh,067h,001h	; 743e
	defb 08ch,069h,001h	; 7441
	defb 00ch,06ah,001h	; 7444
	defb 0a9h,0b6h,061h	; 7447
	defb 087h,0d8h,001h	; 744a
	defb 0ffh	; 744d

; ----------------------------------------------------------------------
; DATOS hab_3_5: Habitacion 3,5
;   0x744e..0x746a  (28 bytes)
DATA_hab_3_5:
	defb 003h,0e0h,062h	; 744e
	defb 043h,0ech,062h	; 7451
	defb 008h,084h,001h	; 7454
	defb 0c8h,085h,001h	; 7457
	defb 008h,0b7h,001h	; 745a
	defb 08ah,0a8h,001h	; 745d
	defb 08bh,0aah,001h	; 7460
	defb 08eh,03ah,001h	; 7463
	defb 08ch,0ach,001h	; 7466
	defb 0ffh	; 7469

; ----------------------------------------------------------------------
; DATOS hab_4_5: Habitacion 4,5
;   0x746a..0x74a4  (58 bytes)
DATA_hab_4_5:
	defb 018h,001h,0e4h	; 746a
	defb 0d8h,00eh,0e4h	; 746d
	defb 004h,001h,062h	; 7470
	defb 044h,00ch,062h	; 7473
	defb 099h,0e1h,041h	; 7476
	defb 059h,0edh,041h	; 7479
	defb 099h,091h,041h	; 747c
	defb 01ah,093h,062h	; 747f
	defb 087h,081h,002h	; 7482
	defb 085h,035h,061h	; 7485
	defb 06dh,074h,061h	; 7488
	defb 008h,054h,001h	; 748b
	defb 00ah,047h,001h	; 748e
	defb 00ch,049h,001h	; 7491
	defb 088h,09ah,001h	; 7494
	defb 009h,08ch,001h	; 7497
	defb 089h,08ch,001h	; 749a
	defb 008h,09bh,001h	; 749d
	defb 0c9h,08ah,001h	; 74a0
	defb 0ffh	; 74a3

; ----------------------------------------------------------------------
; DATOS hab_5_5: Habitacion 5,5
;   0x74a4..0x74c6  (34 bytes)
DATA_hab_5_5:
	defb 018h,001h,0e4h	; 74a4
	defb 099h,031h,041h	; 74a7
	defb 099h,081h,041h	; 74aa
	defb 003h,0e0h,068h	; 74ad
	defb 083h,0c1h,063h	; 74b0
	defb 087h,0d7h,002h	; 74b3
	defb 0adh,0c7h,061h	; 74b6
	defb 008h,056h,001h	; 74b9
	defb 089h,047h,001h	; 74bc
	defb 0c8h,059h,001h	; 74bf
	defb 0cdh,09bh,001h	; 74c2
	defb 0ffh	; 74c5

; ----------------------------------------------------------------------
; DATOS hab_6_4: Habitacion 6,4
;   0x74c6..0x74e2  (28 bytes)
DATA_hab_6_4:
	defb 018h,001h,0e4h	; 74c6
	defb 033h,0f0h,068h	; 74c9
	defb 099h,031h,041h	; 74cc
	defb 099h,081h,041h	; 74cf
	defb 0adh,0d1h,061h	; 74d2
	defb 086h,0d3h,061h	; 74d5
	defb 087h,0e8h,002h	; 74d8
	defb 034h,005h,064h	; 74db
	defb 0aah,03ch,061h	; 74de
	defb 0ffh	; 74e1

; ----------------------------------------------------------------------
; DATOS hab_6_5: Habitacion 6,5
;   0x74e2..0x74fb  (25 bytes)
DATA_hab_6_5:
	defb 034h,001h,066h	; 74e2
	defb 033h,0f1h,062h	; 74e5
	defb 005h,0a4h,061h	; 74e8
	defb 098h,00eh,0e2h	; 74eb
	defb 0b4h,085h,064h	; 74ee
	defb 004h,089h,001h	; 74f1
	defb 007h,079h,001h	; 74f4
	defb 007h,0e2h,001h	; 74f7
	defb 0ffh	; 74fa

; ----------------------------------------------------------------------
; DATOS hab_5_6: Habitacion 5,6
;   0x74fb..0x7505  (10 bytes)
DATA_hab_5_6:
	defb 003h,0e1h,061h	; 74fb
	defb 08dh,075h,001h	; 74fe
	defb 00eh,0bbh,001h	; 7501
	defb 0ffh	; 7504

; ----------------------------------------------------------------------
; DATOS hab_6_6: Habitacion 6,6
;   0x7505..0x754b  (70 bytes)
DATA_hab_6_6:
	defb 0b4h,000h,061h	; 7505
	defb 018h,001h,0e4h	; 7508
	defb 090h,0f1h,062h	; 750b
	defb 0c2h,0d5h,061h	; 750e
	defb 0c1h,086h,061h	; 7511
	defb 081h,036h,061h	; 7514
	defb 085h,085h,061h	; 7517
	defb 085h,035h,061h	; 751a
	defb 098h,036h,0e2h	; 751d
	defb 018h,047h,061h	; 7520
	defb 007h,026h,001h	; 7523
	defb 099h,037h,041h	; 7526
	defb 0d9h,0d4h,061h	; 7529
	defb 0cch,083h,001h	; 752c
	defb 003h,0eeh,061h	; 752f
	defb 01bh,0e9h,061h	; 7532
	defb 01ah,0ebh,061h	; 7535
	defb 02fh,0ech,002h	; 7538
	defb 005h,089h,061h	; 753b
	defb 0aeh,0dah,061h	; 753e
	defb 008h,04ah,001h	; 7541
	defb 089h,03bh,001h	; 7544
	defb 00eh,0adh,001h	; 7547
	defb 0ffh	; 754a

; ----------------------------------------------------------------------
; DATOS hab_7_6: Habitacion 7,6
;   0x754b..0x7567  (28 bytes)
DATA_hab_7_6:
	defb 034h,0a1h,066h	; 754b
	defb 034h,001h,064h	; 754e
	defb 018h,00eh,0e2h	; 7551
	defb 0d8h,00eh,0e2h	; 7554
	defb 059h,08eh,061h	; 7557
	defb 0d9h,03ch,041h	; 755a
	defb 0b4h,009h,061h	; 755d
	defb 029h,07ch,061h	; 7560
	defb 007h,093h,003h	; 7563
	defb 0ffh	; 7566

; ----------------------------------------------------------------------
; DATOS hab_7_5: Habitacion 7,5
;   0x7567..0x7577  (16 bytes)
DATA_hab_7_5:
	defb 033h,0f0h,064h	; 7567
	defb 046h,0d3h,061h	; 756a
	defb 0b4h,0a7h,063h	; 756d
	defb 0b4h,000h,062h	; 7570
	defb 0b4h,00dh,061h	; 7573
	defb 0ffh	; 7576

; ----------------------------------------------------------------------
; DATOS hab_7_4: Habitacion 7,4
;   0x7577..0x7581  (10 bytes)
DATA_hab_7_4:
	defb 034h,000h,066h	; 7577
	defb 033h,0f1h,067h	; 757a
	defb 02ah,037h,061h	; 757d
	defb 0ffh	; 7580

; ----------------------------------------------------------------------
; DATOS hab_7_3: Habitacion 7,3
;   0x7581..0x7594  (19 bytes)
DATA_hab_7_3:
	defb 033h,0f1h,067h	; 7581
	defb 034h,005h,064h	; 7584
	defb 018h,001h,0e4h	; 7587
	defb 099h,031h,041h	; 758a
	defb 099h,081h,041h	; 758d
	defb 0a9h,0c1h,061h	; 7590
	defb 0ffh	; 7593

; ----------------------------------------------------------------------
; DATOS hab_5_3: Habitacion 5,3
;   0x7594..0x75b0  (28 bytes)
DATA_hab_5_3:
	defb 018h,001h,0e4h	; 7594
	defb 058h,005h,0e4h	; 7597
	defb 099h,0e1h,041h	; 759a
	defb 0d9h,093h,041h	; 759d
	defb 099h,031h,0c1h	; 75a0
	defb 099h,071h,041h	; 75a3
	defb 0b3h,0f5h,065h	; 75a6
	defb 098h,00eh,0e4h	; 75a9
	defb 086h,0d5h,061h	; 75ac
	defb 0ffh	; 75af

; ----------------------------------------------------------------------
; DATOS hab_4_3: Habitacion 4,3
;   0x75b0..0x75cf  (31 bytes)
DATA_hab_4_3:
	defb 018h,001h,0e4h	; 75b0
	defb 034h,000h,066h	; 75b3
	defb 0b1h,021h,001h	; 75b6
	defb 0b3h,0f4h,061h	; 75b9
	defb 033h,0f5h,061h	; 75bc
	defb 0b3h,0fch,061h	; 75bf
	defb 007h,0e5h,001h	; 75c2
	defb 087h,0ech,001h	; 75c5
	defb 033h,0fdh,061h	; 75c8
	defb 02ah,03dh,061h	; 75cb
	defb 0ffh	; 75ce

; ----------------------------------------------------------------------
; DATOS resto_75cf: Piezas detras del 0xFF de la habitacion de antes: ya no se
;   pintan
;   0x75cf..0x75f1  (34 bytes)
DATA_resto_75cf:
	defb 018h,001h,0e4h	; 75cf
	defb 034h,000h,066h	; 75d2
	defb 0b1h,021h,001h	; 75d5
	defb 0b3h,0f4h,061h	; 75d8
	defb 0b3h,0f4h,061h	; 75db
	defb 033h,0f5h,061h	; 75de
	defb 0b3h,0fch,061h	; 75e1
	defb 033h,0fdh,061h	; 75e4
	defb 0aah,03dh,061h	; 75e7
	defb 007h,0e5h,001h	; 75ea
	defb 087h,0ech,001h	; 75ed
	defb 0ffh	; 75f0

; ----------------------------------------------------------------------
; DATOS hab_4_4: Habitacion 4,4
;   0x75f1..0x7604  (19 bytes)
DATA_hab_4_4:
	defb 0d8h,00eh,0e4h	; 75f1
	defb 034h,001h,066h	; 75f4
	defb 033h,0f1h,061h	; 75f7
	defb 0b3h,0f1h,061h	; 75fa
	defb 087h,0e1h,001h	; 75fd
	defb 02ah,03ch,061h	; 7600
	defb 0ffh	; 7603

; ----------------------------------------------------------------------
; DATOS resto_7604: Piezas detras del 0xFF de la habitacion de antes: ya no se
;   pintan
;   0x7604..0x7605  (1 bytes)
DATA_resto_7604:
	defb 000h	; 7604

; ----------------------------------------------------------------------
; DATOS hab_5_4: Habitacion 5,4
;   0x7605..0x762a  (37 bytes)
DATA_hab_5_4:
	defb 018h,001h,0e4h	; 7605
	defb 099h,0e1h,041h	; 7608
	defb 099h,091h,041h	; 760b
	defb 09bh,001h,061h	; 760e
	defb 0d8h,044h,0e3h	; 7611
	defb 059h,043h,041h	; 7614
	defb 09bh,001h,041h	; 7617
	defb 033h,0f5h,065h	; 761a
	defb 0d8h,00eh,0e4h	; 761d
	defb 005h,0aeh,061h	; 7620
	defb 006h,0d5h,061h	; 7623
	defb 087h,0eah,001h	; 7626
	defb 0ffh	; 7629

; ----------------------------------------------------------------------
; DATOS resto_762a: Piezas detras del 0xFF de la habitacion de antes: ya no se
;   pintan
;   0x762a..0x7633  (9 bytes)
DATA_resto_762a:
	defb 09eh,061h,045h	; 762a
	defb 08eh,061h,09bh	; 762d
	defb 001h,041h,0ffh	; 7630

; ----------------------------------------------------------------------
; DATOS hab_6_7: Habitacion 6,7
;   0x7633..0x764f  (28 bytes)
DATA_hab_6_7:
	defb 003h,0e0h,068h	; 7633
	defb 008h,064h,001h	; 7636
	defb 089h,055h,001h	; 7639
	defb 0c9h,057h,001h	; 763c
	defb 08bh,059h,001h	; 763f
	defb 08ch,05bh,001h	; 7642
	defb 088h,091h,001h	; 7645
	defb 048h,093h,001h	; 7648
	defb 08dh,09ch,001h	; 764b
	defb 0ffh	; 764e

; ----------------------------------------------------------------------
; DATOS hab_6_8: Habitacion 6,8
;   0x764f..0x7665  (22 bytes)
DATA_hab_6_8:
	defb 003h,0e1h,064h	; 764f
	defb 010h,0f9h,023h	; 7652
	defb 02eh,0edh,061h	; 7655
	defb 008h,084h,001h	; 7658
	defb 08ah,075h,002h	; 765b
	defb 0c8h,089h,001h	; 765e
	defb 00dh,04ch,001h	; 7661
	defb 0ffh	; 7664

; ----------------------------------------------------------------------
; DATOS hab_6_9: Habitacion 6,9
;   0x7665..0x7675  (16 bytes)
DATA_hab_6_9:
	defb 010h,0f1h,027h	; 7665
	defb 02eh,0e4h,061h	; 7668
	defb 0aeh,0e9h,061h	; 766b
	defb 00dh,093h,001h	; 766e
	defb 00eh,07bh,001h	; 7671
	defb 0ffh	; 7674

; ----------------------------------------------------------------------
; DATOS hab_6_10: Habitacion 6,10
;   0x7675..0x768b  (22 bytes)
DATA_hab_6_10:
	defb 010h,0f1h,027h	; 7675
	defb 0aeh,0e1h,061h	; 7678
	defb 02eh,0e6h,061h	; 767b
	defb 0aeh,0ebh,061h	; 767e
	defb 08dh,0a3h,001h	; 7681
	defb 08eh,077h,001h	; 7684
	defb 04fh,0abh,001h	; 7687
	defb 0ffh	; 768a

; ----------------------------------------------------------------------
; DATOS hab_6_11: Habitacion 6,11
;   0x768b..0x76a1  (22 bytes)
DATA_hab_6_11:
	defb 010h,0f1h,023h	; 768b
	defb 003h,0e7h,064h	; 768e
	defb 02eh,0e3h,061h	; 7691
	defb 003h,0c9h,063h	; 7694
	defb 003h,0abh,062h	; 7697
	defb 003h,08dh,061h	; 769a
	defb 00eh,084h,001h	; 769d
	defb 0ffh	; 76a0

; ----------------------------------------------------------------------
; DATOS hab_6_12: Habitacion 6,12
;   0x76a1..0x76c0  (31 bytes)
DATA_hab_6_12:
	defb 023h,091h,061h	; 76a1
	defb 003h,081h,0e4h	; 76a4
	defb 003h,08dh,0e4h	; 76a7
	defb 003h,08bh,0e4h	; 76aa
	defb 003h,0cah,061h	; 76ad
	defb 088h,0a5h,001h	; 76b0
	defb 009h,097h,001h	; 76b3
	defb 00ah,099h,001h	; 76b6
	defb 00dh,044h,001h	; 76b9
	defb 0c7h,07bh,001h	; 76bc
	defb 0ffh	; 76bf

; ----------------------------------------------------------------------
; DATOS hab_6_3: Habitacion 6,3
;   0x76c0..0x76e2  (34 bytes)
DATA_hab_6_3:
	defb 018h,001h,0e4h	; 76c0
	defb 0d8h,00eh,0e4h	; 76c3
	defb 0b3h,0f4h,065h	; 76c6
	defb 0b4h,004h,064h	; 76c9
	defb 084h,00eh,061h	; 76cc
	defb 071h,02dh,001h	; 76cf
	defb 085h,031h,061h	; 76d2
	defb 0b5h,081h,064h	; 76d5
	defb 007h,073h,004h	; 76d8
	defb 007h,0e5h,004h	; 76db
	defb 0f2h,0bdh,061h	; 76de
	defb 0ffh	; 76e1

; ----------------------------------------------------------------------
; DATOS hab_6_13: Habitacion 6,13
;   0x76e2..0x770d  (43 bytes)
DATA_hab_6_13:
	defb 003h,081h,0e4h	; 76e2
	defb 003h,083h,0e4h	; 76e5
	defb 011h,085h,06ah	; 76e8
	defb 013h,05dh,001h	; 76eb
	defb 092h,04ch,001h	; 76ee
	defb 0d3h,05ah,001h	; 76f1
	defb 093h,058h,001h	; 76f4
	defb 012h,048h,001h	; 76f7
	defb 053h,056h,001h	; 76fa
	defb 013h,054h,001h	; 76fd
	defb 092h,043h,001h	; 7700
	defb 009h,0b5h,001h	; 7703
	defb 00ch,0b7h,001h	; 7706
	defb 08dh,029h,001h	; 7709
	defb 0ffh	; 770c

; ----------------------------------------------------------------------
; DATOS hab_6_14: Habitacion 6,14
;   0x770d..0x772f  (34 bytes)
DATA_hab_6_14:
	defb 011h,081h,063h	; 770d
	defb 053h,051h,001h	; 7710
	defb 012h,043h,041h	; 7713
	defb 011h,089h,067h	; 7716
	defb 054h,089h,061h	; 7719
	defb 013h,05dh,001h	; 771c
	defb 092h,04ch,001h	; 771f
	defb 088h,044h,001h	; 7722
	defb 00ah,036h,001h	; 7725
	defb 00ch,038h,001h	; 7728
	defb 08eh,0b3h,001h	; 772b
	defb 0ffh	; 772e

; ----------------------------------------------------------------------
; DATOS resto_772f: Piezas detras del 0xFF de la habitacion de antes: ya no se
;   pintan
;   0x772f..0x7732  (3 bytes)
DATA_resto_772f:
	defb 0d3h,001h,0ffh	; 772f

; ----------------------------------------------------------------------
; DATOS hab_6_15: Habitacion 6,15
;   0x7732..0x775a  (40 bytes)
DATA_hab_6_15:
	defb 011h,080h,06fh	; 7732
	defb 053h,051h,001h	; 7735
	defb 012h,043h,001h	; 7738
	defb 093h,053h,001h	; 773b
	defb 0d3h,055h,001h	; 773e
	defb 092h,047h,001h	; 7741
	defb 013h,058h,001h	; 7744
	defb 053h,05ah,001h	; 7747
	defb 012h,04ch,002h	; 774a
	defb 013h,05dh,001h	; 774d
	defb 00ch,0c5h,001h	; 7750
	defb 00ah,0c3h,001h	; 7753
	defb 00eh,029h,001h	; 7756
	defb 0ffh	; 7759

; ----------------------------------------------------------------------
; DATOS hab_6_16: Habitacion 6,16
;   0x775a..0x7785  (43 bytes)
DATA_hab_6_16:
	defb 011h,081h,064h	; 775a
	defb 011h,08bh,064h	; 775d
	defb 094h,084h,061h	; 7760
	defb 0d4h,08ah,061h	; 7763
	defb 053h,051h,001h	; 7766
	defb 012h,043h,001h	; 7769
	defb 093h,05dh,001h	; 776c
	defb 012h,04dh,001h	; 776f
	defb 04ch,024h,001h	; 7772
	defb 04bh,026h,001h	; 7775
	defb 00ah,028h,001h	; 7778
	defb 048h,03ah,001h	; 777b
	defb 0cfh,0c3h,001h	; 777e
	defb 04eh,0bah,001h	; 7781
	defb 0ffh	; 7784

; ----------------------------------------------------------------------
; DATOS resto_7785: Piezas detras del 0xFF de la habitacion de antes: ya no se
;   pintan
;   0x7785..0x778b  (6 bytes)
DATA_resto_7785:
	defb 0bah,001h,00ch	; 7785
	defb 0bch,001h,0ffh	; 7788

; ----------------------------------------------------------------------
; DATOS hab_6_17: Habitacion 6,17
;   0x778b..0x77b3  (40 bytes)
DATA_hab_6_17:
	defb 091h,080h,063h	; 778b
	defb 053h,051h,001h	; 778e
	defb 012h,043h,001h	; 7791
	defb 094h,083h,061h	; 7794
	defb 003h,08dh,0e4h	; 7797
	defb 003h,08bh,0e2h	; 779a
	defb 003h,089h,061h	; 779d
	defb 008h,0aah,001h	; 77a0
	defb 00ah,0cbh,001h	; 77a3
	defb 009h,0c9h,001h	; 77a6
	defb 088h,0d7h,001h	; 77a9
	defb 00fh,046h,001h	; 77ac
	defb 007h,07ah,001h	; 77af
	defb 0ffh	; 77b2

; ----------------------------------------------------------------------
; DATOS hab_7_14: Habitacion de las casillas 7,14 7,17
;   0x77b3..0x77c6  (19 bytes)
DATA_hab_7_14:
	defb 015h,0c5h,061h	; 77b3
	defb 010h,0f1h,027h	; 77b6
	defb 08eh,082h,001h	; 77b9
	defb 00ch,06ah,001h	; 77bc
	defb 009h,068h,001h	; 77bf
	defb 088h,076h,001h	; 77c2
	defb 0ffh	; 77c5

; ----------------------------------------------------------------------
; DATOS hab_7_15: Habitacion 7,15
;   0x77c6..0x77d6  (16 bytes)
DATA_hab_7_15:
	defb 010h,0f1h,027h	; 77c6
	defb 08fh,092h,001h	; 77c9
	defb 088h,077h,001h	; 77cc
	defb 009h,069h,001h	; 77cf
	defb 00ch,06bh,001h	; 77d2
	defb 0ffh	; 77d5

; ----------------------------------------------------------------------
; DATOS hab_7_16: Habitacion 7,16
;   0x77d6..0x77e6  (16 bytes)
DATA_hab_7_16:
	defb 010h,0f1h,027h	; 77d6
	defb 00dh,0a2h,001h	; 77d9
	defb 0cch,097h,001h	; 77dc
	defb 0cbh,099h,001h	; 77df
	defb 0c8h,0abh,001h	; 77e2
	defb 0ffh	; 77e5

; ----------------------------------------------------------------------
; DATOS hab_6_18: Habitacion 6,18
;   0x77e6..0x780e  (40 bytes)
DATA_hab_6_18:
	defb 023h,095h,061h	; 77e6
	defb 003h,081h,0e4h	; 77e9
	defb 003h,083h,0e4h	; 77ec
	defb 003h,085h,0e4h	; 77ef
	defb 003h,0e7h,064h	; 77f2
	defb 087h,0d8h,002h	; 77f5
	defb 0adh,065h,061h	; 77f8
	defb 007h,072h,001h	; 77fb
	defb 088h,037h,001h	; 77fe
	defb 00bh,029h,001h	; 7801
	defb 00ah,02bh,001h	; 7804
	defb 00ch,02dh,001h	; 7807
	defb 00dh,09ah,001h	; 780a
	defb 0ffh	; 780d

; ----------------------------------------------------------------------
; DATOS hab_6_19: Habitacion 6,19
;   0x780e..0x7830  (34 bytes)
DATA_hab_6_19:
	defb 003h,0e1h,065h	; 780e
	defb 003h,0edh,061h	; 7811
	defb 081h,094h,001h	; 7814
	defb 0c1h,064h,001h	; 7817
	defb 040h,013h,001h	; 781a
	defb 005h,086h,001h	; 781d
	defb 00dh,0a2h,001h	; 7820
	defb 08ah,0a7h,001h	; 7823
	defb 08ch,0a9h,001h	; 7826
	defb 00dh,03bh,001h	; 7829
	defb 007h,0d2h,001h	; 782c
	defb 0ffh	; 782f

; ----------------------------------------------------------------------
; DATOS hab_7_19: Habitacion 7,19
;   0x7830..0x7861  (49 bytes)
DATA_hab_7_19:
	defb 034h,001h,064h	; 7830
	defb 035h,00dh,061h	; 7833
	defb 019h,03ch,041h	; 7836
	defb 0d9h,03ah,041h	; 7839
	defb 0d8h,02eh,0e3h	; 783c
	defb 033h,0f1h,067h	; 783f
	defb 005h,0aeh,061h	; 7842
	defb 035h,087h,062h	; 7845
	defb 087h,077h,002h	; 7848
	defb 02eh,07bh,001h	; 784b
	defb 058h,087h,0e2h	; 784e
	defb 0b1h,0a7h,001h	; 7851
	defb 0d9h,0b5h,041h	; 7854
	defb 007h,0e3h,002h	; 7857
	defb 087h,0e7h,002h	; 785a
	defb 018h,071h,0e2h	; 785d
	defb 0ffh	; 7860

; ----------------------------------------------------------------------
; DATOS hab_7_18: Habitacion 7,18
;   0x7861..0x787d  (28 bytes)
DATA_hab_7_18:
	defb 033h,0f1h,067h	; 7861
	defb 058h,07dh,0e2h	; 7864
	defb 0b3h,07dh,061h	; 7867
	defb 034h,000h,066h	; 786a
	defb 010h,0f1h,022h	; 786d
	defb 0d9h,0cbh,041h	; 7870
	defb 0b2h,0bdh,041h	; 7873
	defb 0b1h,08dh,001h	; 7876
	defb 007h,0e5h,003h	; 7879
	defb 0ffh	; 787c

; ----------------------------------------------------------------------
; DATOS hab_7_13: Habitacion 7,13
;   0x787d..0x7890  (19 bytes)
DATA_hab_7_13:
	defb 033h,0f1h,063h	; 787d
	defb 010h,0f7h,024h	; 7880
	defb 035h,002h,062h	; 7883
	defb 084h,000h,061h	; 7886
	defb 0adh,0d9h,061h	; 7889
	defb 087h,0e2h,001h	; 788c
	defb 0ffh	; 788f

; ----------------------------------------------------------------------
; DATOS hab_7_12: Habitacion 7,12
;   0x7890..0x78af  (31 bytes)
DATA_hab_7_12:
	defb 033h,0f1h,067h	; 7890
	defb 035h,000h,062h	; 7893
	defb 034h,00bh,062h	; 7896
	defb 018h,021h,0e3h	; 7899
	defb 085h,0a0h,061h	; 789c
	defb 006h,0d2h,061h	; 789f
	defb 02ah,032h,061h	; 78a2
	defb 005h,097h,063h	; 78a5
	defb 085h,088h,061h	; 78a8
	defb 087h,0ebh,001h	; 78ab
	defb 0ffh	; 78ae

; ----------------------------------------------------------------------
; DATOS hab_6_20: Habitacion 6,20
;   0x78af..0x78dd  (46 bytes)
DATA_hab_6_20:
	defb 003h,0e1h,067h	; 78af
	defb 003h,0c3h,065h	; 78b2
	defb 003h,0a5h,063h	; 78b5
	defb 003h,087h,061h	; 78b8
	defb 088h,085h,001h	; 78bb
	defb 009h,079h,001h	; 78be
	defb 00ah,07bh,001h	; 78c1
	defb 00ch,07dh,001h	; 78c4
	defb 00bh,093h,001h	; 78c7
	defb 04ch,091h,001h	; 78ca
	defb 048h,0abh,001h	; 78cd
	defb 00ch,038h,001h	; 78d0
	defb 00bh,036h,001h	; 78d3
	defb 04ch,034h,001h	; 78d6
	defb 00eh,02ch,001h	; 78d9
	defb 0ffh	; 78dc

; ----------------------------------------------------------------------
; DATOS hab_6_21: Habitacion 6,21
;   0x78dd..0x78fc  (31 bytes)
DATA_hab_6_21:
	defb 003h,0e1h,061h	; 78dd
	defb 01bh,0e3h,061h	; 78e0
	defb 007h,0d2h,001h	; 78e3
	defb 01ah,0e5h,065h	; 78e6
	defb 058h,003h,0e2h	; 78e9
	defb 0b4h,003h,064h	; 78ec
	defb 084h,00dh,061h	; 78ef
	defb 035h,073h,063h	; 78f2
	defb 007h,064h,003h	; 78f5
	defb 02dh,0cch,061h	; 78f8
	defb 0ffh	; 78fb

; ----------------------------------------------------------------------
; DATOS hab_6_22: Habitacion 6,22
;   0x78fc..0x7915  (25 bytes)
DATA_hab_6_22:
	defb 01ah,0e1h,062h	; 78fc
	defb 01ah,0ebh,062h	; 78ff
	defb 034h,001h,065h	; 7902
	defb 084h,00dh,061h	; 7905
	defb 007h,0d3h,001h	; 7908
	defb 007h,0dbh,001h	; 790b
	defb 0aah,033h,061h	; 790e
	defb 0aah,03bh,061h	; 7911
	defb 0ffh	; 7914

; ----------------------------------------------------------------------
; DATOS hab_7_22: Habitacion 7,22
;   0x7915..0x7922  (13 bytes)
DATA_hab_7_22:
	defb 016h,003h,0e8h	; 7915
	defb 016h,00ch,0e8h	; 7918
	defb 086h,0e5h,001h	; 791b
	defb 010h,0f4h,024h	; 791e
	defb 0ffh	; 7921

; ----------------------------------------------------------------------
; DATOS hab_6_23: Habitacion 6,23
;   0x7922..0x794a  (40 bytes)
DATA_hab_6_23:
	defb 01ah,0e1h,065h	; 7922
	defb 05bh,0ebh,061h	; 7925
	defb 021h,0edh,061h	; 7928
	defb 070h,07bh,061h	; 792b
	defb 016h,00ch,0e4h	; 792e
	defb 016h,00bh,0e4h	; 7931
	defb 0ech,049h,041h	; 7934
	defb 034h,001h,063h	; 7937
	defb 019h,088h,041h	; 793a
	defb 0d9h,086h,041h	; 793d
	defb 0adh,0c4h,061h	; 7940
	defb 087h,0d6h,003h	; 7943
	defb 007h,077h,001h	; 7946
	defb 0ffh	; 7949

; ----------------------------------------------------------------------
; DATOS resto_794a: Piezas detras del 0xFF de la habitacion de antes: ya no se
;   pintan
;   0x794a..0x794d  (3 bytes)
DATA_resto_794a:
	defb 068h,001h,0ffh	; 794a

; ----------------------------------------------------------------------
; DATOS hab_5_23: Habitacion 5,23
;   0x794d..0x7975  (40 bytes)
DATA_hab_5_23:
	defb 016h,00ch,0e8h	; 794d
	defb 016h,00bh,0e8h	; 7950
	defb 016h,008h,0e4h	; 7953
	defb 016h,007h,0e4h	; 7956
	defb 034h,081h,063h	; 7959
	defb 0b3h,0f0h,064h	; 795c
	defb 02bh,009h,083h	; 795f
	defb 033h,071h,063h	; 7962
	defb 007h,061h,003h	; 7965
	defb 087h,0e1h,003h	; 7968
	defb 00ch,06dh,001h	; 796b
	defb 034h,000h,062h	; 796e
	defb 0ech,035h,041h	; 7971
	defb 0ffh	; 7974

; ----------------------------------------------------------------------
; DATOS resto_7975: Piezas detras del 0xFF de la habitacion de antes: ya no se
;   pintan
;   0x7975..0x797b  (6 bytes)
DATA_resto_7975:
	defb 035h,041h,0ffh	; 7975
	defb 089h,061h,0ffh	; 7978

; ----------------------------------------------------------------------
; DATOS hab_5_22: Habitacion 5,22
;   0x797b..0x7997  (28 bytes)
DATA_hab_5_22:
	defb 034h,085h,064h	; 797b
	defb 033h,075h,065h	; 797e
	defb 033h,0f1h,067h	; 7981
	defb 007h,0e2h,004h	; 7984
	defb 018h,001h,0e4h	; 7987
	defb 085h,0a2h,061h	; 798a
	defb 074h,001h,065h	; 798d
	defb 084h,00dh,061h	; 7990
	defb 0c7h,066h,003h	; 7993
	defb 0ffh	; 7996

; ----------------------------------------------------------------------
; DATOS hab_5_21: Habitacion 5,21
;   0x7997..0x79bf  (40 bytes)
DATA_hab_5_21:
	defb 016h,003h,0e8h	; 7997
	defb 016h,004h,0e8h	; 799a
	defb 016h,00eh,0e8h	; 799d
	defb 016h,00dh,0e8h	; 79a0
	defb 010h,0f5h,024h	; 79a3
	defb 032h,0b5h,061h	; 79a6
	defb 072h,0bch,061h	; 79a9
	defb 016h,00ch,061h	; 79ac
	defb 06ch,00bh,061h	; 79af
	defb 02bh,02bh,001h	; 79b2
	defb 02bh,005h,083h	; 79b5
	defb 06bh,02bh,083h	; 79b8
	defb 088h,061h,001h	; 79bb
	defb 0ffh	; 79be

; ----------------------------------------------------------------------
; DATOS hab_4_21: Habitacion 4,21
;   0x79bf..0x79ff  (64 bytes)
DATA_hab_4_21:
	defb 003h,0e3h,061h	; 79bf
	defb 003h,0ebh,062h	; 79c2
	defb 011h,0e5h,066h	; 79c5
	defb 012h,0a4h,001h	; 79c8
	defb 093h,0b4h,001h	; 79cb
	defb 0d3h,0b6h,001h	; 79ce
	defb 092h,0a8h,001h	; 79d1
	defb 013h,0b9h,001h	; 79d4
	defb 053h,0bbh,001h	; 79d7
	defb 030h,07dh,061h	; 79da
	defb 016h,03dh,0e2h	; 79dd
	defb 016h,03eh,0e2h	; 79e0
	defb 016h,03dh,0e2h	; 79e3
	defb 091h,0e5h,003h	; 79e6
	defb 007h,02dh,001h	; 79e9
	defb 088h,053h,001h	; 79ec
	defb 009h,045h,001h	; 79ef
	defb 00ah,047h,001h	; 79f2
	defb 00bh,049h,001h	; 79f5
	defb 00ch,04bh,001h	; 79f8
	defb 08eh,091h,001h	; 79fb
	defb 0ffh	; 79fe

; ----------------------------------------------------------------------
; DATOS hab_0_20: Habitacion de las casillas 0,20 0,24 1,21 1,25 2,20 2,24
;   3,21 3,25 4,20 4,24 4,26 5,1 5,8 5,10 5,12 5,14 5,16 5,18 5,20 5,25
;   0x79ff..0x7a15  (22 bytes)
DATA_hab_0_20:
	defb 008h,043h,001h	; 79ff
	defb 08ah,034h,001h	; 7a02
	defb 08ch,036h,001h	; 7a05
	defb 008h,0b9h,001h	; 7a08
	defb 089h,0aah,001h	; 7a0b
	defb 0c8h,0bch,001h	; 7a0e
	defb 00dh,0b3h,001h	; 7a11
	defb 0ffh	; 7a14

; ----------------------------------------------------------------------
; DATOS hab_0_21: Habitacion de las casillas 0,21 0,25 1,20 1,24 2,21 2,25
;   3,20 3,24 3,26 4,1 4,25 5,7 5,9 5,11 5,13 5,15 5,17 5,19 5,24 5,26
;   0x7a15..0x7a28  (19 bytes)
DATA_hab_0_21:
	defb 04ch,095h,001h	; 7a15
	defb 00ah,097h,001h	; 7a18
	defb 048h,0a9h,001h	; 7a1b
	defb 088h,052h,001h	; 7a1e
	defb 048h,054h,001h	; 7a21
	defb 08eh,04ah,001h	; 7a24
	defb 0ffh	; 7a27

; ----------------------------------------------------------------------
; DATOS hab_4_23: Habitacion 4,23
;   0x7a28..0x7a47  (31 bytes)
DATA_hab_4_23:
	defb 016h,00ch,0e8h	; 7a28
	defb 016h,00bh,0e8h	; 7a2b
	defb 01fh,0f9h,001h	; 7a2e
	defb 01fh,0f7h,061h	; 7a31
	defb 01fh,0f1h,062h	; 7a34
	defb 016h,001h,067h	; 7a37
	defb 0ech,039h,041h	; 7a3a
	defb 0ech,099h,041h	; 7a3d
	defb 026h,0a1h,062h	; 7a40
	defb 065h,0a2h,061h	; 7a43
	defb 0ffh	; 7a46

; ----------------------------------------------------------------------
; DATOS resto_7a47: Piezas detras del 0xFF de la habitacion de antes: ya no se
;   pintan
;   0x7a47..0x7a4a  (3 bytes)
DATA_resto_7a47:
	defb 001h,068h,0ffh	; 7a47

; ----------------------------------------------------------------------
; DATOS hab_4_22: Habitacion 4,22
;   0x7a4a..0x7a72  (40 bytes)
DATA_hab_4_22:
	defb 01fh,0f1h,067h	; 7a4a
	defb 01fh,0e1h,061h	; 7a4d
	defb 007h,0e3h,003h	; 7a50
	defb 016h,003h,06ch	; 7a53
	defb 016h,031h,0e2h	; 7a56
	defb 016h,032h,0e2h	; 7a59
	defb 016h,013h,0e3h	; 7a5c
	defb 056h,061h,063h	; 7a5f
	defb 007h,021h,001h	; 7a62
	defb 0eah,036h,061h	; 7a65
	defb 02bh,024h,082h	; 7a68
	defb 0a6h,0ach,065h	; 7a6b
	defb 025h,0abh,061h	; 7a6e
	defb 0ffh	; 7a71

; ----------------------------------------------------------------------
; DATOS hab_3_23: Habitacion 3,23
;   0x7a72..0x7a91  (31 bytes)
DATA_hab_3_23:
	defb 016h,00ch,0e8h	; 7a72
	defb 016h,00bh,0e8h	; 7a75
	defb 01fh,0f0h,064h	; 7a78
	defb 016h,001h,06ah	; 7a7b
	defb 06bh,029h,082h	; 7a7e
	defb 01ch,0d4h,001h	; 7a81
	defb 01dh,024h,001h	; 7a84
	defb 09eh,044h,084h	; 7a87
	defb 09eh,0b4h,001h	; 7a8a
	defb 020h,072h,061h	; 7a8d
	defb 0ffh	; 7a90

; ----------------------------------------------------------------------
; DATOS hab_2_23: Habitacion 2,23
;   0x7a91..0x7ab0  (31 bytes)
DATA_hab_2_23:
	defb 016h,00ch,0e8h	; 7a91
	defb 016h,00bh,0e8h	; 7a94
	defb 01fh,0f1h,065h	; 7a97
	defb 020h,079h,061h	; 7a9a
	defb 0ech,059h,041h	; 7a9d
	defb 025h,0a4h,061h	; 7aa0
	defb 0a6h,0a5h,063h	; 7aa3
	defb 065h,0a7h,061h	; 7aa6
	defb 02eh,04ah,041h	; 7aa9
	defb 016h,001h,067h	; 7aac
	defb 0ffh	; 7aaf

; ----------------------------------------------------------------------
; DATOS hab_1_23: Habitacion 1,23
;   0x7ab0..0x7ad5  (37 bytes)
DATA_hab_1_23:
	defb 016h,00ch,0e8h	; 7ab0
	defb 016h,00bh,0e8h	; 7ab3
	defb 016h,001h,06ah	; 7ab6
	defb 0f1h,029h,001h	; 7ab9
	defb 0abh,027h,001h	; 7abc
	defb 06bh,059h,082h	; 7abf
	defb 01fh,0f0h,064h	; 7ac2
	defb 01ch,0d4h,001h	; 7ac5
	defb 09eh,034h,085h	; 7ac8
	defb 01dh,024h,001h	; 7acb
	defb 0e5h,0a2h,061h	; 7ace
	defb 026h,0a1h,063h	; 7ad1
	defb 0ffh	; 7ad4

; ----------------------------------------------------------------------
; DATOS hab_1_22: Habitacion 1,22
;   0x7ad5..0x7b03  (46 bytes)
DATA_hab_1_22:
	defb 0a5h,0adh,061h	; 7ad5
	defb 01fh,0f4h,066h	; 7ad8
	defb 016h,003h,0e8h	; 7adb
	defb 016h,004h,0e8h	; 7ade
	defb 016h,008h,067h	; 7ae1
	defb 025h,0a5h,061h	; 7ae4
	defb 0a6h,0a6h,064h	; 7ae7
	defb 0e5h,0a8h,061h	; 7aea
	defb 020h,025h,061h	; 7aed
	defb 0ech,036h,041h	; 7af0
	defb 016h,018h,0e2h	; 7af3
	defb 031h,029h,001h	; 7af6
	defb 087h,096h,001h	; 7af9
	defb 087h,0e9h,001h	; 7afc
	defb 04ch,051h,001h	; 7aff
	defb 0ffh	; 7b02

; ----------------------------------------------------------------------
; DATOS hab_0_22: Habitacion 0,22
;   0x7b03..0x7b34  (49 bytes)
DATA_hab_0_22:
	defb 016h,0e8h,067h	; 7b03
	defb 016h,0e3h,062h	; 7b06
	defb 096h,0a2h,0e2h	; 7b09
	defb 007h,0d8h,003h	; 7b0c
	defb 016h,0adh,0e2h	; 7b0f
	defb 016h,0ach,0e2h	; 7b12
	defb 096h,0a8h,0e2h	; 7b15
	defb 096h,0a9h,0e2h	; 7b18
	defb 008h,044h,001h	; 7b1b
	defb 089h,035h,001h	; 7b1e
	defb 08ah,037h,001h	; 7b21
	defb 08ch,039h,001h	; 7b24
	defb 0c8h,0bah,001h	; 7b27
	defb 0cbh,0a6h,001h	; 7b2a
	defb 0cch,0a4h,001h	; 7b2d
	defb 08dh,06ch,001h	; 7b30
	defb 0ffh	; 7b33

; ----------------------------------------------------------------------
; DATOS hab_0_23: Habitacion 0,23
;   0x7b34..0x7b62  (46 bytes)
DATA_hab_0_23:
	defb 016h,0e1h,06ch	; 7b34
	defb 096h,0ach,0e2h	; 7b37
	defb 007h,0d2h,004h	; 7b3a
	defb 016h,0a2h,0e2h	; 7b3d
	defb 016h,0a3h,0e2h	; 7b40
	defb 096h,0a5h,0e2h	; 7b43
	defb 096h,0a6h,0e2h	; 7b46
	defb 016h,0a9h,0e2h	; 7b49
	defb 016h,0aah,0e2h	; 7b4c
	defb 0cch,032h,001h	; 7b4f
	defb 0cbh,034h,001h	; 7b52
	defb 0cah,036h,001h	; 7b55
	defb 0c9h,038h,001h	; 7b58
	defb 0c8h,04ah,001h	; 7b5b
	defb 00fh,07dh,001h	; 7b5e
	defb 0ffh	; 7b61

; ----------------------------------------------------------------------
; DATOS hab_2_22: Habitacion 2,22
;   0x7b62..0x7b7e  (28 bytes)
DATA_hab_2_22:
	defb 01fh,0f8h,064h	; 7b62
	defb 016h,003h,0e8h	; 7b65
	defb 016h,004h,0e8h	; 7b68
	defb 016h,005h,06ah	; 7b6b
	defb 02bh,025h,083h	; 7b6e
	defb 02ah,037h,061h	; 7b71
	defb 0a0h,079h,061h	; 7b74
	defb 007h,0ebh,002h	; 7b77
	defb 0aeh,0ebh,061h	; 7b7a
	defb 0ffh	; 7b7d

; ----------------------------------------------------------------------
; DATOS hab_3_22: Habitacion 3,22
;   0x7b7e..0x7ba0  (34 bytes)
DATA_hab_3_22:
	defb 01fh,0f4h,066h	; 7b7e
	defb 016h,003h,0e8h	; 7b81
	defb 016h,004h,0e8h	; 7b84
	defb 016h,008h,067h	; 7b87
	defb 01ch,0d8h,001h	; 7b8a
	defb 09eh,038h,085h	; 7b8d
	defb 01dh,028h,001h	; 7b90
	defb 088h,081h,001h	; 7b93
	defb 025h,0a5h,061h	; 7b96
	defb 0e5h,0a6h,061h	; 7b99
	defb 02ch,045h,041h	; 7b9c
	defb 0ffh	; 7b9f

; ----------------------------------------------------------------------
; DATOS hab_6_24: Habitacion 6,24
;   0x7ba0..0x7bbf  (31 bytes)
DATA_hab_6_24:
	defb 021h,0e1h,067h	; 7ba0
	defb 005h,09eh,061h	; 7ba3
	defb 069h,0cch,061h	; 7ba6
	defb 024h,074h,082h	; 7ba9
	defb 0a3h,002h,001h	; 7bac
	defb 0a9h,0c4h,061h	; 7baf
	defb 0adh,0d6h,061h	; 7bb2
	defb 02eh,0d8h,061h	; 7bb5
	defb 007h,0d9h,001h	; 7bb8
	defb 08dh,087h,001h	; 7bbb
	defb 0ffh	; 7bbe

; ----------------------------------------------------------------------
; DATOS hab_6_25: Habitacion 6,25
;   0x7bbf..0x7bfc  (61 bytes)
DATA_hab_6_25:
	defb 021h,0e1h,067h	; 7bbf
	defb 002h,0c5h,061h	; 7bc2
	defb 0c2h,0c7h,061h	; 7bc5
	defb 081h,076h,061h	; 7bc8
	defb 041h,078h,061h	; 7bcb
	defb 09bh,078h,061h	; 7bce
	defb 0dbh,075h,061h	; 7bd1
	defb 059h,064h,061h	; 7bd4
	defb 099h,06ah,061h	; 7bd7
	defb 0b3h,064h,063h	; 7bda
	defb 01ah,066h,061h	; 7bdd
	defb 0dah,069h,061h	; 7be0
	defb 007h,055h,002h	; 7be3
	defb 0aeh,058h,061h	; 7be6
	defb 087h,0dbh,002h	; 7be9
	defb 029h,0c3h,061h	; 7bec
	defb 085h,090h,061h	; 7bef
	defb 04ch,09bh,001h	; 7bf2
	defb 04bh,09dh,001h	; 7bf5
	defb 00dh,022h,001h	; 7bf8
	defb 0ffh	; 7bfb

; ----------------------------------------------------------------------
; DATOS hab_6_26: Habitacion 6,26
;   0x7bfc..0x7c15  (25 bytes)
DATA_hab_6_26:
	defb 021h,0e1h,067h	; 7bfc
	defb 0a4h,076h,082h	; 7bff
	defb 023h,005h,001h	; 7c02
	defb 022h,077h,001h	; 7c05
	defb 088h,093h,001h	; 7c08
	defb 089h,084h,001h	; 7c0b
	defb 00eh,0abh,001h	; 7c0e
	defb 087h,0d8h,001h	; 7c11
	defb 0ffh	; 7c14

; ----------------------------------------------------------------------
; DATOS hab_6_27: Habitacion 6,27
;   0x7c15..0x7c31  (28 bytes)
DATA_hab_6_27:
	defb 021h,0e1h,067h	; 7c15
	defb 0a2h,074h,001h	; 7c18
	defb 022h,067h,001h	; 7c1b
	defb 024h,07bh,082h	; 7c1e
	defb 0a3h,009h,001h	; 7c21
	defb 007h,0d9h,001h	; 7c24
	defb 0a9h,0c2h,061h	; 7c27
	defb 00dh,072h,001h	; 7c2a
	defb 00eh,09ch,001h	; 7c2d
	defb 0ffh	; 7c30

; ----------------------------------------------------------------------
; DATOS resto_7c31: Piezas detras del 0xFF de la habitacion de antes: ya no se
;   pintan
;   0x7c31..0x7c37  (6 bytes)
DATA_resto_7c31:
	defb 0adh,001h,08eh	; 7c31
	defb 057h,001h,0ffh	; 7c34

; ----------------------------------------------------------------------
; DATOS hab_6_28: Habitacion 6,28
;   0x7c37..0x7c5f  (40 bytes)
DATA_hab_6_28:
	defb 008h,0d4h,001h	; 7c37
	defb 089h,0c5h,001h	; 7c3a
	defb 08ah,0c7h,001h	; 7c3d
	defb 08bh,0c9h,001h	; 7c40
	defb 08ch,0cbh,001h	; 7c43
	defb 005h,0a2h,001h	; 7c46
	defb 005h,097h,001h	; 7c49
	defb 021h,0e1h,067h	; 7c4c
	defb 08ch,07ah,001h	; 7c4f
	defb 0cch,078h,001h	; 7c52
	defb 00dh,073h,001h	; 7c55
	defb 024h,03ah,083h	; 7c58
	defb 0a3h,008h,001h	; 7c5b
	defb 0ffh	; 7c5e

; ----------------------------------------------------------------------
; DATOS hab_6_29: Habitacion 6,29
;   0x7c5f..0x7c84  (37 bytes)
DATA_hab_6_29:
	defb 021h,0e1h,067h	; 7c5f
	defb 022h,064h,001h	; 7c62
	defb 0a2h,077h,001h	; 7c65
	defb 022h,08bh,061h	; 7c68
	defb 009h,0a9h,001h	; 7c6b
	defb 08ch,0ach,001h	; 7c6e
	defb 049h,044h,001h	; 7c71
	defb 088h,052h,001h	; 7c74
	defb 008h,0b6h,001h	; 7c77
	defb 048h,0a4h,001h	; 7c7a
	defb 088h,0a2h,001h	; 7c7d
	defb 0adh,0d9h,061h	; 7c80
	defb 0ffh	; 7c83

; ----------------------------------------------------------------------
; DATOS hab_6_30: Habitacion 6,30
;   0x7c84..0x7caf  (43 bytes)
DATA_hab_6_30:
	defb 021h,0e1h,063h	; 7c84
	defb 021h,0e9h,063h	; 7c87
	defb 021h,0e7h,001h	; 7c8a
	defb 02fh,0f7h,002h	; 7c8d
	defb 007h,0d3h,005h	; 7c90
	defb 008h,084h,001h	; 7c93
	defb 089h,075h,001h	; 7c96
	defb 08ah,077h,001h	; 7c99
	defb 08ch,079h,001h	; 7c9c
	defb 00fh,05ch,001h	; 7c9f
	defb 0a9h,0c1h,061h	; 7ca2
	defb 069h,0c9h,061h	; 7ca5
	defb 087h,0dah,001h	; 7ca8
	defb 087h,0d3h,001h	; 7cab
	defb 0ffh	; 7cae

; ----------------------------------------------------------------------
; DATOS hab_7_30: Habitacion 7,30
;   0x7caf..0x7cd4  (37 bytes)
DATA_hab_7_30:
	defb 034h,001h,062h	; 7caf
	defb 084h,005h,061h	; 7cb2
	defb 034h,009h,062h	; 7cb5
	defb 081h,02ch,061h	; 7cb8
	defb 098h,02dh,061h	; 7cbb
	defb 0d8h,03dh,061h	; 7cbe
	defb 034h,071h,065h	; 7cc1
	defb 084h,07ch,061h	; 7cc4
	defb 007h,063h,004h	; 7cc7
	defb 0a9h,048h,061h	; 7cca
	defb 0e9h,048h,061h	; 7ccd
	defb 069h,048h,061h	; 7cd0
	defb 0ffh	; 7cd3

; ----------------------------------------------------------------------
; DATOS hab_7_29: Habitacion 7,29
;   0x7cd4..0x7ce1  (13 bytes)
DATA_hab_7_29:
	defb 034h,001h,066h	; 7cd4
	defb 034h,070h,066h	; 7cd7
	defb 087h,062h,002h	; 7cda
	defb 007h,069h,001h	; 7cdd
	defb 0ffh	; 7ce0

; ----------------------------------------------------------------------
; DATOS hab_7_28: Habitacion 7,28
;   0x7ce1..0x7d06  (37 bytes)
DATA_hab_7_28:
	defb 034h,000h,066h	; 7ce1
	defb 0f4h,07ch,061h	; 7ce4
	defb 034h,09ah,061h	; 7ce7
	defb 0f5h,0b7h,061h	; 7cea
	defb 035h,0d0h,063h	; 7ced
	defb 018h,021h,0e2h	; 7cf0
	defb 085h,070h,061h	; 7cf3
	defb 007h,06dh,001h	; 7cf6
	defb 087h,08ah,001h	; 7cf9
	defb 007h,0a8h,001h	; 7cfc
	defb 087h,0c3h,002h	; 7cff
	defb 0b1h,021h,001h	; 7d02
	defb 0ffh	; 7d05

; ----------------------------------------------------------------------
; DATOS hab_6_31: Habitacion 6,31
;   0x7d06..0x7d2e  (40 bytes)
DATA_hab_6_31:
	defb 021h,0e1h,062h	; 7d06
	defb 003h,0ebh,062h	; 7d09
	defb 010h,0f5h,023h	; 7d0c
	defb 008h,054h,001h	; 7d0f
	defb 089h,045h,001h	; 7d12
	defb 08ch,047h,001h	; 7d15
	defb 00ch,0bch,001h	; 7d18
	defb 00bh,0bah,001h	; 7d1b
	defb 00ah,0b8h,001h	; 7d1e
	defb 088h,0c6h,001h	; 7d21
	defb 08dh,092h,001h	; 7d24
	defb 00fh,05bh,001h	; 7d27
	defb 0aeh,0e7h,061h	; 7d2a
	defb 0ffh	; 7d2d

; ----------------------------------------------------------------------
; DATOS hab_6_32: Habitacion 6,32
;   0x7d2e..0x7d68  (58 bytes)
DATA_hab_6_32:
	defb 002h,0dbh,061h	; 7d2e
	defb 002h,0cah,021h	; 7d31
	defb 029h,0aeh,061h	; 7d34
	defb 0e9h,09ch,001h	; 7d37
	defb 002h,0a9h,001h	; 7d3a
	defb 069h,09ch,001h	; 7d3d
	defb 087h,0adh,001h	; 7d40
	defb 003h,0d8h,062h	; 7d43
	defb 003h,0e0h,066h	; 7d46
	defb 007h,0d6h,001h	; 7d49
	defb 0a9h,08dh,061h	; 7d4c
	defb 081h,05ah,001h	; 7d4f
	defb 080h,008h,061h	; 7d52
	defb 0b6h,077h,061h	; 7d55
	defb 088h,041h,001h	; 7d58
	defb 08bh,032h,001h	; 7d5b
	defb 00bh,034h,001h	; 7d5e
	defb 00ch,036h,001h	; 7d61
	defb 08dh,05ch,001h	; 7d64
	defb 0ffh	; 7d67

; ----------------------------------------------------------------------
; DATOS resto_7d68: Piezas detras del 0xFF de la habitacion de antes: ya no se
;   pintan
;   0x7d68..0x7d74  (12 bytes)
DATA_resto_7d68:
	defb 053h,001h,08ch	; 7d68
	defb 055h,001h,04dh	; 7d6b
	defb 088h,001h,036h	; 7d6e
	defb 06dh,061h,0ffh	; 7d71

; ----------------------------------------------------------------------
; DATOS hab_6_33: Habitacion 6,33
;   0x7d74..0x7d90  (28 bytes)
DATA_hab_6_33:
	defb 027h,021h,001h	; 7d74
	defb 028h,0a1h,001h	; 7d77
	defb 0e7h,02ch,001h	; 7d7a
	defb 0e8h,0abh,001h	; 7d7d
	defb 010h,0f1h,027h	; 7d80
	defb 003h,0d6h,062h	; 7d83
	defb 00dh,024h,001h	; 7d86
	defb 08eh,07ah,001h	; 7d89
	defb 00fh,0b4h,001h	; 7d8c
	defb 0ffh	; 7d8f

; ----------------------------------------------------------------------
; DATOS relleno_7d90: Ceros. En marcha, desde 0x7DB2, los trozos de pantalla
;   que van al VDP
;   0x7d90..0x7db2  (34 bytes)
DATA_relleno_7d90:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7da0  ................
	defb 000h,000h	; 7db0
