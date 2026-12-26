; ==========================================================================
; NONAMED - MSX (Dinamic) - busca RAM y mueve parte del juego debajo del BASIC
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09bdc


; ======================================================================
; CODIGO 0x9bdc..0x9c25  (73 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== BUSCAR RAM DEBAJO DEL BASIC Y REPARTIR EL SEGUNDO FICHERO =====
; Los primeros 276 bytes del segundo fichero "noname" (0x9BDC-0xD6D8). El resto son datos y codigo que van a la
; pagina 1 (0x4000-0x7FFF), donde el MSX tiene el BASIC: hace falta encontrar RAM para esa pagina.
; La ranura encontrada queda en 0x84CF, un byte antes del tercer fichero, que la vuelve a poner en 0x84F4.
; ----------------------------------------------------------------------
reparte:		; Lo ejecuta el BLOAD ,R del segundo fichero
	di			;9bdc   ; sin interrupciones: quita el BASIC de la pagina 1
	ld b,001h		;9bdd   ; pagina 1
	call ranura_de_pagina		;9bdf   ; que ranura tiene ahora: la del BASIC
	push af			;9be2   ; la guarda para volver
	ld a,040h		;9be3   ; parte alta de 0x4000
	ld (09c27h),a		;9be5   ; la pagina en la que busca
	call busca_ram		;9be8   ; busca RAM y la deja puesta
	call copia_trozos		;9beb   ; copia, haya encontrado RAM o no: nadie mira el 0xFF de 0x84CF
	pop af			;9bee   ; la ranura del BASIC
	ld h,040h		;9bef   ; otra vez a la pagina 1
	call 00024h		;9bf1   ; BIOS ENASLT - Switches to specified slot and page definitively | la pone
	ei			;9bf4
	ret			;9bf5   ; vuelve al BASIC, que sigue con el GOTO 20
copia_trozos:		; Los cinco trozos del fichero, a su sitio
	ld hl,09cf0h		;9bf6   ; el marcador: 2.048 bytes de dibujo
	ld de,05000h		;9bf9   ; al tercio de abajo de la pantalla en RAM
	ld bc,00800h		;9bfc
	ldir		;9bff
	ld de,05a00h		;9c01   ; HL sigue: los 256 atributos del marcador
	ld bc,00100h		;9c04
	ldir		;9c07
	ld de,04000h		;9c09   ; la musica, el final del mapa y las rutinas del VDP
	ld bc,005c8h		;9c0c   ; 1.480 bytes: uno de mas, que pisa el trozo de 0xCE27
	ldir		;9c0f
	ld de,05d8eh		;9c11   ; las rutinas del final y del dragon, dibujos y casillas
	ld bc,0226fh		;9c14   ; 8.815 bytes: hasta 0x7FFC
	ldir		;9c17
	ld hl,0ce27h		;9c19   ; el resto de la musica y de las rutinas del VDP
	ld de,045c7h		;9c1c   ; pegado a lo de antes
	ld bc,00a38h		;9c1f   ; 2.616 bytes, 390 mas de los que trae el fichero: lo que hubiera detras
	ldir		;9c22
	ret			;9c24   ; 0x84FC los lleva luego de 0x4000 a 0xDE77

; ----------------------------------------------------------------------
; DATOS ranura: La ranura primaria que prueba
;   0x9c25..0x9c26  (1 bytes)
DATA_ranura:
	defb 000h	; 9c25

; ----------------------------------------------------------------------
; DATOS subranura: La subranura que prueba
;   0x9c26..0x9c27  (1 bytes)
DATA_subranura:
	defb 000h	; 9c26

; ----------------------------------------------------------------------
; DATOS pagina_alta: La parte alta de la direccion que prueba, 0x40
;   0x9c27..0x9c28  (1 bytes)
DATA_pagina_alta:
	defb 000h	; 9c27

; ======================================================================
; CODIGO 0x9c28..0x9cc7  (159 bytes)
; ======================================================================


ranura_de_pagina:		; La ranura completa que hay en la pagina B
	call 00138h		;9c28   ; BIOS RSLREG - Reads the primary slot register | el registro de ranuras primarias
	inc b			;9c2b   ; para que B cero no sea el fin
	push bc			;9c2c
L_9C2D:
	dec b			;9c2d
	jr z,L_9C34		;9c2e   ; ya esta abajo
	rrca			;9c30   ; dos bits por pagina
	rrca			;9c31
	jr L_9C2D		;9c32
L_9C34:
	and 003h		;9c34   ; la ranura primaria
	ld e,a			;9c36
	ld d,000h		;9c37
	ld hl,0fcc1h		;9c39   ; la tabla EXPTBL del sistema: que ranuras tienen subranuras
	add hl,de			;9c3c
	ld e,a			;9c3d
	ld a,(hl)			;9c3e
	and 080h		;9c3f   ; bit 7: tiene subranuras
	or e			;9c41   ; junto a la primaria
	ld e,a			;9c42
	inc hl			;9c43   ; cuatro bytes mas alla, la copia del registro de subranuras
	inc hl			;9c44
	inc hl			;9c45
	inc hl			;9c46
	ld a,(hl)			;9c47   ; el de esta ranura
	pop bc			;9c48
L_9C49:
	dec b			;9c49
	jr z,L_9C50		;9c4a   ; ya esta abajo
	rrca			;9c4c   ; dos bits por pagina
	rrca			;9c4d
	jr L_9C49		;9c4e
L_9C50:
	rlca			;9c50   ; la subranura, a los bits 2 y 3
	rlca			;9c51
	and 00ch		;9c52
	or e			;9c54   ; y todo junto
	ret			;9c55
busca_ram:		; Prueba las ranuras de la 3 a la 0 en la pagina de 0x9C27. La que valga, a 0x84CF; si no hay, 0xFF
	ld a,003h		;9c56   ; empieza por la 3
L_9C58:
	ld (09c25h),a		;9c58
	ld e,a			;9c5b
	ld d,000h		;9c5c
	ld hl,0fcc1h		;9c5e   ; EXPTBL
	add hl,de			;9c61
	bit 7,(hl)		;9c62   ; bit 7: con subranuras
	jr nz,prueba_subranuras		;9c64   ; si: a probarlas una a una
	ld a,(09c27h)		;9c66   ; la direccion que se prueba
	ld h,a			;9c69
	ld a,(09c25h)		;9c6a   ; la ranura
	ld (084cfh),a		;9c6d   ; la da por buena
	call 00024h		;9c70   ; BIOS ENASLT - Switches to specified slot and page definitively | la pone
	call es_ram		;9c73   ; se puede escribir en ella
	ret z			;9c76   ; encontrada
L_9C77:
	ld a,(09c25h)		;9c77   ; la ranura siguiente
	sub 001h		;9c7a
	jr nc,L_9C58		;9c7c   ; quedan
	ld (084cfh),a		;9c7e   ; 0xFF: no hay RAM
	ret			;9c81
prueba_subranuras:		; Lo mismo con las cuatro subranuras de una ranura
	xor a			;9c82   ; la subranura 0
L_9C83:
	ld (09c26h),a		;9c83
	rlca			;9c86   ; a los bits 2 y 3
	rlca			;9c87
	and 00ch		;9c88
	set 7,a		;9c8a   ; con la marca de subranuras
	ld e,a			;9c8c
	ld a,(09c25h)		;9c8d   ; y la primaria
	or e			;9c90
	ld e,a			;9c91
	ld a,(09c27h)		;9c92   ; la direccion que se prueba
	ld h,a			;9c95
	ld a,e			;9c96
	ld (084cfh),a		;9c97   ; la da por buena
	call 00024h		;9c9a   ; BIOS ENASLT - Switches to specified slot and page definitively | la pone
	call es_ram		;9c9d   ; se puede escribir en ella
	ret z			;9ca0   ; encontrada
	ld a,(09c26h)		;9ca1   ; la subranura siguiente
	inc a			;9ca4
	cp 004h		;9ca5   ; son cuatro
	jr c,L_9C83		;9ca7
	jr L_9C77		;9ca9   ; otra ranura
es_ram:		; Z si 16 bytes copiados en 0x4000 se leen igual
	ld a,(09c27h)		;9cab   ; la direccion que se prueba
	ld d,a			;9cae
	ld e,000h		;9caf
	ld hl,busca_ram		;9cb1   ; 16 bytes de este mismo programa
	ld bc,00010h		;9cb4
	push hl			;9cb7
	push de			;9cb8
	ldir		;9cb9   ; los copia
	pop de			;9cbb
	pop hl			;9cbc
	ld b,010h		;9cbd   ; y los compara
L_9CBF:
	ld a,(de)			;9cbf
	cp (hl)			;9cc0
	ret nz			;9cc1   ; no es RAM
	inc hl			;9cc2
	inc de			;9cc3
	djnz L_9CBF		;9cc4
	ret			;9cc6

; ----------------------------------------------------------------------
; DATOS relleno: Bytes 0x00 y 0xFF: lo que hubiera en la memoria al grabar
;   0x9cc7..0x9cf0  (41 bytes)
DATA_relleno:
	defb 000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h	; 9cc7  ................
	defb 000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h	; 9cd7  ................
	defb 000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; 9ce7  .........
