; ==========================================================================
; NONAMED - MSX (Dinamic) - la pantalla de carga
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09e98


; ======================================================================
; CODIGO 0x9e98..0x9ec9  (49 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA PANTALLA DE CARGA =====
; Primer fichero "noname" de la cinta: 0x9E98-0xBAFF. Se pinta y se queda mientras cargan los otros dos.
; La imagen es una pantalla del Spectrum: el dibujo (0xA000) y los atributos (0xB800), tercio a tercio.
; ----------------------------------------------------------------------
pinta_portada:		; SCREEN 2 y los tres tercios de la imagen
	call 00072h		;9e98   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels) | SCREEN 2
	ld hl,0a000h		;9e9b   ; el dibujo del tercio de arriba
	ld (09ec9h),hl		;9e9e
	ld hl,0b800h		;9ea1   ; y sus atributos
	ld (09ecbh),hl		;9ea4
	call pasa_tercio		;9ea7   ; lo pasa al VDP
	ld hl,0a800h		;9eaa   ; el del medio
	ld (09ec9h),hl		;9ead
	ld hl,0b900h		;9eb0   ; y sus atributos
	ld (09ecbh),hl		;9eb3
	call pasa_tercio		;9eb6   ; al VDP
	ld hl,0b000h		;9eb9   ; el de abajo
	ld (09ec9h),hl		;9ebc
	ld hl,0ba00h		;9ebf   ; y sus atributos
	ld (09ecbh),hl		;9ec2
	call pasa_tercio		;9ec5   ; al VDP
	ret			;9ec8   ; vuelve al BASIC, que sigue cargando

; ----------------------------------------------------------------------
; DATOS origen_dibujo: De donde sale el dibujo. En la cinta, lo que dejo la
;   ultima ejecucion
;   0x9ec9..0x9ecb  (2 bytes)
DATA_origen_dibujo:
	defw 001b7h	; 9ec9

; ----------------------------------------------------------------------
; DATOS origen_colores: De donde salen los atributos
;   0x9ecb..0x9ecd  (2 bytes)
DATA_origen_colores:
	defw 0a000h	; 9ecb  -> DATA_imagen

; ======================================================================
; CODIGO 0x9ecd..0x9f44  (119 bytes)
; ======================================================================


pasa_tercio:		; Ocho filas: el dibujo de cada una y su color. La misma rutina, algo retocada, esta en el juego (0xEB7B)
	ld hl,(09ec9h)		;9ecd   ; el dibujo
	or a			;9ed0
	ld bc,0a000h		;9ed1   ; la direccion de la imagen
	sbc hl,bc		;9ed4   ; lo que queda es la direccion en el VDP
	ld de,00020h		;9ed6   ; 32 caracteres, sin uso
	ld a,008h		;9ed9   ; ocho filas
L_9EDB:
	push af			;9edb   ; las que quedan
	push hl			;9edc   ; y la direccion en el VDP
	ld a,l			;9edd
	di			;9ede   ; que la interrupcion no toque el VDP a medias
	out (099h),a		;9edf   ; mitad baja
	ld a,h			;9ee1
	or 040h		;9ee2   ; bit 6: para escribir
	out (099h),a		;9ee4   ; mitad alta
	or 020h		;9ee6   ; la misma fila en la tabla de colores
	ld h,a			;9ee8
	ld (colorea_fila+1),hl		;9ee9   ; la deja en el ld hl,nn de 0x9F1A
	ld hl,(09ec9h)		;9eec   ; la fila de la imagen
	ld b,020h		;9eef   ; 32 caracteres
	call pasa_fila		;9ef1   ; el dibujo
	jr L_9F06		;9ef4   ; y a por el color
pasa_fila:		; Los dibujos de B caracteres
	push hl			;9ef6
	push bc			;9ef7
	ld b,008h		;9ef8   ; ocho lineas
L_9EFA:
	ld a,(hl)			;9efa   ; una linea
	inc h			;9efb   ; la siguiente esta 256 bytes mas alla
	out (098h),a		;9efc   ; al VDP
	djnz L_9EFA		;9efe
	pop bc			;9f00
	pop hl			;9f01
	inc hl			;9f02   ; el caracter de la derecha
	djnz pasa_fila		;9f03
	ret			;9f05
L_9F06:
	call colorea_fila		;9f06   ; el color de la fila
	ld hl,(09ec9h)		;9f09   ; la fila siguiente
	ld bc,00020h		;9f0c   ; 32 bytes mas
	add hl,bc			;9f0f
	ld (09ec9h),hl		;9f10
	pop hl			;9f13
	inc h			;9f14   ; 256 bytes mas en el VDP
	pop af			;9f15
	dec a			;9f16   ; quedan filas
	jr nz,L_9EDB		;9f17
	ret			;9f19
colorea_fila:		; 32 atributos, traducidos
	ld hl,00000h		;9f1a   ; el 0 lo cambia 0x9EE9
	ld a,l			;9f1d
	di			;9f1e   ; otra vez sin interrupciones
	out (099h),a		;9f1f   ; la direccion de los colores
	ld a,h			;9f21
	out (099h),a		;9f22
	ld hl,(09ecbh)		;9f24   ; los atributos
	ld b,020h		;9f27   ; 32
	ld ix,09f80h		;9f29   ; la tabla de atributo a color
L_9F2D:
	ld a,(hl)			;9f2d   ; el atributo
	ld (09f33h),a		;9f2e   ; es el indice de la instruccion siguiente
	ld a,(ix+000h)		;9f31   ; su color
	push bc			;9f34
	ld b,008h		;9f35   ; el mismo en las ocho lineas
L_9F37:
	out (098h),a		;9f37
	nop			;9f39
	djnz L_9F37		;9f3a
	pop bc			;9f3c
	inc hl			;9f3d   ; el atributo siguiente
	djnz L_9F2D		;9f3e
	ld (09ecbh),hl		;9f40   ; por donde sigue la proxima fila
	ret			;9f43

; ----------------------------------------------------------------------
; DATOS resto_de_version_vieja: Lo que queda de una version anterior del
;   bucle, con los ocho out seguidos. No llega nadie
;   0x9f44..0x9f5f  (27 bytes)
DATA_resto_de_version_vieja:
	defb 000h,0d3h,098h,000h,0d3h,098h,000h,0d3h,098h,023h,0d3h,098h,000h,0d3h,098h,000h	; 9f44  .........#......
	defb 0d3h,098h,000h,0d3h,098h,010h,0e0h,022h,061h,09fh,0c9h	; 9f54  ......."a..

; ----------------------------------------------------------------------
; DATOS resto_de_memoria: Lo que hubiera en la memoria al grabar la cinta
;   0x9f5f..0x9f80  (33 bytes)
DATA_resto_de_memoria:
	defb 00ch,009h,058h,04fh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; 9f5f  ..XO............
	defb 000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; 9f6f  ................
	defb 011h	; 9f7f

; ----------------------------------------------------------------------
; DATOS colores_del_msx: De atributo del Spectrum a color del MSX. Es la misma
;   tabla que lleva el juego en 0x986D
;   0x9f80..0xa000  (128 bytes)
DATA_colores_del_msx:
	defb 011h,041h,081h,0d1h,021h,071h,0a1h,0e1h,014h,044h,084h,0d4h,024h,074h,0a4h,0e4h	; 9f80  .A..!q...D..$t..
	defb 018h,048h,088h,0d8h,028h,078h,0a8h,0e8h,01dh,04dh,08dh,0ddh,02dh,07dh,0adh,0edh	; 9f90  .H..(x...M..-}..
	defb 012h,042h,082h,0d2h,022h,072h,0a2h,0e2h,017h,047h,087h,0d7h,027h,077h,0a7h,0e7h	; 9fa0  .B.."r...G..'w..
	defb 01ah,04ah,08ah,0dah,02ah,07ah,0aah,0eah,01eh,04eh,08eh,0deh,02eh,07eh,0aeh,0eeh	; 9fb0  .J..*z...N...~..
	defb 011h,041h,091h,0d1h,031h,051h,0b1h,0f1h,014h,044h,094h,0d4h,034h,054h,0b4h,0f4h	; 9fc0  .A..1Q...D..4T..
	defb 019h,049h,099h,0d9h,039h,059h,0b9h,0f9h,01dh,04dh,09dh,0ddh,03dh,05dh,0bdh,0fdh	; 9fd0  .I..9Y...M..=]..
	defb 013h,043h,093h,0d3h,033h,053h,0b3h,0f3h,015h,045h,095h,0d5h,035h,055h,0b5h,0f5h	; 9fe0  .C..3S...E..5U..
	defb 01bh,04bh,09bh,0dbh,03bh,05bh,0bbh,0fbh,01fh,04fh,09fh,0dfh,03fh,05fh,0bfh,0ffh	; 9ff0  .K..;[...O..?_..

; ----------------------------------------------------------------------
; DATOS imagen: El dibujo, 6.144 bytes con el orden de lineas de la pantalla
;   del Spectrum
;   0xa000..0xb800  (6144 bytes)
DATA_imagen:
	defb 000h,001h,000h,017h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ech,0a8h,0e0h,0bah,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,040h	; a000  ...............................@
	defb 01dh,014h,034h,015h,0ffh,0ffh,0ffh,0feh,0afh,0ffh,00dh,0cch,070h,0ffh,0ffh,0ffh,0ffh,071h,067h,081h,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,010h,00dh,000h	; a020  ..4.........p....qg.............
	defb 002h,081h,0d4h,083h,0ffh,0ffh,0ffh,0ffh,00ah,08ch,0a7h,0ffh,0fdh,032h,0e3h,0ffh,0ffh,0d7h,07fh,0feh,09fh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0cch,002h,040h	; a040  .............2.................@
	defb 002h,084h,080h,00fh,0ffh,0ffh,0ffh,0e0h,03eh,088h,01dh,06bh,0efh,073h,003h,0ffh,0b8h,084h,01ch,08bh,0ffh,0f3h,0ffh,0ffh,0fch,043h,00fh,0ffh,0ffh,0ffh,0c0h,051h	; a060  ........>..k.s...........C.....Q
	defb 000h,001h,061h,01fh,0ffh,0ffh,0e2h,0c9h,098h,012h,04bh,07eh,02fh,0e8h,000h,00ch,003h,080h,0fah,0cfh,0f5h,07fh,0ffh,0ffh,0fbh,08fh,00fh,0ffh,0f5h,07eh,030h,0c1h	; a080  ..a.......K~/................~0.
	defb 002h,00ah,060h,03fh,0ffh,0fdh,001h,0cch,007h,09ah,0a0h,08eh,0e3h,0dfh,0f9h,0d2h,000h,003h,048h,07fh,0fbh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f6h,028h,0c8h,010h	; a0a0  ..`?..............H..?.......(..
	defb 000h,02eh,030h,05fh,0b7h,0c7h,0f2h,07dh,091h,0cdh,0f4h,0b9h,0ffh,0ffh,0bfh,000h,018h,00dh,041h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,046h,0d3h,0c1h,0c5h	; a0c0  ..0_...}..........A.........F...
	defb 003h,029h,030h,01fh,083h,0ffh,0cbh,089h,09ah,011h,09eh,07eh,05fh,0f7h,0e7h,03ah,01bh,0efh,01fh,047h,0f3h,02bh,039h,0fdh,0f1h,0e3h,0e7h,05dh,0fbh,0d5h,000h,085h	; a0e0  .)0........~_..:...G.+9....]....
	defb 000h,003h,004h,017h,0ffh,0ffh,0ffh,0ffh,0f9h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d7h,051h,000h,071h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,040h	; a100  .........?........Q.q..........@
	defb 006h,0a4h,00ah,015h,0ffh,0ffh,0ffh,0feh,0bfh,0feh,013h,03eh,001h,0ffh,0ffh,0ffh,0feh,0f0h,0a3h,0c1h,087h,0ffh,0ffh,0ffh,0ffh,0f1h,0ffh,0ffh,0ffh,0a0h,00ah,082h	; a120  ...........>....................
	defb 001h,081h,0eah,08bh,0ffh,0ffh,0ffh,0ffh,00bh,00dh,027h,0f0h,0fdh,05ch,0ddh,0ffh,0fah,083h,0afh,0fch,0bfh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cah,006h,080h	; a140  ..........'..\..................
	defb 001h,080h,080h,00fh,0ffh,0ffh,0ffh,0e2h,003h,089h,039h,017h,0dfh,0e2h,001h,0ffh,0e0h,004h,02dh,045h,0ffh,0c7h,0ffh,0ffh,0fah,044h,027h,0ffh,0feh,0ffh,008h,062h	; a160  ..........9.......-E.....D'....b
	defb 000h,001h,070h,09fh,0ffh,0ffh,0c1h,0c9h,00dh,0cah,04bh,06dh,05dh,0d1h,000h,018h,005h,001h,0fah,03fh,0eeh,03fh,0ffh,0ffh,0f8h,066h,01fh,0ffh,0f3h,02fh,011h,082h	; a180  ..p.......Km]......?.?...f.../..
	defb 000h,005h,070h,01fh,0ffh,0feh,013h,0f1h,0cfh,06dh,0b5h,077h,0e8h,0ffh,0ffh,014h,000h,047h,048h,0bfh,0fah,0bfh,0ffh,0ffh,0ffh,0ffh,0f9h,0ffh,0ebh,028h,0d8h,020h	; a1a0  ..p......m.w.....GH..........(. 
	defb 000h,052h,028h,03fh,0a7h,0e1h,092h,06dh,0fch,072h,075h,05eh,03ch,07fh,063h,080h,034h,01eh,042h,0fah,0ffh,0ffh,0ffh,08fh,0ffh,0ffh,0ffh,0ffh,070h,036h,083h,0c2h	; a1c0  .R(?...m.ru^<.c.4.B.........p6..
	defb 006h,004h,0a8h,01fh,0c7h,0ffh,0e9h,089h,095h,0a2h,07fh,070h,04bh,0e9h,0f3h,01ah,02bh,0e3h,02fh,08fh,0f6h,01fh,0d8h,0d9h,0e1h,0f8h,01fh,0bdh,0f5h,0d7h,001h,086h	; a1e0  ...........pK...+./.............
	defb 000h,001h,008h,017h,0ffh,0ffh,0ffh,0ffh,0ebh,09fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a7h,0a2h,028h,0b8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,04ah,020h	; a200  ...................(..........J 
	defb 003h,052h,009h,015h,0ffh,0ffh,0ffh,0feh,0bfh,0fah,026h,004h,007h,0ffh,0ffh,0ffh,0fdh,0f8h,071h,0f3h,0afh,0ffh,0ffh,0ffh,0ffh,0eeh,0ffh,0ffh,0ffh,090h,049h,005h	; a220  .R........&.......q...........I.
	defb 002h,081h,0b5h,053h,0ffh,0ffh,0ffh,0ffh,00bh,009h,02fh,0f8h,0fdh,07dh,033h,0ffh,0d0h,011h,0ffh,0f8h,08fh,0ffh,0f9h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0cch,00dh,000h	; a240  ...S....../..}3........?........
	defb 02ah,000h,081h,00fh,0ffh,0ffh,0ffh,0e4h,03ch,049h,038h,0dfh,0bbh,0e4h,078h,03fh,0c2h,083h,059h,04dh,0ffh,08fh,0ffh,0ffh,0fah,080h,047h,0ffh,0fdh,03fh,028h,041h	; a260  *.......<I8...x?..YM......G..?(A
	defb 000h,001h,061h,01fh,0ffh,0ffh,083h,0cch,0eeh,0e2h,04ah,0dah,038h,0b0h,080h,028h,002h,001h,0f9h,07fh,0ech,03fh,0ffh,0ffh,0fch,019h,0ffh,0ffh,0f2h,0abh,0b1h,040h	; a280  ..a.......J.8..(.....?.........@
	defb 030h,00ah,060h,01fh,0ffh,0feh,027h,00ah,024h,006h,0b6h,0f7h,0ceh,06bh,0ffh,024h,008h,047h,031h,07fh,0f5h,07fh,0ffh,0ffh,0ffh,0ffh,0f6h,0ffh,0cch,029h,0c0h,041h	; a2a0  0.`...'.$....k.$.G1..........).A
	defb 000h,0a9h,0b0h,05fh,0afh,0f4h,07ah,029h,09eh,03fh,0fdh,068h,01fh,02eh,0e1h,0c0h,028h,01fh,045h,0fah,0ffh,0ffh,0ffh,013h,03fh,0ffh,0ffh,0feh,07ch,075h,08eh,0c5h	; a2c0  ..._..z).?.h....(.E.....?...|u..
	defb 00ah,01bh,034h,01fh,0ffh,0ffh,0e1h,088h,0dah,044h,0ffh,050h,079h,0d3h,071h,03ah,017h,0e2h,01fh,01fh,0e0h,021h,0f9h,0e5h,0e3h,0cfh,0eeh,03dh,0e5h,0d5h,002h,08ch	; a2e0  ..4......D.Py.q:.....!.....=....
	defb 000h,003h,00ah,00bh,0ffh,0ffh,0ffh,0ffh,0dch,05fh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0abh,024h,028h,065h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,088h,090h,020h	; a300  ........._........$(e.......... 
	defb 000h,0a8h,006h,015h,0ffh,0ffh,0ffh,0feh,0bfh,0fah,02ch,01fh,03fh,0efh,0bfh,0ffh,0fbh,0f8h,031h,0ffh,09fh,0ffh,0ffh,0ffh,0ffh,0dfh,07fh,0ffh,0ffh,0a0h,006h,00ah	; a320  ..........,.?.....1.............
	defb 001h,080h,08ah,0b7h,0ffh,0ffh,0ffh,0ffh,005h,019h,05fh,0fch,0fah,07dh,037h,0ffh,0c0h,010h,0e5h,0f5h,02fh,0ffh,0e3h,0ffh,0ffh,0feh,07fh,0ffh,0ffh,0cah,01ah,020h	; a340  .........._..}7...../.......... 
	defb 055h,042h,082h,00fh,0ffh,0ffh,0ffh,0e4h,0d0h,049h,02ch,03eh,075h,0c4h,0d2h,00fh,085h,0c2h,0b3h,03bh,0feh,03fh,0ffh,0ffh,0fah,0b8h,087h,0ffh,0fah,0cfh,06ah,062h	; a360  UB.......I,>u......;.?........jb
	defb 000h,000h,070h,09fh,0ffh,0ffh,083h,0ceh,00fh,001h,029h,09ch,073h,0d0h,0c4h,012h,000h,002h,0e4h,09fh,0eah,03fh,0ffh,0ffh,0fch,007h,0ffh,0ffh,0f4h,0afh,091h,084h	; a380  ..p.......).s........?..........
	defb 028h,015h,060h,01fh,0ffh,0f2h,0cch,03ch,0e8h,0f9h,096h,0bch,0c7h,03fh,0feh,028h,00ch,087h,010h,0bfh,0e8h,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,07fh,0beh,026h,0c0h,006h	; a3a0  (.`....<.....?.(.............&..
	defb 001h,056h,028h,03fh,0afh,0f7h,041h,05bh,07fh,023h,09eh,0b8h,009h,0f1h,0f0h,0c0h,000h,03ah,08bh,0f4h,0ffh,0ffh,0ffh,038h,0bfh,0ffh,0ffh,0feh,0fbh,0f6h,0b8h,042h	; a3c0  .V(?..A[.#.......:.....8.......B
	defb 006h,004h,0a8h,03fh,0ffh,0feh,061h,024h,0ceh,055h,0d8h,070h,071h,0b0h,083h,01ch,02fh,0d2h,02fh,0bfh,0c0h,000h,079h,07bh,0c3h,0cfh,01eh,06dh,078h,0d7h,001h,08ah	; a3e0  ...?..a$.U.pq..././...y{...mx...
	defb 040h,005h,015h,00bh,0ffh,0ffh,0ffh,0ffh,0b7h,02fh,0f8h,07fh,0ffh,0bfh,0ffh,0ffh,0ffh,0a5h,0a4h,016h,063h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,090h,001h,010h	; a400  @......../..........c...........
	defb 002h,0f5h,045h,015h,0ffh,0ffh,0ffh,0feh,0afh,0dah,058h,03fh,0ffh,0d7h,05fh,0ffh,0f7h,0f8h,070h,0fbh,0afh,0ffh,0ffh,0ffh,0ffh,0e3h,0bfh,0ffh,0ffh,090h,005h,00ch	; a420  ..E.......X?.._...p.............
	defb 002h,084h,087h,057h,0ffh,0ffh,0ffh,0ffh,007h,029h,05eh,0fch,0fbh,0d9h,0f7h,0ffh,0c0h,020h,01fh,0e4h,0bfh,0ffh,0cfh,0ffh,0ffh,0c0h,03fh,0ffh,0ffh,0e4h,014h,028h	; a440  ...W.....)^...... ........?....(
	defb 02ah,0a0h,0c1h,00fh,0ffh,0ffh,0ffh,0e2h,010h,069h,02ch,079h,0e5h,0c4h,0e3h,00fh,082h,0c3h,063h,027h,0fch,07fh,0ffh,0ffh,0f6h,08ch,047h,0ffh,0f6h,0e7h,02ah,0c4h	; a460  *........i,y......c'......G...*.
	defb 000h,083h,060h,05fh,0ffh,0ffh,0c2h,05fh,004h,011h,025h,0b8h,0b1h,0edh,0cch,024h,000h,003h,0e4h,07fh,0edh,01fh,0ffh,0ffh,0ffh,01fh,07fh,0ffh,0f4h,095h,0c9h,04ch	; a480  ..`_..._..%....$...............L
	defb 048h,00ah,061h,01fh,0f8h,047h,00ch,079h,09fh,006h,0dbh,0d1h,0e4h,02eh,0f8h,000h,00eh,087h,011h,07fh,0d3h,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,07fh,046h,015h,0c0h,00dh	; a4a0  H.a..G.y....................F...
	defb 000h,0cbh,0b0h,05fh,00fh,0b3h,079h,05bh,01eh,08fh,07fh,0f8h,01eh,0fdh,0f8h,0e0h,000h,035h,087h,0f4h,0feh,00fh,0feh,0b0h,0bfh,0ffh,0ffh,0feh,0f9h,0f5h,030h,0c5h	; a4c0  ..._..y[.........5............0.
	defb 00ch,029h,014h,01fh,0ffh,0f8h,051h,054h,067h,0f3h,0b0h,000h,061h,060h,00fh,03ch,05fh,0d4h,05fh,0bfh,0c6h,000h,079h,073h,0c3h,09eh,03ch,06ah,083h,075h,002h,08ch	; a4e0  .)....QTg...a`.<_._...ys..<j.u..
	defb 028h,009h,018h,00bh,0ffh,0ffh,0ffh,0ffh,06fh,0afh,0e4h,02bh,0ffh,03fh,0ffh,0ffh,0ffh,0a3h,085h,00dh,0d7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,028h,000h,008h	; a500  (.......o..+.?...............(..
	defb 001h,09ah,082h,015h,0ffh,0ffh,0ffh,0feh,09fh,02ch,0b0h,0ffh,0ffh,0aeh,0afh,0ffh,0f7h,0fch,038h,007h,01fh,0ffh,0ffh,0ffh,0ffh,0e1h,0bfh,0ffh,0ffh,088h,002h,0a8h	; a520  .........,........8.............
	defb 001h,080h,0d9h,097h,0ffh,0ffh,0ffh,0f9h,003h,029h,01eh,0f9h,0f7h,066h,00fh,0ffh,080h,020h,003h,0c2h,0ffh,0ffh,03fh,0ffh,0ffh,0c0h,01fh,0ffh,0ffh,0e2h,028h,048h	; a540  .........)...f... ....?.......(H
	defb 00ch,040h,0c2h,02fh,0ffh,0ffh,0ffh,002h,060h,09ah,02dh,0e7h,0c5h,050h,0c1h,097h,001h,0c1h,0a7h,04fh,0f8h,0ffh,0ffh,0ffh,0f6h,086h,047h,0ffh,0f6h,0f3h,06ah,0a2h	; a560  .@./....`.-..P.....O......G...j.
	defb 001h,000h,070h,09fh,0ffh,0ffh,086h,09fh,074h,0c9h,024h,0b5h,07ch,0f7h,0cch,024h,000h,004h,0e5h,0bfh,0eah,01fh,0ffh,0ffh,0ffh,0fch,0bfh,0ffh,0f4h,054h,0d9h,098h	; a580  ..p.....t.$.|..$.............T..
	defb 050h,017h,060h,0dfh,0e0h,01ah,018h,0e3h,079h,0f9h,057h,066h,060h,039h,0e4h,000h,00ch,005h,020h,0bfh,0a7h,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,0ffh,071h,016h,0a0h,06bh	; a5a0  P.`.....y.Wf`9.... .........q..k
	defb 001h,095h,028h,03fh,04eh,07bh,0beh,09bh,016h,09dh,0f1h,08ch,01eh,0fbh,0fch,060h,010h,079h,08bh,0e9h,0fch,003h,0feh,0e7h,098h,0ffh,0ffh,0fch,0b1h,0d7h,0e1h,046h	; a5c0  ..(?N{.........`.y.............F
	defb 014h,004h,0a8h,03fh,0ffh,0feh,030h,0d6h,033h,033h,030h,000h,032h,061h,07fh,058h,03bh,08ch,03fh,0ffh,08fh,001h,0f9h,0ebh,0c1h,09eh,03ch,01eh,087h,077h,001h,08ah	; a5e0  ...?..0.330.2a.X;.?.......<..w..
	defb 0d5h,006h,024h,00bh,0ffh,0ffh,0ffh,0ffh,0dfh,0cfh,0c6h,0e1h,0feh,07fh,0ffh,0ffh,0ffh,0a1h,0c7h,003h,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,010h,010h,088h	; a600  ..$.............................
	defb 002h,08dh,04ah,085h,0ffh,0ffh,0ffh,0feh,09eh,094h,0b1h,0ffh,0ffh,0adh,0a3h,0ffh,0efh,0fch,018h,007h,00fh,0ffh,0ffh,0ffh,0ffh,0f1h,0bfh,0ffh,0ffh,099h,001h,050h	; a620  ..J............................P
	defb 002h,084h,0a4h,0cfh,0ffh,0ffh,0ffh,0f5h,021h,028h,01ch,0f9h,0f7h,018h,0e7h,0ffh,081h,020h,018h,091h,0ffh,0feh,07fh,0ffh,0ffh,080h,00fh,0ffh,0ffh,0f8h,051h,090h	; a640  ........!(....... ............Q.
	defb 030h,000h,0c1h,02fh,0ffh,0ffh,0fch,03ch,083h,00ah,05ah,05fh,08bh,090h,001h,03eh,002h,0c0h,0c6h,0d7h,0fah,07fh,0ffh,0ffh,0f7h,0c6h,007h,0ffh,0f6h,079h,03ch,0c1h	; a660  0../...<..Z_...>.............y<.
	defb 000h,08bh,060h,05fh,0ffh,0feh,084h,097h,089h,0d4h,0a2h,0fch,0feh,0f9h,098h,048h,000h,005h,0d2h,07fh,0f5h,01fh,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0f4h,050h,0c9h,000h	; a680  ..`_...........H.............P..
	defb 050h,02ah,071h,01fh,0dfh,0e0h,000h,0c6h,0e0h,0deh,0d6h,059h,0ffh,0ffh,0deh,000h,01ah,00dh,0a1h,07fh,04fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,039h,013h,090h,07eh	; a6a0  P*q........Y........O.......9..~
	defb 003h,00bh,030h,05fh,044h,0f9h,097h,05bh,027h,0d2h,0deh,0aeh,01fh,0f7h,0deh,070h,008h,0fdh,097h,0d1h,0f9h,000h,005h,0e9h,0e2h,03fh,0ffh,0f9h,08dh,0d5h,0d0h,0c5h	; a6c0  ..0_D..['......p.........?......
	defb 028h,019h,034h,01fh,0ffh,0f3h,0f8h,08bh,033h,038h,0a0h,018h,03ch,062h,086h,038h,01bh,088h,07fh,0ffh,01fh,007h,07dh,0b7h,080h,005h,038h,01fh,0c9h,0f5h,000h,0cch	; a6e0  (.4.....38..<b.8......}...8.....
	defb 02ah,04ah,022h,00dh,0ffh,0ffh,0ffh,0ffh,05fh,0cfh,083h,010h,0f8h,07fh,0ffh,0ffh,0ffh,0b2h,0c7h,080h,097h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,028h,09ah,000h	; a700  *J"....._....................(..
	defb 001h,082h,0a1h,083h,0ffh,0ffh,0ffh,0fdh,00ah,094h,0b3h,0ffh,0ffh,0aah,0ddh,0ffh,0dfh,0feh,03eh,00fh,03fh,0ffh,0ffh,0ffh,0ffh,0f1h,03fh,0ffh,0ffh,0c8h,041h,000h	; a720  ..................>.?.....?...A.
	defb 001h,080h,082h,02fh,0ffh,0ffh,0ffh,0f2h,020h,098h,01ch,071h,0efh,071h,0ffh,0ffh,086h,044h,00ch,091h,0ffh,0f9h,0ffh,0ffh,0ffh,000h,08fh,0ffh,0ffh,0fch,026h,020h	; a740  .../.... ..q.q...D............& 
	defb 0c0h,000h,062h,01fh,0ffh,0ffh,0f1h,0d0h,0d4h,0eah,06ah,0bfh,017h,0a8h,000h,026h,001h,080h,02ah,08fh,0fah,07fh,0ffh,0ffh,0fbh,0f6h,0cfh,0ffh,0f5h,07dh,010h,0a2h	; a760  ..b.......j....&..*..........}..
	defb 001h,004h,070h,03fh,0ffh,0feh,085h,008h,043h,0fah,0a2h,0ffh,0f7h,0feh,070h,08ah,000h,007h,094h,0bfh,0f6h,09fh,0ffh,0ffh,0ffh,0ffh,0dfh,0ffh,0f6h,048h,0d8h,008h	; a780  ..p?....C.....p..............H..
	defb 020h,057h,068h,03fh,0f2h,019h,0f2h,0cch,0ceh,077h,05ah,0beh,03fh,0ffh,0bfh,000h,01ch,00eh,0c2h,0ffh,09fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03ch,0cah,0a0h,06ah	; a7a0   Wh?.....wZ.?...............<..j
	defb 005h,004h,0a8h,03fh,041h,0fch,00bh,0d1h,0cch,0fdh,0e6h,09ah,037h,0ffh,0eeh,032h,029h,0fbh,00fh,0a3h,0f1h,014h,00ch,0dbh,0fdh,08fh,0f0h,003h,0e3h,0d7h,021h,0c6h	; a7c0  ...?A.......7..2).............!.
	defb 018h,006h,09ah,03fh,0ffh,0e3h,0f8h,092h,09bh,03fh,0c0h,074h,018h,067h,002h,050h,07dh,0c9h,0ffh,0ffh,038h,08ah,0adh,0b0h,0aeh,001h,038h,00bh,025h,0b7h,001h,04ah	; a7e0  ...?.....?.t.g.P}...8.....8.%..J
	defb 028h,029h,054h,01fh,0ffh,0c7h,0f8h,039h,04dh,07fh,041h,0fah,010h,067h,084h,0b0h,0efh,03fh,0f9h,0feh,021h,001h,006h,0b0h,07dh,003h,032h,0ffh,090h,0f5h,000h,0c9h	; a800  ()T....9M.A..g...?..!...}.2.....
	defb 008h,00ch,027h,01fh,0ffh,0fch,006h,064h,03dh,0e7h,0e5h,0f0h,000h,0cbh,0fbh,072h,036h,03ch,000h,081h,082h,074h,001h,0ech,0dbh,036h,0fah,08dh,030h,0dfh,0e0h,0a6h	; a820  ..'....d=......r6<...t...6..0...
	defb 008h,005h,001h,01fh,0ffh,0fbh,0f0h,0ffh,000h,00bh,0cfh,0c0h,000h,0f7h,0ffh,0f1h,0ffh,03fh,0feh,000h,000h,04dh,0ffh,0fch,0e5h,0ffh,0ffh,0ffh,0ffh,0fdh,045h,030h	; a840  .................?...M........E0
	defb 002h,0e0h,01ch,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0f7h,0c7h,0d8h,000h,042h,0a5h,07fh,0fah,097h,0f8h,000h,000h,003h,03eh,0ffh,0ffh,0ffh,0efh,09eh,0efh,0fch,030h,014h	; a860  .............B........>.......0.
	defb 002h,0e8h,008h,05fh,0ffh,0ffh,0ffh,0ffh,0feh,070h,067h,0fdh,000h,0c3h,04dh,04fh,0e3h,0c7h,0f0h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,080h,070h,0ffh,080h,060h	; a880  ..._.....pg...MO............p..`
	defb 0a8h,001h,000h,0ffh,0fdh,0ffh,07fh,0ffh,0ffh,0ffh,0f0h,0feh,077h,0eah,01ah,065h,05fh,0e2h,0e0h,000h,000h,001h,039h,0fch,000h,000h,000h,000h,000h,000h,0e0h,032h	; a8a0  ............w..e_.....9........2
	defb 08eh,072h,083h,0fch,0a0h,0a7h,07dh,0bfh,0ffh,0ffh,0feh,0f9h,075h,035h,07fh,0f8h,0eeh,0cdh,0c0h,000h,000h,005h,076h,0e0h,000h,000h,000h,000h,000h,070h,0f0h,038h	; a8c0  .r....}.....u5........v......p.8
	defb 00ah,012h,01bh,064h,0f8h,019h,0cfh,0fch,0ffh,0fch,0ffh,0f8h,038h,058h,0e0h,0e3h,019h,00eh,0c0h,000h,028h,07fh,019h,0bfh,000h,000h,000h,000h,008h,0feh,083h,060h	; a8e0  ...d........8X......(..........`
	defb 018h,016h,09ah,03fh,0ffh,0c7h,0f0h,02ch,0b8h,0a8h,0e7h,090h,020h,067h,0d4h,070h,0efh,01fh,0f7h,0fch,040h,000h,006h,0d8h,09dh,065h,022h,0deh,023h,036h,080h,046h	; a900  ...?...,.... g.p....@....e".#6.F
	defb 010h,01ah,011h,09fh,0ffh,0ffh,01fh,004h,033h,011h,0cdh,0e0h,000h,081h,0e8h,09dh,0deh,001h,0c0h,080h,004h,0f3h,000h,0c8h,0ach,0ceh,055h,033h,019h,08fh,0e0h,062h	; a920  ........3.................U3...b
	defb 004h,006h,000h,09fh,0ffh,0e1h,0e1h,0fch,0e6h,031h,0fbh,0c0h,000h,0dfh,0ffh,0fch,0fdh,03dh,0feh,000h,000h,04dh,0ffh,0feh,07dh,0ffh,0ffh,0ffh,0ffh,0feh,082h,090h	; a940  .........1.......=...M..}.......
	defb 001h,09dh,055h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0e7h,0c7h,0ech,000h,003h,095h,099h,0f2h,0cbh,0f8h,000h,000h,003h,07fh,0ffh,0ffh,0ffh,093h,000h,0efh,0fch,010h,00ah	; a960  ..U_............................
	defb 005h,0b4h,004h,09fh,0ffh,0ffh,0ffh,0ffh,0f9h,0f5h,073h,0fbh,000h,0e6h,0c5h,06fh,0e7h,086h,0f0h,000h,000h,001h,09fh,0ffh,0ffh,0ffh,0feh,07fh,0ffh,01fh,060h,0e8h	; a980  ..........s....o..............`.
	defb 050h,000h,007h,09fh,0f3h,0ffh,07fh,0ffh,0ffh,0ffh,0f8h,0fdh,03fh,013h,061h,093h,03fh,0f4h,0e0h,000h,000h,003h,0edh,0c0h,000h,000h,000h,000h,000h,000h,0e0h,0a0h	; a9a0  P...........?.a.?...............
	defb 04ah,0c3h,009h,0fah,000h,09fh,0bdh,0bfh,0ffh,0ffh,0fdh,0c8h,080h,0a5h,07fh,0fch,0b5h,0fah,0c0h,000h,000h,00bh,072h,0f0h,000h,000h,000h,000h,000h,030h,0e0h,030h	; a9c0  J.....................r......0.0
	defb 006h,014h,02bh,064h,0f8h,002h,06fh,0ffh,0ffh,0feh,0ffh,0c0h,054h,02dh,079h,093h,03ah,09ch,0c0h,000h,010h,07fh,01dh,0ffh,000h,000h,000h,000h,031h,0fdh,050h,0c0h	; a9e0  ..+d..o.....T-y.:...........1.P.
	defb 024h,009h,054h,01fh,0ffh,0cfh,0e0h,0c6h,05eh,061h,0ffh,060h,040h,032h,044h,0e1h,0f7h,09fh,0fbh,0fch,00ch,000h,003h,0dbh,00fh,0c5h,003h,0f7h,0c7h,0e3h,080h,0c5h	; aa00  $.T.....^a.`@2D.................
	defb 008h,00ch,009h,08fh,0ffh,0ffh,0ffh,00ah,063h,0eah,0d3h,0e0h,000h,083h,0c7h,0e4h,0d9h,082h,030h,080h,004h,0fbh,081h,0c8h,01ch,041h,040h,040h,0c6h,00fh,0e0h,026h	; aa20  ........c.........0......A@@...&
	defb 00ah,009h,000h,01fh,0ffh,0e5h,0c3h,0fbh,019h,0e3h,047h,0c0h,001h,0ebh,0ffh,07fh,0fdh,03dh,0fch,000h,000h,04dh,007h,0ffh,09bh,0ffh,0ffh,0ffh,0ffh,0fdh,005h,000h	; aa40  ..........G......=...M..........
	defb 00eh,0aah,0aah,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,087h,0ceh,000h,003h,0b2h,086h,0fah,0ebh,0f8h,000h,000h,003h,07fh,0ffh,0ffh,0ffh,03dh,001h,0dfh,0fch,06ah,006h	; aa60  ..........................=...j.
	defb 00bh,028h,006h,09fh,0ffh,0ffh,0ffh,0ffh,0fch,016h,039h,0fbh,080h,07eh,0c5h,027h,0d7h,08dh,0e0h,000h,000h,001h,08fh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0efh,080h,074h	; aa80  .(........9..~.'...............t
	defb 0a0h,000h,007h,07ch,0ach,0efh,007h,0ffh,0ffh,0ffh,0f9h,0feh,09eh,012h,052h,057h,0bfh,0a6h,0e0h,000h,000h,003h,00dh,000h,000h,000h,000h,000h,000h,060h,0f0h,028h	; aaa0  ...|..........RW.............`.(
	defb 00bh,084h,082h,0f9h,0c0h,037h,05bh,0dfh,0ffh,0ffh,0e3h,030h,021h,0b4h,0bfh,0f2h,0e3h,00dh,0c0h,000h,000h,00dh,061h,0f0h,000h,000h,000h,000h,000h,000h,0e0h,038h	; aac0  .....7[....0!.........a........8
	defb 00ah,012h,017h,0c3h,078h,001h,057h,03fh,0ffh,0ffh,0ffh,000h,0efh,0f2h,027h,097h,06bh,07ch,0a0h,000h,030h,07fh,019h,0bfh,080h,000h,000h,000h,063h,0fah,0e0h,0c0h	; aae0  ....x.W?......'.k|..0.......c...
	defb 016h,004h,09ah,01fh,0ffh,0cfh,0f0h,0a3h,0c7h,0d3h,0ffh,080h,080h,032h,089h,060h,0f7h,07fh,04dh,0f8h,03eh,000h,003h,09bh,003h,0c9h,01fh,0ech,006h,063h,0c0h,042h	; ab00  .............2.`..M.>........c.B
	defb 004h,00ah,001h,08fh,0ffh,0ffh,0ffh,009h,004h,070h,0a5h,0c0h,001h,00fh,0e0h,013h,000h,040h,00dh,080h,000h,07bh,0e0h,0c4h,06eh,021h,021h,027h,0f0h,007h,0c0h,05ah	; ab20  .........p.......@...{..n!!'...Z
	defb 004h,016h,080h,01fh,0ffh,0efh,08fh,0fah,0e7h,0deh,000h,0e0h,001h,0d1h,07fh,03fh,0ffh,05ch,0fch,000h,000h,02eh,07bh,0ffh,0e7h,0ffh,0ffh,0ffh,0ffh,0feh,000h,080h	; ab40  ...............?.\....{.........
	defb 0f5h,054h,050h,09fh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,083h,03eh,000h,002h,095h,082h,0f9h,0ebh,0f0h,000h,000h,003h,0bfh,0ffh,0feh,03fh,06dh,001h,0bfh,0ffh,0d5h,04ah	; ab60  .TP........>.............?m....J
	defb 015h,014h,006h,09fh,0ffh,0ffh,0ffh,0ffh,0ffh,0d0h,09ch,0fbh,080h,07ch,0eah,0b7h,0d7h,08ah,0e0h,000h,000h,001h,0afh,0ffh,0ffh,0ffh,0f0h,000h,0ffh,0f9h,080h,03eh	; ab80  .............|.................>
	defb 050h,000h,007h,080h,0d4h,09fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,040h,020h,051h,03fh,07fh,046h,0e0h,000h,000h,003h,08ch,080h,000h,000h,000h,000h,000h,018h,0f0h,030h	; aba0  P...........@ Q?.F.............0
	defb 007h,089h,009h,0f8h,012h,00bh,09bh,09fh,0ffh,0ffh,09ch,0fch,0cfh,0a4h,0b3h,0f1h,0cbh,004h,0c0h,000h,000h,01bh,072h,0f0h,000h,000h,000h,000h,000h,004h,0c0h,030h	; abc0  ......................r........0
	defb 006h,034h,007h,080h,0f9h,003h,0b7h,00fh,0ffh,0c7h,0feh,001h,075h,056h,067h,0cfh,08bh,09ch,080h,000h,050h,07fh,01dh,0dfh,080h,000h,000h,001h,0cfh,0fdh,061h,082h	; abe0  .4..........uVg.....P.........a.
	defb 02bh,02bh,055h,01fh,0ffh,0e7h,081h,0d0h,038h,00fh,0bch,001h,000h,01ah,012h,0c1h,0fbh,03fh,087h,0f0h,07eh,000h,001h,08dh,080h,0fah,095h,098h,01dh,067h,0e0h,0a6h	; ac00  ++U.....8........?..~........g..
	defb 000h,01ch,003h,01fh,0ffh,0ffh,0feh,011h,00bh,0c3h,099h,0c0h,001h,01fh,0e0h,00ch,0e0h,060h,003h,000h,000h,07bh,0f9h,0e4h,037h,0c0h,001h,03fh,0ffh,087h,0c0h,036h	; ac20  .................`...{..7..?...6
	defb 00ah,023h,000h,01fh,0ffh,0cfh,03fh,0fah,09fh,0fch,00ah,0e0h,001h,0e1h,03bh,09eh,0fdh,04eh,0fch,000h,000h,02eh,0fdh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0fch,001h,0c0h	; ac40  .#....?.......;..N..............
	defb 0aah,0a0h,028h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,0c8h,0deh,000h,001h,094h,0f3h,0f5h,06fh,0f0h,000h,000h,003h,0bfh,0ffh,0fdh,0beh,049h,000h,07fh,0fch,07eh,0a6h	; ac60  ..(_.............o........I...~.
	defb 02ah,008h,002h,09fh,0ffh,08fh,0ffh,0ffh,0ffh,0ebh,0cch,0fbh,080h,079h,0aah,077h,0dfh,0cch,0e0h,000h,000h,001h,0a7h,0ffh,0ffh,0ffh,000h,000h,006h,006h,060h,039h	; ac80  *............y.w..............`9
	defb 0a0h,001h,007h,07fh,0a9h,037h,087h,0ffh,0ffh,0ffh,0ffh,0ffh,00ch,040h,0d1h,057h,03fh,09ah,0e0h,000h,000h,003h,00ah,0c0h,000h,000h,000h,000h,01fh,004h,0f8h,038h	; aca0  .....7.......@.W?..............8
	defb 00bh,00ah,002h,0f0h,012h,01fh,046h,07fh,0ffh,0feh,07ch,033h,01dh,092h,034h,0e9h,0d6h,064h,0c0h,000h,000h,01fh,039h,0f8h,000h,000h,000h,000h,000h,002h,0c0h,028h	; acc0  ......F...|3..4..d....9........(
	defb 008h,013h,007h,004h,065h,00fh,097h,0dfh,0ffh,003h,0fch,003h,0efh,0fch,027h,0afh,08bh,099h,000h,000h,030h,03dh,019h,0afh,080h,000h,000h,003h,09fh,0fah,0c3h,006h	; ace0  ....e.........'.....0=..........
	defb 012h,082h,09ah,03fh,0ffh,0e0h,007h,0c8h,00ch,048h,06eh,002h,000h,018h,065h,020h,0feh,09fh,002h,0e0h,057h,000h,003h,0cdh,0a0h,0fdh,05ch,0b0h,079h,067h,0f1h,02ah	; ad00  ...?.....Hn...e ....W.....\.yg.*
	defb 000h,00ah,003h,01fh,0ffh,0ffh,0ffh,020h,0cch,08fh,05ch,0c0h,001h,00fh,0f0h,001h,020h,032h,003h,000h,000h,07bh,0feh,053h,02ah,001h,001h,07fh,0ffh,0f3h,0c2h,052h	; ad20  ....... ..\..... 2...{.S*......R
	defb 005h,021h,000h,03fh,0ffh,0ceh,07fh,0fah,07fh,0fdh,012h,0e0h,001h,0c0h,0b5h,0ceh,0fdh,06eh,0f8h,000h,000h,027h,0e3h,0ffh,0ffh,0ffh,0ffh,0f9h,03fh,0fdh,080h,0e0h	; ad40  .!.?.............n...'......?...
	defb 010h,0d0h,010h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0f6h,0c4h,03eh,000h,001h,0cah,09fh,0f5h,071h,0f0h,000h,000h,003h,03fh,0ffh,0f8h,01eh,007h,087h,0ffh,0f8h,00fh,0f6h	; ad60  ..._.......>.....q....?.........
	defb 014h,008h,004h,03fh,0feh,077h,0ffh,0ffh,0ffh,0efh,0ech,0fah,0c0h,07bh,0aah,0dbh,08fh,099h,0e0h,000h,000h,001h,0b7h,0ffh,0ffh,0f0h,000h,000h,000h,029h,018h,03ch	; ad80  ...?.w.......{...............).<
	defb 050h,001h,007h,02ah,0b1h,02fh,08fh,0ffh,0ffh,0ffh,0ffh,0ffh,0d8h,080h,0b1h,03eh,0bfh,03dh,0e0h,000h,000h,003h,045h,0c0h,000h,000h,000h,000h,00bh,0c2h,0f8h,030h	; ada0  P..*./.........>.=....E........0
	defb 007h,00ch,005h,0e1h,012h,033h,0b5h,0ffh,0fch,030h,041h,0c0h,0feh,0dah,021h,0ebh,064h,0ech,0c0h,000h,008h,03dh,032h,0fch,000h,000h,000h,000h,000h,006h,080h,070h	; adc0  .....3...0A...!.d....=2........p
	defb 004h,005h,08fh,083h,09dh,011h,0ebh,0bfh,0ech,03fh,0f8h,006h,0e8h,026h,067h,02fh,0d3h,019h,000h,000h,070h,01fh,09dh,0cfh,0c0h,000h,000h,00fh,0bfh,0fdh,063h,002h	; ade0  .........?...&g/....p.........c.
	defb 021h,004h,05dh,01fh,0ffh,0f2h,00fh,0e7h,070h,08fh,0dfh,084h,000h,03fh,08bh,0b1h,06eh,09fh,080h,0c0h,0abh,000h,001h,0cdh,090h,0fdh,0a1h,0e0h,023h,0b7h,0f0h,0a6h	; ae00  !.].....p....?..n...........#...
	defb 008h,005h,003h,01fh,0ffh,0ffh,0feh,047h,0ffh,071h,03eh,0c0h,000h,087h,0fch,001h,0b8h,039h,007h,000h,000h,05dh,0ffh,093h,094h,01ch,0feh,0dfh,0ffh,0ffh,085h,031h	; ae20  .......G.q>......9...].........1
	defb 002h,000h,000h,01fh,0ffh,0e0h,0ffh,0fah,0ffh,0fbh,093h,0f0h,000h,0a0h,0aah,0e4h,0f9h,06eh,0f8h,000h,000h,023h,081h,0ffh,0ffh,0ffh,0ffh,0e3h,09fh,0ffh,0e0h,070h	; ae40  .................n...#.........p
	defb 000h,0a8h,018h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0e3h,0feh,000h,081h,0cah,091h,0e3h,071h,0f0h,000h,000h,003h,07fh,0ffh,0f0h,03eh,07fh,0ffh,0ffh,0f8h,001h,0fah	; ae60  ..._.............q.......>......
	defb 02ch,004h,000h,01fh,0ffh,0cbh,0ffh,0ffh,0ffh,0ffh,0e4h,0fah,0e0h,073h,0aah,05dh,09fh,011h,0e0h,000h,000h,001h,0b3h,0ffh,0feh,000h,000h,000h,000h,054h,080h,032h	; ae80  ,............s.].............T.2
	defb 0a0h,012h,007h,0a9h,020h,04fh,04fh,0ffh,0ffh,0ffh,0ffh,09fh,0fdh,013h,079h,07dh,07fh,0eeh,0e0h,000h,000h,005h,076h,0e0h,000h,000h,000h,000h,005h,061h,0f8h,038h	; aea0  .... OO.......y}......v......a.8
	defb 00ah,00ah,0cah,0d1h,011h,004h,0dbh,0ffh,0fbh,0c0h,01eh,07bh,0f5h,073h,008h,0cbh,08ch,0e8h,0c0h,000h,008h,057h,039h,0fch,000h,000h,000h,000h,000h,00ch,080h,0a0h	; aec0  ...........{.s.......W9.........
	defb 008h,002h,08fh,080h,03ch,090h,0ebh,0ffh,007h,0ffh,0f0h,005h,0e8h,0eeh,0b7h,01fh,0d0h,03ah,000h,028h,0b0h,01fh,09dh,0afh,0c0h,000h,000h,03dh,07fh,0fah,0c3h,006h	; aee0  ....<............:.(.......=....
	defb 010h,00ah,08eh,01fh,0ffh,0f1h,0f0h,0e0h,0fdh,078h,07bh,0e8h,000h,075h,037h,0aeh,0b6h,0ffh,0c0h,0c1h,055h,03ch,001h,0ech,0ech,0ffh,0dfh,042h,00dh,0f7h,0f0h,06ah	; af00  .........x{..u7.....U<.....B...j
	defb 014h,006h,003h,01fh,0ffh,0ffh,0fch,0bfh,0ffh,0cdh,07fh,0c0h,000h,0cbh,0feh,0c0h,0feh,03bh,0c7h,000h,000h,05dh,0ffh,0f9h,0c8h,0ffh,0ffh,00fh,0ffh,0ffh,042h,010h	; af20  .................;...]........B.
	defb 005h,000h,003h,0bfh,0ffh,0f1h,0ffh,0fbh,0ffh,0f3h,0a1h,0b0h,000h,0c1h,0aah,0f1h,0fch,0a6h,0f8h,000h,000h,003h,01ch,0ffh,0ffh,0ffh,0ffh,0cfh,0dfh,0feh,070h,008h	; af40  ..............................p.
	defb 000h,050h,00ch,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,098h,0f9h,0fdh,000h,083h,04dh,058h,0f3h,0c3h,0f0h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,08fh,0f6h,000h,064h	; af60  .P............MX...............d
	defb 050h,002h,000h,01fh,0feh,074h,0ffh,0ffh,0ffh,0ffh,0f4h,0fah,0e0h,0f7h,01ah,0a3h,05fh,03ah,0e0h,000h,000h,001h,0bbh,0ffh,0e0h,000h,000h,000h,000h,03ch,0c4h,03ah	; af80  P....t.........._:...........<.:
	defb 042h,073h,003h,093h,050h,059h,0deh,07fh,0ffh,0ffh,0ffh,067h,0fbh,025h,07bh,0beh,07fh,062h,0e0h,000h,000h,007h,063h,0e0h,000h,000h,000h,000h,000h,0e0h,0f0h,034h	; afa0  Bs..PY.....g.%{..b....c........4
	defb 006h,017h,035h,0b1h,0c9h,00fh,0edh,0ffh,004h,0ffh,0f9h,0bfh,000h,0b5h,0c7h,0c7h,00eh,06ah,0c0h,000h,008h,07fh,01eh,0feh,000h,000h,000h,000h,000h,001h,000h,050h	; afc0  ..5..............j.............P
	defb 084h,000h,00fh,060h,07eh,0a3h,0ffh,0f8h,07fh,0f3h,0e0h,007h,0d0h,0a5h,0bfh,09fh,0d0h,0fah,000h,03dh,060h,01fh,04ch,0cfh,0e0h,007h,007h,0eah,0ffh,0fdh,063h,00ah	; afe0  ...`~..............=`.L.......c.
	defb 048h,0c0h,0f8h,01eh,0ffh,0a4h,067h,0f1h,0f8h,0e7h,0e0h,000h,030h,0ceh,0fch,05fh,0edh,079h,000h,017h,0a0h,01fh,04eh,0e7h,0e0h,01ch,0f8h,055h,0ffh,0fah,0c3h,006h	; b000  H.....g.....0.._.y....N....U....
	defb 0f8h,0ebh,0ebh,0bah,0fbh,0ddh,0ffh,08bh,006h,0ffh,01dh,000h,000h,08fh,0e0h,0f7h,0c2h,051h,05fh,000h,000h,0ddh,046h,06ah,0e3h,081h,0f9h,0ffh,0ffh,0f8h,00dh,006h	; b020  .................Q_...Fj........
	defb 0eeh,0cah,0c6h,018h,063h,000h,00ah,0f1h,0ffh,0fch,000h,000h,000h,0aeh,0f7h,05fh,0fch,066h,04fh,01fh,0f0h,0dch,0c3h,0b8h,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,02ch,006h	; b040  ....c.........._.fO...........,.
	defb 046h,03bh,025h,0bfh,0ffh,000h,000h,0ffh,0e0h,000h,000h,000h,007h,0f9h,08bh,0bfh,0f8h,0e4h,00ch,038h,06bh,058h,0b3h,08eh,03fh,0b1h,0bfh,0ffh,0ffh,0f2h,090h,050h	; b060  F;%................8kX..?......P
	defb 0c0h,022h,03fh,0ffh,085h,08ah,003h,060h,000h,000h,000h,001h,0fdh,05ah,0efh,07fh,0fch,0fah,00fh,08eh,0adh,0a6h,0f0h,0e2h,07fh,0ffh,0ffh,0ffh,0ffh,0f8h,014h,000h	; b080  ."?....`.....Z..................
	defb 030h,093h,0d8h,09fh,0ffh,0e0h,004h,000h,000h,000h,000h,00fh,052h,0ebh,00fh,01fh,0fch,0bah,0fbh,0bfh,0ffh,0c6h,016h,038h,0ffh,0ffh,0ffh,0ffh,000h,0f5h,085h,000h	; b0a0  0...........R..........8........
	defb 064h,034h,0feh,07fh,0ffh,0feh,000h,000h,000h,000h,0ffh,075h,090h,013h,0c7h,0ffh,0feh,014h,06ah,03fh,0ffh,0c7h,099h,059h,0ffh,0ffh,0ffh,0ffh,000h,0f4h,01fh,080h	; b0c0  d4.........u......j?...Y........
	defb 0efh,039h,000h,0ffh,0ffh,0ffh,0c0h,001h,0dbh,0edh,055h,084h,07eh,035h,097h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c6h,0ffh,0ffh,0cdh,09ch,0c6h,011h,030h,0f0h,074h,005h	; b0e0  .9........U.~5..............0.t.
	defb 051h,003h,0f1h,081h,0f7h,000h,05fh,0ffh,0d3h,0cfh,0c0h,007h,0c0h,0a7h,0fdh,07fh,0e2h,07dh,000h,00dh,0c0h,01fh,04ch,0c7h,0f0h,0ech,000h,003h,0ffh,0fdh,082h,08ah	; b100  Q....._..........}....L.........
	defb 0f8h,051h,093h,075h,0fdh,0afh,0efh,0ceh,003h,0f7h,03eh,000h,000h,0a5h,0f9h,073h,0c2h,059h,08fh,000h,000h,0d9h,0a7h,073h,078h,0dch,007h,0ffh,0ffh,0f4h,00eh,00ah	; b120  .Q.u......>....s.Y.....sx.......
	defb 0cbh,00dh,086h,030h,089h,000h,005h,0f2h,0ffh,0f0h,000h,000h,000h,0b7h,08fh,05fh,0fch,01eh,00ch,083h,099h,098h,063h,09ch,0ffh,0ffh,0ffh,0ffh,0ffh,0f1h,032h,00ah	; b140  ...0..........._......c.......2.
	defb 047h,0f4h,04bh,0ffh,087h,000h,001h,03fh,080h,000h,000h,000h,005h,0b4h,09bh,0bfh,0f9h,0f7h,0f8h,061h,0f7h,06dh,073h,04fh,03fh,060h,07fh,0ffh,0ffh,0f1h,028h,030h	; b160  G.K....?...........a.msO?`....(0
	defb 0a0h,0e4h,07ch,0bfh,0cfh,0c4h,004h,0c0h,000h,000h,000h,000h,0feh,0f4h,08fh,0ffh,0fch,0f1h,09fh,0c5h,059h,02eh,058h,0d2h,07fh,0ffh,0ffh,0ffh,0ffh,0f0h,00ch,000h	; b180  ..|.................Y.X.........
	defb 030h,096h,0a9h,0bfh,0ffh,0f0h,004h,000h,000h,000h,000h,01fh,0b0h,07bh,077h,08fh,0fch,0bch,077h,03fh,0ffh,0ceh,026h,01eh,0ffh,0ffh,0ffh,0ffh,000h,0f2h,0c2h,000h	; b1a0  0............{w...w?..&.........
	defb 024h,075h,0f8h,03fh,0ffh,0feh,000h,000h,000h,001h,0f2h,0b3h,025h,0b3h,08fh,0ffh,0ffh,0e0h,000h,03fh,0ffh,0cdh,091h,053h,0ffh,0ffh,0ffh,0ffh,000h,0fah,02ch,0c0h	; b1c0  $u.?........%......?...S......,.
	defb 0c3h,058h,080h,0ffh,0ffh,0ffh,0c0h,00fh,0ddh,0d6h,0ebh,088h,06ch,06bh,0a7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c3h,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0f8h,03ch,000h	; b1e0  .X..........lk................<.
	defb 06ah,01fh,0e1h,0c7h,0fdh,007h,057h,03eh,0a7h,09fh,0c0h,000h,000h,0cbh,0fdh,03fh,0f3h,076h,080h,003h,080h,01fh,0ceh,0e7h,0ffh,018h,000h,007h,0ffh,0fbh,009h,086h	; b200  j.....W>.......?.v..............
	defb 0f8h,0b1h,036h,033h,0fbh,0ffh,0bfh,0c7h,080h,0e3h,058h,000h,000h,0abh,0c7h,0b3h,0e6h,039h,0dfh,0c0h,000h,0edh,067h,07ah,080h,03fh,0ffh,0ffh,0ffh,0f2h,00dh,006h	; b220  ..63......X......9....gz.?......
	defb 090h,077h,00ch,023h,01fh,000h,003h,0f9h,0ffh,0e0h,000h,000h,001h,03eh,087h,05fh,0fch,087h,035h,030h,009h,0dch,0c1h,098h,0ffh,0f8h,0ffh,0ffh,0ffh,0f0h,054h,006h	; b240  .w.#.........>._..50..........T.
	defb 047h,0c8h,097h,0f0h,007h,000h,000h,0ffh,000h,000h,000h,000h,007h,039h,0edh,03fh,0f8h,0e7h,0f9h,0c3h,0dbh,07ch,092h,086h,03fh,060h,07fh,0ffh,0ffh,0f0h,018h,050h	; b260  G............9.?.....|..?`.....P
	defb 063h,064h,073h,01fh,0ffh,0c6h,005h,080h,000h,000h,000h,001h,0f4h,0bdh,01dh,0ffh,0fch,0fbh,0dfh,0eah,0a9h,0a6h,0d4h,0e2h,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,006h,000h	; b280  cds.............................
	defb 010h,026h,0d8h,0bfh,0ffh,0f0h,008h,000h,000h,000h,000h,03dh,075h,063h,087h,08fh,0fch,0bah,00eh,09fh,0ffh,0c6h,016h,00eh,0ffh,0ffh,0ffh,0ffh,000h,0f5h,061h,000h	; b2a0  .&.........=uc................a.
	defb 024h,034h,0f0h,07fh,0ffh,0ffh,000h,000h,000h,003h,0ech,0e9h,067h,0afh,097h,0ffh,0ffh,0ffh,0c0h,07fh,0ffh,0c7h,092h,0abh,0ffh,0ffh,0ffh,0ffh,000h,0f4h,01eh,070h	; b2c0  $4..........g..................p
	defb 08bh,0b8h,0fch,03fh,0ffh,0ffh,0e0h,07fh,0fbh,0abh,0fdh,019h,058h,0f4h,0ebh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c6h,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0f4h,05ch,008h	; b2e0  ...?........X.................\.
	defb 022h,07fh,0f0h,00fh,0e3h,078h,0d3h,079h,00eh,03fh,0c0h,000h,000h,0a7h,0f9h,07fh,0f7h,076h,0c0h,000h,000h,03fh,0cch,0c7h,0feh,07eh,000h,007h,0ffh,0f6h,00ch,00ah	; b300  "....x.y.?.......v...?...~......
	defb 0f0h,0f4h,06ch,077h,0f5h,0e0h,07fh,0e1h,0c0h,00bh,060h,000h,000h,0afh,0c1h,0afh,0f9h,01bh,0afh,0f0h,003h,0f8h,0a3h,031h,0b0h,0ffh,0ffh,0ffh,0ffh,0f4h,00eh,00ah	; b320  ..lw......`............1........
	defb 011h,0f6h,02ch,004h,07fh,000h,001h,0fah,0ffh,0c0h,000h,000h,001h,037h,0f7h,05fh,0fdh,0cfh,062h,059h,0fdh,078h,061h,0dch,0ffh,0f6h,0ffh,0ffh,0ffh,0f2h,060h,00ch	; b340  ..,..........7._..bY.xa.......`.
	defb 047h,070h,02fh,080h,03fh,000h,000h,07ch,000h,000h,000h,000h,00bh,0b4h,08fh,03fh,0f9h,0f3h,0f6h,00fh,0f6h,06ch,0e9h,0c7h,03fh,098h,07fh,0ffh,0ffh,0f0h,008h,030h	; b360  Gp/.?..|.......?.....l..?......0
	defb 060h,0c4h,0e7h,01fh,0ffh,0c3h,009h,080h,000h,000h,000h,000h,0feh,035h,06dh,0ffh,0fch,0f1h,0efh,0e5h,043h,02eh,04ah,0b2h,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,00ah,000h	; b380  `............5m.....C.J.........
	defb 028h,02dh,0b1h,09fh,0ffh,0f0h,000h,000h,000h,000h,000h,07eh,0aah,0f5h,00fh,01fh,0fch,09dh,01fh,01fh,0ffh,0cfh,024h,002h,0ffh,0ffh,0ffh,0ffh,000h,0f2h,0b2h,000h	; b3a0  (-.........~..........$.........
	defb 024h,07ah,0c2h,03fh,0ffh,0ffh,000h,000h,000h,00fh,0dah,0e3h,02fh,0afh,097h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cdh,092h,0a7h,0ffh,0ffh,0ffh,0ffh,000h,0fah,00bh,01ch	; b3c0  $z.?......../...................
	defb 08bh,058h,053h,0e3h,0ffh,0ffh,0ffh,0ffh,0dch,0c5h,07bh,030h,0f1h,0aah,0cbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cah,067h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0f8h,02ch,00ch	; b3e0  .XS.......{0..........g.......,.
	defb 065h,0ffh,0fch,03fh,0cfh,0b8h,0afh,0c4h,018h,0ffh,080h,000h,000h,0cbh,0f8h,0ffh,0ebh,03bh,0e0h,000h,000h,03fh,08eh,0e7h,0cch,0beh,000h,00fh,0ffh,0f8h,006h,006h	; b400  e..?.............;...?..........
	defb 0e0h,0e0h,078h,0cfh,0dah,080h,00fh,0e2h,045h,05fh,040h,000h,000h,0cbh,0f3h,0afh,0f9h,018h,057h,0fch,01fh,0dch,0d3h,0b9h,07fh,0ffh,0ffh,0ffh,0ffh,0f8h,00bh,006h	; b420  ..x.....E_@.......W.............
	defb 021h,036h,040h,059h,0bfh,000h,002h,0fdh,0ffh,000h,000h,000h,001h,05dh,08fh,05fh,0fch,0c7h,090h,033h,0edh,01ch,0d1h,09eh,07fh,0eeh,07fh,0ffh,0ffh,0f0h,0a0h,018h	; b440  !6@Y.........]._...3............
	defb 04ah,0a9h,01eh,01ch,0ffh,080h,000h,0f8h,000h,000h,000h,000h,00fh,079h,0bbh,03fh,0f8h,0ebh,0f8h,07fh,0bah,0bch,0ddh,086h,03fh,0fch,07fh,0ffh,0ffh,0f0h,018h,050h	; b460  J............y.?........?......P
	defb 060h,0c8h,0cdh,03fh,0ffh,0c2h,083h,000h,000h,000h,000h,001h,0f4h,07dh,08fh,07fh,0fch,0f8h,0cbh,0c0h,094h,0a6h,0d2h,069h,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,006h,000h	; b480  `..?.........}.........i........
	defb 008h,02ch,0d3h,01fh,0ffh,0f8h,000h,000h,000h,000h,001h,0fbh,055h,0d5h,037h,03fh,0fch,052h,0feh,01fh,0ffh,0c7h,01dh,0e0h,0ffh,0ffh,0ffh,0ffh,000h,0f1h,058h,000h	; b4a0  .,..........U.7?.R............X.
	defb 034h,0bah,0c3h,0ffh,0ffh,0ffh,000h,000h,000h,07fh,0e1h,0e6h,05ch,03fh,0a7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c4h,097h,057h,087h,09bh,046h,011h,032h,0f1h,047h,046h	; b4c0  4...........\?.........W..F.2.GF
	defb 02bh,038h,030h,0fch,00fh,0ffh,0ffh,0ffh,0eeh,0ach,0a2h,010h,0f3h,064h,0d1h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c6h,0f3h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0f0h,014h,008h	; b4e0  +80..........d..................
	defb 027h,0ffh,0ffh,0ffh,0d7h,046h,0a3h,038h,0f0h,0ffh,08ch,000h,000h,0a5h,0f4h,07fh,0ebh,037h,0f0h,000h,000h,03fh,0c6h,076h,01ch,07fh,0e0h,01fh,0ffh,0f0h,006h,002h	; b500  '....F.8.........7...?.v........
	defb 0e0h,0c0h,099h,09fh,055h,000h,016h,0f9h,05ah,0ffh,080h,000h,000h,0d7h,0cfh,0afh,0f8h,091h,0afh,0ffh,0ffh,0d8h,0b3h,035h,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,046h,00ah	; b520  ....U...Z..............5......F.
	defb 021h,02ch,040h,0a6h,0ffh,000h,001h,0fbh,0feh,000h,000h,000h,003h,054h,087h,09fh,0f9h,0f3h,0c0h,0c7h,08fh,038h,062h,0cch,07fh,0dfh,07fh,0ffh,0ffh,0f0h,0c0h,030h	; b540  !,@..........T.......8b........0
	defb 044h,0a9h,03ch,0f8h,07dh,084h,000h,038h,000h,000h,000h,000h,01dh,031h,0cbh,03fh,0fdh,0f3h,0c0h,03bh,055h,0ach,049h,0c7h,01fh,0feh,07fh,0ffh,0ffh,0f0h,00ch,030h	; b560  D.<.}..8.....1.?...;U.I........0
	defb 020h,0c9h,099h,01fh,0ffh,0c1h,003h,000h,000h,000h,000h,001h,0e8h,035h,01fh,03fh,0fch,0bdh,0e7h,002h,007h,02eh,06bh,070h,07fh,0ffh,0ffh,0ffh,0ffh,0fch,00ah,000h	; b580   ............5.?......kp........
	defb 008h,06dh,0b9h,01fh,0ffh,0f8h,000h,000h,000h,000h,003h,0feh,0eeh,0adh,0c7h,07fh,0fch,0a7h,0fdh,01fh,0ffh,0c7h,02fh,0f0h,0ffh,0ffh,0ffh,0ffh,000h,0f0h,08ch,000h	; b5a0  .m..................../.........
	defb 014h,076h,0c0h,0ffh,0ffh,0ffh,080h,000h,003h,0ffh,057h,0c2h,098h,03fh,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cbh,0cfh,077h,0f7h,07bh,05ah,0f6h,048h,0f2h,0c6h,0a3h	; b5c0  .v........W..?.........w.{Z.H...
	defb 019h,05ch,01ch,01fh,0f7h,0ffh,0ffh,0ffh,0f7h,047h,002h,031h,0e4h,0c0h,0d3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0eah,06bh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0f0h,008h,014h	; b5e0  .\.......G.1..........k.........
	defb 063h,0ffh,0ffh,0ffh,0abh,0b9h,0efh,0f1h,0e0h,007h,095h,000h,000h,0cfh,0e4h,0ffh,0c8h,0b3h,0f8h,000h,000h,07fh,046h,062h,0dch,09fh,0ffh,03fh,0ffh,0f8h,007h,006h	; b600  c.....................Fb...?....
	defb 0c0h,08ah,0b1h,0aeh,0abh,000h,00fh,0f3h,06fh,0ffh,000h,000h,000h,0deh,0c3h,0afh,0fch,0a4h,043h,0ffh,0ffh,0dch,0d3h,0b9h,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,005h,006h	; b620  ........o.........C.............
	defb 040h,0ceh,091h,05bh,0ffh,000h,000h,0fdh,0fch,000h,000h,000h,003h,099h,0fbh,09fh,0f8h,0e5h,0e1h,00fh,00fh,05ch,0f3h,08eh,07fh,0dfh,03fh,0ffh,0ffh,0f9h,040h,050h	; b640  @..[.................\....?...@P
	defb 045h,052h,06dh,0f0h,003h,08ah,000h,030h,000h,000h,000h,000h,037h,05ah,08bh,07fh,0fch,0fbh,000h,02eh,0ach,0a4h,0d1h,0a7h,09fh,0ffh,0ffh,0ffh,0ffh,0f8h,014h,010h	; b660  ERm....0....7Z..................
	defb 030h,0c9h,0b8h,09fh,0ffh,0e1h,086h,000h,000h,000h,000h,003h,0dah,0f9h,06fh,03fh,0fdh,0b8h,0cfh,080h,048h,0e6h,093h,058h,07fh,0ffh,0ffh,0ffh,0ffh,0feh,006h,000h	; b680  0.............o?....H..X........
	defb 008h,02ch,0dbh,01fh,0ffh,0fch,000h,000h,000h,000h,00fh,0dfh,09dh,055h,08fh,07fh,0feh,057h,0feh,03fh,0ffh,0c7h,01ch,038h,0ffh,0ffh,0ffh,0ffh,000h,0f0h,06eh,000h	; b6a0  .,...........U...W.?...8......n.
	defb 014h,035h,0e0h,03fh,0ffh,0ffh,080h,000h,00fh,0ffh,09dh,0c6h,031h,07dh,097h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c6h,0dfh,03fh,0f7h,07bh,042h,036h,048h,0f1h,066h,011h	; b6c0  .5.?........1}.........?.{B6H.f.
	defb 028h,0ach,02ah,003h,0efh,0ffh,0ffh,0ffh,0eeh,0e7h,054h,061h,0c9h,080h,0e5h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e6h,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0f0h,000h,018h	; b6e0  (.*.......Ta....................
	defb 023h,0ffh,0ffh,0ffh,065h,086h,0f3h,011h,0f5h,00fh,0afh,000h,000h,0a5h,0e3h,0ffh,0c4h,0b2h,0feh,000h,000h,07fh,0c7h,072h,0cfh,02fh,0feh,0ffh,0ffh,0f0h,00ah,082h	; b700  #...e..................r./......
	defb 080h,035h,063h,015h,011h,000h,005h,0f1h,0dfh,07fh,000h,000h,000h,097h,0c7h,03fh,0fch,0aeh,0a0h,0ffh,0ffh,05ah,0a3h,034h,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,096h,00ah	; b720  .5c............?.....Z.4........
	defb 042h,09ch,0a2h,0bfh,0ffh,000h,001h,0fbh,0f0h,000h,000h,000h,002h,0b4h,08bh,0bfh,0f9h,0f2h,080h,01ch,01bh,058h,063h,04ch,07fh,0bah,0bfh,0ffh,0ffh,0f1h,080h,030h	; b740  B....................XcL.......0
	defb 0c2h,012h,098h,000h,003h,08ch,000h,0e0h,000h,000h,000h,000h,06fh,052h,09bh,07fh,0fdh,0f0h,001h,09bh,055h,02eh,069h,0c3h,03fh,0ffh,0ffh,0ffh,0ffh,0f4h,00ch,030h	; b760  ............oR......U.i.?......0
	defb 030h,093h,069h,09fh,0ffh,0e0h,086h,000h,000h,000h,000h,007h,098h,079h,08fh,01fh,0fch,0bdh,0fdh,018h,03fh,0ceh,04fh,034h,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,00ah,000h	; b780  0.i..........y......?.O4........
	defb 088h,069h,0bdh,03fh,0ffh,0fch,000h,000h,000h,000h,03fh,0ffh,0b8h,029h,0b7h,0ffh,0feh,02bh,0fdh,03fh,0ffh,0cdh,028h,099h,0ffh,0ffh,0ffh,0ffh,000h,0f0h,0adh,000h	; b7a0  .i.?......?..)...+.?..(.........
	defb 01ch,06bh,0fch,03fh,0ffh,0ffh,080h,000h,037h,0ffh,01bh,08ch,0bfh,07bh,093h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c3h,0dfh,09fh,0b7h,07bh,05ah,0f6h,048h,0f8h,0a6h,00ah	; b7c0  .k.?....7....{...........{Z.H...
	defb 01ch,05ch,015h,080h,00fh,0ffh,0ffh,0ffh,0f7h,0b3h,0fch,07fh,093h,001h,0c5h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0eah,06fh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0f8h,000h,014h	; b7e0  .\....................o.........

; ----------------------------------------------------------------------
; DATOS atributos: Sus 768 atributos
;   0xb800..0xbb00  (768 bytes)
DATA_atributos:
	defb 030h,030h,030h,030h,030h,030h,028h,028h,038h,038h,030h,030h,030h,030h,028h,028h,028h,008h,008h,008h,028h,028h,028h,028h,028h,028h,028h,030h,030h,030h,030h,030h	; b800  000000((880000(((...(((((((00000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,038h,038h,028h,028h,008h,008h,008h,028h,028h,028h,028h,028h,030h,030h,030h,030h,030h,030h,030h	; b820  000000000000088((...(((((0000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,008h,038h,038h,028h,038h,038h,038h,028h,028h,010h,010h,010h,030h,030h,030h,028h,030h,030h,030h,030h	; b840  000000000000.88(888((...000(0000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,008h,038h,038h,038h,038h,038h,038h,028h,010h,010h,028h,010h,038h,030h,030h,028h,008h,008h,030h,030h	; b860  000000000000.888888(..(.800(..00
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,008h,008h,038h,038h,038h,038h,038h,028h,028h,010h,010h,028h,010h,038h,038h,030h,028h,008h,008h,030h,030h	; b880  00000000000..88888((..(.880(..00
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,028h,008h,038h,038h,038h,038h,028h,028h,010h,010h,028h,028h,030h,030h,030h,030h,008h,008h,030h,030h	; b8a0  000000000000(.8888((..((0000..00
	defb 030h,030h,030h,030h,038h,030h,030h,030h,030h,030h,030h,038h,038h,030h,038h,038h,038h,038h,028h,010h,038h,038h,038h,008h,008h,008h,008h,008h,008h,008h,030h,030h	; b8c0  000080000008808888(.888.......00
	defb 030h,030h,030h,030h,038h,030h,030h,030h,030h,030h,038h,038h,038h,038h,038h,038h,038h,028h,028h,010h,038h,038h,038h,028h,008h,008h,008h,008h,028h,008h,030h,030h	; b8e0  00008000008888888((.888(....(.00
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,038h,038h,038h,038h,038h,038h,010h,028h,010h,038h,038h,038h,038h,028h,028h,008h,008h,028h,028h,008h,030h,030h	; b900  0000000000888888.(.8888((..((.00
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,018h,038h,038h,028h,010h,010h,010h,010h,010h,038h,038h,038h,038h,028h,028h,028h,028h,028h,028h,028h,030h,030h	; b920  0000000000.88(.....8888(((((((00
	defb 030h,030h,030h,030h,028h,038h,030h,018h,018h,018h,030h,038h,038h,038h,020h,010h,028h,010h,038h,038h,038h,038h,010h,028h,038h,038h,038h,038h,038h,030h,030h,030h	; b940  0000(80...0888 .(.8888.(88888000
	defb 030h,030h,030h,030h,028h,020h,028h,028h,018h,018h,030h,038h,038h,038h,020h,020h,028h,010h,038h,038h,038h,038h,010h,028h,030h,030h,030h,030h,038h,030h,030h,030h	; b960  0000( ((..0888  (.8888.(00008000
	defb 030h,030h,030h,030h,008h,008h,028h,028h,018h,018h,018h,020h,038h,038h,020h,020h,028h,010h,038h,038h,038h,038h,010h,038h,038h,038h,038h,038h,038h,038h,030h,030h	; b980  0000..((... 88  (.8888.888888800
	defb 030h,030h,030h,008h,028h,028h,008h,008h,028h,028h,018h,020h,020h,020h,020h,020h,028h,010h,038h,038h,038h,038h,010h,038h,038h,038h,038h,038h,038h,038h,037h,030h	; b9a0  000.((..((.     (.8888.888888870
	defb 030h,030h,030h,028h,028h,028h,008h,008h,020h,020h,020h,020h,020h,020h,020h,028h,010h,010h,038h,038h,038h,038h,010h,038h,038h,038h,038h,038h,038h,038h,037h,030h	; b9c0  000(((..       (..8888.888888870
	defb 030h,030h,030h,028h,028h,028h,008h,020h,020h,020h,038h,038h,038h,020h,020h,028h,010h,010h,038h,038h,038h,038h,010h,010h,038h,038h,038h,038h,038h,030h,030h,030h	; b9e0  000(((.   888  (..8888..88888000
	defb 030h,030h,028h,028h,020h,028h,028h,020h,020h,020h,038h,038h,038h,020h,028h,028h,010h,010h,038h,038h,038h,038h,010h,010h,038h,038h,038h,038h,028h,030h,030h,030h	; ba00  00(( ((   888 ((..8888..8888(000
	defb 006h,020h,020h,020h,020h,038h,038h,020h,020h,020h,038h,038h,038h,020h,028h,020h,010h,010h,010h,038h,038h,010h,010h,010h,008h,028h,028h,030h,030h,030h,030h,030h	; ba20  .    88   888 ( ...88....((00000
	defb 020h,020h,020h,020h,020h,038h,038h,020h,038h,038h,038h,038h,038h,020h,028h,020h,010h,010h,010h,010h,010h,010h,010h,010h,010h,030h,030h,030h,028h,030h,030h,030h	; ba40       88 88888 ( .........000(000
	defb 020h,020h,020h,020h,020h,038h,038h,038h,038h,038h,038h,038h,038h,020h,028h,020h,010h,010h,010h,010h,010h,010h,010h,010h,010h,038h,030h,028h,028h,030h,030h,030h	; ba60       88888888 ( .........80((000
	defb 020h,020h,020h,030h,020h,038h,038h,038h,038h,038h,038h,038h,020h,020h,028h,020h,010h,010h,010h,010h,010h,010h,010h,010h,010h,028h,028h,028h,028h,030h,030h,030h	; ba80     0 8888888  ( .........((((000
	defb 020h,020h,020h,030h,020h,038h,038h,038h,038h,038h,038h,038h,020h,020h,028h,020h,010h,010h,010h,010h,028h,010h,010h,010h,010h,028h,028h,028h,005h,030h,030h,030h	; baa0     0 8888888  ( ....(....(((.000
	defb 004h,020h,030h,030h,020h,038h,038h,038h,038h,038h,020h,020h,020h,020h,028h,020h,010h,010h,010h,010h,028h,010h,010h,010h,010h,028h,028h,028h,005h,030h,030h,030h	; bac0  . 00 88888    ( ....(....(((.000
	defb 030h,020h,004h,020h,020h,038h,038h,038h,038h,020h,020h,020h,020h,020h,028h,028h,028h,028h,028h,028h,028h,010h,010h,010h,010h,028h,028h,028h,005h,030h,030h,030h	; bae0  0 .  8888     (((((((....(((.000
