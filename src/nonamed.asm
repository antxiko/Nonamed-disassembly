; ==========================================================================
; NONAMED - MSX (Dinamic) - el juego, en las direcciones donde se ejecuta
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x05000


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_EA54:	equ 0x0ea54
L_EA56:	equ 0x0ea56

; ----------------------------------------------------------------------
; DATOS marcador: El marcador, 256x64: el dragon, el libro abierto con las
;   vidas y el mago. Orden de lineas del Spectrum. Queda en el tercio de abajo
;   de la pantalla en RAM
;   0x5000..0x5800  (2048 bytes)
DATA_marcador:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5000  ................................
	defb 000h,000h,000h,009h,000h,00dh,080h,0afh,0c6h,05dh,007h,0ffh,0ffh,0ffh,0ffh,009h,000h,000h,00dh,080h,0afh,0c6h,05dh,007h,000h,000h,000h,0b0h,0afh,000h,001h,0b8h	; 5020  .........]............].........
	defb 000h,020h,002h,08ch,0abh,0e4h,010h,000h,004h,03eh,000h,000h,07fh,0ffh,0fch,002h,0e8h,01ch,010h,000h,000h,000h,01eh,034h,000h,040h,040h,000h,002h,000h,000h,030h	; 5040  . .......>.............4.@@....0
	defb 000h,000h,07ah,0d0h,008h,000h,076h,088h,000h,001h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00eh,094h,000h	; 5060  ..z...v... .....................
	defb 001h,0e0h,01ah,074h,000h,000h,008h,000h,000h,01fh,0a2h,0a0h,0f8h,00ah,07fh,000h,000h,0d7h,000h,000h,0feh,070h,000h,000h,00fh,000h,000h,048h,020h,000h,0e0h,000h	; 5080  ...t.................p.....H ...
	defb 0fdh,0feh,002h,03ch,046h,060h,000h,000h,000h,014h,0f7h,0eah,0aah,02ah,0ffh,000h,000h,0e7h,000h,00eh,0feh,06ah,018h,0f9h,08fh,09fh,06bh,0f8h,070h,05eh,080h,000h	; 50a0  ...<F`.......*.......j....k.p^..
	defb 0a0h,0f6h,080h,000h,059h,099h,0c3h,058h,000h,05eh,00ch,0a7h,0aah,02ah,0ffh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,06ah,00ch,0f9h,0ffh,0ffh,07fh,0d2h,0d2h,040h,000h,00ch	; 50c0  ....Y..X.^...*.......j.......@..
	defb 0a8h,017h,080h,000h,0e7h,01eh,03bh,07ah,0cbh,07ch,02ah,0aah,0aah,02ah,01eh,007h,0fch,024h,03fh,0e0h,078h,06ah,06bh,000h,000h,0c7h,0ffh,04ch,075h,000h,0dch,080h	; 50e0  ......;z.|*..*...$?.xjk....Lu...
	defb 000h,000h,000h,000h,000h,061h,0ffh,08ah,000h,000h,000h,000h,000h,000h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,003h,080h,000h,020h,000h	; 5100  .....a........................ .
	defb 060h,000h,000h,00eh,0d2h,000h,000h,008h,0c1h,09eh,0ffh,0f4h,02fh,0ffh,057h,0e0h,0f8h,040h,000h,00fh,01ah,040h,053h,050h,001h,010h,040h,002h,002h,002h,002h,070h	; 5120  `.........../.W..@...@SP..@....p
	defb 000h,0d5h,055h,035h,05dh,0f8h,086h,000h,000h,000h,000h,000h,083h,0ffh,096h,034h,05ch,000h,000h,000h,000h,000h,01fh,005h,000h,004h,040h,000h,002h,000h,000h,060h	; 5140  ..U5]..........4\.........@....`
	defb 000h,000h,003h,010h,008h,000h,01fh,0f0h,000h,002h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,000h,008h,040h,000h,000h,01fh,008h,000h	; 5160  ..........................@.....
	defb 000h,0e0h,003h,002h,000h,000h,000h,000h,000h,01bh,0c5h,054h,05ch,014h,0ffh,000h,000h,0b7h,01fh,0f2h,0feh,068h,000h,00bh,010h,0c0h,000h,012h,05fh,034h,040h,000h	; 5180  ...........T\........h......_4@.
	defb 067h,0ech,000h,018h,038h,010h,000h,000h,000h,00bh,0dfh,0f5h,055h,014h,0ffh,000h,000h,0e7h,000h,00eh,0ffh,06ah,013h,0f9h,03ch,07ch,097h,0f4h,0fch,0edh,0e6h,000h	; 51a0  g...8.......U........j..<|......
	defb 050h,0cdh,000h,010h,05ch,0cbh,0b9h,0fch,000h,03eh,011h,051h,0d5h,014h,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,06ah,00bh,0f9h,0ffh,007h,0ffh,0cch,06ch,0a9h,080h,016h	; 51c0  P...\....>.Q.........j......l...
	defb 054h,05fh,000h,002h,0e7h,09ch,01bh,069h,065h,09ch,015h,055h,047h,015h,0ffh,0ffh,0ffh,0bdh,0ffh,0ffh,0ffh,0aah,04ah,00bh,01fh,018h,0f0h,00dh,039h,080h,062h,0c1h	; 51e0  T_.....ie..UG.........J.....9.b.
	defb 000h,000h,000h,000h,001h,09fh,00fh,0d1h,000h,000h,000h,000h,00ch,002h,0ech,008h,014h,000h,000h,000h,000h,000h,000h,000h,000h,004h,04ah,001h,002h,000h,000h,000h	; 5200  ..........................J.....
	defb 018h,000h,000h,03eh,0a5h,000h,000h,01eh,03dh,0bfh,0ech,00fh,0ddh,0fdh,0b6h,0e0h,07eh,000h,003h,0f0h,021h,038h,02fh,0a0h,000h,000h,0e0h,000h,002h,000h,000h,000h	; 5220  ...>....=.......~...!8/.........
	defb 000h,02ah,0aah,036h,05bh,0fch,081h,010h,000h,000h,000h,000h,001h,030h,018h,04ch,0ech,004h,000h,000h,000h,000h,01bh,02eh,040h,000h,040h,002h,002h,010h,001h,0c0h	; 5240  .*.6[........0.L........@.@.....
	defb 000h,000h,069h,0d0h,008h,000h,01fh,040h,000h,001h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,019h,080h,000h,004h,000h,000h,030h,0c8h,000h	; 5260  ..i....@.....................0..
	defb 000h,070h,012h,099h,080h,000h,000h,000h,000h,00dh,0cah,0aah,08eh,02ah,0ffh,000h,000h,0c7h,01fh,0fch,0ffh,06ch,000h,000h,020h,0a0h,000h,0a4h,08bh,0deh,040h,000h	; 5280  .p...........*.......l.. .....@.
	defb 081h,09ch,002h,031h,09fh,0deh,000h,000h,000h,037h,0b2h,0fah,0aah,02ah,0ffh,000h,000h,0e7h,000h,006h,0feh,06ah,021h,0f9h,0f3h,0fah,04fh,0c4h,0c6h,0dbh,0b9h,000h	; 52a0  ...1.....7...*.......j!...O.....
	defb 0abh,0b2h,000h,000h,05ch,0cbh,0bch,0beh,000h,05eh,026h,0a8h,0eah,02ah,0ffh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,06ah,027h,0f9h,0f0h,0f8h,07fh,095h,054h,057h,0b0h,02fh	; 52c0  ....\....^&..*.......j'.....TW./
	defb 0a8h,01ch,0c0h,007h,073h,0fch,08bh,0dch,0abh,0f0h,0a2h,0aah,0a3h,028h,000h,07fh,0ffh,0dbh,0ffh,0fch,000h,00ah,04eh,004h,000h,048h,003h,013h,02ch,0c0h,078h,0e3h	; 52e0  ....s........(........N..H..,.x.
	defb 000h,000h,004h,000h,0e7h,050h,0ffh,0eah,000h,000h,000h,001h,093h,00ch,02ah,03ch,0f8h,039h,0c0h,000h,000h,000h,038h,00eh,000h,00eh,004h,000h,000h,020h,004h,000h	; 5300  .....P........*<.9....8...... ..
	defb 037h,000h,001h,0fdh,04ah,000h,002h,0e1h,01fh,0f7h,0fah,0f8h,0fbh,003h,04ch,0cch,0fdh,080h,004h,00ch,040h,0e4h,00fh,0c0h,000h,057h,0feh,0a0h,002h,000h,000h,010h	; 5320  7...J.........L.....@....W......
	defb 000h,015h,054h,03bh,010h,0ffh,001h,000h,000h,000h,000h,000h,0b8h,048h,068h,022h,059h,000h,000h,000h,000h,000h,00bh,05fh,000h,000h,040h,000h,002h,000h,007h,0c0h	; 5340  ..T;.........Hh"Y......_..@.....
	defb 000h,000h,08ah,050h,000h,000h,071h,0c0h,000h,003h,0beh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,023h,080h,000h,040h,000h,000h,06ch,0d8h,000h	; 5360  ...P..q................#..@..l..
	defb 000h,0b0h,000h,040h,060h,000h,000h,000h,000h,00bh,055h,055h,047h,014h,0ffh,000h,000h,0e7h,018h,000h,0ffh,06ah,000h,006h,028h,0d5h,000h,05bh,028h,0ech,0c0h,000h	; 5380  ...@`.....UUG........j..(..[(...
	defb 000h,0fch,002h,028h,0cfh,017h,050h,000h,000h,06fh,0c1h,05dh,055h,014h,07fh,000h,000h,0e7h,000h,006h,0ffh,06ah,068h,0f9h,08fh,0e1h,03fh,028h,086h,0edh,060h,000h	; 53a0  ...(..P..o.]U........jh...?(..`.
	defb 05fh,0cfh,000h,010h,05ch,0c9h,076h,05bh,000h,03eh,01dh,054h,075h,034h,0ffh,0ffh,0ffh,0f3h,0ffh,0ffh,0ffh,06ah,021h,0f9h,00fh,0fah,080h,009h,0aah,0aeh,074h,067h	; 53c0  _...\.v[.>.Tu4.......j!.......tg
	defb 050h,053h,0c0h,003h,0b3h,0dch,042h,0dah,057h,0f0h,015h,055h,055h,037h,0ffh,080h,03fh,0dbh,0f8h,003h,0ffh,0eah,0b8h,006h,000h,026h,00ch,007h,036h,020h,0b3h,07fh	; 53e0  PS....B.W..UU7..?........&..6 ..
	defb 000h,000h,006h,00fh,04eh,00fh,0feh,01fh,000h,000h,003h,0c0h,004h,090h,019h,01fh,038h,046h,020h,000h,000h,000h,044h,011h,000h,004h,040h,000h,002h,000h,000h,000h	; 5400  ....N...........8F ...D...@.....
	defb 01ah,0f0h,00fh,0e5h,024h,00fh,0c8h,0fch,0ffh,0e6h,040h,087h,094h,0ffh,035h,002h,07bh,040h,0c8h,002h,080h,09bh,03ch,0e0h,022h,000h,0e0h,000h,007h,000h,000h,028h	; 5420  ....$.....@...5.{@....<."......(
	defb 000h,00ah,0a0h,0d6h,010h,035h,050h,090h,000h,000h,007h,040h,001h,082h,008h,024h,030h,000h,000h,000h,000h,000h,006h,01bh,040h,000h,042h,000h,004h,000h,01fh,080h	; 5440  .....5P....@...$0.......@.B.....
	defb 000h,000h,009h,088h,008h,001h,0c0h,040h,000h,005h,0cfh,0f0h,000h,000h,000h,003h,0feh,000h,07fh,0f0h,000h,000h,000h,03bh,040h,000h,000h,000h,001h,00ch,0f0h,000h	; 5460  .......@...............;@.......
	defb 000h,04ch,012h,067h,010h,000h,000h,000h,000h,004h,0eah,0aah,0abh,02ah,0ffh,000h,000h,0e3h,030h,000h,0ffh,06ah,000h,006h,051h,0feh,0a0h,024h,05ah,04eh,040h,000h	; 5480  .L.g.........*....0..j..Q..$ZN@.
	defb 028h,0fbh,000h,009h,060h,0e3h,0ech,000h,000h,0d7h,0a2h,02eh,0aah,02ah,07fh,000h,000h,0c7h,020h,00eh,0ffh,06ah,033h,0f9h,07fh,002h,0feh,044h,043h,072h,0d0h,000h	; 54a0  (...`........*.... ..j3....DCr..
	defb 0fch,09ch,000h,000h,02eh,065h,06eh,02fh,000h,0aeh,02ah,0a2h,03eh,02ah,07fh,0ffh,0ffh,0e7h,0cfh,0efh,0feh,06ah,00fh,0f9h,0ffh,085h,055h,055h,074h,05fh,08ch,06eh	; 54c0  .....en/..*.>*.......j....UUt_.n
	defb 0a8h,08fh,0c0h,00bh,0b9h,0deh,023h,0b6h,02dh,0e0h,02ah,0aah,0abh,020h,000h,0ffh,0c0h,0e7h,007h,0feh,000h,016h,0c0h,00bh,000h,011h,0f8h,037h,01dh,090h,0ach,03eh	; 54e0  ......#.-.*.. .............7...>
	defb 000h,000h,003h,0f0h,0bdh,0ffh,0e0h,049h,000h,002h,0e4h,00fh,03bh,010h,00eh,00fh,0ddh,080h,018h,000h,000h,000h,09eh,026h,080h,000h,040h,010h,002h,000h,000h,000h	; 5500  .......I....;..........&..@.....
	defb 00dh,05fh,0fdh,04bh,030h,002h,0e1h,0dah,07fh,0b3h,03bh,0dch,0bfh,0c9h,0d8h,012h,036h,001h,030h,041h,001h,060h,018h,0ech,000h,000h,040h,0abh,0ffh,0eah,000h,010h	; 5520  ._.K0.....;.....6.0A.`....@.....
	defb 000h,004h,014h,068h,010h,01fh,0a2h,068h,000h,000h,03bh,060h,00eh,023h,014h,013h,006h,000h,000h,000h,000h,000h,002h,048h,080h,000h,040h,000h,002h,000h,03fh,000h	; 5540  ...h...h..;`.#.........H..@...?.
	defb 006h,000h,089h,0e8h,000h,006h,000h,080h,000h,00fh,0ffh,0feh,000h,000h,000h,0ffh,0ffh,0c3h,0ffh,0ffh,003h,000h,000h,002h,0e0h,000h,040h,000h,004h,018h,0b0h,000h	; 5560  ..........................@.....
	defb 001h,0bch,010h,024h,08ch,000h,000h,000h,000h,00bh,0e5h,055h,051h,014h,0ffh,000h,000h,0e7h,033h,0f0h,0ffh,06ah,000h,006h,0f3h,0ffh,030h,0eeh,03dh,0cdh,060h,000h	; 5580  ...$.......UQ.....3..j....0.=.`.
	defb 044h,066h,081h,021h,057h,0e4h,07eh,080h,000h,0edh,095h,01dh,055h,014h,07fh,000h,000h,0e3h,018h,03ch,0ffh,06ah,027h,0f9h,0f8h,095h,0fch,0aah,0f4h,0feh,0b4h,000h	; 55a0  Df.!W.~.....U......<.j'.........
	defb 070h,033h,000h,000h,036h,075h,06dh,09eh,081h,072h,015h,055h,01dh,014h,0ffh,0f0h,001h,0d3h,080h,00fh,0ffh,06ah,031h,0f9h,0ffh,01ah,0abh,080h,0eah,0afh,07ch,017h	; 55c0  p3..6um..r.U.........j1.......|.
	defb 051h,01eh,060h,00dh,0d9h,08eh,011h,0b7h,036h,0e0h,015h,055h,051h,03fh,0ffh,000h,07fh,018h,0fch,001h,0efh,0f8h,000h,00bh,000h,00ch,001h,035h,00eh,0a2h,058h,08ch	; 55e0  Q.`.....6..UQ?.............5..X.
	defb 000h,000h,000h,0c6h,07fh,0ffh,00ah,089h,000h,000h,007h,003h,0f7h,0cch,01dh,00fh,0bfh,080h,007h,000h,000h,000h,0b2h,04dh,080h,000h,042h,000h,002h,000h,000h,030h	; 5600  .......................M..B....0
	defb 003h,0aah,0aah,09bh,0beh,000h,016h,0e5h,0edh,0ffh,0ffh,0f6h,065h,0bfh,070h,0e8h,03ah,001h,000h,0b8h,07eh,01fh,009h,0ebh,000h,040h,041h,040h,087h,000h,000h,000h	; 5620  ............e.p.:...~....@A@....
	defb 000h,001h,0ach,0a8h,010h,007h,0d2h,000h,000h,000h,0dah,0e0h,000h,005h,0d8h,00eh,0c0h,000h,000h,000h,000h,000h,003h,01ah,0c0h,020h,060h,000h,000h,000h,0ffh,000h	; 5640  ......................... `.....
	defb 00fh,000h,018h,068h,000h,000h,001h,000h,000h,00fh,0b8h,03fh,0c0h,002h,0ffh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,040h,000h,038h,0d0h,000h,000h,000h,009h,0f1h,0d0h,000h	; 5660  ...h.......?.........@.8........
	defb 003h,0ceh,002h,033h,002h,000h,000h,000h,000h,017h,0fah,0aah,0aah,02ah,0ffh,000h,000h,0e3h,02fh,0fch,0ffh,06ah,000h,006h,063h,0fch,0eah,01ch,037h,09bh,020h,000h	; 5680  ...3.........*..../..j..c...7. .
	defb 080h,01fh,081h,000h,0b3h,00eh,02fh,040h,000h,0d3h,028h,0ceh,0aah,02ah,07fh,000h,000h,0c7h,007h,0f0h,0ffh,06ah,017h,0f9h,0e6h,07fh,081h,04ch,0dfh,0dch,0a2h,000h	; 56a0  ....../@..(..*.......j.....L....
	defb 082h,08fh,000h,000h,09eh,079h,06dh,0c5h,0c2h,0feh,02ah,0aah,08eh,02ah,03fh,00fh,0feh,020h,07fh,0f0h,0fch,06ah,016h,0f9h,0fch,035h,055h,00ch,074h,05fh,0b2h,03fh	; 56c0  .....ym...*..*?.. ...j...5U.t_.?
	defb 0a8h,039h,0e0h,01eh,0d8h,0d6h,008h,0b6h,0cfh,060h,02ah,0aah,0a9h,000h,000h,0ffh,081h,0e7h,081h,0feh,000h,000h,000h,00bh,000h,003h,002h,030h,00ah,042h,037h,020h	; 56e0  .9.......`*................0.B7 
	defb 000h,000h,000h,03ch,0f7h,040h,090h,012h,000h,018h,018h,03eh,079h,0f3h,01dh,003h,0ceh,000h,000h,0c0h,078h,000h,090h,058h,080h,080h,047h,000h,002h,002h,000h,0e8h	; 5700  ...<.@.....>y.......x..X..G.....
	defb 000h,005h,054h,00bh,017h,000h,000h,00eh,0c0h,042h,0e7h,0ffh,0feh,07fh,098h,068h,056h,0e2h,000h,007h,080h,000h,01fh,080h,000h,0a0h,040h,080h,002h,000h,000h,000h	; 5720  ..T......B.....hV.........@.....
	defb 000h,000h,0d1h,0d0h,010h,001h,0ech,008h,000h,000h,0c0h,010h,000h,016h,000h,001h,090h,000h,000h,000h,000h,000h,001h,008h,080h,000h,040h,000h,002h,000h,07eh,000h	; 5740  ..........................@...~.
	defb 012h,080h,08ch,084h,008h,000h,006h,000h,000h,01bh,060h,007h,0f0h,006h,0ffh,0ffh,0ffh,0b7h,0ffh,0ffh,0ffh,060h,000h,01fh,060h,000h,000h,000h,01eh,059h,0e0h,000h	; 5760  ..........`..........`..`....Y..
	defb 01eh,0feh,000h,019h,0f1h,080h,000h,000h,000h,00fh,0cfh,055h,055h,014h,07fh,000h,000h,0e7h,030h,03eh,0ffh,06ah,000h,006h,0c7h,0e3h,095h,000h,007h,02dh,040h,000h	; 5780  ...........UU.....0>.j.......-@.
	defb 051h,07eh,080h,010h,0b8h,09dh,086h,0e0h,000h,06fh,016h,007h,055h,014h,0ffh,000h,000h,0e3h,000h,000h,0ffh,06ah,067h,0f9h,01dh,0f0h,02ah,0c8h,02ch,08ah,044h,000h	; 57a0  Q~.......o..U........jg...*.,.D.
	defb 010h,019h,080h,001h,0cfh,03eh,06dh,0b2h,0a5h,0fch,055h,0d5h,047h,034h,0c0h,0f0h,001h,0dbh,080h,00fh,003h,06ah,059h,0f9h,0c0h,0cbh,0feh,082h,07ah,00bh,0aeh,01eh	; 57c0  .....>m...U.G4.......jY.....z...
	defb 054h,07fh,0e0h,03ah,0e8h,067h,004h,03ah,0dfh,0c0h,015h,055h,055h,000h,000h,000h,07eh,0ffh,07eh,000h,000h,000h,000h,006h,000h,000h,0fch,000h,001h,0f5h,03bh,015h	; 57e0  T..:.g.:...UU...~.~...........;.

; ----------------------------------------------------------------------
; HUECO 0x5800..0x5a00  (512 bytes): Los atributos de los dos tercios de arriba, en RAM. No vienen en la cinta
; ----------------------------------------------------------------------
	org 0x05a00

; ----------------------------------------------------------------------
; DATOS atributos_del_marcador: Los atributos del marcador, 8 filas de 32
;   0x5a00..0x5b00  (256 bytes)
DATA_atributos_del_marcador:
	defb 000h,044h,044h,044h,044h,044h,044h,044h,002h,002h,002h,002h,002h,002h,002h,005h,005h,005h,007h,005h,005h,005h,007h,007h,005h,005h,005h,005h,005h,005h,006h,006h	; 5a00  .DDDDDDD........................
	defb 044h,044h,044h,044h,044h,002h,002h,002h,002h,002h,002h,032h,032h,032h,002h,002h,005h,007h,007h,005h,007h,005h,007h,007h,005h,005h,007h,005h,047h,005h,006h,006h	; 5a20  DDDDD......222..............G...
	defb 044h,044h,044h,044h,044h,044h,044h,004h,042h,042h,044h,007h,002h,002h,002h,005h,005h,005h,005h,005h,005h,005h,007h,002h,002h,005h,005h,005h,005h,005h,043h,003h	; 5a40  DDDDDDD.BBD...................C.
	defb 007h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,006h,007h,007h,007h,007h,007h,007h,007h,006h,007h,007h,007h,005h,005h,003h,003h,003h,003h,003h	; 5a60  .DDDDDDDDDDDD...................
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,006h,007h,038h,038h,007h,038h,038h,007h,006h,047h,006h,043h,043h,003h,007h,007h,007h,003h,003h	; 5a80  DDDDDDDDDDDDD..88.88..G.CC......
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,006h,007h,038h,038h,007h,038h,038h,007h,006h,043h,033h,003h,003h,003h,003h,007h,007h,007h,003h	; 5aa0  DDDDDDDDDDDDD..88.88..C3........
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,006h,007h,007h,007h,007h,007h,007h,007h,006h,043h,033h,003h,003h,003h,003h,007h,003h,043h,007h	; 5ac0  DDDDDDDDDDDDD.........C3......C.
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,006h,006h,006h,006h,006h,006h,006h,006h,006h,003h,002h,043h,043h,003h,003h,007h,007h,003h,003h	; 5ae0  DDDDDDDDDDDDD...........CC......

; ----------------------------------------------------------------------
; HUECO 0x5b00..0x5d8e  (654 bytes): Las variables (0x5B00-0x5B28, 0x5BE1, 0x5BE2 y 0x5BE7). No vienen en la cinta: 0x85AA las pone a cero
; ----------------------------------------------------------------------
	org 0x05d8e

; ======================================================================
; CODIGO 0x5d8e..0x5da3  (21 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS ENEMIGOS, EL DRAGON, EL MAGO Y EL FINAL =====
; Este trozo vive debajo del BASIC, en RAM. El juego dibuja en una pantalla al estilo del Spectrum: el dibujo en
; 0x4000-0x57FF y los atributos en 0x5800-0x5AFF; las rutinas de 0xEA3D la pasan al VDP.
; Variables que mas salen: 0x5B00 X del heroe, 0x5B01 Y, 0x5B02 postura (0 de pie, 1 agachado, 2 salto, 4 cuerda,
; 8 patada), 0x5B03 dibujo, 0x5B04 columna del mapa en el borde izquierdo, 0x5B08 hacia donde mira (0 derecha),
; 0x5B13 posicion en el castillo: la columna del borde izquierdo de la pantalla.
; ----------------------------------------------------------------------
v_enemigos:
	jp mueve_enemigo		;5d8e   ; el enemigo, una vez por cuadro
v_escribe:
	jp escribe		;5d91   ; un texto
v_dragon:
	jp dragon		;5d94   ; al llegar a la posicion 0x140
v_mago:
	jp mago		;5d97   ; al llegar a la posicion 0x2E0
v_final:
	jp final		;5d9a   ; la patada a la puerta
v_muere:
	jp muere		;5d9d   ; el heroe muere
v_escribe_letra:
	jp escribe_letra		;5da0   ; una sola letra

; ----------------------------------------------------------------------
; DATOS t_una_vida_menos: "UNA VIDA MENOS"
;   0x5da3..0x5db1  (14 bytes)
DATA_t_una_vida_menos:
	defb 038h,032h,027h,020h,039h,045h,02ah,027h,020h,031h,02bh,032h,033h,036h	; 5da3  82' 9E*' 1+236

; ======================================================================
; CODIGO 0x5db1..0x618d  (988 bytes)
; ======================================================================


mueve_enemigo:		; Uno como mucho a la vez. Si no hay, decide si sale otro
	call dibuja_resto		;5db1   ; lo que quedo del ultimo demonio, si esta a la vista
	ld a,(05b0ch)		;5db4   ; el tipo de enemigo, 0 si no hay
	and a			;5db7
	jp nz,sigue_enemigo		;5db8   ; hay uno: moverlo
	ld hl,(05b13h)		;5dbb   ; no hay: segun la posicion en el castillo
	ld de,00120h		;5dbe   ; la sala del dragon empieza en 0x120
	push hl			;5dc1
	and a			;5dc2
	sbc hl,de		;5dc3   ; lo que falta para llegar a esa sala
	pop hl			;5dc5
	jp c,saca_enemigo		;5dc6   ; antes de ella si salen enemigos
	ld de,00141h		;5dc9   ; y acaba en 0x140
	and a			;5dcc
	sbc hl,de		;5dcd   ; lo que se ha pasado de ella
	jp nc,saca_enemigo		;5dcf   ; despues tambien
	ld a,(05b23h)		;5dd2   ; en la sala del dragon no sale ninguno
	and a			;5dd5
	ret z			;5dd6   ; el dragon sigue vivo: lo pinta el mapa
	call borra_dragon		;5dd7   ; vencido: se borra en cada cuadro
	ret			;5dda
saca_enemigo:		; Elige tipo al azar
	ld hl,(05b13h)		;5ddb   ; la posicion en el castillo
	ld de,002c0h		;5dde   ; desde 0x2C0, cerca del mago, tampoco salen
	and a			;5de1
	sbc hl,de		;5de2
	ret nc			;5de4   ; pasado de ahi, nada
	call v_azar		;5de5   ; un numero al azar
	and 007h		;5de8   ; de 0 a 7
	cp 006h		;5dea   ; con 6 y 7 no sale nada
	ret nc			;5dec   ; uno de cada cuatro numeros, perdido
	ld bc,05b0ch		;5ded   ; el tipo; 0 es que tampoco sale
	ld (bc),a			;5df0   ; lo guarda en 0x5B0C
	ld e,a			;5df1
	ld d,000h		;5df2
	ld hl,09a0ah		;5df4   ; de que lado salio la ultima vez el de este tipo
	add hl,de			;5df7   ; una casilla de la tabla por tipo
	ld a,(hl)			;5df8
	xor 001h		;5df9   ; ahora por el otro
	ld (05b0bh),a		;5dfb   ; 0: va hacia la izquierda; 1: hacia la derecha
	ex de,hl			;5dfe   ; la direccion en la tabla, en DE
	ex af,af'			;5dff   ; el lado, a salvo en A'
	call v_hay_sitio		;5e00   ; si el heroe esta pegado a ese lado, vuelve sin sacarlo
	ex af,af'			;5e03
	ld (de),a			;5e04   ; lo recuerda para la proxima vez
	ld a,(bc)			;5e05   ; el tipo
	push af			;5e06
	cp 001h		;5e07   ; 1: pajaro
	jp z,saca_pajaro		;5e09   ; y a preparar cada uno
	cp 002h		;5e0c   ; 2: demonio
	jp z,saca_demonio		;5e0e
	cp 003h		;5e11   ; 3: esqueleto
	jp z,saca_esqueleto		;5e13
	cp 004h		;5e16   ; 4: hacha
	jp z,saca_hacha		;5e18
	jp saca_rueda		;5e1b   ; 5 (y 0): rueda
pon_enemigo:		; Lo comun a todos: DE sitio, HL lista de dibujos, BC tamano, A ultimo dibujo
	ld (05b15h),hl		;5e1e   ; la lista de dibujos
	ld (05b19h),bc		;5e21   ; alto y ancho
	ld (05b17h),a		;5e25   ; el ultimo dibujo de la vuelta
	pop af			;5e28   ; el tipo, que ya esta guardado
	ex de,hl			;5e29
	ld a,(05b0bh)		;5e2a   ; hacia donde va
	and a			;5e2d
	jp z,L_5E33		;5e2e   ; a la izquierda: sale por la derecha, como dice DE
	ld l,000h		;5e31   ; a la derecha: sale por la columna 0
L_5E33:
	ld (05b0dh),hl		;5e33   ; columna e Y
	ld a,03ch		;5e36   ; vive 60 cuadros
	ld (05b0ah),a		;5e38
	ret			;5e3b
sigue_enemigo:		; Un paso del que hay
	ld a,(05b24h)		;5e3c   ; cayendo por un hueco
	and a			;5e3f   ; distinto de 0: esta cayendo
	jp nz,cae_enemigo		;5e40   ; solo la rueda
	call mira_suelo_rueda		;5e43   ; la rueda mira si tiene suelo
	ld a,(05b0dh)		;5e46   ; la columna
	ld l,a			;5e49
	ld a,(05b0bh)		;5e4a   ; hacia donde va
	add a,a			;5e4d   ; 0 o 2
	ld h,0ffh		;5e4e   ; menos uno: un paso de 8 pixeles a un lado o al otro
	add a,h			;5e50
	add a,l			;5e51   ; mas el paso
	ld (05b0dh),a		;5e52   ; la columna nueva
	ex af,af'			;5e55   ; se la guarda en A'
	ld a,(05b0ch)		;5e56   ; el tipo da el limite de la derecha
	ld l,01eh		;5e59   ; 30 para el pajaro y el esqueleto, de tres columnas
	cp 001h		;5e5b
	jp z,comprueba_borde		;5e5d
	cp 003h		;5e60
	jp z,comprueba_borde		;5e62
	ld l,01ch		;5e65   ; 28 para el demonio, de cinco
	cp 002h		;5e67
	jp z,comprueba_borde		;5e69
	ld l,01fh		;5e6c   ; 31 para el hacha y la rueda
comprueba_borde:		; La columna, contra el limite de su tipo
	ex af,af'			;5e6e   ; la columna otra vez
	cp l			;5e6f   ; por la izquierda pasa a 255, que tambien se sale
	jp c,gasta_vida_enemigo		;5e70   ; sigue en la pantalla
quita_enemigo:		; No hay enemigo
	xor a			;5e73
	ld (05b24h),a		;5e74   ; ni nada cayendo
	ld (05b0ch),a		;5e77   ; libre para otro
	ret			;5e7a
gasta_vida_enemigo:		; Los cuadros que le quedan
	ld a,(05b0ah)		;5e7b   ; empezo en 60
	dec a			;5e7e
	ld (05b0ah),a		;5e7f
	jp nz,pisa_otra_vez		;5e82   ; aun le quedan
	xor a			;5e85   ; se acabo: desaparece solo
	ld (05b0ch),a		;5e86   ; ya no cuenta como enemigo
	ld a,(05b17h)		;5e89   ; el dibujo de detras del ultimo, el mas pequeno
	inc a			;5e8c   ; detras del ultimo de la vuelta
	jr dibuja_enemigo		;5e8d
pisa_otra_vez:
	call mira_suelo_rueda		;5e8f   ; otra vez el suelo, ya en la columna nueva
dibujo_siguiente:		; El dibujo que toca
	ld a,(05b0fh)		;5e92   ; el de ahora
	inc a			;5e95   ; mas uno
	ld e,a			;5e96
	ld a,(05b17h)		;5e97   ; tras el ultimo, el primero
	cp e			;5e9a
	jp nc,L_5EA0		;5e9b
	ld e,000h		;5e9e   ; vuelta a empezar
L_5EA0:
	ld a,e			;5ea0
	ld (05b0fh),a		;5ea1   ; y lo recuerda
dibuja_enemigo:		; El dibujo A de su lista, y si toca al heroe
	ld hl,(05b15h)		;5ea4   ; la lista que puso 0x5E1E
	add a,a			;5ea7   ; dos bytes por dibujo
	ld c,a			;5ea8
	ld b,000h		;5ea9
	add hl,bc			;5eab   ; la entrada de la lista
	ld c,(hl)			;5eac   ; la direccion del dibujo
	inc hl			;5ead
	ld h,(hl)			;5eae
	ld l,c			;5eaf
	ld bc,(05b19h)		;5eb0   ; alto y ancho
	ld de,(05b0dh)		;5eb4   ; columna e Y
	sla e		;5eb8   ; de columnas a pixeles
	sla e		;5eba
	sla e		;5ebc
	ld a,(05b11h)		;5ebe   ; su color
	push bc			;5ec1   ; el tamano, para la cuenta del choque
	call v_dibuja		;5ec2   ; lo dibuja
	ld hl,(05b00h)		;5ec5   ; la X y la Y del heroe
	ld bc,01e03h		;5ec8   ; el heroe mide 30 lineas y 3 columnas
	ld a,(05b02h)		;5ecb   ; segun la postura
	and a			;5ece   ; 0: de pie
	jp z,mide_de_pie		;5ecf
	rra			;5ed2   ; el bit 0 es agachado
	jp nc,mide_en_salto		;5ed3   ; no esta agachado
	ld b,018h		;5ed6   ; agachado, 24 lineas
	jp mira_choque		;5ed8
mide_en_salto:
	rra			;5edb   ; el bit 1 es el salto
	jp c,mide_de_pie		;5edc   ; en un salto
	rra			;5edf   ; el bit 2 es la cuerda
	jp nc,mide_en_patada		;5ee0   ; dando una patada
	ld bc,01c02h		;5ee3   ; en la cuerda, 28 lineas y 2 columnas
	jp mira_choque		;5ee6
mide_de_pie:		; De pie solo cuenta la columna del medio
	ld a,l			;5ee9
	add a,008h		;5eea   ; se salta la columna de la izquierda
	ld l,a			;5eec
	ld c,001h		;5eed   ; y solo cuenta una
	jp mira_choque		;5eef
mide_en_patada:		; Cuatro columnas y 24 lineas
	ld bc,01804h		;5ef2
mira_choque:		; Los dos rectangulos, uno contra otro
	pop de			;5ef5
	srl l		;5ef6   ; la X del heroe, en columnas
	srl l		;5ef8   ; cada srl parte la X por dos
	srl l		;5efa
	ld a,h			;5efc   ; el pie del heroe
	add a,b			;5efd
	ld b,a			;5efe   ; B: el pie del heroe
	ld a,(05b0eh)		;5eff   ; la Y del enemigo
	cp b			;5f02
	ret nc			;5f03   ; el enemigo esta por debajo
	ld a,(05b0eh)		;5f04   ; la Y del enemigo
	add a,d			;5f07   ; el pie del enemigo
	ld d,a			;5f08   ; D: su pie
	ld a,h			;5f09
	cp d			;5f0a   ; contra la cabeza del heroe
	ret nc			;5f0b   ; esta por encima
	ld a,l			;5f0c
	add a,c			;5f0d   ; el borde derecho del heroe
	ld c,a			;5f0e   ; C: la derecha del heroe
	ld a,(05b0dh)		;5f0f   ; la columna del enemigo
	cp c			;5f12
	ret nc			;5f13   ; el enemigo esta mas a la derecha
	ld a,(05b0dh)		;5f14
	add a,e			;5f17   ; el borde derecho del enemigo
	ld e,a			;5f18   ; E: su derecha
	ld a,l			;5f19
	cp e			;5f1a
	ret nc			;5f1b   ; esta mas a la izquierda
	ld a,(05b0ch)		;5f1c   ; se tocan: segun el tipo
	cp 003h		;5f1f
	jp z,patada_al_esqueleto		;5f21   ; al esqueleto se le puede dar una patada
	cp 002h		;5f24
	jp z,patada_al_demonio		;5f26   ; y al demonio
mata_al_heroe:
	ld a,001h		;5f29   ; la marca de muerto
	ld (05b12h),a		;5f2b   ; lo mira 0x9030 al acabar el cuadro
	ret			;5f2e
patada_al_esqueleto:
	ld a,(05b02h)		;5f2f   ; la postura
	bit 3,a		;5f32   ; no esta dando una patada
	jp z,mata_al_heroe		;5f34   ; si no pega, muere el
	ld a,(05b0bh)		;5f37   ; hacia donde va el esqueleto
	ld b,a			;5f3a
	ld a,(05b08h)		;5f3b   ; hacia donde mira el heroe
	cp b			;5f3e   ; tienen que ir uno contra otro
	jp nz,mata_al_heroe		;5f3f   ; no lo tiene de frente: no vale
	ld b,028h		;5f42   ; el golpe: un ruido corto
	call v_ruido		;5f44   ; el sonido de 0x84E2
	jp quita_enemigo		;5f47   ; y desaparece
patada_al_demonio:
	ld a,(05b02h)		;5f4a   ; la postura
	bit 3,a		;5f4d   ; no esta dando una patada
	jp z,mata_al_heroe		;5f4f   ; si no pega, muere el
	ld a,(05b0bh)		;5f52   ; hacia donde va el demonio
	ld b,a			;5f55
	ld a,(05b08h)		;5f56   ; hacia donde mira el heroe
	cp b			;5f59   ; tienen que ir uno contra otro
	jp nz,mata_al_heroe		;5f5a   ; no lo tiene de frente
	ld hl,00800h		;5f5d   ; el tono de salida
	ld (0618dh),hl		;5f60   ; el tono, en la palabra prestada
	ld b,003h		;5f63   ; se encoge en tres dibujos
encoge_demonio:
	push bc			;5f65
	call v_pinta_sala		;5f66   ; el fondo limpio
	pop bc			;5f69
	push bc			;5f6a
	ld a,003h		;5f6b   ; 0, 1 y 2
	sub b			;5f6d   ; cuantos lleva
	add a,a			;5f6e   ; dos bytes por dibujo
	ld c,a			;5f6f
	ld b,000h		;5f70
	ld hl,09a1fh		;5f72   ; los tres dibujos del demonio encogiendose
	add hl,bc			;5f75   ; la direccion del dibujo
	ld c,(hl)			;5f76
	inc hl			;5f77
	ld h,(hl)			;5f78
	ld l,c			;5f79
	ld de,(05b0dh)		;5f7a   ; en el sitio donde estaba
	sla e		;5f7e
	sla e		;5f80
	sla e		;5f82
	ld bc,02805h		;5f84   ; 40 lineas y 5 columnas
	ld a,004h		;5f87   ; verde
	call v_dibuja		;5f89   ; encima del fondo
	call v_dibuja_heroe		;5f8c   ; el heroe
	call v_vuelca		;5f8f   ; a la pantalla
	ld hl,(0618dh)		;5f92   ; el tono
	ld de,00032h		;5f95   ; cada vez mas grave
	add hl,de			;5f98   ; sube el periodo: baja el tono
	ld (0618dh),hl		;5f99   ; para la vuelta siguiente
	ld de,00005h		;5f9c   ; la duracion del pitido del Spectrum: aqui no la usa nadie
	call v_tono		;5f9f   ; suena
	pop bc			;5fa2
	djnz encoge_demonio		;5fa3
	call v_silencio		;5fa5   ; silencio
	ld a,001h		;5fa8   ; hay resto
	ld (05b1bh),a		;5faa   ; deja un resto en el suelo
	ld a,(05b0dh)		;5fad   ; la columna del demonio
	inc a			;5fb0   ; dos mas alla, el centro
	inc a			;5fb1
	sla a		;5fb2   ; a pixeles
	sla a		;5fb4
	sla a		;5fb6
	ld (05b1ch),a		;5fb8   ; la X del resto
	ld a,068h		;5fbb   ; y su Y: el suelo
	ld (05b1dh),a		;5fbd   ; el suelo de la sala
	call dibuja_resto		;5fc0   ; lo dibuja ya
	jp quita_enemigo		;5fc3   ; y no hay enemigo
dibuja_resto:		; Lo que queda del demonio, mientras no salga de la pantalla
	ld a,(05b1bh)		;5fc6   ; hay algo
	and a			;5fc9   ; nada que dibujar
	ret z			;5fca
	ld de,(05b1ch)		;5fcb   ; donde
	ld bc,00801h		;5fcf   ; 8 x 8
	ld hl,0a860h		;5fd2   ; el montoncito
	ld a,004h		;5fd5   ; verde
	jp v_dibuja		;5fd7   ; y vuelve desde alli
cae_enemigo:
	ld a,(05b0ch)		;5fda   ; solo puede caer la rueda
	cp 005h		;5fdd
	jr z,cae_rueda		;5fdf   ; el 5 es la rueda
	jp quita_enemigo		;5fe1   ; los demas desaparecen
cae_rueda:
	ld a,(05b0eh)		;5fe4   ; la Y de la rueda
	cp 070h		;5fe7   ; ya ha salido por abajo
	jp c,L_5FF0		;5fe9   ; aun se la ve
	xor a			;5fec
	jp quita_enemigo		;5fed
L_5FF0:
	add a,004h		;5ff0   ; cuatro lineas mas abajo
	ld (05b0eh),a		;5ff2   ; baja
	xor a			;5ff5   ; siempre el mismo dibujo
	ld (05b0fh),a		;5ff6
	ld a,(05b0dh)		;5ff9   ; y sigue en la pantalla
	cp 01fh		;5ffc
	jp c,dibujo_siguiente		;5ffe   ; se sigue dibujando
	jp quita_enemigo		;6001
mira_suelo_rueda:		; La rueda, y solo ella, cae por los huecos
	ld a,(05b0ch)		;6004   ; el tipo
	cp 005h		;6007   ; el 5 es la rueda
	ret nz			;6009   ; los demas vuelan o no miran
	ld a,(05b0dh)		;600a   ; su columna
	ld d,000h		;600d
	ld e,a			;600f
	ld hl,059c0h		;6010   ; los atributos de la fila 14: el suelo
	add hl,de			;6013   ; el atributo de debajo
	ld a,(hl)			;6014   ; 0 es negro: hueco
	cp 000h		;6015   ; con color: hay suelo
	ret nz			;6017
	inc hl			;6018   ; la columna de al lado
	ld a,(hl)			;6019   ; el segundo cuadro de los dos que ocupa
	and a			;601a
	ret nz			;601b   ; pisa con la mitad
	pop hl			;601c   ; no hay en ninguna: no vuelve a quien llamo
	ld a,001h		;601d   ; la marca que mira 0x5E3C
	ld (05b24h),a		;601f   ; a caer
	jp dibujo_siguiente		;6022   ; y la dibuja
saca_pajaro:		; Tipo 1. Vuela a la altura de la cabeza: hay que agacharse
	ld hl,09dc0h		;6025   ; sus cinco dibujos
	ld bc,0f003h		;6028   ; 240 filas de tres columnas
	call v_espeja		;602b   ; les da la vuelta, para que miren al otro lado
	ld de,0401dh		;602e   ; linea 0x40, por la derecha
	ld hl,09a25h		;6031   ; ocho pasos de aleteo
	ld bc,01803h		;6034   ; 24 lineas, 3 columnas
	ld a,005h		;6037   ; azul celeste
	ld (05b11h),a		;6039   ; el color
	ld a,007h		;603c   ; el ultimo es el 7
	jp pon_enemigo		;603e   ; lo comun
saca_demonio:		; Tipo 2. Cinco columnas de ancho: hay que darle una patada
	ld hl,0a090h		;6041   ; sus dibujos, en dos tandas porque la cuenta es de un byte
	ld bc,0c805h		;6044   ; 200 filas de cinco columnas
	call v_espeja		;6047
	ld hl,0a478h		;604a   ; sigue donde lo dejo
	ld bc,0c805h		;604d
	call v_espeja		;6050   ; cinco dibujos con su mascara: 400 filas
	ld de,0481bh		;6053   ; linea 0x48
	ld hl,09a1bh		;6056   ; dos dibujos
	ld bc,02805h		;6059   ; 40 lineas, 5 columnas
	ld a,004h		;605c   ; verde
	ld (05b11h),a		;605e   ; el color
	ld a,001h		;6061   ; el ultimo es el 1
	jp pon_enemigo		;6063   ; lo comun
saca_esqueleto:		; Tipo 3
	ld hl,0a870h		;6066   ; sus cuatro dibujos: 0 son 256 filas
	ld bc,00003h		;6069   ; 256 filas de tres columnas
	call v_espeja		;606c
	ld hl,09b80h		;606f   ; los de 0x9B80; las 64 filas llegan hasta el pequeno, el de desaparecer
	ld bc,04003h		;6072   ; 64 filas
	call v_espeja		;6075   ; los espeja
	ld de,0501dh		;6078   ; linea 0x50, la del heroe
	ld hl,09a11h		;607b   ; cuatro pasos
	ld bc,02003h		;607e   ; 32 lineas, 3 columnas
	ld a,007h		;6081   ; blanco
	ld (05b11h),a		;6083   ; el color
	ld a,003h		;6086   ; el ultimo es el 3
	jp pon_enemigo		;6088   ; lo comun
saca_hacha:		; Tipo 4. Pasa a la altura del pecho
	ld hl,0ab70h		;608b
	ld bc,08002h		;608e   ; 128 filas de dos columnas
	call v_espeja		;6091   ; le da la vuelta
	ld hl,09a37h		;6094   ; sus dibujos
	ld de,0481eh		;6097   ; linea 0x48
	ld bc,01002h		;609a   ; 16 x 16
	ld a,005h		;609d   ; azul celeste
	ld (05b11h),a		;609f   ; el color
	ld a,003h		;60a2   ; el ultimo es el 3
	jp pon_enemigo		;60a4
saca_rueda:		; Tipo 5. Rueda por el suelo: hay que saltarla. No le da la vuelta porque es redonda
	ld hl,09a41h		;60a7   ; sus dibujos
	ld de,0601eh		;60aa   ; linea 0x60
	ld bc,01002h		;60ad   ; 16 x 16
	ld a,006h		;60b0   ; amarillo
	ld (05b11h),a		;60b2   ; el color
	ld a,003h		;60b5   ; el ultimo es el 3
	jp pon_enemigo		;60b7

; ----------------------------------------------------------------------
; --- Los textos: letras de 16x16 (0x8B20) y las estrechas, de 8x16 (0x8FC0)
; ----------------------------------------------------------------------
escribe:		; B letras desde DE, en HL de la pantalla
	ld a,(de)			;60ba   ; el codigo de la letra
escribe_letra:		; La letra A, B veces
	push bc			;60bb   ; guarda la cuenta, el texto y el sitio
	push de			;60bc
	push hl			;60bd
	cp 045h		;60be   ; desde 0x45 son de una columna
	jp nc,letra_estrecha		;60c0   ; a las estrechas
	ld l,a			;60c3   ; 32 bytes por letra
	ld h,000h		;60c4
	add hl,hl			;60c6
	add hl,hl			;60c7
	add hl,hl			;60c8
	add hl,hl			;60c9
	add hl,hl			;60ca
	ld de,08720h		;60cb   ; 0x8720 + 0x20 x 32 = 0x8B20: la primera es el espacio
	add hl,de			;60ce   ; su dibujo
	ex de,hl			;60cf
	pop hl			;60d0
	push hl			;60d1   ; el sitio sigue en la pila
	ld b,010h		;60d2   ; 16 lineas
linea_de_letra:
	ld a,(de)			;60d4   ; la mitad izquierda
	inc de			;60d5
	ld (hl),a			;60d6   ; en la pantalla en RAM
	inc hl			;60d7
	ld a,(de)			;60d8   ; la derecha
	inc de			;60d9
	ld (hl),a			;60da
	dec hl			;60db
	call v_linea_abajo		;60dc   ; la linea de abajo
	djnz linea_de_letra		;60df
	pop hl			;60e1
	inc hl			;60e2   ; dos columnas mas alla
letra_siguiente:
	inc hl			;60e3
	pop de			;60e4
	inc de			;60e5
	pop bc			;60e6   ; quedan letras
	djnz escribe		;60e7   ; la siguiente
	ret			;60e9
letra_estrecha:		; La I, los dos puntos, el punto y el guion
	sub 045h		;60ea   ; 16 bytes por letra
	add a,a			;60ec
	add a,a			;60ed
	add a,a			;60ee
	add a,a			;60ef
	ld e,a			;60f0   ; a DE
	ld d,000h		;60f1
	ld hl,08fc0h		;60f3   ; sus dibujos
	add hl,de			;60f6   ; su dibujo
	ex de,hl			;60f7
	pop hl			;60f8   ; el sitio, sin sacarlo de la pila
	ld b,010h		;60f9
	push hl			;60fb
linea_estrecha:
	ld a,(de)			;60fc
	ld (hl),a			;60fd   ; en la pantalla en RAM
	inc de			;60fe   ; la linea de abajo
	call v_linea_abajo		;60ff
	djnz linea_estrecha		;6102
	pop hl			;6104
	jp letra_siguiente		;6105   ; una columna mas alla
a_atributo:		; De la direccion del dibujo (alto en H) a la de su atributo. Hace lo mismo que 0x921E
	ld a,h			;6108   ; la parte alta de la direccion
	and 008h		;6109   ; el tercio
	sra a		;610b   ; un sra por cada bit
	sra a		;610d
	sra a		;610f
	add a,058h		;6111   ; los atributos empiezan en 0x5800
	ld h,a			;6113
	ret			;6114

; ----------------------------------------------------------------------
; --- Muere el heroe
; ----------------------------------------------------------------------
muere:
	ld a,006h		;6115   ; todo de amarillo
	call v_borra		;6117   ; borra los dos tercios de arriba
	ld hl,05920h		;611a   ; una linea de rojo, la fila 9
	ld de,05921h		;611d   ; se copia a si mismo
	ld bc,0001fh		;6120
	ld (hl),002h		;6123   ; rojo
	ldir		;6125
	ld de,05da3h		;6127   ; "UNA VIDA MENOS"
	ld hl,04802h		;612a   ; en la fila 8
	ld b,00eh		;612d   ; catorce letras
	call escribe		;612f   ; la escribe
	call v_vuelca		;6132   ; a la pantalla
	ld de,00005h		;6135   ; FALLO: la duracion, que aqui no usa nadie. Sin ella las sesenta notas caben en una centesima de segundo
	ld hl,0001eh		;6138   ; el tono de salida
	ld b,03ch		;613b   ; 60 notas
nota_de_muerte:
	push de			;613d
	push hl			;613e
	push bc			;613f
	call v_tono		;6140   ; suena
	pop bc			;6143
	pop hl			;6144
	ld de,0000ah		;6145   ; un poco mas grave
	add hl,de			;6148
	pop de			;6149
	djnz nota_de_muerte		;614a
	call v_silencio		;614c   ; silencio
	ld a,(05b18h)		;614f   ; las vidas
	and a			;6152
	ret z			;6153   ; a cero: se acabo, y vuelve al menu (0x8735)
	ld hl,05b28h		;6154   ; resta 0x5B28, que vale 1, o 0 si se empezo con el 0 pulsado. FALLO: 0x5B28 es tambien la mitad alta del puntero del azar (0x5B27)
	sub (hl)			;6157   ; cinco vidas en el libro son seis intentos
	ld (05b18h),a		;6158   ; las que quedan
	add a,021h		;615b   ; la cifra: 0x21 es el 0
	ld hl,05092h		;615d   ; en la pagina derecha del libro
	ld b,001h		;6160
	call escribe_letra		;6162   ; la escribe
	call v_vuelca_marcador		;6165   ; el marcador, a la pantalla
	xor a			;6168   ; de pie
	ld (05b02h),a		;6169
	ld (05b0ch),a		;616c   ; sin enemigo
	ld (05b12h),a		;616f   ; y vivo
	ld a,050h		;6172   ; en el suelo
	ld (05b01h),a		;6174
	ld hl,05b06h		;6177   ; esta en una punta de la sala
	ld a,(hl)			;617a
	inc hl			;617b
	or (hl)			;617c   ; cualquiera de las dos
	jr nz,espera_y_sigue		;617d   ; si: se queda donde estaba
	ld a,070h		;617f   ; si no, al centro
	ld (05b00h),a		;6181   ; la X
espera_y_sigue:
	call espera_larga		;6184   ; un momento
	call v_espera_tecla		;6187   ; espera una tecla
	jp v_juega		;618a   ; y al bucle del juego

; ----------------------------------------------------------------------
; DATOS prestada: Una palabra de trabajo: el tono que cae (0x5F60), por donde
;   va la estrella (0x6313) o la espera del final (0x63B5)
;   0x618d..0x618f  (2 bytes)
DATA_prestada:
	defw 00000h	; 618d

; ======================================================================
; CODIGO 0x618f..0x6593  (1028 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; --- El dragon: la posicion 0x140, el fondo de su sala
; ----------------------------------------------------------------------
dragon:
	ld hl,05b00h		;618f   ; los datos del heroe, seguidos
	ld a,(hl)			;6192   ; la X del heroe
	cp 070h		;6193   ; en el centro
	jp nz,llave		;6195   ; por si es la de la llave
	ld a,(05b23h)		;6198   ; el dragon esta vencido
	and a			;619b
	jp nz,v_sigue		;619c   ; si: nada que hacer
	inc hl			;619f   ; lo planta en el suelo, quieto
	ld a,050h		;61a0
	ld (hl),a			;61a2   ; la Y del suelo
	inc hl			;61a3
	xor a			;61a4
	ld (hl),a			;61a5   ; de pie
	inc hl			;61a6   ; el dibujo de estar de pie
	ld a,008h		;61a7
	ld (hl),a			;61a9
	ld a,(05b1eh)		;61aa   ; trae la estrella del mago
	and a			;61ad
	jp nz,lanza_estrella		;61ae   ; si: se la lanza
	ld a,(0dceeh)		;61b1   ; mira un byte del mapa que no cambia nunca: 0xDCEE es la llama de una lampara de la ultima planta
	cp 0a0h		;61b4   ; vale 0x30 o 0x31, asi que la llamada se hace siempre. El byte del dragon es otro: resto de otra version del mapa
	call nz,v_anima_dragon		;61b6   ; cambia la boca del dragon: la abre
	call v_pinta_sala		;61b9   ; el fondo
	call v_dibuja_heroe		;61bc   ; y el heroe
	ld hl,08a00h		;61bf   ; la llamarada pequena
	ld bc,01805h		;61c2   ; 24 lineas, 5 columnas
	ld de,05088h		;61c5   ; la X, 0x88; la Y, 0x50
	ld a,002h		;61c8   ; roja
	call v_dibuja		;61ca   ; con la mascara que no es
	ld a,004h		;61cd   ; corrige dos colores que ha pisado: el verde del dragon
	ld (05975h),a		;61cf
	ld a,032h		;61d2
	ld (05972h),a		;61d4   ; y el centro de la llama, rojo sobre amarillo
	call v_vuelca		;61d7   ; a la pantalla
	ld b,0ffh		;61da   ; un ruido largo
	call v_ruido		;61dc
	call v_anima_dragon		;61df   ; otra vez la boca
	call v_pinta_sala		;61e2   ; el fondo limpio
	call v_dibuja_heroe		;61e5   ; el heroe
	ld hl,08a78h		;61e8   ; la llamarada grande
	ld bc,01807h		;61eb   ; 7 columnas
	ld de,05078h		;61ee   ; la X, 0x78: ya le toca
	ld a,002h		;61f1
	call v_dibuja		;61f3   ; encima del heroe
	ld a,004h		;61f6   ; los mismos retoques
	ld (05975h),a		;61f8
	ld a,032h		;61fb
	ld (05970h),a		;61fd
	ld (05971h),a		;6200
	call v_vuelca		;6203   ; a la pantalla
	ld b,0ffh		;6206   ; otro ruido
	call v_ruido		;6208
	ld hl,0013fh		;620b   ; lo devuelve una columna atras
	ld (05b13h),hl		;620e
	ld hl,0c724h		;6211   ; y al mapa tambien
	ld (05b04h),hl		;6214
	jp muere		;6217   ; y muere
lanza_estrella:		; Con la estrella del mago: cuatro pasos hacia el dragon
	ld b,004h		;621a
paso_estrella:
	push bc			;621c
	call v_pinta_sala		;621d   ; el fondo
	call v_dibuja_heroe		;6220   ; el heroe
	call v_anima		;6223   ; las casillas animadas
	call quita_negro		;6226   ; que lo negro se vea
	pop bc			;6229
	push bc			;622a
	ld a,004h		;622b   ; de 0 a 3
	sub b			;622d   ; los pasos que lleva
	ld hl,04851h		;622e   ; delante del heroe
	add a,l			;6231   ; cada paso, una columna mas
	ld l,a			;6232
	ld a,(05b1fh)		;6233   ; el destello: cuatro dibujos
	inc a			;6236   ; el dibujo siguiente
	and 003h		;6237
	ld (05b1fh),a		;6239   ; letras 0x3C a 0x3F
	add a,03ch		;623c
	ld b,001h		;623e
	call escribe_letra		;6240   ; la dibuja
	call v_vuelca_marcador		;6243   ; el marcador
	call v_vuelca		;6246   ; la pantalla
	ld b,014h		;6249   ; un chasquido
	call v_ruido		;624b
	pop bc			;624e
	djnz paso_estrella		;624f
	xor a			;6251   ; ya no tiene la estrella
	ld (05b1eh),a		;6252   ; 0x5B1E
	ld a,001h		;6255   ; el dragon, vencido
	ld (05b23h),a		;6257   ; 0x5B23
	ld hl,0508fh		;625a   ; el hueco del libro
	ld a,020h		;625d   ; en blanco
	ld b,001h		;625f
	call escribe_letra		;6261   ; un espacio
	call v_vuelca_marcador		;6264   ; el marcador entero
	jp v_sigue		;6267   ; y sigue el bucle
llave:		; La llave que guardaba el dragon
	cp 0c8h		;626a   ; al llegar a la X 0xC8, donde estaba el dragon
	jp nz,v_sigue		;626c   ; en otro sitio no pasa nada
	ld a,(05b20h)		;626f   ; ya tiene la llave
	and a			;6272
	jp nz,v_sigue		;6273   ; solo una vez
	ld a,008h		;6276   ; de pie
	ld (05b03h),a		;6278   ; el dibujo
	ld hl,0401ah		;627b   ; la llave cae desde arriba
	ld b,028h		;627e   ; 40 pasos
paso_llave:
	push bc			;6280
	push hl			;6281
	call v_pinta_sala		;6282   ; el fondo
	call borra_dragon		;6285   ; sin dragon
	pop hl			;6288
	push hl			;6289
	call dibuja_llave		;628a   ; la llave
	pop hl			;628d
	call v_linea_abajo		;628e   ; dos lineas mas abajo
	call v_linea_abajo		;6291
	push hl			;6294
	call v_dibuja_heroe		;6295   ; el heroe
	call v_vuelca		;6298   ; a la pantalla
	ld b,00ah		;629b   ; un ruido corto
	call v_ruido		;629d
	pop hl			;62a0
	pop bc			;62a1
	djnz paso_llave		;62a2
	ld a,001h		;62a4   ; ya la tiene
	ld (05b20h),a		;62a6   ; 0x5B20
	ld hl,0508fh		;62a9   ; en la pagina izquierda del libro
	ld b,001h		;62ac
	ld a,041h		;62ae   ; el dibujo de la llave
	call escribe_letra		;62b0   ; la llave del libro
	call v_vuelca_marcador		;62b3
	jp v_sigue		;62b6
dibuja_llave:		; 8 x 8, verde
	push hl			;62b9
	ld de,07960h		;62ba   ; el dibujo
	ld b,008h		;62bd   ; ocho lineas
L_62BF:
	ld a,(de)			;62bf   ; una linea
	ld (hl),a			;62c0
	call v_linea_abajo		;62c1
	inc de			;62c4
	djnz L_62BF		;62c5
	pop hl			;62c7
	call a_atributo		;62c8   ; su atributo
	ld (hl),004h		;62cb   ; verde
	ld de,00020h		;62cd   ; y el de debajo, porque baja de dos en dos lineas
	add hl,de			;62d0
	ld (hl),004h		;62d1
	ret			;62d3
borra_dragon:		; Un rectangulo negro de 88 lineas y hasta 11 columnas donde el mapa pinta el dragon
	ld a,(05b13h)		;62d4   ; la posicion, solo la parte baja
	sub 036h		;62d7   ; desde 0x136 empieza a verse
	ret c			;62d9
	inc a			;62da
	ld c,a			;62db   ; cuantas columnas
	ld (062eah),a		;62dc   ; a la instruccion de 0x62E9: cuantas columnas se ven
	ld hl,04080h		;62df   ; el final de la fila 3
	ld a,l			;62e2   ; la mitad baja: la columna
	sub c			;62e3   ; tantas columnas antes, hasta el borde derecho
	ld l,a			;62e4
	ld c,058h		;62e5   ; 88 lineas
linea_sin_dragon:
	push hl			;62e7
	xor a			;62e8
	ld b,00bh		;62e9   ; el 11 lo ha cambiado 0x62DC
borra_columna:
	ld (hl),a			;62eb   ; negro
	inc hl			;62ec
	djnz borra_columna		;62ed
	pop hl			;62ef
	call v_linea_abajo		;62f0   ; la linea de abajo
	dec c			;62f3
	jr nz,linea_sin_dragon		;62f4
	ret			;62f6

; ----------------------------------------------------------------------
; --- El mago: la posicion 0x2E0, el final de la planta de arriba
; ----------------------------------------------------------------------
mago:
	ld a,(05b00h)		;62f7
	cp 0c0h		;62fa   ; no deja pasar de la X 0xC0
	jp c,mira_calaveras		;62fc   ; aun puede andar
	ld a,0c0h		;62ff   ; ahi lo para
	ld (05b00h),a		;6301   ; lo devuelve
	ld a,008h		;6304   ; de pie
	ld (05b03h),a		;6306
mira_calaveras:
	ld a,(05b22h)		;6309   ; trae las 20 calaveras
	and a			;630c
	jp z,v_sigue		;630d   ; no: el mago no hace nada
	ld hl,043d9h		;6310   ; la estrella sale de la vara del mago
	ld (0618dh),hl		;6313   ; por donde va la estrella
	ld b,008h		;6316   ; ocho pasos
	ld a,b			;6318
	ld (05b03h),a		;6319   ; el heroe, parado
paso_estrella_del_mago:
	push bc			;631c
	call v_pinta_sala		;631d   ; el fondo
	call v_dibuja_heroe		;6320   ; el heroe
	call v_anima		;6323   ; las casillas animadas
	ld hl,(0618dh)		;6326   ; por donde va
	dec hl			;6329   ; una columna a la izquierda
	ld b,004h		;632a   ; y cuatro lineas mas abajo
baja_estrella:
	call v_linea_abajo		;632c
	djnz baja_estrella		;632f
	ld (0618dh),hl		;6331   ; para el paso siguiente
	ld a,(05b1fh)		;6334   ; el destello: cuatro dibujos
	inc a			;6337
	and 003h		;6338
	ld (05b1fh),a		;633a
	add a,03ch		;633d
	ld b,001h		;633f   ; una letra
	call escribe_letra		;6341   ; la dibuja
	call quita_negro		;6344   ; que lo negro se vea
	call v_vuelca_marcador		;6347   ; el marcador
	call v_vuelca		;634a   ; la pantalla
	ld b,014h		;634d   ; un chasquido
	call v_ruido		;634f
	pop bc			;6352
	djnz paso_estrella_del_mago		;6353
	xor a			;6355   ; ya no lleva las calaveras
	ld (05b22h),a		;6356   ; 0x5B22, a cero
	ld a,001h		;6359   ; lleva la estrella
	ld (05b1eh),a		;635b   ; 0x5B1E: 0x9070 la hara brillar en el libro
	jp v_sigue		;635e   ; y sigue el bucle
espera_larga:
	ld bc,055f0h		;6361   ; 22.000 vueltas
espera_bc:
	dec bc			;6364   ; cuenta en BC
	ld a,b			;6365
	or c			;6366   ; hasta cero
	jr nz,espera_bc		;6367
	ret			;6369

; ----------------------------------------------------------------------
; --- El final: la patada a la puerta de la entrada, con la llave
; ----------------------------------------------------------------------
final:
	call v_pinta_sala		;636a   ; el fondo
	ld de,07fa0h		;636d   ; los pedazos de la puerta
	ld hl,0484bh		;6370   ; delante del heroe
	ld bc,01003h		;6373   ; 16 lineas, 3 columnas
	call copia_dibujo		;6376   ; delante de la puerta
	call v_dibuja_heroe		;6379   ; el heroe con la pierna en alto
	call v_vuelca		;637c   ; a la pantalla
	ld b,032h		;637f   ; el golpe
	call v_ruido		;6381   ; suena
	call espera_larga		;6384   ; un momento
	ld a,070h		;6387   ; el heroe, en el centro
	ld hl,05b00h		;6389
	ld (hl),a			;638c   ; la X
	inc hl			;638d
	inc hl			;638e   ; de pie, mirando a la izquierda
	xor a			;638f
	ld (hl),a			;6390   ; la postura
	inc hl			;6391
	ld a,008h		;6392
	ld (hl),a			;6394   ; el dibujo de pie
	ld b,006h		;6395   ; seis pasos
sale_volando:		; El heroe sube hacia la izquierda
	push bc			;6397
	xor a			;6398
	call escena_dentro		;6399   ; con los pedazos de fondo
	ld hl,05b00h		;639c
	ld a,(hl)			;639f   ; 4 pixeles a la izquierda
	sub 004h		;63a0
	ld (hl),a			;63a2   ; la X nueva
	inc hl			;63a3
	ld a,(hl)			;63a4
	sub 004h		;63a5   ; y 4 lineas arriba
	ld (hl),a			;63a7   ; la Y nueva
	pop bc			;63a8
	djnz sale_volando		;63a9
	add a,003h		;63ab   ; ajusta la altura
	ld (hl),a			;63ad   ; la Y
	xor a			;63ae
	call escena_dentro		;63af
	ld hl,02103h		;63b2   ; la primera espera de la caida
	ld (0618dh),hl		;63b5   ; en la palabra prestada
	ld b,008h		;63b8   ; ocho pasos
baja:		; Baja cada vez mas deprisa
	push bc			;63ba
	ld a,001h		;63bb
	call escena_dentro		;63bd   ; solo el fondo: el heroe lo pone 0x63DF
	ld a,(05b01h)		;63c0
	add a,004h		;63c3   ; 4 lineas abajo
	ld (05b01h),a		;63c5   ; la Y nueva
	ld hl,(0618dh)		;63c8
	push hl			;63cb
	pop bc			;63cc   ; de paso, a BC
	ld de,00400h		;63cd   ; una espera mas corta cada vez
	and a			;63d0
	sbc hl,de		;63d1   ; 0x400 vueltas menos
	ld (0618dh),hl		;63d3   ; para la siguiente
	ld hl,06c00h		;63d6   ; el dibujo del paso de andar
	ld de,(05b00h)		;63d9
	ld a,007h		;63dd   ; blanco
	call v_dibuja		;63df   ; lo dibuja encima
	call v_vuelca		;63e2
	pop bc			;63e5
	djnz baja		;63e6
	call v_borra		;63e8   ; todo negro
	call L_EA56		;63eb   ; prepara la musica
	call musica		;63ee   ; y la enciende
	xor a			;63f1   ; desde arriba
	ld (05b01h),a		;63f2   ; la Y, arriba
	ld b,014h		;63f5   ; 20 pasos
cae_junto_a_la_puerta:
	push bc			;63f7
	xor a			;63f8   ; con la puerta entera
	call escena_de_la_puerta		;63f9   ; otra pantalla: solo la puerta y el suelo
	ld hl,05b01h		;63fc
	ld a,(hl)			;63ff   ; 4 lineas mas abajo
	add a,004h		;6400
	ld (hl),a			;6402   ; la Y nueva
	pop bc			;6403
	djnz cae_junto_a_la_puerta		;6404
	ld a,058h		;6406   ; agachado: el golpe de la caida
	ld (hl),a			;6408   ; la Y del suelo, agachado
	inc hl			;6409
	ld a,001h		;640a
	ld (hl),a			;640c   ; la postura
	xor a			;640d
	call escena_de_la_puerta		;640e   ; lo dibuja
	ld b,00ah		;6411   ; suena
	call v_ruido		;6413
	ld a,050h		;6416   ; se levanta
	ld (05b01h),a		;6418   ; la Y, de pie
	xor a			;641b
	ld (05b02h),a		;641c   ; la postura
	ld b,003h		;641f   ; tres pasos
se_aparta:		; Anda hacia la izquierda
	push bc			;6421
	xor a			;6422
	call escena_de_la_puerta		;6423   ; lo dibuja
	ld a,(05b00h)		;6426   ; 8 pixeles
	sub 008h		;6429
	ld (05b00h),a		;642b   ; la X nueva
	ld a,(05b03h)		;642e
	inc a			;6431   ; el dibujo siguiente
	and 007h		;6432   ; de 0 a 7
	ld (05b03h),a		;6434
	pop bc			;6437
	djnz se_aparta		;6438
	ld a,008h		;643a   ; se para
	ld (05b03h),a		;643c   ; el dibujo de estar de pie
	xor a			;643f
	call escena_de_la_puerta		;6440   ; lo dibuja
	ld b,00bh		;6443   ; 11 dibujos
mueve_puerta:		; La hoja de la puerta
	push bc			;6445
	ld a,00bh		;6446   ; de 0 a 10
	sub b			;6448   ; los pasos que lleva
	add a,a			;6449   ; dos bytes por dibujo
	ld e,a			;644a
	ld d,000h		;644b
	ld hl,09a4bh		;644d   ; la lista: baja, sube un poco, baja...
	add hl,de			;6450
	ld e,(hl)			;6451   ; la direccion del dibujo
	inc hl			;6452
	ld d,(hl)			;6453
	ld hl,04802h		;6454   ; el hueco de la puerta
	ld bc,03004h		;6457   ; 48 lineas, 4 columnas
	call copia_dibujo		;645a   ; la dibuja
	call v_vuelca		;645d   ; a la pantalla
	pop bc			;6460
	push bc			;6461
	ld a,b			;6462
	cp 007h		;6463   ; los golpes contra el suelo: en el cuarto paso
	jr nz,otros_golpes		;6465
golpe_de_puerta:
	ld b,032h		;6467   ; un ruido
	call v_ruido		;6469   ; suena
	jr pausa_de_puerta		;646c
otros_golpes:
	cp 003h		;646e   ; en el octavo
	jr z,golpe_de_puerta		;6470
	cp 001h		;6472   ; y en el ultimo
	jr z,golpe_de_puerta		;6474
pausa_de_puerta:
	call espera_larga		;6476   ; un momento
	pop bc			;6479
	djnz mueve_puerta		;647a
	ld b,005h		;647c   ; cinco pasos mas
cruza_la_puerta:		; Y pasa por ella, hacia la izquierda
	push bc			;647e
	ld a,001h		;647f   ; con la puerta en el suelo
	call escena_de_la_puerta		;6481
	ld a,(05b00h)		;6484
	sub 008h		;6487
	ld (05b00h),a		;6489   ; la X nueva
	ld a,(05b03h)		;648c
	inc a			;648f
	and 007h		;6490   ; de 0 a 7
	ld (05b03h),a		;6492
	pop bc			;6495
	djnz cruza_la_puerta		;6496
	pop hl			;6498   ; la vuelta al bucle del juego, fuera: volvera a 0x8735
	ld a,001h		;6499   ; el juego, terminado
	ld (05b25h),a		;649b   ; 0x5B25: lo mira 0x873C
	jp escena_de_la_puerta		;649e   ; el ultimo cuadro
escena_dentro:		; El fondo sin los pedazos y el heroe. A no es cero: sin dibujar al heroe
	push af			;64a1
	call v_pinta_sala		;64a2   ; el fondo
	ld c,010h		;64a5   ; 16 lineas
	ld hl,0484bh		;64a7   ; donde estaba la puerta
quita_pedazos:
	push hl			;64aa
	ld b,003h		;64ab
L_64AD:
	ld (hl),000h		;64ad   ; negro
	inc hl			;64af
	djnz L_64AD		;64b0
	pop hl			;64b2
	call v_linea_abajo		;64b3
	dec c			;64b6
	jr nz,quita_pedazos		;64b7
	pop af			;64b9
	and a			;64ba   ; solo el fondo
	jr nz,espera_escena		;64bb
	call v_dibuja_heroe		;64bd   ; el heroe
	call v_vuelca		;64c0   ; a la pantalla
espera_escena:
	ld bc,01388h		;64c3   ; 5.000 vueltas
	call espera_bc		;64c6   ; y vuelve
	ret			;64c9
escena_de_la_puerta:		; La puerta con su arco y el suelo. A distinto de cero: con la hoja en el suelo
	push af			;64ca
	ld hl,04000h		;64cb   ; borra el dibujo
	ld de,04001h		;64ce   ; se copia a si mismo
	ld bc,00fffh		;64d1
	ld (hl),l			;64d4   ; a cero
	ldir		;64d5
	ld hl,05800h		;64d7   ; y todo de amarillo
	ld de,05801h		;64da
	ld bc,001ffh		;64dd
	ld (hl),006h		;64e0   ; amarillo sobre negro
	ldir		;64e2
	ld hl,040c0h		;64e4   ; la puerta con su arco de piedra
	ld de,07da0h		;64e7   ; el dibujo de la puerta
	ld bc,04008h		;64ea   ; 64 lineas, 8 columnas
	call copia_dibujo		;64ed   ; la copia
	ld hl,05902h		;64f0   ; la hoja de madera
	ld c,006h		;64f3   ; 6 filas
	ld de,00020h		;64f5   ; 32 atributos por fila
fila_de_puerta:
	push hl			;64f8
	ld b,004h		;64f9   ; 4 columnas de rojo
L_64FB:
	ld (hl),002h		;64fb   ; rojo sobre negro
	inc hl			;64fd
	djnz L_64FB		;64fe
	pop hl			;6500
	add hl,de			;6501
	dec c			;6502
	jr nz,fila_de_puerta		;6503
	ld a,006h		;6505   ; las dos esquinas de arriba, amarillas: son el arco
	ld (05902h),a		;6507
	ld (05905h),a		;650a   ; la de la derecha
	pop af			;650d
	and a			;650e   ; con la puerta entera
	jr z,suelo_de_la_puerta		;650f
	ld hl,04802h		;6511   ; la puerta en el suelo
	ld de,06f10h		;6514   ; la hoja caida
	ld bc,03004h		;6517   ; 48 lineas, 4 columnas
	call copia_dibujo		;651a
suelo_de_la_puerta:
	ld hl,059e0h		;651d   ; la fila 15: el suelo
	ld de,059e1h		;6520
	ld bc,0001dh		;6523   ; 30 columnas
	ld (hl),010h		;6526   ; rojo de fondo
	ldir		;6528
	ld hl,048c0h		;652a   ; la fila 14: el borde del suelo
	ld c,006h		;652d   ; seis tandas de cinco casillas
tanda_de_borde:
	ld de,071c0h		;652f   ; la casilla del borde
	ld b,005h		;6532   ; cinco
una_de_borde:
	push bc			;6534
	push hl			;6535
	ld b,008h		;6536
linea_de_borde:
	ld a,(de)			;6538
	ld (hl),a			;6539
	inc de			;653a
	inc h			;653b   ; la linea de abajo
	djnz linea_de_borde		;653c
	pop hl			;653e
	pop bc			;653f
	inc hl			;6540
	djnz una_de_borde		;6541
	dec c			;6543
	jr nz,tanda_de_borde		;6544
	ld hl,048e0h		;6546   ; la fila 15
	ld c,00fh		;6549   ; 15 parejas de casillas
pareja_de_suelo:
	ld de,071f8h		;654b   ; dos casillas distintas
	ld b,002h		;654e
una_losa:
	push bc			;6550
	push hl			;6551
	ld b,008h		;6552
linea_de_losa:
	ld a,(de)			;6554
	ld (hl),a			;6555
	inc h			;6556
	inc de			;6557
	djnz linea_de_losa		;6558
	pop hl			;655a
	pop bc			;655b
	inc hl			;655c
	djnz una_losa		;655d
	dec c			;655f
	jr nz,pareja_de_suelo		;6560
	call v_dibuja_heroe		;6562   ; el heroe
	call v_vuelca		;6565   ; a la pantalla
	jp espera_escena		;6568
quita_negro:		; Los atributos a cero pasan a amarillo, para que se vea lo que se dibuje encima
	ld hl,05800h		;656b
	ld bc,001c0h		;656e   ; 14 filas
L_6571:
	ld a,(hl)			;6571
	and a			;6572
	jr nz,atributo_siguiente		;6573   ; ya tenia color
	ld (hl),006h		;6575   ; amarillo sobre negro
atributo_siguiente:
	inc hl			;6577
	dec bc			;6578
	ld a,b			;6579
	or c			;657a
	jr nz,L_6571		;657b
	ret			;657d
copia_dibujo:		; Un dibujo sin mascara: DE a HL, B lineas de C columnas
	ld a,c			;657e
	ld (06584h),a		;657f   ; a la instruccion de 0x6583: las columnas
linea_de_dibujo:
	push hl			;6582
	ld c,001h		;6583
columna_de_dibujo:
	ld a,(de)			;6585
	ld (hl),a			;6586
	inc hl			;6587
	inc de			;6588
	dec c			;6589
	jr nz,columna_de_dibujo		;658a
	pop hl			;658c
	call v_linea_abajo		;658d   ; la linea de abajo
	djnz linea_de_dibujo		;6590
	ret			;6592

; ----------------------------------------------------------------------
; DATOS relleno_1: Relleno
;   0x6593..0x659f  (12 bytes)
DATA_relleno_1:
	defb 000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,00dh	; 6593  ............

; ----------------------------------------------------------------------
; DATOS d_puerta_baja: La hoja de la puerta casi caida, 48 lineas de 4
;   columnas
;   0x659f..0x665f  (192 bytes)
DATA_d_puerta_baja:
	defb 079h,000h,000h,07eh	; 659f
	defb 0f8h,000h,000h,03eh	; 65a3
	defb 0e8h,000h,000h,017h	; 65a7
	defb 050h,000h,000h,00ah	; 65ab
	defb 0b0h,000h,000h,005h	; 65af
	defb 060h,000h,000h,007h	; 65b3
	defb 0c0h,000h,000h,002h	; 65b7
	defb 080h,000h,000h,001h	; 65bb
	defb 000h,000h,000h,000h	; 65bf
	defb 000h,000h,000h,000h	; 65c3
	defb 000h,000h,000h,000h	; 65c7
	defb 000h,000h,000h,000h	; 65cb
	defb 000h,000h,000h,000h	; 65cf
	defb 000h,000h,000h,000h	; 65d3
	defb 000h,000h,000h,000h	; 65d7
	defb 000h,000h,000h,000h	; 65db
	defb 000h,000h,000h,000h	; 65df
	defb 000h,000h,000h,000h	; 65e3
	defb 000h,000h,000h,000h	; 65e7
	defb 000h,000h,000h,000h	; 65eb
	defb 000h,000h,000h,000h	; 65ef
	defb 000h,000h,000h,000h	; 65f3
	defb 000h,000h,000h,000h	; 65f7
	defb 000h,000h,000h,000h	; 65fb
	defb 000h,000h,000h,000h	; 65ff
	defb 000h,000h,000h,000h	; 6603
	defb 000h,000h,000h,000h	; 6607
	defb 000h,000h,000h,000h	; 660b
	defb 000h,000h,000h,000h	; 660f
	defb 000h,000h,000h,000h	; 6613
	defb 000h,000h,000h,000h	; 6617
	defb 000h,000h,000h,000h	; 661b
	defb 000h,000h,000h,000h	; 661f
	defb 000h,000h,000h,000h	; 6623
	defb 000h,000h,000h,000h	; 6627
	defb 000h,000h,000h,000h	; 662b
	defb 000h,00ah,0d0h,000h	; 662f
	defb 000h,01ah,054h,000h	; 6633
	defb 000h,056h,0dah,000h	; 6637
	defb 000h,036h,05bh,000h	; 663b
	defb 001h,0b6h,0ddh,000h	; 663f
	defb 003h,034h,08dh,080h	; 6643
	defb 006h,0f6h,08eh,0c0h	; 6647
	defb 00eh,0ech,0eeh,0e0h	; 664b
	defb 01dh,0eeh,0ebh,050h	; 664f
	defb 03dh,0ech,0f5h,078h	; 6653
	defb 07bh,0deh,0f7h,0b4h	; 6657
	defb 0aah,05eh,057h,02ah	; 665b

; ======================================================================
; CODIGO 0x665f..0x66b0  (81 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; --- Restos del Spectrum. Estas tres rutinas no las llama nadie: usan el BEEPER de la ROM del Spectrum (0x03B5) y
; su puerto 0xFE, que en el MSX no son nada
; ----------------------------------------------------------------------
resto_pitido:
	ld a,(05b1fh)		;665f   ; el dibujo del destello de la estrella
	inc a			;6662
	rla			;6663
	rla			;6664
	rla			;6665
	add a,064h		;6666   ; el tono, segun el destello
	ld h,000h		;6668
	ld l,a			;666a
	ld b,h			;666b
L_666C:
	djnz L_666C		;666c
	ld de,00005h		;666e   ; la duracion
	call 003b5h		;6671   ; 0x03B5 es la rutina BEEPER de la ROM del Spectrum
	ret			;6674
resto_ruido_1:
	ld hl,00000h		;6675   ; lee la ROM: ruido
	ld de,00032h		;6678   ; la duracion de salida
	ld b,064h		;667b
L_667D:
	push bc			;667d
	push de			;667e
	ld a,(hl)			;667f   ; un bit cualquiera
	and 010h		;6680   ; el del altavoz
	out (0feh),a		;6682   ; el puerto del altavoz y el borde en el Spectrum
	inc hl			;6684
L_6685:
	dec de			;6685
	ld a,d			;6686
	or e			;6687
	jr nz,L_6685		;6688
	pop de			;668a
	inc de			;668b   ; cada vez dura mas
	inc de			;668c
	inc de			;668d
	inc de			;668e
	pop bc			;668f
	djnz L_667D		;6690
	ret			;6692
resto_ruido_2:		; Lo mismo, pero cada vez dura menos
	ld hl,00000h		;6693
	ld de,0041ah		;6696
	ld b,l			;6699
L_669A:
	push bc			;669a
	push de			;669b
	ld a,(hl)			;669c
	and 010h		;669d
	out (0feh),a		;669f   ; el altavoz del Spectrum
	inc hl			;66a1
L_66A2:
	dec de			;66a2
	ld a,e			;66a3
	or d			;66a4
	jr nz,L_66A2		;66a5
	pop de			;66a7   ; cada vez dura menos
	dec de			;66a8
	dec de			;66a9
	dec de			;66aa
	dec de			;66ab
	pop bc			;66ac
	djnz L_669A		;66ad
	ret			;66af

; ----------------------------------------------------------------------
; DATOS animadas_sin_calaveras: Lo que va en 0x9961 al empezar: las dos
;   casillas del humo de la vara del mago y seis ceros
;   0x66b0..0x66c0  (16 bytes)
DATA_animadas_sin_calaveras:
	defw 0e43ah	; 66b0
	defw 0e437h	; 66b2
	defw 00000h	; 66b4
	defw 00000h	; 66b6
	defw 00000h	; 66b8
	defw 00000h	; 66ba
	defw 00000h	; 66bc
	defw 00000h	; 66be

; ----------------------------------------------------------------------
; DATOS d_heroe_anda: El heroe andando: ocho dibujos de 24x32, 192 bytes cada
;   uno con su mascara
;   0x66c0..0x6cc0  (1536 bytes)

; ----------------------------------------------------------------------
; --- Los dibujos con mascara: primero el dibujo y detras la mascara, del mismo tamano
; ----------------------------------------------------------------------
DATA_d_heroe_anda:
	defb 000h,000h,000h	; 66c0
	defb 000h,008h,000h	; 66c3
	defb 000h,01ch,000h	; 66c6
	defb 000h,01ch,000h	; 66c9
	defb 000h,030h,000h	; 66cc
	defb 000h,02ch,000h	; 66cf
	defb 000h,02ch,000h	; 66d2
	defb 000h,004h,000h	; 66d5
	defb 000h,072h,000h	; 66d8
	defb 000h,09ah,000h	; 66db
	defb 000h,06eh,000h	; 66de
	defb 000h,06eh,000h	; 66e1
	defb 000h,05ch,000h	; 66e4
	defb 000h,05ch,000h	; 66e7
	defb 000h,0a8h,000h	; 66ea
	defb 000h,054h,000h	; 66ed
	defb 000h,00eh,000h	; 66f0
	defb 000h,004h,000h	; 66f3
	defb 000h,078h,000h	; 66f6
	defb 000h,078h,000h	; 66f9
	defb 000h,078h,000h	; 66fc
	defb 000h,034h,000h	; 66ff
	defb 000h,034h,000h	; 6702
	defb 000h,0b4h,000h	; 6705
	defb 000h,0b4h,000h	; 6708
	defb 000h,0c8h,000h	; 670b
	defb 000h,0b0h,000h	; 670e
	defb 000h,060h,000h	; 6711
	defb 000h,060h,000h	; 6714
	defb 000h,04ch,000h	; 6717
	defb 000h,0feh,000h	; 671a
	defb 000h,000h,000h	; 671d
	defb 000h,01ch,000h	; 6720
	defb 000h,03eh,000h	; 6723
	defb 000h,03eh,000h	; 6726
	defb 000h,07eh,000h	; 6729
	defb 000h,07eh,000h	; 672c
	defb 000h,07eh,000h	; 672f
	defb 000h,07eh,000h	; 6732
	defb 000h,0ffh,000h	; 6735
	defb 001h,0ffh,000h	; 6738
	defb 001h,0ffh,000h	; 673b
	defb 001h,0ffh,000h	; 673e
	defb 000h,0ffh,000h	; 6741
	defb 000h,0ffh,000h	; 6744
	defb 001h,0feh,000h	; 6747
	defb 001h,0feh,000h	; 674a
	defb 001h,0ffh,000h	; 674d
	defb 000h,0ffh,000h	; 6750
	defb 000h,0ffh,000h	; 6753
	defb 000h,0feh,000h	; 6756
	defb 000h,0fch,000h	; 6759
	defb 000h,0feh,000h	; 675c
	defb 000h,0feh,000h	; 675f
	defb 001h,0feh,000h	; 6762
	defb 001h,0feh,000h	; 6765
	defb 001h,0feh,000h	; 6768
	defb 001h,0feh,000h	; 676b
	defb 001h,0fch,000h	; 676e
	defb 001h,0f8h,000h	; 6771
	defb 000h,0feh,000h	; 6774
	defb 001h,0ffh,000h	; 6777
	defb 001h,0ffh,000h	; 677a
	defb 001h,0ffh,000h	; 677d
	defb 000h,000h,000h	; 6780
	defb 000h,008h,000h	; 6783
	defb 000h,01ch,000h	; 6786
	defb 000h,01ch,000h	; 6789
	defb 000h,030h,000h	; 678c
	defb 000h,02ch,000h	; 678f
	defb 000h,02ch,000h	; 6792
	defb 000h,004h,000h	; 6795
	defb 000h,072h,000h	; 6798
	defb 000h,09ah,000h	; 679b
	defb 000h,0aeh,000h	; 679e
	defb 000h,0a6h,000h	; 67a1
	defb 000h,0b4h,000h	; 67a4
	defb 000h,0b2h,000h	; 67a7
	defb 001h,04fh,000h	; 67aa
	defb 003h,0f2h,000h	; 67ad
	defb 001h,010h,000h	; 67b0
	defb 000h,000h,000h	; 67b3
	defb 000h,078h,000h	; 67b6
	defb 000h,078h,000h	; 67b9
	defb 000h,074h,000h	; 67bc
	defb 000h,036h,000h	; 67bf
	defb 000h,06eh,000h	; 67c2
	defb 000h,061h,000h	; 67c5
	defb 000h,043h,000h	; 67c8
	defb 000h,082h,000h	; 67cb
	defb 000h,0c2h,0c0h	; 67ce
	defb 001h,087h,0e0h	; 67d1
	defb 003h,000h,000h	; 67d4
	defb 006h,0c0h,000h	; 67d7
	defb 007h,0e0h,000h	; 67da
	defb 000h,000h,000h	; 67dd
	defb 000h,01ch,000h	; 67e0
	defb 000h,03eh,000h	; 67e3
	defb 000h,03eh,000h	; 67e6
	defb 000h,07eh,000h	; 67e9
	defb 000h,07eh,000h	; 67ec
	defb 000h,07eh,000h	; 67ef
	defb 000h,07eh,000h	; 67f2
	defb 000h,0ffh,000h	; 67f5
	defb 001h,0ffh,000h	; 67f8
	defb 001h,0ffh,000h	; 67fb
	defb 001h,0ffh,000h	; 67fe
	defb 001h,0ffh,000h	; 6801
	defb 001h,0ffh,000h	; 6804
	defb 003h,0ffh,080h	; 6807
	defb 007h,0ffh,080h	; 680a
	defb 007h,0ffh,080h	; 680d
	defb 007h,0ffh,000h	; 6810
	defb 003h,0fch,000h	; 6813
	defb 000h,0fch,000h	; 6816
	defb 000h,0feh,000h	; 6819
	defb 000h,0ffh,000h	; 681c
	defb 000h,0ffh,000h	; 681f
	defb 000h,0ffh,080h	; 6822
	defb 000h,0ffh,080h	; 6825
	defb 001h,0f7h,080h	; 6828
	defb 001h,0e7h,0e0h	; 682b
	defb 003h,0efh,0f0h	; 682e
	defb 007h,0efh,0f0h	; 6831
	defb 00fh,0efh,0f0h	; 6834
	defb 00fh,0f0h,000h	; 6837
	defb 00fh,0f0h,000h	; 683a
	defb 00fh,0f0h,000h	; 683d
	defb 000h,000h,000h	; 6840
	defb 000h,000h,000h	; 6843
	defb 000h,008h,000h	; 6846
	defb 000h,01ch,000h	; 6849
	defb 000h,01ch,000h	; 684c
	defb 000h,030h,000h	; 684f
	defb 000h,02ch,000h	; 6852
	defb 000h,02ch,000h	; 6855
	defb 000h,004h,000h	; 6858
	defb 000h,072h,000h	; 685b
	defb 000h,09ah,000h	; 685e
	defb 000h,0aeh,000h	; 6861
	defb 000h,0b6h,000h	; 6864
	defb 000h,094h,000h	; 6867
	defb 001h,058h,080h	; 686a
	defb 002h,067h,0c0h	; 686d
	defb 007h,078h,080h	; 6870
	defb 002h,010h,000h	; 6873
	defb 000h,000h,000h	; 6876
	defb 000h,078h,000h	; 6879
	defb 000h,070h,000h	; 687c
	defb 000h,078h,000h	; 687f
	defb 000h,030h,000h	; 6882
	defb 000h,064h,000h	; 6885
	defb 005h,082h,000h	; 6888
	defb 00eh,001h,000h	; 688b
	defb 018h,003h,000h	; 688e
	defb 00ch,001h,030h	; 6891
	defb 007h,001h,0f0h	; 6894
	defb 003h,001h,0c0h	; 6897
	defb 000h,001h,080h	; 689a
	defb 000h,000h,000h	; 689d
	defb 000h,000h,000h	; 68a0
	defb 000h,01ch,000h	; 68a3
	defb 000h,03eh,000h	; 68a6
	defb 000h,03eh,000h	; 68a9
	defb 000h,07eh,000h	; 68ac
	defb 000h,07eh,000h	; 68af
	defb 000h,07eh,000h	; 68b2
	defb 000h,07eh,000h	; 68b5
	defb 000h,0ffh,000h	; 68b8
	defb 001h,0ffh,000h	; 68bb
	defb 001h,0ffh,000h	; 68be
	defb 001h,0ffh,000h	; 68c1
	defb 001h,0ffh,000h	; 68c4
	defb 003h,0ffh,0c0h	; 68c7
	defb 007h,0ffh,0e0h	; 68ca
	defb 00fh,0ffh,0e0h	; 68cd
	defb 00fh,0ffh,0e0h	; 68d0
	defb 00fh,0fdh,0c0h	; 68d3
	defb 007h,0fch,000h	; 68d6
	defb 000h,0fch,000h	; 68d9
	defb 000h,0fch,000h	; 68dc
	defb 000h,0fch,000h	; 68df
	defb 000h,0feh,000h	; 68e2
	defb 00fh,0ffh,000h	; 68e5
	defb 01fh,0ffh,080h	; 68e8
	defb 03fh,0c7h,080h	; 68eb
	defb 03fh,007h,0f8h	; 68ee
	defb 03fh,087h,0f8h	; 68f1
	defb 01fh,083h,0f8h	; 68f4
	defb 00fh,083h,0f8h	; 68f7
	defb 003h,083h,0e0h	; 68fa
	defb 000h,003h,0c0h	; 68fd
	defb 000h,000h,000h	; 6900
	defb 000h,000h,000h	; 6903
	defb 000h,008h,000h	; 6906
	defb 000h,01ch,000h	; 6909
	defb 000h,01ch,000h	; 690c
	defb 000h,030h,000h	; 690f
	defb 000h,02ch,000h	; 6912
	defb 000h,02ch,000h	; 6915
	defb 000h,004h,000h	; 6918
	defb 000h,072h,000h	; 691b
	defb 000h,09ah,000h	; 691e
	defb 000h,06eh,000h	; 6921
	defb 000h,06eh,000h	; 6924
	defb 000h,05ch,000h	; 6927
	defb 000h,05ch,000h	; 692a
	defb 000h,0a8h,000h	; 692d
	defb 000h,054h,000h	; 6930
	defb 000h,00eh,000h	; 6933
	defb 000h,004h,000h	; 6936
	defb 000h,078h,000h	; 6939
	defb 000h,078h,000h	; 693c
	defb 000h,078h,000h	; 693f
	defb 000h,030h,000h	; 6942
	defb 001h,0e0h,000h	; 6945
	defb 00fh,00ch,000h	; 6948
	defb 00ch,000h,000h	; 694b
	defb 006h,00ch,000h	; 694e
	defb 003h,018h,000h	; 6951
	defb 001h,018h,000h	; 6954
	defb 000h,013h,000h	; 6957
	defb 000h,03fh,080h	; 695a
	defb 000h,000h,000h	; 695d
	defb 000h,000h,000h	; 6960
	defb 000h,01ch,000h	; 6963
	defb 000h,03eh,000h	; 6966
	defb 000h,03eh,000h	; 6969
	defb 000h,07eh,000h	; 696c
	defb 000h,07eh,000h	; 696f
	defb 000h,07eh,000h	; 6972
	defb 000h,07eh,000h	; 6975
	defb 000h,0ffh,000h	; 6978
	defb 001h,0ffh,000h	; 697b
	defb 001h,0ffh,000h	; 697e
	defb 001h,0ffh,000h	; 6981
	defb 000h,0ffh,000h	; 6984
	defb 000h,0ffh,000h	; 6987
	defb 001h,0feh,000h	; 698a
	defb 001h,0feh,000h	; 698d
	defb 001h,0ffh,000h	; 6990
	defb 000h,0ffh,000h	; 6993
	defb 000h,0ffh,000h	; 6996
	defb 000h,0feh,000h	; 6999
	defb 000h,0fch,000h	; 699c
	defb 000h,0fch,000h	; 699f
	defb 003h,0fch,000h	; 69a2
	defb 01fh,0feh,000h	; 69a5
	defb 01fh,0feh,000h	; 69a8
	defb 01fh,09eh,000h	; 69ab
	defb 01fh,0beh,000h	; 69ae
	defb 00fh,0beh,000h	; 69b1
	defb 007h,0bfh,080h	; 69b4
	defb 003h,0ffh,0c0h	; 69b7
	defb 000h,07fh,0c0h	; 69ba
	defb 000h,07fh,0c0h	; 69bd
	defb 000h,000h,000h	; 69c0
	defb 000h,008h,000h	; 69c3
	defb 000h,01ch,000h	; 69c6
	defb 000h,01ch,000h	; 69c9
	defb 000h,030h,000h	; 69cc
	defb 000h,02ch,000h	; 69cf
	defb 000h,02ch,000h	; 69d2
	defb 000h,004h,000h	; 69d5
	defb 000h,072h,000h	; 69d8
	defb 000h,09ah,000h	; 69db
	defb 000h,06eh,000h	; 69de
	defb 000h,06eh,000h	; 69e1
	defb 000h,09ch,000h	; 69e4
	defb 001h,03ch,000h	; 69e7
	defb 001h,05ch,000h	; 69ea
	defb 000h,0eah,000h	; 69ed
	defb 000h,057h,000h	; 69f0
	defb 000h,002h,000h	; 69f3
	defb 000h,078h,000h	; 69f6
	defb 000h,078h,000h	; 69f9
	defb 000h,078h,000h	; 69fc
	defb 000h,03ch,000h	; 69ff
	defb 000h,018h,000h	; 6a02
	defb 000h,088h,000h	; 6a05
	defb 001h,0cch,000h	; 6a08
	defb 001h,0bch,000h	; 6a0b
	defb 001h,080h,000h	; 6a0e
	defb 003h,000h,000h	; 6a11
	defb 002h,060h,000h	; 6a14
	defb 000h,04ch,000h	; 6a17
	defb 000h,0feh,000h	; 6a1a
	defb 000h,000h,000h	; 6a1d
	defb 000h,01ch,000h	; 6a20
	defb 000h,03eh,000h	; 6a23
	defb 000h,03eh,000h	; 6a26
	defb 000h,07eh,000h	; 6a29
	defb 000h,07eh,000h	; 6a2c
	defb 000h,07eh,000h	; 6a2f
	defb 000h,07eh,000h	; 6a32
	defb 000h,0ffh,000h	; 6a35
	defb 001h,0ffh,000h	; 6a38
	defb 001h,0ffh,000h	; 6a3b
	defb 001h,0ffh,000h	; 6a3e
	defb 001h,0ffh,000h	; 6a41
	defb 003h,0ffh,000h	; 6a44
	defb 003h,0feh,000h	; 6a47
	defb 003h,0ffh,000h	; 6a4a
	defb 003h,0ffh,080h	; 6a4d
	defb 001h,0ffh,080h	; 6a50
	defb 000h,0ffh,080h	; 6a53
	defb 000h,0ffh,000h	; 6a56
	defb 000h,0fch,000h	; 6a59
	defb 000h,0feh,000h	; 6a5c
	defb 000h,0feh,000h	; 6a5f
	defb 001h,0feh,000h	; 6a62
	defb 003h,0feh,000h	; 6a65
	defb 003h,0feh,000h	; 6a68
	defb 003h,0feh,000h	; 6a6b
	defb 007h,0feh,000h	; 6a6e
	defb 007h,0f0h,000h	; 6a71
	defb 007h,0feh,000h	; 6a74
	defb 007h,0ffh,000h	; 6a77
	defb 001h,0ffh,000h	; 6a7a
	defb 001h,0ffh,000h	; 6a7d
	defb 000h,000h,000h	; 6a80
	defb 000h,008h,000h	; 6a83
	defb 000h,01ch,000h	; 6a86
	defb 000h,01ch,000h	; 6a89
	defb 000h,030h,000h	; 6a8c
	defb 000h,02ch,000h	; 6a8f
	defb 000h,02ch,000h	; 6a92
	defb 000h,004h,000h	; 6a95
	defb 000h,072h,000h	; 6a98
	defb 000h,09ah,000h	; 6a9b
	defb 000h,06eh,000h	; 6a9e
	defb 000h,0eeh,000h	; 6aa1
	defb 001h,09ch,000h	; 6aa4
	defb 001h,07ch,000h	; 6aa7
	defb 002h,07ch,000h	; 6aaa
	defb 002h,07ah,080h	; 6aad
	defb 002h,011h,0c0h	; 6ab0
	defb 002h,000h,080h	; 6ab3
	defb 007h,078h,000h	; 6ab6
	defb 002h,078h,000h	; 6ab9
	defb 000h,01ch,000h	; 6abc
	defb 000h,00eh,000h	; 6abf
	defb 000h,062h,000h	; 6ac2
	defb 000h,061h,000h	; 6ac5
	defb 000h,043h,000h	; 6ac8
	defb 000h,082h,000h	; 6acb
	defb 000h,0c2h,0c0h	; 6ace
	defb 001h,087h,0e0h	; 6ad1
	defb 003h,000h,000h	; 6ad4
	defb 006h,0c0h,000h	; 6ad7
	defb 007h,0e0h,000h	; 6ada
	defb 000h,000h,000h	; 6add
	defb 000h,01ch,000h	; 6ae0
	defb 000h,03eh,000h	; 6ae3
	defb 000h,03eh,000h	; 6ae6
	defb 000h,07eh,000h	; 6ae9
	defb 000h,07eh,000h	; 6aec
	defb 000h,07eh,000h	; 6aef
	defb 000h,07eh,000h	; 6af2
	defb 000h,0ffh,000h	; 6af5
	defb 001h,0ffh,000h	; 6af8
	defb 001h,0ffh,000h	; 6afb
	defb 001h,0ffh,000h	; 6afe
	defb 003h,0ffh,000h	; 6b01
	defb 003h,0ffh,000h	; 6b04
	defb 007h,0feh,000h	; 6b07
	defb 007h,0ffh,0c0h	; 6b0a
	defb 007h,0ffh,0e0h	; 6b0d
	defb 007h,0ffh,0e0h	; 6b10
	defb 00fh,0ffh,0e0h	; 6b13
	defb 00fh,0ffh,0c0h	; 6b16
	defb 00fh,0feh,000h	; 6b19
	defb 007h,0ffh,000h	; 6b1c
	defb 000h,0ffh,000h	; 6b1f
	defb 000h,0ffh,080h	; 6b22
	defb 000h,0f7h,080h	; 6b25
	defb 001h,0f7h,080h	; 6b28
	defb 001h,0e7h,0e0h	; 6b2b
	defb 003h,0efh,0f0h	; 6b2e
	defb 007h,0efh,0f0h	; 6b31
	defb 00fh,0efh,0f0h	; 6b34
	defb 00fh,0f0h,000h	; 6b37
	defb 00fh,0f0h,000h	; 6b3a
	defb 00fh,0f0h,000h	; 6b3d
	defb 000h,000h,000h	; 6b40
	defb 000h,000h,000h	; 6b43
	defb 000h,008h,000h	; 6b46
	defb 000h,01ch,000h	; 6b49
	defb 000h,01ch,000h	; 6b4c
	defb 000h,030h,000h	; 6b4f
	defb 000h,02ch,000h	; 6b52
	defb 000h,02ch,000h	; 6b55
	defb 000h,004h,000h	; 6b58
	defb 000h,072h,000h	; 6b5b
	defb 000h,09ah,000h	; 6b5e
	defb 000h,06eh,000h	; 6b61
	defb 000h,0eeh,000h	; 6b64
	defb 001h,01dh,000h	; 6b67
	defb 002h,07dh,000h	; 6b6a
	defb 004h,079h,000h	; 6b6d
	defb 004h,078h,0a0h	; 6b70
	defb 008h,010h,070h	; 6b73
	defb 01ch,000h,020h	; 6b76
	defb 008h,078h,000h	; 6b79
	defb 000h,070h,000h	; 6b7c
	defb 000h,078h,000h	; 6b7f
	defb 000h,01ch,000h	; 6b82
	defb 000h,04ch,000h	; 6b85
	defb 005h,082h,000h	; 6b88
	defb 00eh,001h,000h	; 6b8b
	defb 018h,003h,000h	; 6b8e
	defb 018h,001h,030h	; 6b91
	defb 00ch,001h,0f0h	; 6b94
	defb 007h,001h,0c0h	; 6b97
	defb 003h,001h,080h	; 6b9a
	defb 000h,000h,000h	; 6b9d
	defb 000h,000h,000h	; 6ba0
	defb 000h,01ch,000h	; 6ba3
	defb 000h,03eh,000h	; 6ba6
	defb 000h,03eh,000h	; 6ba9
	defb 000h,07eh,000h	; 6bac
	defb 000h,07eh,000h	; 6baf
	defb 000h,07eh,000h	; 6bb2
	defb 000h,07eh,000h	; 6bb5
	defb 000h,0ffh,000h	; 6bb8
	defb 001h,0ffh,000h	; 6bbb
	defb 001h,0ffh,000h	; 6bbe
	defb 001h,0ffh,000h	; 6bc1
	defb 003h,0ffh,080h	; 6bc4
	defb 007h,0ffh,080h	; 6bc7
	defb 00fh,0ffh,080h	; 6bca
	defb 00fh,0ffh,0f0h	; 6bcd
	defb 01eh,0ffh,0f8h	; 6bd0
	defb 03eh,0fdh,0f8h	; 6bd3
	defb 03eh,0fch,0f8h	; 6bd6
	defb 03eh,0fch,070h	; 6bd9
	defb 01ch,0fch,000h	; 6bdc
	defb 000h,0feh,000h	; 6bdf
	defb 000h,0feh,000h	; 6be2
	defb 00fh,0ffh,000h	; 6be5
	defb 01fh,0ffh,080h	; 6be8
	defb 03fh,0c7h,080h	; 6beb
	defb 03fh,007h,0f8h	; 6bee
	defb 03eh,007h,0f8h	; 6bf1
	defb 03fh,083h,0f8h	; 6bf4
	defb 01fh,083h,0f8h	; 6bf7
	defb 00fh,083h,0e0h	; 6bfa
	defb 007h,083h,0c0h	; 6bfd
	defb 000h,000h,000h	; 6c00
	defb 000h,000h,000h	; 6c03
	defb 000h,008h,000h	; 6c06
	defb 000h,01ch,000h	; 6c09
	defb 000h,01ch,000h	; 6c0c
	defb 000h,030h,000h	; 6c0f
	defb 000h,02ch,000h	; 6c12
	defb 000h,02ch,000h	; 6c15
	defb 000h,004h,000h	; 6c18
	defb 000h,072h,000h	; 6c1b
	defb 000h,09ah,000h	; 6c1e
	defb 000h,06eh,000h	; 6c21
	defb 000h,06eh,000h	; 6c24
	defb 000h,09ch,000h	; 6c27
	defb 001h,03ch,000h	; 6c2a
	defb 001h,05ch,000h	; 6c2d
	defb 000h,0eah,000h	; 6c30
	defb 000h,057h,000h	; 6c33
	defb 000h,002h,000h	; 6c36
	defb 000h,078h,000h	; 6c39
	defb 000h,078h,000h	; 6c3c
	defb 000h,078h,000h	; 6c3f
	defb 000h,030h,000h	; 6c42
	defb 000h,098h,000h	; 6c45
	defb 00fh,00ch,000h	; 6c48
	defb 00ch,000h,000h	; 6c4b
	defb 006h,00ch,000h	; 6c4e
	defb 003h,018h,000h	; 6c51
	defb 001h,018h,000h	; 6c54
	defb 000h,013h,000h	; 6c57
	defb 000h,03fh,080h	; 6c5a
	defb 000h,000h,000h	; 6c5d
	defb 000h,000h,000h	; 6c60
	defb 000h,01ch,000h	; 6c63
	defb 000h,03eh,000h	; 6c66
	defb 000h,03eh,000h	; 6c69
	defb 000h,07eh,000h	; 6c6c
	defb 000h,07eh,000h	; 6c6f
	defb 000h,07eh,000h	; 6c72
	defb 000h,07eh,000h	; 6c75
	defb 000h,0ffh,000h	; 6c78
	defb 001h,0ffh,000h	; 6c7b
	defb 001h,0ffh,000h	; 6c7e
	defb 001h,0ffh,000h	; 6c81
	defb 001h,0ffh,000h	; 6c84
	defb 003h,0ffh,000h	; 6c87
	defb 003h,0feh,000h	; 6c8a
	defb 003h,0ffh,000h	; 6c8d
	defb 003h,0ffh,080h	; 6c90
	defb 001h,0ffh,080h	; 6c93
	defb 000h,0ffh,080h	; 6c96
	defb 000h,0ffh,000h	; 6c99
	defb 000h,0fch,000h	; 6c9c
	defb 000h,0fch,000h	; 6c9f
	defb 001h,0fch,000h	; 6ca2
	defb 01fh,0feh,000h	; 6ca5
	defb 01fh,0feh,000h	; 6ca8
	defb 01fh,09eh,000h	; 6cab
	defb 01fh,0beh,000h	; 6cae
	defb 00fh,0beh,000h	; 6cb1
	defb 007h,0bfh,080h	; 6cb4
	defb 003h,0ffh,0c0h	; 6cb7
	defb 000h,07fh,0c0h	; 6cba
	defb 000h,07fh,0c0h	; 6cbd

; ----------------------------------------------------------------------
; DATOS d_heroe_de_pie: De pie
;   0x6cc0..0x6d80  (192 bytes)
DATA_d_heroe_de_pie:
	defb 000h,000h,000h	; 6cc0
	defb 000h,000h,000h	; 6cc3
	defb 000h,004h,000h	; 6cc6
	defb 000h,00eh,000h	; 6cc9
	defb 000h,00eh,000h	; 6ccc
	defb 000h,018h,000h	; 6ccf
	defb 000h,016h,000h	; 6cd2
	defb 000h,016h,000h	; 6cd5
	defb 000h,002h,000h	; 6cd8
	defb 000h,039h,000h	; 6cdb
	defb 000h,04dh,000h	; 6cde
	defb 000h,037h,000h	; 6ce1
	defb 000h,037h,000h	; 6ce4
	defb 000h,04eh,000h	; 6ce7
	defb 000h,09eh,000h	; 6cea
	defb 000h,0aeh,000h	; 6ced
	defb 000h,074h,000h	; 6cf0
	defb 000h,02ah,000h	; 6cf3
	defb 000h,007h,000h	; 6cf6
	defb 000h,03ah,000h	; 6cf9
	defb 000h,01ah,000h	; 6cfc
	defb 000h,01ah,000h	; 6cff
	defb 000h,01ah,000h	; 6d02
	defb 000h,034h,000h	; 6d05
	defb 000h,014h,000h	; 6d08
	defb 000h,010h,000h	; 6d0b
	defb 000h,004h,000h	; 6d0e
	defb 000h,034h,000h	; 6d11
	defb 000h,034h,000h	; 6d14
	defb 000h,033h,040h	; 6d17
	defb 000h,07fh,0a0h	; 6d1a
	defb 000h,000h,000h	; 6d1d
	defb 000h,000h,000h	; 6d20
	defb 000h,00eh,000h	; 6d23
	defb 000h,01fh,000h	; 6d26
	defb 000h,01fh,000h	; 6d29
	defb 000h,03fh,000h	; 6d2c
	defb 000h,03fh,000h	; 6d2f
	defb 000h,03fh,000h	; 6d32
	defb 000h,03fh,000h	; 6d35
	defb 000h,07fh,080h	; 6d38
	defb 000h,0ffh,080h	; 6d3b
	defb 000h,0ffh,080h	; 6d3e
	defb 000h,0ffh,080h	; 6d41
	defb 000h,0ffh,080h	; 6d44
	defb 001h,0ffh,080h	; 6d47
	defb 001h,0ffh,000h	; 6d4a
	defb 001h,0ffh,000h	; 6d4d
	defb 001h,0ffh,000h	; 6d50
	defb 000h,0ffh,080h	; 6d53
	defb 000h,07fh,080h	; 6d56
	defb 000h,07fh,080h	; 6d59
	defb 000h,07fh,000h	; 6d5c
	defb 000h,03fh,000h	; 6d5f
	defb 000h,07fh,000h	; 6d62
	defb 000h,07fh,000h	; 6d65
	defb 000h,07eh,000h	; 6d68
	defb 000h,03eh,000h	; 6d6b
	defb 000h,07eh,000h	; 6d6e
	defb 000h,07eh,000h	; 6d71
	defb 000h,07fh,0e0h	; 6d74
	defb 000h,0ffh,0f0h	; 6d77
	defb 000h,0ffh,0f0h	; 6d7a
	defb 000h,0ffh,0f0h	; 6d7d

; ----------------------------------------------------------------------
; DATOS d_heroe_patada: La patada, 32x32
;   0x6d80..0x6e80  (256 bytes)
DATA_d_heroe_patada:
	defb 000h,000h,000h,000h	; 6d80
	defb 000h,000h,000h,000h	; 6d84
	defb 000h,000h,000h,000h	; 6d88
	defb 000h,000h,000h,000h	; 6d8c
	defb 000h,000h,000h,000h	; 6d90
	defb 010h,000h,000h,000h	; 6d94
	defb 038h,000h,000h,000h	; 6d98
	defb 038h,000h,000h,000h	; 6d9c
	defb 061h,081h,000h,078h	; 6da0
	defb 059h,0f3h,080h,0fch	; 6da4
	defb 05ah,08dh,007h,0d8h	; 6da8
	defb 00bh,000h,07bh,000h	; 6dac
	defb 025h,0c1h,0c0h,000h	; 6db0
	defb 03fh,0efh,000h,000h	; 6db4
	defb 04fh,0ceh,000h,000h	; 6db8
	defb 067h,09eh,000h,000h	; 6dbc
	defb 061h,0beh,000h,000h	; 6dc0
	defb 030h,03ch,000h,000h	; 6dc4
	defb 01dh,018h,000h,000h	; 6dc8
	defb 003h,098h,000h,000h	; 6dcc
	defb 001h,018h,000h,000h	; 6dd0
	defb 000h,018h,000h,000h	; 6dd4
	defb 000h,018h,000h,000h	; 6dd8
	defb 000h,018h,000h,000h	; 6ddc
	defb 000h,004h,000h,000h	; 6de0
	defb 000h,00ch,000h,000h	; 6de4
	defb 000h,004h,000h,000h	; 6de8
	defb 000h,006h,000h,000h	; 6dec
	defb 000h,003h,000h,000h	; 6df0
	defb 000h,007h,000h,000h	; 6df4
	defb 000h,01eh,000h,000h	; 6df8
	defb 000h,000h,000h,000h	; 6dfc
	defb 000h,000h,000h,000h	; 6e00
	defb 000h,000h,000h,000h	; 6e04
	defb 000h,000h,000h,000h	; 6e08
	defb 000h,000h,000h,000h	; 6e0c
	defb 038h,000h,000h,000h	; 6e10
	defb 07ch,000h,000h,000h	; 6e14
	defb 07ch,000h,000h,000h	; 6e18
	defb 0ffh,0c3h,080h,0fch	; 6e1c
	defb 0ffh,0ffh,0c1h,0feh	; 6e20
	defb 0ffh,0ffh,0cfh,0feh	; 6e24
	defb 0ffh,0ffh,0ffh,0feh	; 6e28
	defb 0ffh,0ffh,0ffh,0fch	; 6e2c
	defb 07fh,0ffh,0ffh,080h	; 6e30
	defb 0ffh,0ffh,0e0h,000h	; 6e34
	defb 0ffh,0ffh,080h,000h	; 6e38
	defb 0ffh,0ffh,000h,000h	; 6e3c
	defb 0ffh,0ffh,000h,000h	; 6e40
	defb 0ffh,0ffh,000h,000h	; 6e44
	defb 07fh,0feh,000h,000h	; 6e48
	defb 03fh,0fch,000h,000h	; 6e4c
	defb 007h,0fch,000h,000h	; 6e50
	defb 003h,0bch,000h,000h	; 6e54
	defb 000h,03ch,000h,000h	; 6e58
	defb 000h,03eh,000h,000h	; 6e5c
	defb 000h,03eh,000h,000h	; 6e60
	defb 000h,01eh,000h,000h	; 6e64
	defb 000h,01fh,000h,000h	; 6e68
	defb 000h,00fh,080h,000h	; 6e6c
	defb 000h,00fh,080h,000h	; 6e70
	defb 000h,03fh,080h,000h	; 6e74
	defb 000h,03fh,080h,000h	; 6e78
	defb 000h,03fh,000h,000h	; 6e7c

; ----------------------------------------------------------------------
; DATOS d_heroe_agachado: Agachado, 24x24
;   0x6e80..0x6f10  (144 bytes)
DATA_d_heroe_agachado:
	defb 000h,000h,000h	; 6e80
	defb 000h,008h,000h	; 6e83
	defb 000h,01ch,000h	; 6e86
	defb 000h,01ch,000h	; 6e89
	defb 000h,030h,000h	; 6e8c
	defb 000h,02ch,000h	; 6e8f
	defb 000h,02ch,000h	; 6e92
	defb 000h,004h,000h	; 6e95
	defb 000h,010h,000h	; 6e98
	defb 000h,06ah,000h	; 6e9b
	defb 000h,0fah,000h	; 6e9e
	defb 000h,0ceh,000h	; 6ea1
	defb 001h,0dah,000h	; 6ea4
	defb 001h,0dch,040h	; 6ea7
	defb 001h,05bh,0e0h	; 6eaa
	defb 001h,040h,040h	; 6ead
	defb 001h,04fh,000h	; 6eb0
	defb 000h,053h,080h	; 6eb3
	defb 001h,058h,0c0h	; 6eb6
	defb 000h,0cch,040h	; 6eb9
	defb 000h,044h,040h	; 6ebc
	defb 002h,05eh,040h	; 6ebf
	defb 004h,0cch,0d8h	; 6ec2
	defb 019h,0a1h,0fch	; 6ec5
	defb 000h,01ch,000h	; 6ec8
	defb 000h,03eh,000h	; 6ecb
	defb 000h,03eh,000h	; 6ece
	defb 000h,07eh,000h	; 6ed1
	defb 000h,07eh,000h	; 6ed4
	defb 000h,07eh,000h	; 6ed7
	defb 000h,07eh,000h	; 6eda
	defb 000h,07eh,000h	; 6edd
	defb 000h,0ffh,000h	; 6ee0
	defb 001h,0ffh,000h	; 6ee3
	defb 001h,0ffh,000h	; 6ee6
	defb 003h,0ffh,000h	; 6ee9
	defb 003h,0ffh,0e0h	; 6eec
	defb 003h,0ffh,0f0h	; 6eef
	defb 003h,0ffh,0f0h	; 6ef2
	defb 003h,0ffh,0f0h	; 6ef5
	defb 003h,0ffh,0e0h	; 6ef8
	defb 003h,0ffh,0e0h	; 6efb
	defb 003h,0ffh,0e0h	; 6efe
	defb 003h,0ffh,0e0h	; 6f01
	defb 007h,0ffh,0e0h	; 6f04
	defb 00fh,0ffh,0fch	; 6f07
	defb 03fh,0ffh,0feh	; 6f0a
	defb 03fh,0ffh,0feh	; 6f0d

; ----------------------------------------------------------------------
; DATOS d_puerta_caida: La puerta en el suelo, 48 lineas de 4 columnas, sin
;   mascara
;   0x6f10..0x6fd0  (192 bytes)
DATA_d_puerta_caida:
	defb 079h,000h,000h,07eh	; 6f10
	defb 0f8h,000h,000h,03eh	; 6f14
	defb 0e8h,000h,000h,017h	; 6f18
	defb 050h,000h,000h,00ah	; 6f1c
	defb 0b0h,000h,000h,005h	; 6f20
	defb 060h,000h,000h,007h	; 6f24
	defb 0c0h,000h,000h,002h	; 6f28
	defb 080h,000h,000h,001h	; 6f2c
	defb 000h,000h,000h,000h	; 6f30
	defb 000h,000h,000h,000h	; 6f34
	defb 000h,000h,000h,000h	; 6f38
	defb 000h,000h,000h,000h	; 6f3c
	defb 000h,000h,000h,000h	; 6f40
	defb 000h,000h,000h,000h	; 6f44
	defb 000h,000h,000h,000h	; 6f48
	defb 000h,000h,000h,000h	; 6f4c
	defb 000h,000h,000h,000h	; 6f50
	defb 000h,000h,000h,000h	; 6f54
	defb 000h,000h,000h,000h	; 6f58
	defb 000h,000h,000h,000h	; 6f5c
	defb 000h,000h,000h,000h	; 6f60
	defb 000h,000h,000h,000h	; 6f64
	defb 000h,000h,000h,000h	; 6f68
	defb 000h,000h,000h,000h	; 6f6c
	defb 000h,000h,000h,000h	; 6f70
	defb 000h,000h,000h,000h	; 6f74
	defb 000h,000h,000h,000h	; 6f78
	defb 000h,000h,000h,000h	; 6f7c
	defb 000h,000h,000h,000h	; 6f80
	defb 000h,000h,000h,000h	; 6f84
	defb 000h,000h,000h,000h	; 6f88
	defb 000h,000h,000h,000h	; 6f8c
	defb 000h,000h,000h,000h	; 6f90
	defb 000h,000h,000h,000h	; 6f94
	defb 000h,000h,000h,000h	; 6f98
	defb 000h,000h,000h,000h	; 6f9c
	defb 000h,000h,000h,000h	; 6fa0
	defb 000h,000h,000h,000h	; 6fa4
	defb 000h,000h,000h,000h	; 6fa8
	defb 000h,000h,000h,000h	; 6fac
	defb 000h,000h,000h,000h	; 6fb0
	defb 000h,000h,000h,000h	; 6fb4
	defb 000h,000h,000h,000h	; 6fb8
	defb 000h,000h,000h,000h	; 6fbc
	defb 000h,000h,000h,000h	; 6fc0
	defb 000h,000h,000h,000h	; 6fc4
	defb 07bh,0deh,0f7h,0b4h	; 6fc8
	defb 0aah,05eh,057h,02ah	; 6fcc

; ----------------------------------------------------------------------
; DATOS vacio_1: Ceros
;   0x6fd0..0x7000  (48 bytes)
DATA_vacio_1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fd0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fe0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ff0  ................

; ----------------------------------------------------------------------
; DATOS casillas_0: Las 256 casillas de 8x8 del mapa
;   0x7000..0x7800  (2048 bytes)
DATA_casillas_0:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7000  ........
	defb 0efh,0afh,000h,0bch,0feh,0deh,0b4h,000h	; 7008  ........
	defb 0efh,0afh,000h,03ch,07eh,05eh,034h,000h	; 7010  ...<~^4.
	defb 000h,000h,000h,080h,001h,0c0h,0e7h,003h	; 7018  ........
	defb 02bh,07dh,0deh,0afh,0f4h,078h,090h,0e0h	; 7020  +}...x..
	defb 0bbh,0d0h,0c0h,000h,000h,000h,000h,000h	; 7028  ........
	defb 0ddh,00bh,003h,000h,000h,000h,000h,000h	; 7030  ........
	defb 0dch,0beh,07bh,0f5h,02fh,01eh,009h,007h	; 7038  ..{./...
	defb 000h,000h,000h,000h,000h,003h,00dh,017h	; 7040  ........
	defb 000h,000h,003h,039h,0dbh,073h,079h,0b3h	; 7048  ...9.sy.
	defb 000h,000h,0c0h,05ch,0dbh,09eh,0deh,05dh	; 7050  ...\...]
	defb 000h,000h,000h,000h,000h,0c0h,0b0h,0e8h	; 7058  ........
	defb 0efh,0afh,000h,0bch,0feh,0deh,0b4h,000h	; 7060  ........
	defb 0f7h,077h,000h,06fh,0ffh,0ffh,06bh,000h	; 7068  .w.o..k.
	defb 087h,0e3h,0d0h,0a0h,053h,0a7h,007h,007h	; 7070  ....S...
	defb 0a0h,04fh,00fh,01fh,09eh,0c5h,0a0h,040h	; 7078  .O.....@
	defb 0c2h,0e3h,0d0h,0e8h,050h,0a3h,047h,00fh	; 7080  ....P.G.
	defb 087h,00fh,01fh,01fh,01fh,08eh,0c5h,040h	; 7088  .......@
	defb 032h,050h,050h,063h,009h,0d5h,094h,009h	; 7090  2PPc....
	defb 000h,001h,003h,000h,008h,019h,023h,026h	; 7098  ......#&
	defb 0a8h,0c0h,018h,014h,08ch,044h,0c0h,018h	; 70a0  .....D..
	defb 015h,003h,018h,028h,031h,022h,003h,018h	; 70a8  ...(1"..
	defb 04ch,00ah,00ah,0c6h,090h,0abh,029h,090h	; 70b0  L.....).
	defb 000h,000h,018h,028h,0b0h,080h,08ch,00eh	; 70b8  ...(....
	defb 000h,000h,000h,000h,000h,006h,02ah,0e6h	; 70c0  ......*.
	defb 000h,000h,000h,000h,000h,060h,054h,067h	; 70c8  .....`Tg
	defb 000h,000h,018h,014h,00dh,001h,031h,070h	; 70d0  ......1p
	defb 000h,080h,0c0h,000h,010h,098h,0c4h,064h	; 70d8  .......d
	defb 000h,000h,000h,000h,080h,040h,0a0h,0e0h	; 70e0  .....@..
	defb 038h,078h,0bah,075h,0b4h,078h,040h,0bch	; 70e8  8x.u.x@.
	defb 05ch,0bch,05ch,0b8h,000h,05ch,0aeh,05ch	; 70f0  \.\..\.\
	defb 001h,053h,0bbh,059h,0aeh,05fh,0aeh,057h	; 70f8  .S.Y._.W
	defb 0dbh,0ffh,0ffh,0dbh,000h,0ffh,049h,0ffh	; 7100  ......I.
	defb 0b8h,0fch,0f8h,0b0h,000h,0f0h,020h,0c0h	; 7108  ...... .
	defb 000h,000h,000h,080h,040h,0f0h,058h,074h	; 7110  ....@.Xt
	defb 000h,000h,000h,080h,060h,0b0h,068h,058h	; 7118  ....`.hX
	defb 028h,018h,038h,0bch,038h,075h,02ch,05eh	; 7120  (.8.8u,^
	defb 038h,038h,03ch,038h,074h,02ch,05eh,03ch	; 7128  88<8t,^<
	defb 001h,000h,007h,00fh,01fh,01fh,00ch,003h	; 7130  ........
	defb 03fh,0ffh,0fch,0f3h,0cfh,03fh,0ffh,0feh	; 7138  ?....?..
	defb 080h,000h,0c0h,0a0h,040h,0a0h,040h,080h	; 7140  ....@.@.
	defb 00fh,01fh,03fh,03eh,03dh,038h,013h,00fh	; 7148  ..?>=8..
	defb 0f5h,0e8h,0d3h,08fh,03fh,0ffh,0ffh,0ffh	; 7150  ....?...
	defb 030h,0e8h,0f4h,0e8h,0d4h,0e8h,0d0h,0a8h	; 7158  0.......
	defb 03fh,07fh,07fh,07fh,07fh,07eh,034h,009h	; 7160  ?....~4.
	defb 0ffh,0fah,0f4h,0e9h,047h,09fh,07fh,0ffh	; 7168  ....G...
	defb 044h,09ch,07ah,0f4h,0fah,0f4h,0eah,054h	; 7170  D.z....T
	defb 007h,01fh,03fh,03fh,03fh,03fh,03fh,01fh	; 7178  ..?????.
	defb 0ffh,0fdh,0feh,0f5h,0e8h,0d3h,08fh,03fh	; 7180  .......?
	defb 0a8h,050h,0c8h,034h,0e8h,0f4h,0e8h,0d0h	; 7188  .P.4....
	defb 004h,003h,007h,007h,007h,003h,001h,000h	; 7190  ........
	defb 0feh,0fdh,0fah,0f5h,0e3h,0cfh,03eh,0fdh	; 7198  ......>.
	defb 0a0h,000h,060h,0f0h,0d0h,060h,080h,000h	; 71a0  ..`..`..
	defb 007h,000h,00fh,007h,000h,007h,00fh,000h	; 71a8  ........
	defb 0ffh,000h,0ffh,0ffh,000h,0ffh,0ffh,000h	; 71b0  ........
	defb 0a0h,000h,050h,0a0h,000h,0a0h,050h,000h	; 71b8  ..P...P.
	defb 03eh,06eh,055h,0ebh,0dfh,0edh,05bh,028h	; 71c0  >nU...[(
	defb 074h,0fah,0d4h,07ah,0b4h,0fah,054h,0a8h	; 71c8  t..z..T.
	defb 039h,0ddh,0abh,07ah,0b5h,05fh,077h,03dh	; 71d0  9..z._w=
	defb 0f8h,0f7h,0bfh,0d6h,0fdh,0d6h,0ebh,007h	; 71d8  ........
	defb 078h,0d4h,07ah,0b4h,07ah,0b4h,0eah,054h	; 71e0  x.z.z..T
	defb 0dfh,0dbh,0efh,0e7h,0dbh,0ffh,0abh,0d5h	; 71e8  ........
	defb 078h,0f4h,0dah,0ach,05ah,0f4h,0aah,054h	; 71f0  x...Z..T
	defb 05ah,0d3h,02ch,06dh,093h,0cch,02bh,073h	; 71f8  Z.,m..+s
	defb 06bh,058h,036h,046h,058h,0dbh,025h,06dh	; 7200  kX6FX.%m
	defb 00fh,007h,003h,000h,000h,000h,000h,000h	; 7208  ........
	defb 0fdh,0fah,0d4h,0a9h,000h,0ffh,018h,024h	; 7210  .......$
	defb 010h,020h,0c0h,000h,000h,000h,000h,000h	; 7218  . ......
	defb 010h,012h,02ah,029h,011h,002h,000h,000h	; 7220  ..*)....
	defb 024h,018h,008h,018h,024h,024h,018h,008h	; 7228  $...$$..
	defb 008h,048h,054h,094h,088h,040h,000h,000h	; 7230  .HT..@..
	defb 038h,03bh,03bh,03bh,03bh,003h,038h,003h	; 7238  8;;;;.8.
	defb 018h,024h,024h,018h,008h,018h,024h,03ch	; 7240  .$$...$<
	defb 01ch,0dch,0dch,0dch,0dch,0c0h,01ch,0c0h	; 7248  ........
	defb 07ch,039h,03bh,03bh,03bh,017h,042h,038h	; 7250  |9;;;.B8
	defb 000h,080h,001h,003h,007h,00eh,00ch,099h	; 7258  ........
	defb 024h,072h,06ah,072h,07ah,03eh,0b5h,07ah	; 7260  $rjrz>.z
	defb 000h,001h,080h,0c0h,0e0h,070h,030h,099h	; 7268  .....p0.
	defb 03eh,09ch,0dch,0dch,0dch,0e8h,042h,01ch	; 7270  >.....B.
	defb 013h,019h,00eh,003h,000h,000h,000h,000h	; 7278  ........
	defb 01bh,0b2h,034h,0e0h,0c0h,000h,000h,000h	; 7280  ..4.....
	defb 042h,038h,034h,000h,018h,000h,000h,000h	; 7288  B84.....
	defb 0d8h,04dh,02ch,007h,003h,000h,000h,000h	; 7290  .M,.....
	defb 0c8h,098h,070h,0c0h,000h,000h,000h,000h	; 7298  ..p.....
	defb 014h,02dh,052h,02ah,055h,021h,000h,001h	; 72a0  .-R*U!..
	defb 000h,000h,000h,000h,000h,000h,002h,082h	; 72a8  ........
	defb 003h,007h,007h,004h,007h,005h,003h,005h	; 72b0  ........
	defb 045h,0a6h,0e5h,022h,0e2h,0a2h,042h,0a2h	; 72b8  E.."..B.
	defb 003h,011h,074h,0f2h,067h,0efh,01fh,05fh	; 72c0  ..t.g.._
	defb 042h,08ah,01ah,06ah,072h,07ah,072h,07ah	; 72c8  B..jrzrz
	defb 0dfh,0dfh,0deh,0dfh,0ceh,0a0h,04dh,0dah	; 72d0  ......M.
	defb 072h,07ah,039h,077h,023h,007h,052h,0f8h	; 72d8  rz9w#.R.
	defb 0dfh,0c0h,00fh,060h,05fh,040h,02ah,00ch	; 72e0  ...`_@*.
	defb 07ah,002h,03ah,002h,07eh,002h,072h,072h	; 72e8  z.:.~.rr
	defb 00ah,000h,00eh,01ch,00ah,000h,006h,006h	; 72f0  ........
	defb 072h,002h,072h,03ah,052h,002h,062h,062h	; 72f8  r.r:R.bb
	defb 006h,006h,006h,00ah,002h,00ch,03eh,07eh	; 7300  ......>~
	defb 062h,062h,062h,052h,042h,032h,07ah,07ah	; 7308  bbbRB2zz
	defb 000h,041h,0d9h,0d5h,0cdh,000h,041h,000h	; 7310  .A....A.
	defb 000h,001h,07dh,079h,075h,000h,001h,000h	; 7318  ..}yu...
	defb 000h,002h,07bh,073h,06bh,000h,002h,000h	; 7320  ..{sk...
	defb 05bh,034h,02fh,037h,03dh,038h,030h,018h	; 7328  [4/7=80.
	defb 075h,0deh,0e7h,0c3h,0e7h,067h,000h,000h	; 7330  u....g..
	defb 0b6h,068h,0f6h,0eeh,0deh,07ch,03ch,01ch	; 7338  .h...|<.
	defb 02dh,03fh,02fh,03fh,03fh,05fh,07fh,05fh	; 7340  -?/??_._
	defb 080h,0e7h,0e3h,0f3h,0f3h,0f3h,0e3h,0e7h	; 7348  ........
	defb 03ch,078h,0fch,0fch,0f8h,0f0h,0f8h,0f0h	; 7350  <x......
	defb 07fh,07fh,07fh,07fh,07fh,077h,07fh,077h	; 7358  .....w.w
	defb 0e7h,0e3h,0edh,0c3h,0e5h,0fbh,0ffh,0fbh	; 7360  ........
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0d8h	; 7368  ........
	defb 07bh,03dh,03ah,03dh,01eh,01dh,010h,020h	; 7370  {=:=... 
	defb 0f7h,0fbh,0f5h,07bh,0f5h,07ah,015h,002h	; 7378  ...{.z..
	defb 0bch,0dch,0ach,0dch,0eeh,0d6h,08ah,002h	; 7380  ........
	defb 05ah,037h,03bh,017h,01bh,01fh,01fh,01fh	; 7388  Z7;.....
	defb 0beh,0ddh,0bdh,0deh,0fdh,0feh,0efh,0ffh	; 7390  ........
	defb 07ah,0fah,0fdh,0fbh,0fdh,0fbh,0f7h,0ffh	; 7398  z.......
	defb 01fh,017h,00fh,037h,03dh,038h,030h,018h	; 73a0  ...7=80.
	defb 0e7h,0c3h,0e7h,0f3h,0e3h,067h,000h,000h	; 73a8  .....g..
	defb 0f6h,06eh,0f6h,0eeh,0deh,07ch,03ch,01ch	; 73b0  .n...|<.
	defb 07eh,03ch,042h,081h,099h,05ah,018h,000h	; 73b8  ~<B..Z..
	defb 018h,010h,008h,018h,018h,010h,008h,018h	; 73c0  ........
	defb 028h,034h,05ah,04ah,02bh,045h,000h,000h	; 73c8  (4ZJ+E..
	defb 000h,000h,000h,000h,000h,000h,000h,003h	; 73d0  ........
	defb 0f1h,0e9h,000h,0f3h,062h,072h,0e9h,0f4h	; 73d8  ....br..
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h	; 73e0  ........
	defb 007h,00fh,01fh,01fh,03fh,03fh,07fh,000h	; 73e8  ....??..
	defb 0fah,0edh,0fah,0fdh,0f7h,0fdh,0ffh,000h	; 73f0  ........
	defb 020h,010h,088h,048h,0a4h,044h,0a2h,000h	; 73f8   ..H.D..
	defb 037h,05dh,02ah,02ah,05dh,022h,07fh,000h	; 7400  7]**]"..
	defb 077h,0ddh,0aah,0aah,0ddh,022h,0ffh,000h	; 7408  w...."..
	defb 062h,0c2h,080h,0a2h,0d2h,020h,0d2h,000h	; 7410  b.... ..
	defb 03fh,03fh,01fh,01fh,00fh,007h,003h,001h	; 7418  ??......
	defb 0ffh,0fbh,0feh,0efh,0fah,0f5h,0eah,054h	; 7420  .......T
	defb 0a4h,044h,088h,048h,090h,020h,040h,080h	; 7428  .D.H. @.
	defb 003h,007h,00fh,006h,030h,069h,071h,060h	; 7430  ....0iq`
	defb 0c0h,0a0h,0d0h,0a0h,00ch,01ah,01ch,00eh	; 7438  ........
	defb 0d1h,060h,011h,040h,0efh,0c1h,0e0h,0d1h	; 7440  .`.@....
	defb 00dh,006h,008h,002h,057h,006h,00fh,00eh	; 7448  ....W...
	defb 0a0h,0d1h,0a1h,001h,074h,0fah,0f4h,078h	; 7450  ....t..x
	defb 00dh,00eh,005h,000h,07ah,0fdh,0fah,07ch	; 7458  ....z..|
	defb 003h,00fh,016h,030h,068h,050h,0e0h,040h	; 7460  ...0hP.@
	defb 0c0h,060h,088h,03ch,016h,08eh,089h,005h	; 7468  .`.<....
	defb 0a0h,0c0h,0e0h,0c0h,02ah,0c0h,0a0h,0c0h	; 7470  ....*...
	defb 083h,085h,002h,001h,0d5h,083h,005h,083h	; 7478  ........
	defb 0a0h,040h,0e0h,0c0h,0a0h,0d5h,07ah,077h	; 7480  .@....zw
	defb 005h,081h,086h,083h,005h,053h,0afh,0e6h	; 7488  .....S..
	defb 0c0h,0c0h,081h,046h,0ffh,0ffh,0d5h,0d5h	; 7490  ...F....
	defb 003h,003h,081h,062h,0ffh,0ffh,0abh,0abh	; 7498  ...b....
	defb 0d5h,095h,055h,095h,055h,0d7h,0dfh,0ffh	; 74a0  ..U.U...
	defb 0abh,0a9h,0aah,0a9h,0aah,0ebh,0fbh,0ffh	; 74a8  ........
	defb 0d0h,0d0h,0d0h,0d0h,0ffh,0d0h,0d0h,0d0h	; 74b0  ........
	defb 00bh,00bh,00bh,00bh,0ffh,00bh,00bh,00bh	; 74b8  ........
	defb 000h,0ffh,000h,0e0h,060h,020h,000h,000h	; 74c0  ....` ..
	defb 000h,0ffh,000h,018h,018h,018h,000h,000h	; 74c8  ........
	defb 000h,0ffh,000h,007h,006h,004h,000h,000h	; 74d0  ........
	defb 0ffh,0ffh,000h,03fh,01fh,01fh,00ch,00eh	; 74d8  ...?....
	defb 0ffh,0ffh,000h,0ffh,0f0h,000h,000h,000h	; 74e0  ........
	defb 0ffh,0ffh,000h,0ffh,000h,000h,000h,000h	; 74e8  ........
	defb 0ffh,0ffh,000h,0ffh,00fh,000h,000h,000h	; 74f0  ........
	defb 0fdh,0fah,000h,0f4h,0f8h,0f8h,060h,070h	; 74f8  ......`p
	defb 00ch,00eh,00ch,01fh,00ch,00eh,00ch,00eh	; 7500  ........
	defb 000h,000h,000h,0ffh,000h,000h,000h,000h	; 7508  ........
	defb 060h,070h,060h,0f8h,060h,070h,060h,070h	; 7510  `p`.`p`p
	defb 000h,000h,000h,000h,018h,038h,03dh,00bh	; 7518  .....8=.
	defb 000h,000h,000h,000h,000h,080h,0c0h,000h	; 7520  ........
	defb 000h,000h,000h,000h,000h,001h,003h,000h	; 7528  ........
	defb 000h,000h,000h,000h,018h,01ch,0bch,0d0h	; 7530  ........
	defb 006h,00dh,004h,000h,000h,000h,000h,000h	; 7538  ........
	defb 0c0h,0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7540  ........
	defb 003h,00eh,0fdh,0fah,0fdh,0fah,0fdh,0fah	; 7548  ........
	defb 060h,0b0h,020h,000h,000h,000h,000h,000h	; 7550  `. .....
	defb 0ffh,0ffh,07fh,03fh,03fh,01fh,067h,0e0h	; 7558  ...??.g.
	defb 0f5h,0eah,0f4h,0eah,0d4h,0a8h,056h,087h	; 7560  ......V.
	defb 0c0h,000h,000h,000h,000h,000h,000h,000h	; 7568  ........
	defb 003h,000h,000h,000h,000h,000h,000h,000h	; 7570  ........
	defb 0c0h,0f8h,0ffh,0ffh,0feh,0feh,0e0h,0e8h	; 7578  ........
	defb 003h,01eh,0fdh,0feh,07dh,07eh,005h,016h	; 7580  ....}~..
	defb 0feh,0feh,07eh,07eh,03fh,01fh,067h,0e0h	; 7588  ..~~?.g.
	defb 07dh,07ah,07ch,06ah,0f4h,0a8h,056h,007h	; 7590  }z|j..V.
	defb 002h,001h,001h,002h,004h,004h,003h,001h	; 7598  ........
	defb 000h,080h,040h,040h,080h,080h,040h,000h	; 75a0  ..@@..@.
	defb 006h,003h,006h,007h,00eh,09fh,0dfh,05fh	; 75a8  ......._
	defb 060h,040h,020h,020h,090h,049h,08bh,04ah	; 75b0  `@  .I.J
	defb 01fh,01fh,00fh,00fh,000h,007h,000h,001h	; 75b8  ........
	defb 0a8h,0c8h,090h,050h,000h,0e0h,000h,080h	; 75c0  ...P....
	defb 007h,01fh,00fh,077h,074h,0fbh,0f7h,000h	; 75c8  ...wt...
	defb 060h,070h,034h,056h,066h,06fh,06fh,000h	; 75d0  `p4Vfoo.
	defb 0fbh,0fbh,0fbh,077h,073h,02ch,01fh,007h	; 75d8  ...ws,..
	defb 077h,077h,06fh,010h,076h,078h,078h,060h	; 75e0  wwo.vxx`
	defb 000h,006h,00eh,036h,03ah,066h,05eh,000h	; 75e8  ...6:f^.
	defb 080h,0e0h,0f8h,034h,0cch,0deh,0eeh,000h	; 75f0  ...4....
	defb 000h,000h,000h,002h,002h,004h,006h,000h	; 75f8  ........
	defb 0eeh,0f6h,03ah,0d0h,0eeh,0eeh,0eeh,000h	; 7600  ..:.....
	defb 0eeh,0eeh,0eeh,0d6h,03ah,0fah,0fah,000h	; 7608  ....:...
	defb 000h,080h,080h,0c0h,040h,0a0h,0a0h,000h	; 7610  ....@...
	defb 00eh,00eh,016h,018h,016h,016h,03ah,000h	; 7618  ......:.
	defb 0eeh,0eeh,0dch,02ch,0f2h,0f6h,0f6h,000h	; 7620  ...,....
	defb 0efh,0efh,0f6h,030h,0cbh,0fbh,0fbh,000h	; 7628  ...0....
	defb 0f0h,0f0h,0c0h,0b8h,0b8h,078h,0fch,000h	; 7630  .....x..
	defb 036h,036h,076h,06eh,012h,07ch,07eh,000h	; 7638  66vn.|~.
	defb 0ech,0ech,0eeh,0d6h,0d8h,0deh,0beh,000h	; 7640  ........
	defb 007h,00dh,002h,007h,003h,000h,000h,000h	; 7648  ........
	defb 080h,0c0h,0f0h,03ch,08fh,007h,005h,01dh	; 7650  ...<....
	defb 000h,000h,000h,000h,000h,09ch,0bch,0fch	; 7658  ........
	defb 000h,000h,000h,000h,001h,001h,003h,003h	; 7660  ........
	defb 03bh,05bh,0bbh,0ffh,07dh,0d6h,0d0h,0e0h	; 7668  ;[..}...
	defb 0f8h,040h,0c0h,0c0h,060h,060h,0c0h,0c0h	; 7670  .@..``..
	defb 003h,001h,000h,000h,000h,000h,000h,000h	; 7678  ........
	defb 070h,0b8h,0dch,02eh,01fh,00eh,006h,037h	; 7680  p......7
	defb 0c0h,0c0h,0c0h,080h,080h,080h,080h,000h	; 7688  ........
	defb 000h,000h,001h,003h,003h,003h,001h,003h	; 7690  ........
	defb 06eh,0eeh,0eeh,08ch,00ch,008h,01ch,01fh	; 7698  n.......
	defb 007h,005h,007h,008h,00ah,015h,02ah,035h	; 76a0  ......*5
	defb 0ffh,040h,0ffh,000h,0ffh,0ffh,0ffh,0ffh	; 76a8  .@......
	defb 080h,080h,080h,040h,0e0h,0e0h,0f0h,0f0h	; 76b0  ...@....
	defb 000h,004h,01bh,007h,01fh,02bh,015h,062h	; 76b8  .....+.b
	defb 040h,0c8h,00ch,0c6h,070h,0e3h,07eh,0ech	; 76c0  @...p.~.
	defb 000h,002h,00eh,01dh,03eh,03ch,078h,070h	; 76c8  ....><xp
	defb 000h,0eah,0ffh,07fh,000h,000h,039h,06eh	; 76d0  ......9n
	defb 000h,0a0h,058h,0fch,008h,010h,000h,0a0h	; 76d8  ..X.....
	defb 000h,000h,000h,000h,000h,000h,00ch,01eh	; 76e0  ........
	defb 003h,004h,008h,00fh,001h,005h,008h,010h	; 76e8  ........
	defb 000h,040h,0e0h,080h,000h,000h,020h,070h	; 76f0  .@.... p
	defb 07eh,024h,018h,018h,02ch,024h,04ah,085h	; 76f8  ~$..,$J.
	defb 055h,02ah,041h,094h,060h,025h,090h,02ah	; 7700  U*A.`%.*
	defb 0d0h,0ach,045h,0abh,014h,02ah,044h,0aah	; 7708  ..E..*D.
	defb 020h,05dh,07dh,07bh,045h,06bh,075h,02bh	; 7710   ]}{Eku+
	defb 0ffh,000h,001h,002h,002h,007h,003h,055h	; 7718  .......U
	defb 0ffh,001h,000h,081h,080h,0c1h,082h,055h	; 7720  .......U
	defb 02ah,02fh,0b5h,09ch,071h,0b2h,0e6h,0c9h	; 7728  */..q...
	defb 05ch,0a2h,05dh,0aah,055h,0e2h,057h,0aah	; 7730  \.].U.W.
	defb 0b2h,0c8h,010h,078h,0eeh,0d7h,07ch,0abh	; 7738  ...x..|.
	defb 0ffh,0ffh,08bh,085h,08bh,07eh,07eh,07eh	; 7740  .....~~~
	defb 083h,001h,06dh,06dh,011h,093h,083h,0d7h	; 7748  ..mm....
	defb 054h,08ch,0f1h,04eh,098h,094h,00ch,000h	; 7750  T..N....
	defb 044h,084h,0d8h,024h,059h,022h,03dh,0c1h	; 7758  D..$Y"=.
	defb 010h,028h,027h,01ch,0f0h,05ch,052h,0cch	; 7760  .('..\R.
	defb 038h,050h,057h,0a8h,078h,016h,00bh,00ch	; 7768  8PW.x...
	defb 000h,000h,000h,080h,000h,0c0h,0e0h,000h	; 7770  ........
	defb 000h,000h,000h,000h,001h,000h,007h,003h	; 7778  ........
	defb 000h,07fh,000h,0ffh,0ffh,000h,07fh,000h	; 7780  ........
	defb 000h,0fah,000h,0fdh,0fdh,000h,0fah,000h	; 7788  ........
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7790  ????????
	defb 0e8h,0f4h,0e8h,0f4h,0e8h,0f4h,0e8h,0f4h	; 7798  ........
	defb 01fh,000h,03fh,03fh,03fh,000h,01fh,000h	; 77a0  ..???...
	defb 0e8h,000h,0f4h,0f4h,0f4h,000h,0e8h,000h	; 77a8  ........
	defb 00fh,01eh,01fh,01fh,01fh,03fh,03fh,03fh	; 77b0  .....???
	defb 010h,088h,048h,088h,048h,0a4h,044h,0a4h	; 77b8  ..H.H.D.
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 77c0  ????????
	defb 0c4h,0a4h,0c4h,0a4h,0c4h,0a4h,0c4h,0a4h	; 77c8  ........
	defb 03fh,03fh,01fh,01eh,01fh,01eh,00fh,000h	; 77d0  ??......
	defb 044h,0a4h,048h,088h,048h,088h,050h,000h	; 77d8  D.H.H.P.
	defb 00fh,01eh,03fh,07eh,0ffh,0ffh,000h,0ffh	; 77e0  ..?~....
	defb 030h,098h,04ch,0a6h,0d3h,0a3h,000h,0e9h	; 77e8  0.L.....
	defb 000h,000h,000h,000h,000h,007h,00ch,019h	; 77f0  ........
	defb 000h,000h,000h,000h,007h,00ch,019h,01fh	; 77f8  ........

; ----------------------------------------------------------------------
; DATOS casillas_1: 179 casillas mas, las de los atributos con el bit 7. La 44
;   (0x7960) es la llave
;   0x7800..0x7d98  (1432 bytes)
DATA_casillas_1:
	defb 000h,000h,000h,000h,000h,060h,0f0h,090h	; 7800  .....`..
	defb 000h,000h,000h,000h,060h,0f0h,090h,000h	; 7808  ....`...
	defb 01fh,01ch,009h,00fh,00bh,006h,002h,002h	; 7810  ........
	defb 01ch,009h,00fh,00bh,006h,002h,002h,000h	; 7818  ........
	defb 000h,000h,000h,000h,000h,060h,090h,0e0h	; 7820  .....`..
	defb 000h,000h,000h,000h,060h,090h,0e0h,000h	; 7828  ....`...
	defb 000h,040h,040h,040h,040h,040h,040h,040h	; 7830  .@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; 7838  @@@@@@@@
	defb 040h,000h,040h,0e0h,080h,0ech,0cfh,04fh	; 7840  @.@....O
	defb 000h,040h,0e0h,080h,0ech,0cfh,04fh,003h	; 7848  .@....O.
	defb 003h,040h,040h,040h,040h,040h,040h,040h	; 7850  .@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,000h	; 7858  @@@@@@@.
	defb 000h,0e0h,040h,000h,000h,000h,000h,000h	; 7860  ..@.....
	defb 0e0h,040h,000h,000h,000h,000h,000h,000h	; 7868  .@......
	defb 000h,000h,000h,000h,000h,00ch,038h,0f0h	; 7870  ......8.
	defb 000h,000h,000h,000h,001h,003h,00fh,03fh	; 7878  .......?
	defb 003h,00fh,01eh,07fh,0ffh,0fah,0feh,0dch	; 7880  ........
	defb 0e0h,0c0h,080h,080h,000h,000h,000h,000h	; 7888  ........
	defb 000h,001h,006h,024h,03eh,06ah,095h,023h	; 7890  ...$>j.#
	defb 024h,07dh,0feh,0afh,027h,0ffh,0deh,01dh	; 7898  $}..'...
	defb 0f4h,0f8h,058h,070h,050h,078h,028h,070h	; 78a0  ..XpPx(p
	defb 000h,000h,000h,000h,000h,000h,010h,018h	; 78a8  ........
	defb 001h,05bh,0efh,0a3h,0a7h,011h,0d5h,0f2h	; 78b0  .[......
	defb 0f7h,09eh,08bh,0ceh,0fdh,0b6h,06bh,0b5h	; 78b8  ......k.
	defb 0e9h,0beh,0e8h,0b4h,06dh,0f1h,080h,030h	; 78c0  ....m..0
	defb 098h,04ch,00ch,00ch,08eh,017h,019h,00eh	; 78c8  .L......
	defb 0d3h,015h,092h,0b6h,060h,000h,000h,000h	; 78d0  ....`...
	defb 0efh,05ah,0aeh,0d4h,07ch,02eh,019h,034h	; 78d8  .Z..|..4
	defb 055h,0a3h,0d7h,0afh,057h,04fh,05fh,0a6h	; 78e0  U...WO_.
	defb 095h,050h,0b1h,031h,0a1h,023h,0c7h,086h	; 78e8  .P.1.#..
	defb 01dh,02ah,07fh,05fh,0afh,0dfh,0ffh,0ddh	; 78f0  .*._....
	defb 0e2h,060h,0b0h,070h,0a0h,0d0h,0f0h,0f0h	; 78f8  .`.p....
	defb 088h,088h,048h,038h,030h,000h,000h,000h	; 7900  ..H80...
	defb 000h,001h,001h,001h,001h,003h,003h,007h	; 7908  ........
	defb 0bbh,05dh,0ffh,0feh,0afh,097h,0afh,097h	; 7910  .]......
	defb 0a0h,0c0h,0a0h,060h,0a0h,060h,0c0h,0e0h	; 7918  ...`.`..
	defb 007h,00fh,00fh,01eh,01ch,03dh,07ah,0f0h	; 7920  .....=z.
	defb 0bah,05dh,03eh,05fh,0bfh,07fh,0ffh,0f0h	; 7928  .]>_....
	defb 0e0h,050h,0b8h,0d8h,0eeh,0f7h,0ffh,09fh	; 7930  .P......
	defb 000h,000h,000h,000h,000h,0c0h,0f8h,0ffh	; 7938  ........
	defb 000h,000h,000h,000h,000h,000h,010h,018h	; 7940  ........
	defb 000h,000h,000h,000h,000h,000h,002h,006h	; 7948  ........
	defb 098h,04ch,00ch,00ch,08eh,017h,019h,00eh	; 7950  .L......
	defb 086h,04ch,00ch,00ch,08eh,017h,019h,00eh	; 7958  .L......
	defb 000h,006h,009h,0f1h,0a9h,086h,000h,000h	; 7960  ........
	defb 0d6h,0ceh,0deh,09eh,0deh,0ceh,0deh,04eh	; 7968  .......N
	defb 002h,001h,001h,002h,004h,004h,003h,000h	; 7970  ........
	defb 000h,000h,001h,001h,001h,002h,002h,001h	; 7978  ........
	defb 000h,080h,040h,0c0h,080h,080h,000h,000h	; 7980  ..@.....
	defb 000h,000h,000h,080h,040h,040h,040h,080h	; 7988  ....@@@.
	defb 000h,000h,010h,012h,02ah,029h,011h,002h	; 7990  ....*)..
	defb 010h,012h,02ah,029h,011h,002h,000h,000h	; 7998  ..*)....
	defb 000h,000h,008h,048h,054h,094h,088h,040h	; 79a0  ...HT..@
	defb 008h,048h,054h,094h,088h,040h,000h,000h	; 79a8  .HT..@..
	defb 093h,077h,0f3h,077h,0b3h,075h,0f3h,077h	; 79b0  .w.w.u.w
	defb 09eh,0d5h,08ah,0ddh,09eh,05dh,09fh,054h	; 79b8  .....].T
	defb 07bh,056h,02bh,000h,004h,02fh,075h,03eh	; 79c0  {V+../u>
	defb 0dch,0a8h,000h,078h,0fch,0feh,0fch,0fah	; 79c8  ...x....
	defb 0bfh,07dh,03eh,05fh,02ah,017h,00ah,001h	; 79d0  .}>_*...
	defb 0aeh,05eh,0aah,0deh,0eeh,0d6h,0aeh,054h	; 79d8  .^.....T
	defb 079h,0abh,051h,0bbh,079h,0bah,0f9h,02ah	; 79e0  y.Q.y..*
	defb 0deh,09ch,0dah,0cch,0deh,0cch,0deh,0deh	; 79e8  ........
	defb 0e7h,0f7h,0f3h,0f7h,0f3h,0f5h,0f3h,057h	; 79f0  .......W
	defb 09eh,0d5h,08ah,0ddh,09eh,05dh,09fh,054h	; 79f8  .....].T
	defb 075h,07ah,055h,07bh,077h,06bh,075h,02ah	; 7a00  uzU{wku*
	defb 0fdh,0beh,07ch,0fah,054h,0e8h,050h,080h	; 7a08  ..|.T.P.
	defb 007h,009h,011h,00ch,00ah,005h,004h,005h	; 7a10  ........
	defb 000h,00fh,013h,023h,018h,015h,00ah,009h	; 7a18  ...#....
	defb 0c0h,0e0h,0f0h,078h,09ch,00ch,096h,047h	; 7a20  ...x...G
	defb 000h,000h,0c0h,0e0h,0f0h,038h,018h,02ch	; 7a28  .....8.,
	defb 000h,000h,001h,003h,007h,00fh,01eh,03dh	; 7a30  .......=
	defb 000h,000h,000h,000h,000h,000h,001h,007h	; 7a38  ........
	defb 048h,0f8h,0f0h,0d0h,0b0h,050h,0f0h,050h	; 7a40  H....P.P
	defb 000h,000h,012h,03eh,07ch,0f4h,0ech,0d4h	; 7a48  ...>|...
	defb 002h,001h,000h,015h,05ah,0bdh,0efh,0b7h	; 7a50  ....Z...
	defb 004h,003h,000h,015h,05ah,0bdh,0efh,0b7h	; 7a58  ....Z...
	defb 0a3h,053h,043h,019h,0a7h,051h,0a8h,054h	; 7a60  .SC..Q.T
	defb 08eh,047h,0a7h,087h,0b3h,05fh,0a9h,054h	; 7a68  .G..._.T
	defb 080h,0c0h,0c0h,0c0h,0e0h,0e0h,0f0h,070h	; 7a70  .......p
	defb 000h,000h,080h,080h,080h,0c0h,0c0h,0e0h	; 7a78  ........
	defb 000h,000h,003h,00fh,01dh,03eh,06dh,0f2h	; 7a80  .....>m.
	defb 000h,000h,000h,001h,003h,00eh,03fh,0f6h	; 7a88  ......?.
	defb 058h,0e1h,040h,081h,008h,085h,00ch,055h	; 7a90  X.@....U
	defb 01eh,02ch,070h,0a0h,0c0h,084h,042h,086h	; 7a98  .,p...B.
	defb 0f0h,050h,0f0h,0d0h,0f0h,078h,0a8h,078h	; 7aa0  .P...x.x
	defb 0bch,054h,03ch,054h,03ch,074h,03ch,05eh	; 7aa8  .T<T<t<^
	defb 038h,098h,07ch,052h,0bch,01eh,092h,05ch	; 7ab0  8.|R...\
	defb 030h,098h,07ch,052h,0bch,01eh,092h,05ch	; 7ab8  0.|R...\
	defb 001h,003h,007h,007h,007h,007h,00fh,00fh	; 7ac0  ........
	defb 001h,003h,007h,007h,007h,007h,00fh,00fh	; 7ac8  ........
	defb 0a8h,0ddh,03eh,097h,02ah,0b5h,02ah,0a5h	; 7ad0  ..>.*.*.
	defb 0e8h,0ddh,03eh,097h,02ah,0b5h,02ah,0a5h	; 7ad8  ..>.*.*.
	defb 0bbh,055h,0aah,0f5h,0afh,075h,0ebh,077h	; 7ae0  .U...u.w
	defb 0bbh,055h,0aah,0f5h,0afh,075h,0ebh,077h	; 7ae8  .U...u.w
	defb 0f8h,078h,0a8h,054h,0ech,074h,08eh,0c0h	; 7af0  .x.T.t..
	defb 0bah,0feh,0beh,056h,0aah,0f6h,0bah,0c7h	; 7af8  ...V....
	defb 000h,000h,000h,000h,000h,002h,005h,00bh	; 7b00  ........
	defb 005h,00eh,011h,00ch,032h,025h,019h,024h	; 7b08  ....2%.$
	defb 055h,0c3h,038h,0b7h,0d6h,046h,080h,080h	; 7b10  U.8..F..
	defb 0e9h,074h,0bah,07dh,0aah,0ddh,096h,06dh	; 7b18  .t.}...m
	defb 05bh,021h,05ah,065h,039h,02eh,016h,00bh	; 7b20  [!Ze9...
	defb 000h,080h,000h,0c0h,040h,0f8h,094h,07eh	; 7b28  ....@..~
	defb 00eh,037h,027h,017h,013h,00bh,01bh,001h	; 7b30  .7'.....
	defb 0dfh,06fh,089h,046h,0a7h,0c3h,0abh,0d1h	; 7b38  .o.F....
	defb 00dh,00eh,00fh,01dh,01eh,01fh,01bh,01ch	; 7b40  ........
	defb 0dah,055h,09bh,015h,02bh,02bh,025h,033h	; 7b48  .U..++%3
	defb 0eah,05dh,0bah,0deh,0ach,07ch,0bch,0f8h	; 7b50  .]...|..
	defb 0c0h,080h,000h,000h,000h,000h,000h,000h	; 7b58  ........
	defb 005h,002h,001h,000h,000h,000h,000h,000h	; 7b60  ........
	defb 0a7h,0ddh,063h,056h,0a1h,057h,0e6h,051h	; 7b68  ..cV.W.Q
	defb 01ch,00eh,016h,00ch,002h,00eh,00ah,004h	; 7b70  ........
	defb 0edh,0a5h,0eah,0d6h,0e2h,0f7h,0ebh,0d7h	; 7b78  ........
	defb 01eh,00eh,01eh,014h,019h,03ch,02ch,030h	; 7b80  .....<,0
	defb 021h,029h,034h,04ah,044h,08bh,0a5h,08ah	; 7b88  !)4JD...
	defb 0b8h,058h,088h,0f8h,068h,058h,0b0h,060h	; 7b90  .X..hX.`
	defb 0e7h,056h,0a8h,0c4h,09ch,050h,0a8h,0dch	; 7b98  .V...P..
	defb 002h,00fh,00dh,000h,007h,01dh,01ah,010h	; 7ba0  ........
	defb 0e3h,075h,06bh,065h,072h,07dh,07ch,07fh	; 7ba8  .uker}|.
	defb 07ch,0d8h,0e4h,0fch,0b0h,048h,0f8h,061h	; 7bb0  |....H.a
	defb 096h,029h,042h,074h,018h,060h,0a0h,0f0h	; 7bb8  .)Bt.`..
	defb 00eh,03ch,02ah,030h,00fh,03ch,02ah,011h	; 7bc0  .<*0.<*.
	defb 0fah,01dh,0eeh,0ffh,0eeh,0f5h,0feh,0fch	; 7bc8  ........
	defb 093h,045h,0b4h,049h,06ah,092h,03dh,0d5h	; 7bd0  .E.Ij.=.
	defb 0b0h,0d8h,0ach,0d2h,0adh,072h,0b9h,0d6h	; 7bd8  .....r..
	defb 000h,000h,01fh,0feh,0eeh,01ch,0f8h,090h	; 7be0  ........
	defb 006h,01eh,005h,008h,002h,00ch,006h,000h	; 7be8  ........
	defb 0f3h,0fdh,0fah,0ffh,0feh,0efh,0ffh,07fh	; 7bf0  ........
	defb 0bah,0d5h,0abh,041h,0e9h,057h,00ah,025h	; 7bf8  ...A.W.%
	defb 0e3h,0d7h,0bbh,0d5h,0bah,07dh,0fah,075h	; 7c00  .....}.u
	defb 050h,0d4h,0aah,0d5h,0aah,05dh,0beh,0ddh	; 7c08  P....]..
	defb 000h,000h,01fh,0feh,0eeh,01ch,0f8h,080h	; 7c10  ........
	defb 0eah,0e8h,0a6h,048h,0d4h,002h,014h,012h	; 7c18  ...H....
	defb 076h,0fdh,0bch,0bdh,0beh,07fh,01eh,0edh	; 7c20  v.......
	defb 00ah,095h,09ah,045h,08ah,065h,062h,054h	; 7c28  ...E.ebT
	defb 0fah,067h,08eh,045h,02ah,07fh,0ffh,0dfh	; 7c30  .g.E*...
	defb 0aah,057h,095h,0cah,0b5h,07ah,0bch,0eah	; 7c38  .W...z..
	defb 088h,05ch,0eah,0d5h,0aah,055h,08eh,0e5h	; 7c40  .\...U..
	defb 000h,000h,000h,03eh,0fch,09ch,078h,0c0h	; 7c48  ...>..x.
	defb 000h,000h,002h,007h,01fh,03ah,060h,000h	; 7c50  .....:`.
	defb 060h,0c0h,040h,000h,000h,000h,000h,000h	; 7c58  `.@.....
	defb 016h,00ah,00ch,002h,004h,002h,001h,002h	; 7c60  ........
	defb 032h,0ddh,0dah,0fch,07ah,074h,032h,09ch	; 7c68  2...zt2.
	defb 090h,02ch,00bh,075h,08ah,085h,082h,081h	; 7c70  .,.u....
	defb 0ffh,0dfh,07fh,07fh,0b7h,04eh,0a1h,0fbh	; 7c78  .....N..
	defb 0f5h,0fbh,0e5h,0dah,0f1h,0eeh,0feh,0bfh	; 7c80  ........
	defb 052h,0a7h,04ah,0f5h,05bh,0b8h,055h,02bh	; 7c88  R.J.[.U+
	defb 090h,054h,0aah,075h,08eh,0bfh,0ffh,0feh	; 7c90  .T.u....
	defb 000h,000h,07ch,0d8h,020h,060h,000h,000h	; 7c98  ..|. `..
	defb 000h,000h,000h,001h,006h,00dh,010h,028h	; 7ca0  .......(
	defb 001h,01eh,031h,0ech,0ddh,037h,098h,050h	; 7ca8  ..1..7.P
	defb 039h,03dh,07ah,07ch,0beh,0f7h,013h,0e1h	; 7cb0  9=z|....
	defb 000h,000h,080h,080h,083h,042h,0a9h,0b9h	; 7cb8  .....B..
	defb 00ch,003h,007h,0a7h,07fh,0d7h,0cah,034h	; 7cc0  .......4
	defb 07fh,0ffh,0feh,0fdh,0eah,054h,0a0h,000h	; 7cc8  .....T..
	defb 097h,05ah,085h,06ah,0a5h,02ah,00dh,000h	; 7cd0  .Z.j.*..
	defb 0ffh,02fh,057h,0abh,055h,0cah,051h,0a8h	; 7cd8  ./W.U.Q.
	defb 03ch,0c0h,0cfh,0f2h,052h,0a8h,054h,0a8h	; 7ce0  <...R.T.
	defb 000h,000h,000h,000h,000h,000h,006h,00ah	; 7ce8  ........
	defb 000h,000h,000h,000h,000h,006h,00ah,013h	; 7cf0  ........
	defb 000h,000h,000h,000h,000h,000h,067h,0afh	; 7cf8  ......g.
	defb 000h,000h,000h,000h,000h,006h,00ah,013h	; 7d00  ........
	defb 000h,000h,000h,000h,000h,000h,006h,00ah	; 7d08  ........
	defb 000h,000h,000h,000h,000h,067h,0afh,090h	; 7d10  .....g..
	defb 000h,000h,000h,000h,000h,000h,067h,0afh	; 7d18  ......g.
	defb 017h,03fh,031h,028h,008h,008h,000h,000h	; 7d20  .?1(....
	defb 013h,017h,03fh,031h,028h,008h,008h,000h	; 7d28  ..?1(...
	defb 07ah,0fch,01ch,01fh,047h,023h,021h,010h	; 7d30  z...G#!.
	defb 090h,07ah,0fch,01ch,01fh,047h,023h,021h	; 7d38  .z...G#!
	defb 040h,0cch,0dch,072h,0ech,0eah,0f6h,0fah	; 7d40  @..r....
	defb 040h,0cch,0dch,072h,0ech,0eah,0f6h,0fah	; 7d48  @..r....
	defb 000h,000h,002h,007h,007h,04eh,03ch,000h	; 7d50  .....N<.
	defb 000h,000h,002h,007h,04fh,03eh,018h,000h	; 7d58  ....O>..
	defb 07ch,034h,038h,018h,038h,070h,0e0h,0e0h	; 7d60  |48.8p..
	defb 074h,038h,018h,038h,070h,0e0h,0e0h,040h	; 7d68  t8.8p..@
	defb 000h,000h,002h,005h,006h,003h,001h,000h	; 7d70  ........
	defb 000h,002h,005h,006h,003h,001h,000h,000h	; 7d78  ........
	defb 041h,085h,083h,097h,096h,06eh,0fch,0d8h	; 7d80  A....n..
	defb 085h,083h,097h,096h,06eh,0fch,0d8h,000h	; 7d88  ....n...
	defb 040h,083h,087h,00dh,00ah,015h,028h,030h	; 7d90  @.....(0

; ----------------------------------------------------------------------
; DATOS relleno_2: Una casilla que el mapa no usa
;   0x7d98..0x7da0  (8 bytes)
DATA_relleno_2:
	defb 0c0h,083h,007h,00dh,00ah,015h,028h,030h	; 7d98  ......(0

; ----------------------------------------------------------------------
; DATOS d_puerta_del_castillo: La puerta del final, 64x64, sin mascara
;   0x7da0..0x7fa0  (512 bytes)
DATA_d_puerta_del_castillo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7da0  ........
	defb 000h,000h,00ah,005h,0beh,000h,000h,000h	; 7da8  ........
	defb 000h,000h,03fh,00fh,07fh,0d8h,000h,000h	; 7db0  ..?.....
	defb 000h,000h,0fbh,04fh,0f7h,0f4h,000h,000h	; 7db8  ...O....
	defb 000h,000h,0efh,0e7h,06fh,0fah,000h,000h	; 7dc0  ....o...
	defb 000h,000h,0ffh,0e7h,0b7h,0ffh,000h,000h	; 7dc8  ........
	defb 000h,000h,0ffh,0f3h,0dfh,0ffh,000h,000h	; 7dd0  ........
	defb 000h,000h,0ffh,0f0h,0ffh,06fh,000h,000h	; 7dd8  .....o..
	defb 000h,000h,0ffh,0feh,07fh,0bfh,000h,000h	; 7de0  ........
	defb 000h,01ch,07fh,0ffh,03fh,0feh,038h,000h	; 7de8  ....?.8.
	defb 000h,07bh,03fh,0ffh,0bbh,0e8h,0deh,000h	; 7df0  .{?.....
	defb 000h,0bfh,00fh,0feh,095h,0e3h,0fdh,000h	; 7df8  ........
	defb 001h,07fh,0c3h,0ffh,01fh,0ceh,0feh,080h	; 7e00  ........
	defb 000h,0ffh,0e2h,0fah,09ah,08dh,0ffh,000h	; 7e08  ........
	defb 003h,0f7h,0f5h,055h,015h,01bh,0efh,0c0h	; 7e10  ...U....
	defb 003h,0eeh,0f2h,0c0h,00fh,03fh,077h,0c0h	; 7e18  .....?w.
	defb 002h,0fdh,079h,000h,000h,09eh,0bfh,040h	; 7e20  ..y....@
	defb 001h,0ffh,0f8h,000h,000h,01fh,0ffh,080h	; 7e28  ........
	defb 000h,05dh,0e8h,002h,080h,017h,0bah,000h	; 7e30  .]......
	defb 00eh,03bh,050h,01eh,0f0h,00ah,0dch,070h	; 7e38  .;P....p
	defb 00fh,00eh,0b0h,05eh,0f4h,00dh,070h,0f0h	; 7e40  ...^..p.
	defb 01fh,0c5h,060h,09eh,076h,006h,0a3h,0f8h	; 7e48  ..`.v...
	defb 01fh,0b3h,0c0h,04eh,0f5h,003h,0cdh,0f8h	; 7e50  ...N....
	defb 01fh,0d9h,080h,0dch,0f7h,001h,09bh,0f8h	; 7e58  ........
	defb 00ah,0bch,003h,0ceh,0f3h,0c0h,03dh,050h	; 7e60  ......=P
	defb 000h,00ah,001h,0deh,077h,080h,050h,000h	; 7e68  ....w.P.
	defb 001h,0e6h,00bh,0ceh,0f3h,0d0h,067h,080h	; 7e70  ......g.
	defb 00fh,0f3h,009h,09eh,077h,090h,0cfh,0f0h	; 7e78  ....w...
	defb 01fh,0f9h,01bh,0deh,0e7h,0d8h,09fh,0f8h	; 7e80  ........
	defb 01fh,0dch,01bh,09eh,077h,0d8h,03bh,0f8h	; 7e88  ....w.;.
	defb 01fh,0feh,013h,0deh,0a7h,0c8h,07fh,0f8h	; 7e90  ........
	defb 007h,0deh,03bh,08eh,077h,0dch,07bh,0e0h	; 7e98  ..;.w.{.
	defb 001h,07fh,039h,05eh,0f3h,09ch,0feh,080h	; 7ea0  ..9^....
	defb 000h,0beh,03bh,08ch,077h,0dch,07dh,000h	; 7ea8  ..;.w.}.
	defb 01ch,01ch,039h,0deh,0f3h,09ch,038h,038h	; 7eb0  ..9...88
	defb 06eh,08eh,02bh,09eh,077h,0d4h,071h,076h	; 7eb8  n.+.w.qv
	defb 077h,0e0h,053h,0deh,0e7h,0cah,007h,0eeh	; 7ec0  w.S.....
	defb 07fh,0fch,03bh,0ceh,077h,0dch,03fh,0feh	; 7ec8  ..;.w.?.
	defb 07fh,0fch,079h,0deh,0a7h,09eh,03fh,0feh	; 7ed0  ..y...?.
	defb 07fh,07eh,03bh,0ceh,077h,0dch,07eh,0feh	; 7ed8  .~;.w.~.
	defb 03bh,0feh,0f9h,0d6h,0f3h,09fh,07fh,0dch	; 7ee0  ;.......
	defb 015h,07eh,0fah,0ceh,0f7h,05fh,07eh,0a8h	; 7ee8  .~..._~.
	defb 000h,0c4h,0f9h,0deh,0f3h,09fh,023h,000h	; 7ef0  ......#.
	defb 000h,000h,0bbh,09eh,077h,0ddh,000h,000h	; 7ef8  ....w...
	defb 00eh,038h,079h,0deh,0f3h,09eh,01ch,070h	; 7f00  .8y....p
	defb 05fh,0fch,0bbh,0ceh,077h,0ddh,03fh,0fah	; 7f08  _...w.?.
	defb 03fh,0aeh,0d9h,0deh,097h,09bh,075h,0fch	; 7f10  ?.....u.
	defb 05fh,07eh,03ah,04eh,007h,05ch,07eh,0fah	; 7f18  _~:N.\~.
	defb 03bh,0deh,079h,0deh,093h,09eh,07bh,0dch	; 7f20  ;.y...{.
	defb 015h,06ah,0abh,09ch,077h,0d5h,056h,0a8h	; 7f28  .j..w.V.
	defb 000h,0d4h,051h,0dah,0f3h,08ah,02bh,000h	; 7f30  ..Q...+.
	defb 01eh,000h,0bbh,0cch,077h,0ddh,000h,078h	; 7f38  ....w..x
	defb 03fh,020h,079h,0deh,0b3h,09eh,004h,0fch	; 7f40  ? y.....
	defb 07fh,0f4h,0bah,0cch,075h,05dh,02fh,0feh	; 7f48  ....u]/.
	defb 03fh,0aeh,0f9h,0deh,0f3h,09fh,075h,0fch	; 7f50  ?.....u.
	defb 05fh,07ch,02ah,05eh,077h,054h,03eh,0fah	; 7f58  _|*^wT>.
	defb 0bfh,0aeh,079h,0deh,0e7h,09eh,075h,0fdh	; 7f60  ..y...u.
	defb 07dh,05eh,0abh,09ch,0f7h,0d5h,07ah,0beh	; 7f68  }^....z.
	defb 03eh,0aah,051h,0dah,0f3h,08ah,055h,07ch	; 7f70  >.Q...U|
	defb 05fh,0deh,0bbh,0cch,0f7h,0ddh,07bh,0fah	; 7f78  _.....{.
	defb 02ah,0eeh,079h,0deh,0f3h,09eh,077h,054h	; 7f80  *.y...wT
	defb 017h,0d6h,0bah,0cch,0f5h,05dh,06bh,0e8h	; 7f88  .....]k.
	defb 00ah,0aeh,0f9h,0deh,0f3h,09fh,075h,050h	; 7f90  ......uP
	defb 001h,054h,02ah,0deh,057h,054h,02ah,080h	; 7f98  .T*.WT*.

; ----------------------------------------------------------------------
; DATOS d_pedazos: Los pedazos que saltan, 24x16, sin mascara
;   0x7fa0..0x7fd0  (48 bytes)
DATA_d_pedazos:
	defb 000h,000h,000h	; 7fa0
	defb 000h,0a9h,000h	; 7fa3
	defb 000h,0d5h,000h	; 7fa6
	defb 000h,066h,000h	; 7fa9
	defb 000h,000h,000h	; 7fac
	defb 000h,072h,000h	; 7faf
	defb 000h,049h,000h	; 7fb2
	defb 003h,0b4h,0c0h	; 7fb5
	defb 005h,09ah,000h	; 7fb8
	defb 006h,0e4h,010h	; 7fbb
	defb 01ah,050h,088h	; 7fbe
	defb 009h,0b9h,048h	; 7fc1
	defb 037h,0b3h,0a4h	; 7fc4
	defb 02fh,07dh,044h	; 7fc7
	defb 06eh,0f3h,0a2h	; 7fca
	defb 000h,000h,000h	; 7fcd

; ----------------------------------------------------------------------
; DATOS relleno_3: Un cero
;   0x7fd0..0x7fd1  (1 bytes)
DATA_relleno_3:
	defb 000h	; 7fd0

; ----------------------------------------------------------------------
; DATOS sitios_de_calaveras: Las 20 calaveras: direccion del atributo en el
;   mapa menos 0xEBB0. 0x86FC las vuelve a poner en cada partida
;   0x7fd1..0x7ff9  (40 bytes)
DATA_sitios_de_calaveras:
	defw 0f78eh	; 7fd1
	defw 0f54fh	; 7fd3
	defw 0f2d3h	; 7fd5
	defw 0eff5h	; 7fd7
	defw 0ecech	; 7fd9
	defw 0eb1ah	; 7fdb
	defw 0e8adh	; 7fdd
	defw 0e62dh	; 7fdf
	defw 0e40bh	; 7fe1
	defw 0e177h	; 7fe3
	defw 0df0bh	; 7fe5
	defw 0dc6ah	; 7fe7
	defw 0da6bh	; 7fe9
	defw 0d619h	; 7feb
	defw 0d3b9h	; 7fed
	defw 0d160h	; 7fef
	defw 0cf25h	; 7ff1
	defw 0ce10h	; 7ff3
	defw 0cb2eh	; 7ff5
	defw 0c79ch	; 7ff7

; ----------------------------------------------------------------------
; DATOS relleno_4: Cuatro bytes que nadie lee: el bucle son 20
;   0x7ff9..0x7ffd  (4 bytes)
DATA_relleno_4:
	defb 0c1h,0b6h,0b6h,080h	; 7ff9

; ----------------------------------------------------------------------
; HUECO 0x7ffd..0x84d0  (1235 bytes): No viene en la cinta. 0x84CF guarda la ranura de la RAM (0x9C6D)
; ----------------------------------------------------------------------
	org 0x084d0

; ======================================================================
; CODIGO 0x84d0..0x874c  (636 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL ARRANQUE, EL MENU Y LOS MANDOS =====
; El tercer fichero "noname" (0x84D0-0xDE76) empieza por esta tabla de saltos.
; ----------------------------------------------------------------------
v_arranque:
	jp arranca		;84d0   ; aqui salta el BLOAD ,R
v_menu:
	jp menu_eleccion		;84d3   ; al menu: nadie usa este hueco, 0x8666 lo llama directo
v_tono:
	jp v2_tono		;84d6   ; un tono en la voz B
v_vuelca_marcador:
	jp v2_marcador		;84d9   ; el tercio de abajo, al VDP
v_vuelca:
	jp v2_vuelca		;84dc   ; los dos de arriba, al VDP
v_espera_tecla:
	jp espera_tecla		;84df   ; espera una tecla o el boton
v_ruido:
	jp v2_ruido		;84e2   ; un ruido
v_mandos:
	jp lee_mandos		;84e5   ; lee teclado o mando
v_borra:
	jp v2_borra		;84e8   ; borra la pantalla en RAM, de color A
v_vuelca_icono:
	jp v2_icono		;84eb   ; solo el icono del libro, al VDP
v_silencio:
	jp v2_silencio		;84ee   ; calla la voz B
v_linea_abajo:
	jp linea_abajo		;84f1   ; HL, una linea mas abajo
arranca:
	ld h,040h		;84f4   ; la pagina 1, 0x4000
	ld a,(084cfh)		;84f6   ; la ranura de la RAM que encontro 0x9C56. Si vale 0xFF no hay, y nadie lo mira
	call 00024h		;84f9   ; BIOS ENASLT - Switches to specified slot and page definitively | fuera el BASIC: ahora ahi esta lo que copio 0x9BF6
	ld hl,04000h		;84fc   ; la musica, el fin del mapa y las rutinas del VDP
	ld de,0de77h		;84ff   ; detras de este fichero, donde el mapa sigue sin corte
	ld bc,01000h		;8502   ; 4.096 bytes: 391 son relleno
	ldir		;8505   ; y 0x4000 queda libre para la pantalla
	ld hl,05000h		;8507   ; la primera columna del marcador
	ld de,0e9fdh		;850a   ; la guarda: el menu borra o pisa la original
	ld b,040h		;850d   ; 64 lineas
guarda_columna:		; En el orden en que caen en la memoria, no de arriba abajo
	push bc			;850f
	ld a,(hl)			;8510
	ld (de),a			;8511
	ld bc,00020h		;8512   ; 32 bytes mas alla
	add hl,bc			;8515
	inc de			;8516
	pop bc			;8517
	djnz guarda_columna		;8518
menu:		; Pinta el menu entero y, con la puesta en escena, espera la eleccion
	call apaga_colores		;851a   ; apaga los colores
	xor a			;851d   ; de negro
	call v2_borra		;851e   ; borra
	ld hl,0508fh		;8521   ; el icono del libro, en la pagina izquierda
	ld a,020h		;8524   ; vacio
	ld b,001h		;8526
	call v_escribe_letra		;8528   ; letra 0x20, el espacio
	ld hl,05092h		;852b   ; y la cifra de las vidas, en la derecha
	ld a,026h		;852e   ; un 5
	ld b,001h		;8530
	call v_escribe_letra		;8532   ; letra 0x26, el 5
	ld b,00fh		;8535   ; NACHO Y PEDRO
	ld hl,04000h		;8537
	ld de,08789h		;853a
	call v_escribe		;853d   ; en la fila 0
	ld b,00ch		;8540   ; GRAFICOS POR
	ld hl,04064h		;8542
	ld de,087aeh		;8545
	call v_escribe		;8548   ; en la fila 3
	ld b,010h		;854b   ; TOMAS Y JAVIER
	ld hl,040a0h		;854d
	ld de,087c6h		;8550
	call v_escribe		;8553   ; en la fila 5
	call v2_vuelca_abajo		;8556   ; estas tres lineas van al tercio de abajo del VDP, y se borran de la RAM
	ld hl,04009h		;8559   ; - NONAMED -
	ld de,08770h		;855c
	ld b,00bh		;855f
	call v_escribe		;8561   ; en la fila 0
	ld b,00eh		;8564   ; PROGRAMADO POR
	ld hl,048c1h		;8566
	ld de,0877bh		;8569
	call v_escribe		;856c   ; en la fila 14
	ld b,00bh		;856f   ; 1.-TECLADO
	ld hl,0408ah		;8571
	ld de,08798h		;8574
	call v_escribe		;8577   ; en la fila 4
	ld b,00bh		;857a   ; 2.-JOYSTICK
	ld hl,0484ah		;857c
	ld de,087a3h		;857f
	call v_escribe		;8582   ; en la fila 10
	ld b,00ch		;8585   ; R.-REDEFINIR
	ld hl,040eah		;8587
	ld de,087bah		;858a
	call v_escribe		;858d   ; en la fila 7
	call v2_vuelca		;8590   ; los dos tercios de arriba, al VDP
	ld de,0874ch		;8593   ; un color por fila
	ld hl,05800h		;8596   ; a los atributos en RAM
	ld b,010h		;8599   ; 16 filas
fila_de_color:
	ld a,(de)			;859b
	inc de			;859c
	push bc			;859d
	ld b,020h		;859e   ; 32 columnas
L_85A0:
	ld (hl),a			;85a0   ; el color de la fila
	inc hl			;85a1
	djnz L_85A0		;85a2
	pop bc			;85a4
	djnz fila_de_color		;85a5
	call colores_de_filas		;85a7   ; y a la pantalla, de izquierda a derecha y con un tono que sube
	ld hl,05b00h		;85aa   ; las variables, a cero
	ld de,05b01h		;85ad   ; 254 bytes
	ld bc,000feh		;85b0
	ld (hl),l			;85b3
	ldir		;85b4
	ld a,040h		;85b6   ; el heroe, en la linea 0x40
	ld (05b01h),a		;85b8   ; 0x5B01
	jp entra_en_escena		;85bb   ; entra en escena
escena_del_menu:		; Un cuadro: la cuerda, los dos suelos y el heroe
	ld c,050h		;85be   ; 80 lineas
	ld hl,04040h		;85c0   ; el rincon de la izquierda
borra_linea:
	push hl			;85c3
	ld b,00ah		;85c4   ; 10 columnas
borra_byte:
	ld (hl),000h		;85c6
	inc hl			;85c8
	djnz borra_byte		;85c9
	pop hl			;85cb
	call linea_abajo		;85cc   ; la linea de abajo
	dec c			;85cf
	jr nz,borra_linea		;85d0
	ld hl,04025h		;85d2   ; la cuerda, columna 5
	ld de,073b8h		;85d5   ; la casilla del gancho
	call pinta_casilla		;85d8   ; su dibujo
	ld b,009h		;85db   ; nueve trozos
trozo_de_cuerda:
	ld de,073c0h		;85dd
	call pinta_casilla		;85e0   ; su dibujo
	djnz trozo_de_cuerda		;85e3
	ld de,073c8h		;85e5   ; la punta
	call pinta_casilla		;85e8
	ld b,005h		;85eb   ; cinco casillas de suelo junto a la opcion 1
	ld hl,040c7h		;85ed
	ld de,071c0h		;85f0   ; cinco casillas seguidas, desde 0x71C0
suelo_de_arriba:
	push hl			;85f3
	call pinta_casilla		;85f4
	pop hl			;85f7
	inc hl			;85f8
	djnz suelo_de_arriba		;85f9
	ld c,002h		;85fb   ; diez junto a la opcion 2, en dos tandas
	ld hl,04880h		;85fd
suelo_de_abajo:
	ld b,005h		;8600   ; cinco cada vez
	push bc			;8602
	ld de,071c0h		;8603   ; la casilla del suelo
casilla_de_suelo:
	push hl			;8606
	call pinta_casilla		;8607
	pop hl			;860a
	inc hl			;860b
	djnz casilla_de_suelo		;860c
	pop bc			;860e
	dec c			;860f
	jr nz,suelo_de_abajo		;8610
	ld hl,05825h		;8612   ; los colores: el gancho, azul celeste
	ld de,00020h		;8615
	ld (hl),005h		;8618   ; azul celeste
	add hl,de			;861a
	ld b,00ah		;861b   ; la cuerda, blanca
color_de_cuerda:
	ld (hl),047h		;861d   ; blanco vivo
	add hl,de			;861f
	djnz color_de_cuerda		;8620
	ld hl,058c7h		;8622   ; el suelo de arriba, amarillo
	ld b,005h		;8625
color_de_suelo_1:
	ld (hl),006h		;8627   ; amarillo
	inc hl			;8629
	djnz color_de_suelo_1		;862a
	ld b,00ah		;862c   ; y el de abajo
	ld hl,05980h		;862e
color_de_suelo_2:
	ld (hl),006h		;8631   ; amarillo
	inc hl			;8633
	djnz color_de_suelo_2		;8634
	call v_dibuja_heroe		;8636   ; el heroe
	call v2_vuelca		;8639   ; a la pantalla
	ld bc,03a98h		;863c   ; una espera de 15.000 vueltas
espera_bc_2:
	dec bc			;863f
	ld a,b			;8640   ; hasta cero
	or c			;8641
	jr nz,espera_bc_2		;8642
	ret			;8644

; ----------------------------------------------------------------------
; --- El heroe entra andando, sube por la cuerda si se elige el teclado, y de una patada se lleva la opcion elegida
; ----------------------------------------------------------------------
entra_en_escena:
	ld b,004h		;8645   ; cuatro pasos
paso_de_entrada:
	push bc			;8647
	call escena_del_menu		;8648
	ld hl,05b03h		;864b
	ld a,(hl)			;864e   ; el dibujo siguiente, de 0 a 7
	inc a			;864f
	and 007h		;8650   ; de 0 a 7
	ld (hl),a			;8652
	ld de,05b00h		;8653
	ld a,(de)			;8656   ; la X
	add a,008h		;8657   ; 8 pixeles
	ld (de),a			;8659
	pop bc			;865a
	djnz paso_de_entrada		;865b
	xor a			;865d
	ld (hl),a			;865e   ; el dibujo 0 de trepar
	ld a,004h		;865f   ; en la cuerda
	dec hl			;8661
	ld (hl),a			;8662   ; la postura: 4
	call escena_del_menu		;8663   ; agarrado a la cuerda
	call menu_eleccion		;8666   ; espera la eleccion
	jp c,menu		;8669   ; redefinir: con las teclas elegidas, el menu de nuevo
	ld (05be2h),a		;866c   ; el mando: 0 teclado, 1 joystick
	and a			;866f
	jr nz,patada_a_la_opcion		;8670   ; la opcion 2 esta a su altura: no sube
	ld b,00ch		;8672   ; la 1 esta arriba: 12 pasos por la cuerda
sube_a_la_opcion:
	push bc			;8674
	call escena_del_menu		;8675   ; lo dibuja
	ld hl,05b03h		;8678
	ld a,(hl)			;867b   ; el dibujo
	inc a			;867c   ; los tres dibujos de trepar
	cp 003h		;867d
	jr nz,paso_de_cuerda		;867f
	xor a			;8681
paso_de_cuerda:
	ld (hl),a			;8682
	dec hl			;8683
	dec hl			;8684
	ld a,(hl)			;8685
	sub 004h		;8686   ; 4 lineas arriba
	ld (hl),a			;8688
	pop bc			;8689
	djnz sube_a_la_opcion		;868a
patada_a_la_opcion:
	ld hl,05b00h		;868c   ; la X
	push hl			;868f
	ld a,(hl)			;8690
	add a,008h		;8691   ; 8 pixeles a la derecha
	ld (hl),a			;8693
	call v_da_la_vuelta		;8694   ; le da la vuelta
	call escena_del_menu		;8697   ; lo dibuja
	call v_da_la_vuelta		;869a   ; y se la vuelve a dar
	xor a			;869d
	ld (05b02h),a		;869e   ; de pie
	call escena_del_menu		;86a1   ; lo dibuja
	pop hl			;86a4
	ld a,(hl)			;86a5   ; otro paso
	add a,008h		;86a6
	ld (hl),a			;86a8
	call escena_del_menu		;86a9   ; lo dibuja
	ld a,008h		;86ac   ; la patada
	ld (05b02h),a		;86ae   ; la postura: 8
	call escena_del_menu		;86b1   ; lo dibuja
	ld hl,0408ah		;86b4   ; el letrero de la opcion 1
	ld a,(05be2h)		;86b7   ; el mando elegido
	and a			;86ba   ; teclado
	jr z,vuela_el_letrero		;86bb
	ld hl,0484ah		;86bd   ; el de la 2
vuela_el_letrero:
	ld b,016h		;86c0   ; 22 pasos de 8 pixeles
	ld (0887fh),hl		;86c2   ; su direccion
paso_del_letrero:
	push bc			;86c5
	ld hl,(0887fh)		;86c6   ; el letrero
	ld b,010h		;86c9   ; 16 lineas
corre_linea:
	push hl			;86cb
	ld a,(hl)			;86cc   ; lo que sale de una columna
	ld (hl),000h		;86cd   ; entra negro por la izquierda
	ld c,015h		;86cf   ; 21 columnas
corre_byte:
	inc hl			;86d1
	ld e,(hl)			;86d2   ; lo que habia
	ld (hl),a			;86d3   ; lo que venia
	ld a,e			;86d4
	dec c			;86d5
	jr nz,corre_byte		;86d6
	pop hl			;86d8
	call linea_abajo		;86d9   ; la linea de abajo
	djnz corre_linea		;86dc
	pop bc			;86de   ; lo que queda sirve de tono
	push bc			;86df
	ld a,b			;86e0
	add a,a			;86e1   ; por ocho
	add a,a			;86e2
	add a,a			;86e3
	ld l,a			;86e4
	ld h,002h		;86e5   ; cada vez mas agudo
	ld de,0000ah		;86e7   ; la duracion del Spectrum, sin uso
	call v2_tono		;86ea
	call v2_vuelca		;86ed   ; a la pantalla
	pop bc			;86f0
	djnz paso_del_letrero		;86f1
	call v2_silencio		;86f3   ; silencio

; ----------------------------------------------------------------------
; --- Una partida nueva
; ----------------------------------------------------------------------
	ld hl,05070h		;86f6   ; el heroe: X 0x70, Y 0x50
	ld (05b00h),hl		;86f9   ; 0x5B00 y 0x5B01
	ld de,07fd1h		;86fc   ; las 20 calaveras
	ld b,014h		;86ff   ; cuantas
pon_calavera:
	push bc			;8701
	ld a,(de)			;8702   ; la mitad baja
	ld l,a			;8703
	inc de			;8704
	ld a,(de)			;8705   ; la mitad alta
	ld h,a			;8706
	ld bc,0ebb0h		;8707   ; la tabla guarda la direccion menos 0xEBB0
	add hl,bc			;870a   ; la direccion de verdad
	inc de			;870b
	ld (hl),038h		;870c   ; el atributo de la calavera, 0x38: por el la reconoce 0x90D0
	inc hl			;870e
	ld (hl),0e9h		;870f   ; y su casilla
	pop bc			;8711
	djnz pon_calavera		;8712
	ld hl,066b0h		;8714   ; la vara del mago, sin el movimiento de la estrella
	ld de,09961h		;8717   ; en la lista de casillas animadas
	ld bc,00010h		;871a   ; 16 bytes
	ldir		;871d
	ld hl,00542h		;871f   ; cinco vidas (0x5B18)
	ld (05b17h),hl		;8722   ; 0x5B17 y 0x5B18 de un golpe
	ld hl,0afb0h		;8725   ; la primera columna del mapa
	ld (05b04h),hl		;8728   ; el borde izquierdo de la pantalla
	xor a			;872b   ; de pie
	ld (05b02h),a		;872c   ; la postura
	call v2_marcador		;872f   ; el marcador, a la pantalla
	call v_juega		;8732   ; a jugar. Vuelve al acabar la partida
	ld a,(05b08h)		;8735   ; acabo mirando a la izquierda
	and a			;8738
	call nz,v_da_la_vuelta		;8739   ; lo deja mirando a la derecha, que es como tienen que estar los dibujos
	ld a,(05b25h)		;873c   ; ha terminado el juego
	and a			;873f   ; 0x5B25
	jp nz,mensaje_final		;8740   ; si: el mensaje
vuelve_al_menu:
	ld bc,00000h		;8743   ; una espera de 65.536 vueltas
	call espera_bc_2		;8746   ; una espera
	jp menu		;8749   ; al menu

; ----------------------------------------------------------------------
; DATOS colores_del_menu: El color de cada fila del menu, con la tabla
;   siguiente
;   0x874c..0x874e  (2 bytes)
DATA_colores_del_menu:
	defb 007h,004h	; 874c

; ----------------------------------------------------------------------
; DATOS colores_del_menu_2: Lo mismo. 0x8821 empieza aqui, pero solo le
;   interesa que el primero sea 0: negro
;   0x874e..0x8764  (22 bytes)
DATA_colores_del_menu_2:
	defb 000h,000h,007h,005h,000h,007h,005h,000h,007h,005h,000h,000h,007h,004h,007h,004h,000h,007h,004h,007h,004h,000h	; 874e  ......................

; ======================================================================
; CODIGO 0x8764..0x8770  (12 bytes)
; ======================================================================


pinta_casilla:		; Una casilla de DE en HL; HL queda en la fila de abajo y DE en la casilla siguiente
	ld c,008h		;8764   ; ocho lineas
linea_de_casilla:
	ld a,(de)			;8766   ; una linea
	ld (hl),a			;8767
	inc de			;8768
	call linea_abajo		;8769   ; la linea de abajo
	dec c			;876c
	jr nz,linea_de_casilla		;876d
	ret			;876f

; ----------------------------------------------------------------------
; DATOS t_nonamed: "- NONAMED -"
;   0x8770..0x877b  (11 bytes)
DATA_t_nonamed:
	defb 048h,020h,032h,033h,032h,027h,031h,02bh,02ah,020h,048h	; 8770  H 232'1+* H

; ----------------------------------------------------------------------
; DATOS t_programado_por: "PROGRAMADO POR"
;   0x877b..0x8789  (14 bytes)
DATA_t_programado_por:
	defb 034h,035h,033h,02dh,035h,027h,031h,027h,02ah,033h,020h,034h,033h,035h	; 877b  453-5'1'*3 435

; ----------------------------------------------------------------------
; DATOS t_nacho_y_pedro: " NACHO Y PEDRO "
;   0x8789..0x8798  (15 bytes)
DATA_t_nacho_y_pedro:
	defb 020h,032h,027h,029h,02eh,033h,020h,03ah,020h,034h,02bh,02ah,035h,033h,020h	; 8789   2').3 : 4+*53 

; ----------------------------------------------------------------------
; DATOS t_teclado: "1.-TECLADO "
;   0x8798..0x87a3  (11 bytes)
DATA_t_teclado:
	defb 022h,047h,048h,037h,02bh,029h,030h,027h,02ah,033h,020h	; 8798  "GH7+)0'*3 

; ----------------------------------------------------------------------
; DATOS t_joystick: "2.-JOYSTICK"
;   0x87a3..0x87ae  (11 bytes)
DATA_t_joystick:
	defb 023h,047h,048h,040h,033h,03ah,036h,037h,045h,029h,02fh	; 87a3  #GH@3:67E)/

; ----------------------------------------------------------------------
; DATOS t_graficos_por: "GRAFICOS POR"
;   0x87ae..0x87ba  (12 bytes)
DATA_t_graficos_por:
	defb 02dh,035h,027h,02ch,045h,029h,033h,036h,020h,034h,033h,035h	; 87ae  -5',E)36 435

; ----------------------------------------------------------------------
; DATOS t_redefinir: "R.-REDEFINIR"
;   0x87ba..0x87c6  (12 bytes)
DATA_t_redefinir:
	defb 035h,047h,048h,035h,02bh,02ah,02bh,02ch,045h,032h,045h,035h	; 87ba  5GH5+*+,E2E5

; ----------------------------------------------------------------------
; DATOS t_tomas_y_javier: " TOMAS Y JAVIER "
;   0x87c6..0x87d6  (16 bytes)
DATA_t_tomas_y_javier:
	defb 020h,037h,033h,031h,027h,036h,020h,03ah,020h,040h,027h,039h,045h,02bh,035h,020h	; 87c6   731'6 : @'9E+5 

; ----------------------------------------------------------------------
; DATOS t_pulsa_la_tecla: "PULSA LA TECLA"
;   0x87d6..0x87e4  (14 bytes)
DATA_t_pulsa_la_tecla:
	defb 034h,038h,030h,036h,027h,020h,030h,027h,020h,037h,02bh,029h,030h,027h	; 87d6  4806' 0' 7+)0'

; ----------------------------------------------------------------------
; DATOS t_para: "PARA:"
;   0x87e4..0x87e9  (5 bytes)
DATA_t_para:
	defb 034h,027h,035h,027h,046h	; 87e4

; ----------------------------------------------------------------------
; DATOS t_derecha: " DERECHA "
;   0x87e9..0x87f2  (9 bytes)
DATA_t_derecha:
	defb 020h,02ah,02bh,035h,02bh,029h,02eh,027h,020h	; 87e9   *+5+).' 

; ----------------------------------------------------------------------
; DATOS t_izquierda: "IZQUIERDA "
;   0x87f2..0x87fc  (10 bytes)
DATA_t_izquierda:
	defb 045h,043h,042h,038h,045h,02bh,035h,02ah,027h,020h	; 87f2  ECB8E+5*' 

; ----------------------------------------------------------------------
; DATOS t_agacharse: "AGACHARSE"
;   0x87fc..0x8805  (9 bytes)
DATA_t_agacharse:
	defb 027h,02dh,027h,029h,02eh,027h,035h,036h,02bh	; 87fc  '-').'56+

; ----------------------------------------------------------------------
; DATOS t_saltar: " SALTAR  "
;   0x8805..0x880e  (9 bytes)
DATA_t_saltar:
	defb 020h,036h,027h,030h,037h,027h,035h,020h,020h	; 8805   6'07'5  

; ----------------------------------------------------------------------
; DATOS t_golpear: " GOLPEAR "
;   0x880e..0x8817  (9 bytes)
DATA_t_golpear:
	defb 020h,02dh,033h,030h,034h,02bh,027h,035h,020h	; 880e   -304+'5 

; ----------------------------------------------------------------------
; DATOS t_final: "DE PUTI...": lo que se lee al terminar el juego
;   0x8817..0x8821  (10 bytes)
DATA_t_final:
	defb 02ah,02bh,020h,034h,038h,037h,045h,047h,047h,047h	; 8817  *+ 487EGGG

; ======================================================================
; CODIGO 0x8821..0x887f  (94 bytes)
; ======================================================================


apaga_colores:		; Todo negro, columna a columna
	ld de,0874eh		;8821   ; el primer byte es 0
	xor a			;8824   ; un nop en lugar del inc de de 0x894B: el mismo color en todas las filas
	ld (0894bh),a		;8825
	call colores_desde_de		;8828   ; lo pasa
	ld a,013h		;882b   ; el inc de, otra vez
	ld (0894bh),a		;882d   ; vuelve a ser un inc de
	ret			;8830

; ----------------------------------------------------------------------
; --- El telon: copia los colores de cada columna del VDP a la de la derecha, con un tono que baja
; ----------------------------------------------------------------------
telon:
	ld hl,00800h		;8831   ; el tono
	ld (0887fh),hl		;8834   ; el tono, en la palabra prestada
	ld de,000f8h		;8837   ; una fila mas abajo, 256 menos los 8 que ya ha andado
columnas:
	ld c,01fh		;883a   ; 31 copias
	ld hl,02000h		;883c   ; la tabla de colores del VDP
columna_de_color:
	push hl			;883f
	ld b,018h		;8840   ; 24 filas
color_de_fila:
	call 0004ah		;8842   ; BIOS RDVRM - Reads the content of VRAM | lee el color
	push bc			;8845
	ld bc,00008h		;8846   ; la columna de la derecha
	add hl,bc			;8849
	call 0004dh		;884a   ; BIOS WRTVRM - Writes data in VRAM | lo escribe
	ld b,007h		;884d   ; y en las otras siete lineas
lineas_de_color:
	out (098h),a		;884f   ; el mismo color
	nop			;8851
	djnz lineas_de_color		;8852
	pop bc			;8854   ; otra fila
	add hl,de			;8855
	djnz color_de_fila		;8856
	push de			;8858
	push bc			;8859
	ld hl,(0887fh)		;885a   ; el tono
	ld de,00005h		;885d   ; un poco mas grave
	add hl,de			;8860
	ld (0887fh),hl		;8861   ; para la columna siguiente
	call v2_tono		;8864   ; suena
	ld bc,00bb8h		;8867   ; espera
	call espera_bc_2		;886a
	pop bc			;886d
	pop de			;886e
	pop hl			;886f
	inc hl			;8870   ; la columna siguiente: ocho inc hl
	inc hl			;8871
	inc hl			;8872
	inc hl			;8873
	inc hl			;8874
	inc hl			;8875
	inc hl			;8876
	inc hl			;8877
	dec c			;8878
	jr nz,columna_de_color		;8879
	call v2_silencio		;887b   ; silencio
	ret			;887e

; ----------------------------------------------------------------------
; DATOS direccion_o_tono: Palabra de trabajo: el letrero que vuela (0x86C2) o
;   el tono del telon (0x8834)
;   0x887f..0x8881  (2 bytes)
DATA_direccion_o_tono:
	defw 00000h	; 887f

; ======================================================================
; CODIGO 0x8881..0x891a  (153 bytes)
; ======================================================================


linea_abajo:		; HL a la linea de abajo, en la pantalla del Spectrum
	ld a,h			;8881
	and 007h		;8882   ; la linea dentro de la casilla
	cp 007h		;8884   ; es la ultima
	jr z,otra_fila		;8886   ; la ultima
	inc h			;8888   ; las otras: 256 bytes mas
	ret			;8889
otra_fila:
	push de			;888a
	ld de,006e0h		;888b   ; ultima linea menos 0x6E0: la primera de la fila siguiente
	and a			;888e
	sbc hl,de		;888f
	pop de			;8891
	ld a,h			;8892   ; si ha cambiado de tercio
	and 007h		;8893
	ret z			;8895   ; si: ya esta
	ld a,007h		;8896   ; no: hay que devolverle las siete lineas
	add a,h			;8898   ; siete lineas mas abajo
	ld h,a			;8899
	ret			;889a
mensaje_final:
	ld hl,0406ch		;889b   ; fila 3
	ld de,08817h		;889e   ; "DE PUTI..."
	ld b,00ah		;88a1   ; diez letras
	call v_escribe		;88a3   ; lo escribe
	ld hl,0586ch		;88a6   ; su color, blanco
	ld a,007h		;88a9
	call colorea_17		;88ab   ; la colorea
	ld hl,0588ch		;88ae   ; y la fila de abajo, verde
	ld a,004h		;88b1
	call colorea_17		;88b3
	call v2_vuelca		;88b6   ; a la pantalla
	ld hl,00000h		;88b9   ; sin uso
	call espera_tecla		;88bc   ; espera una tecla
	jp vuelve_al_menu		;88bf
colorea_17:
	ld b,011h		;88c2
colorea_bucle:
	ld (hl),a			;88c4   ; 17 columnas
	inc hl			;88c5
	djnz colorea_bucle		;88c6
	ret			;88c8

; ----------------------------------------------------------------------
; --- Las teclas del menu
; ----------------------------------------------------------------------
menu_eleccion:		; Vuelve con A=0 teclado, A=1 joystick, o acarreo si se ha redefinido
	call L_EA56		;88c9   ; entra dentro del jp de 0xEA55: un inc b, un ex de,hl y al volumen de la musica (0xEAF3)
	call musica		;88cc   ; enciende la musica
espera_eleccion:
	call espera_tecla		;88cf   ; una tecla: su fila en A y el numero de fila mas uno en B
	cp 0ffh		;88d2   ; el boton del mando
	jr z,elige_joystick		;88d4   ; joystick
	ex af,af'			;88d6
	ld a,b			;88d7
	cp 005h		;88d8   ; la fila 4
	jr nz,mira_1_y_2		;88da   ; otra tecla de otra fila
	ex af,af'			;88dc
	cp 07fh		;88dd   ; la R
	jp z,redefine		;88df   ; a redefinir
	jr espera_eleccion		;88e2
mira_1_y_2:
	cp 001h		;88e4   ; la fila 0
	jr nz,espera_eleccion		;88e6   ; las demas filas no valen
	ex af,af'			;88e8
	bit 1,a		;88e9   ; el 1
	jr nz,mira_2		;88eb   ; el bit 1, sin pulsar
	xor a			;88ed   ; teclado
	jp L_EA54		;88ee   ; apaga la musica, y ahi se mira si el 0 esta pulsado
mira_2:
	bit 2,a		;88f1   ; el 2
	jr nz,espera_eleccion		;88f3   ; ni el 1 ni el 2
elige_joystick:
	ld a,001h		;88f5
	or a			;88f7   ; sin acarreo
	jp L_EA54		;88f8

; ----------------------------------------------------------------------
; --- Los mandos: bit 0 derecha, 1 izquierda, 2 agacharse, 3 saltar, 4 patada
; ----------------------------------------------------------------------
lee_mandos:
	ld a,(05be2h)		;88fb   ; que mando se eligio
	or a			;88fe   ; 0 es el teclado
	jp z,lee_teclas		;88ff   ; el teclado
	ld a,001h		;8902   ; mando 1
	call 000d5h		;8904   ; BIOS GTSTCK - Returns the joystick status | la palanca, de 0 a 8
	ld hl,0891ah		;8907   ; cada direccion, a sus bits
	ld c,a			;890a   ; de indice
	ld b,000h		;890b
	add hl,bc			;890d
	ld a,(hl)			;890e
	push af			;890f   ; los guarda
	ld a,001h		;8910
	call 000d8h		;8912   ; BIOS GTTRIG - Returns current trigger status | el boton
	and 010h		;8915   ; la patada
	pop bc			;8917
	or b			;8918   ; todo junto
	ret			;8919

; ----------------------------------------------------------------------
; DATOS palanca: Los bits de cada direccion de la palanca: quieto, arriba,
;   arriba y derecha, derecha...
;   0x891a..0x8923  (9 bytes)
DATA_palanca:
	defb 000h,008h,009h,001h,005h,004h,006h,002h,00ah	; 891a  .........

; ======================================================================
; CODIGO 0x8923..0x895f  (60 bytes)
; ======================================================================


espera_tecla:		; La fila en A y su numero mas uno en B; con el boton, A=0xFF
	ld b,009h		;8923   ; nueve filas: de la 8 a la 0
mira_fila:
	ld a,b			;8925
	dec a			;8926
	call 00141h		;8927   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | lee la fila
	cp 0ffh		;892a   ; 0xFF: nada pulsado
	ret nz			;892c
	djnz mira_fila		;892d
	ld a,001h		;892f   ; el boton del mando 1
	call 000d8h		;8931   ; BIOS GTTRIG - Returns current trigger status
	or a			;8934
	jr z,espera_tecla		;8935   ; nada: otra vuelta
	ret			;8937
colores_de_filas:		; Pone los colores del menu
	ld de,0874ch		;8938
colores_desde_de:		; Los 24 colores de DE a la primera columna, y el telon los extiende
	ld hl,02000h		;893b   ; los colores del VDP
	ld b,018h		;893e   ; 24 filas
	ld ix,0986dh		;8940   ; la tabla de atributos a colores
color_de_una_fila:
	ld a,(de)			;8944   ; el atributo
	ld (0894ah),a		;8945   ; al indice de la instruccion siguiente
	ld a,(ix+000h)		;8948   ; su color
siguiente_color:		; El inc de que 0x8821 cambia por un nop
	inc de			;894b
	call 0004dh		;894c   ; BIOS WRTVRM - Writes data in VRAM | a la primera linea
	push bc			;894f
	ld b,007h		;8950   ; y a las otras siete
siete_lineas:
	out (098h),a		;8952   ; el mismo color
	nop			;8954
	djnz siete_lineas		;8955
	pop bc			;8957   ; la fila de abajo
	inc h			;8958
	djnz color_de_una_fila		;8959
	call telon		;895b   ; el telon
	ret			;895e

; ----------------------------------------------------------------------
; DATOS teclas: Las cinco teclas: su letrero, la mascara y la fila. En la
;   cinta: P, O, A, Q y espacio
;   0x895f..0x8973  (20 bytes)
DATA_teclas:
	defb 0e9h,087h,0dfh,004h	; 895f
	defb 0f2h,087h,0efh,004h	; 8963
	defb 0fch,087h,0bfh,002h	; 8967
	defb 005h,088h,0bfh,004h	; 896b
	defb 00eh,088h,0feh,008h	; 896f

; ======================================================================
; CODIGO 0x8973..0x89f7  (132 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; --- La opcion R: redefinir
; ----------------------------------------------------------------------
redefine:
	call L_EA54		;8973   ; calla la musica
	ld hl,0895fh		;8976   ; las cinco teclas
	ld b,005h		;8979
pide_tecla:
	push bc			;897b
	push hl			;897c
	call apaga_colores		;897d   ; apaga los colores
	xor a			;8980   ; y borra
	call v2_borra		;8981   ; la rutina de 0xEB5E
	ld de,087d6h		;8984   ; "PULSA LA TECLA"
	ld hl,040a2h		;8987
	ld b,00eh		;898a
	call v_escribe		;898c   ; en la fila 5
	ld de,087e4h		;898f   ; "PARA:"
	ld hl,0480ch		;8992
	ld b,005h		;8995
	call v_escribe		;8997   ; en la fila 8
	ld a,005h		;899a   ; los colores de cada letrero, en la primera columna
	ld (058a0h),a		;899c   ; azul celeste
	ld (05900h),a		;899f
	dec a			;89a2
	ld (059e0h),a		;89a3   ; la ultima, verde
	ld a,007h		;89a6
	ld (059c0h),a		;89a8   ; el telon los llevara a las demas
	ld a,003h		;89ab
	ld (058c0h),a		;89ad   ; magenta
	ld (05920h),a		;89b0
	pop hl			;89b3
	pop bc			;89b4
	push bc			;89b5
	ld e,(hl)			;89b6   ; el nombre de la tecla
	inc hl			;89b7
	ld d,(hl)			;89b8
	inc hl			;89b9
	push hl			;89ba
	ld hl,048c8h		;89bb   ; su sitio
	ld a,b			;89be   ; cuantas quedan
	cp 004h		;89bf   ; IZQUIERDA tiene diez letras
	ld b,00ah		;89c1
	jr z,escribe_nombre		;89c3
	dec b			;89c5   ; las demas, nueve
escribe_nombre:
	call v_escribe		;89c6   ; en su sitio
	call v2_vuelca		;89c9   ; a la pantalla
	call telon		;89cc   ; de izquierda a derecha
	call espera_tecla		;89cf   ; la tecla nueva
	pop hl			;89d2
	ld (hl),a			;89d3   ; su mascara
	inc hl			;89d4
	dec b			;89d5   ; de numero de fila mas uno a fila
	ld (hl),b			;89d6   ; y la fila. No mira si ya esta usada
	inc hl			;89d7
	pop bc			;89d8
	djnz pide_tecla		;89d9   ; quedan teclas
	scf			;89db   ; acarreo: se han redefinido
	ret			;89dc
lee_teclas:		; Las cinco teclas, un bit cada una
	ld bc,00500h		;89dd   ; cinco
	ld hl,08972h		;89e0   ; de atras adelante: la ultima es la patada
mira_tecla:
	ld a,(hl)			;89e3
	dec hl			;89e4
	push bc			;89e5
	call 00141h		;89e6   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | su fila
	pop bc			;89e9
	or (hl)			;89ea   ; a unos todo menos su bit
	dec hl			;89eb
	dec hl			;89ec   ; la mascara
	dec hl			;89ed
	add a,001h		;89ee   ; solo si no esta pulsada hay acarreo
	ccf			;89f0   ; al reves
	rl c		;89f1   ; entra por la derecha
	djnz mira_tecla		;89f3   ; las cinco
	ld a,c			;89f5   ; el resultado
	ret			;89f6

; ----------------------------------------------------------------------
; DATOS resto_de_codigo: Un trozo de una rutina de borrar pantalla. No llega
;   nadie
;   0x89f7..0x8a00  (9 bytes)
DATA_resto_de_codigo:
	defb 001h,0ffh,00fh,075h,0edh,0b0h,021h,000h,058h	; 89f7  ...u..!.X

; ----------------------------------------------------------------------
; DATOS d_llama_pequena: La llamarada del dragon, 40x24. FALLO: 0x9162 espera
;   detras su mascara, y detras esta el dibujo siguiente
;   0x8a00..0x8a78  (120 bytes)
DATA_d_llama_pequena:
	defb 000h,000h,000h,000h,000h	; 8a00
	defb 000h,000h,000h,000h,000h	; 8a05
	defb 000h,000h,000h,000h,002h	; 8a0a
	defb 000h,000h,000h,000h,015h	; 8a0f
	defb 000h,00ah,035h,001h,0a8h	; 8a14
	defb 001h,0bch,0e8h,00fh,0c0h	; 8a19
	defb 003h,031h,0d0h,07eh,000h	; 8a1e
	defb 005h,07eh,0afh,0f0h,000h	; 8a23
	defb 00fh,03fh,09fh,0e0h,000h	; 8a28
	defb 00bh,0e3h,0fdh,080h,000h	; 8a2d
	defb 00ch,0d0h,0a7h,080h,002h	; 8a32
	defb 01bh,089h,0feh,000h,005h	; 8a37
	defb 01ah,097h,0fch,000h,006h	; 8a3c
	defb 00fh,0ffh,0c3h,000h,003h	; 8a41
	defb 00fh,0beh,028h,000h,001h	; 8a46
	defb 006h,0e5h,080h,000h,000h	; 8a4b
	defb 000h,0fah,000h,000h,000h	; 8a50
	defb 000h,020h,000h,000h,000h	; 8a55
	defb 000h,000h,000h,000h,000h	; 8a5a
	defb 000h,000h,000h,000h,000h	; 8a5f
	defb 000h,000h,000h,000h,000h	; 8a64
	defb 000h,000h,000h,000h,000h	; 8a69
	defb 000h,000h,000h,000h,000h	; 8a6e
	defb 000h,000h,000h,000h,000h	; 8a73

; ----------------------------------------------------------------------
; DATOS d_llama_grande: La llamarada de cerca, 56x24. Lo mismo: de mascara le
;   sirven las letras
;   0x8a78..0x8b20  (168 bytes)
DATA_d_llama_grande:
	defb 000h,000h,000h,000h,000h,000h,000h	; 8a78
	defb 000h,001h,0c0h,000h,000h,000h,000h	; 8a7f
	defb 001h,087h,007h,080h,000h,000h,02ah	; 8a86
	defb 002h,00fh,00eh,00ch,0e3h,043h,055h	; 8a8d
	defb 006h,05bh,034h,05bh,086h,0abh,0a8h	; 8a94
	defb 006h,0beh,0e9h,0aeh,02bh,055h,040h	; 8a9b
	defb 01fh,075h,0d1h,07ch,0ffh,0aeh,080h	; 8aa2
	defb 016h,0feh,0afh,0bfh,0b5h,07eh,000h	; 8aa9
	defb 03ah,03fh,09bh,0dbh,03ah,0d8h,000h	; 8ab0
	defb 015h,064h,0fdh,0aah,03dh,0e0h,002h	; 8ab7
	defb 02ah,0d0h,023h,0c4h,0ffh,000h,005h	; 8abe
	defb 039h,0c0h,00fh,0ceh,0b8h,000h,006h	; 8ac5
	defb 07ah,0c0h,03ch,0ddh,078h,000h,003h	; 8acc
	defb 067h,0e2h,03fh,0eah,0a0h,000h,001h	; 8ad3
	defb 03ah,0bdh,0efh,071h,080h,000h,000h	; 8ada
	defb 03ch,067h,0feh,0a0h,000h,000h,000h	; 8ae1
	defb 02ah,0aeh,0d7h,087h,000h,000h,000h	; 8ae8
	defb 017h,095h,02eh,03eh,000h,000h,000h	; 8aef
	defb 00bh,0d8h,03fh,0e8h,000h,000h,000h	; 8af6
	defb 001h,0cdh,04eh,0d8h,000h,000h,000h	; 8afd
	defb 002h,092h,0a0h,000h,000h,000h,000h	; 8b04
	defb 001h,040h,072h,000h,000h,000h,000h	; 8b0b
	defb 000h,020h,03ch,000h,000h,000h,000h	; 8b12
	defb 000h,01ah,000h,000h,000h,000h,000h	; 8b19

; ----------------------------------------------------------------------
; DATOS letras: Las 37 letras de 16x16, de la 0x20 (espacio) a la 0x44: 0-5,
;   A-H, K-P, R-V, Y, la calavera, el destello, J, la llave, Q, Z, W
;   0x8b20..0x8fc0  (1184 bytes)
DATA_letras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b20  ................................
	defb 000h,000h,000h,000h,003h,0c0h,006h,060h,00ch,030h,01ch,038h,018h,018h,038h,01ch,078h,01eh,038h,01ch,018h,018h,01ch,038h,00ch,030h,006h,060h,003h,0c0h,000h,000h	; 8b40  .......`.0.8..8.x.8....8.0.`....
	defb 000h,000h,000h,000h,000h,038h,001h,0f0h,003h,0e0h,004h,0e0h,000h,0e0h,000h,0e0h,000h,0e0h,000h,0e0h,000h,0e0h,000h,0e0h,000h,0e0h,001h,0d0h,007h,008h,000h,000h	; 8b60  .....8..........................
	defb 000h,000h,007h,0f0h,00eh,03ch,018h,01eh,030h,01eh,030h,01eh,018h,0fch,001h,0f0h,003h,0c0h,007h,000h,00ch,000h,018h,000h,03fh,002h,07fh,0feh,040h,0fch,000h,000h	; 8b80  .....<..0.0.............?...@...
	defb 000h,000h,00eh,002h,00fh,0feh,01fh,0feh,018h,00ch,030h,00ch,000h,018h,000h,030h,000h,0f0h,000h,07ch,000h,01eh,000h,00eh,030h,01eh,01ch,07ch,007h,0f0h,000h,000h	; 8ba0  ..........0....0...|....0..|....
	defb 000h,000h,000h,070h,001h,0f0h,007h,070h,00eh,070h,01ch,070h,038h,070h,038h,072h,03fh,0feh,03fh,0fch,000h,070h,000h,070h,000h,0f2h,001h,0f6h,003h,03ch,000h,000h	; 8bc0  ...p...p.p.p8p8r?.?..p.p.....<..
	defb 000h,000h,01fh,0f2h,01fh,0fch,018h,000h,030h,000h,033h,0f0h,02fh,0fch,030h,03eh,000h,00eh,000h,00eh,000h,006h,000h,006h,020h,00eh,018h,03ch,007h,0f0h,000h,000h	; 8be0  ........0.3./.0>........ ..<....
	defb 000h,000h,004h,030h,003h,0e0h,001h,0c0h,001h,0c0h,002h,060h,002h,060h,002h,060h,00ch,038h,006h,070h,005h,0b0h,009h,098h,008h,018h,018h,01ch,06ch,032h,000h,000h	; 8c00  ...0.......`.`.`.8.p........l2..
	defb 000h,000h,021h,0e0h,01bh,0f0h,00fh,038h,00eh,01ch,00eh,00ch,00eh,008h,00eh,0d0h,00eh,0b8h,00eh,01ch,00eh,01eh,00eh,00eh,00eh,00eh,01dh,03ch,070h,0f0h,000h,000h	; 8c20  ..!....8...................<p...
	defb 000h,000h,007h,080h,00fh,0c4h,01ch,0e8h,038h,068h,038h,030h,070h,000h,070h,000h,070h,000h,070h,018h,070h,018h,030h,034h,038h,064h,01ch,0e4h,00fh,0c2h,000h,000h	; 8c40  ........8h80p.p.p.p.p.048d......
	defb 000h,000h,031h,0c0h,01fh,0f0h,01eh,038h,01ch,01ch,01ch,01ch,01ch,00eh,01ch,00eh,01ch,00eh,01ch,00eh,01ch,00eh,01ch,00ch,01ch,01ch,03eh,038h,063h,0f0h,000h,000h	; 8c60  ..1....8..................>8c...
	defb 000h,000h,003h,080h,00fh,0c4h,01ch,0e8h,038h,068h,038h,030h,070h,000h,071h,000h,07fh,000h,07fh,018h,071h,098h,030h,034h,038h,064h,01ch,0e4h,00fh,0c2h,000h,000h	; 8c80  ........8h80p.q.....q.048d......
	defb 000h,000h,023h,0feh,031h,0feh,01bh,01ch,00fh,00ch,00eh,00ch,00eh,006h,00eh,020h,00fh,0e0h,00fh,0e0h,00eh,030h,00eh,000h,00eh,000h,01fh,040h,070h,080h,000h,000h	; 8ca0  ..#.1.......... .....0.....@p...
	defb 000h,000h,003h,080h,00fh,0c4h,01ch,0e8h,038h,068h,038h,030h,070h,000h,070h,000h,070h,0f0h,073h,038h,072h,018h,030h,018h,038h,038h,01ch,0f0h,00fh,0e0h,000h,000h	; 8cc0  ........8h80p.p.p.s8r.0.88......
	defb 000h,000h,060h,0f0h,033h,0c0h,01fh,000h,01eh,000h,00eh,000h,00eh,000h,00eh,0f8h,00fh,00ch,00eh,006h,00eh,006h,00eh,006h,00eh,00ch,01dh,00ch,070h,098h,000h,00ch	; 8ce0  ..`.3.......................p...
	defb 000h,000h,010h,081h,019h,082h,00fh,006h,00eh,006h,00eh,00ch,00eh,03ch,00fh,0f8h,00fh,0c0h,00eh,020h,00eh,030h,00eh,018h,00eh,018h,01dh,01ah,070h,08eh,000h,000h	; 8d00  .............<..... .0......p...
	defb 000h,000h,010h,0e0h,019h,080h,00fh,000h,00eh,000h,00eh,000h,00eh,000h,00eh,000h,00eh,006h,00eh,00ch,00eh,00ch,00eh,00ch,00fh,01ch,01dh,09ch,070h,0feh,000h,000h	; 8d20  ............................p...
	defb 000h,000h,007h,0e0h,01fh,0f8h,039h,09ch,031h,08ch,071h,08eh,071h,08eh,071h,08eh,079h,09eh,079h,09eh,079h,09eh,039h,09ch,031h,08ch,073h,0ceh,024h,064h,000h,000h	; 8d40  ......9.1.q.q.q.y.y.y.9.1.s.$d..
	defb 000h,000h,000h,0e0h,011h,0f0h,00bh,038h,00eh,01ch,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00ch,00eh,018h,00eh,018h,00eh,010h,00eh,012h,01dh,01eh,070h,08ch,000h,000h	; 8d60  .......8....................p...
	defb 000h,000h,001h,0c0h,003h,0e0h,006h,030h,00ch,018h,01ch,01ch,018h,00ch,038h,00eh,078h,00fh,038h,00eh,018h,00ch,01ch,01ch,00ch,018h,006h,030h,003h,0e0h,000h,000h	; 8d80  .......0......8.x.8........0....
	defb 000h,000h,031h,0e0h,01bh,0f0h,00fh,038h,00eh,01ch,00eh,00eh,00eh,00eh,00eh,00eh,00eh,08ch,00eh,0d8h,00eh,070h,00eh,000h,00eh,000h,01dh,000h,070h,080h,000h,000h	; 8da0  ..1....8.............p......p...
	defb 000h,000h,018h,0e0h,009h,0f0h,00fh,038h,00eh,01ch,00eh,00eh,00eh,00eh,00eh,00eh,00eh,08ch,00eh,0d8h,00eh,070h,00eh,018h,00eh,018h,01dh,01ah,070h,08ch,000h,000h	; 8dc0  .......8.............p......p...
	defb 000h,000h,001h,0e8h,007h,0f8h,01eh,008h,03ch,000h,03ch,000h,03eh,000h,01fh,0f0h,00fh,0f8h,000h,01ch,060h,00ch,030h,00ch,030h,01ch,058h,038h,04fh,0f0h,000h,000h	; 8de0  ........<.<.>.......`.0.0.X8O...
	defb 000h,000h,07fh,0feh,07bh,0beh,033h,09ch,033h,084h,023h,084h,023h,084h,023h,084h,013h,088h,003h,080h,003h,080h,003h,080h,007h,080h,01fh,0d0h,033h,0e0h,000h,000h	; 8e00  ....{.3.3.#.#.#.............3...
	defb 000h,000h,030h,046h,018h,06ch,018h,03ch,00ch,03ch,01ch,01ch,018h,01ch,030h,01ch,030h,01ch,070h,01ch,070h,01ch,078h,01ch,03ch,03ch,01fh,0fch,007h,0c6h,000h,000h	; 8e20  ..0F.l.<.<....0.0.p.p.x.<<......
	defb 000h,000h,07ch,01eh,07eh,03eh,038h,00ch,038h,00ch,038h,00ch,01ch,018h,01ch,018h,00eh,030h,00eh,030h,007h,060h,007h,060h,003h,0c0h,003h,0c0h,00fh,0f0h,000h,000h	; 8e40  ..|.~>8.8.8......0.0.`.`........
	defb 000h,000h,030h,046h,018h,06ch,01ch,038h,018h,038h,030h,038h,030h,038h,030h,078h,018h,0f8h,00fh,0b8h,000h,038h,000h,038h,000h,038h,010h,07ch,00fh,0feh,000h,000h	; 8e60  ..0F.l.8.808080x.....8.8.8.|....
	defb 007h,0f0h,01fh,0fch,01fh,0fch,039h,0ceh,020h,082h,021h,0c2h,023h,0e2h,07fh,07eh,07eh,03fh,07eh,0bfh,07fh,0ffh,02ah,0aah,005h,050h,005h,050h,005h,050h,001h,040h	; 8e80  ......9. .!.#..~~?~...*..P.P.P.@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,001h,000h,00bh,0a0h,001h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ea0  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,088h,010h,000h,000h,080h,000h,080h,000h,080h,01bh,06ch,000h,080h,000h,080h,020h,000h,000h,082h,000h,000h,000h,000h,000h,000h	; 8ec0  .................l.... .........
	defb 000h,080h,000h,000h,000h,088h,010h,014h,028h,088h,010h,080h,000h,080h,001h,0c0h,0d7h,0fah,001h,0c0h,020h,080h,050h,082h,020h,085h,000h,082h,000h,000h,000h,080h	; 8ee0  ........(........... .P. .......
	defb 000h,080h,000h,088h,010h,000h,000h,022h,044h,000h,000h,008h,012h,020h,000h,000h,080h,005h,020h,000h,002h,022h,088h,000h,000h,009h,020h,000h,000h,082h,000h,080h	; 8f00  ......."D.... .... ..".... .....
	defb 000h,000h,003h,006h,001h,0fch,000h,0f8h,000h,070h,000h,070h,010h,070h,008h,070h,01ch,070h,038h,070h,070h,070h,070h,070h,070h,070h,038h,0f8h,01fh,08eh,000h,000h	; 8f20  .........p.p.p.p.p8ppppppp8.....
	defb 000h,000h,000h,000h,000h,000h,00ch,000h,01eh,000h,012h,000h,07bh,000h,0cfh,0ffh,0cfh,0ffh,07bh,01ah,012h,012h,01eh,007h,00ch,000h,000h,000h,000h,000h,000h,000h	; 8f40  ............{.....{.............
	defb 000h,000h,001h,0c0h,003h,0e0h,006h,030h,00ch,018h,01ch,01ch,018h,00ch,038h,00eh,078h,00fh,038h,00eh,018h,00ch,01ch,01ch,00ch,098h,006h,064h,003h,0b8h,000h,000h	; 8f60  .......0......8.x.8........d....
	defb 000h,000h,00fh,0feh,01fh,01eh,01ch,00eh,018h,01ch,018h,038h,030h,070h,000h,0e0h,001h,0c0h,003h,082h,007h,006h,00eh,004h,00ch,00eh,03eh,01eh,05fh,0fch,000h,000h	; 8f80  ...........80p............>._...
	defb 000h,000h,063h,023h,031h,096h,031h,09eh,031h,08eh,031h,08eh,063h,00eh,063h,00eh,063h,00eh,063h,00eh,033h,04eh,033h,04eh,019h,09eh,009h,0beh,006h,063h,000h,000h	; 8fa0  ..c#1.1.1.1.c.c.c.c.3N3N.....c..

; ----------------------------------------------------------------------
; DATOS letras_estrechas: Cuatro de 8x16: I, dos puntos, punto y guion
;   (0x45-0x48)
;   0x8fc0..0x9000  (64 bytes)
DATA_letras_estrechas:
	defb 000h,063h,036h,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,03ch,046h,000h	; 8fc0  .c6..........<F.
	defb 000h,000h,000h,000h,008h,01ch,008h,000h,000h,000h,008h,01ch,008h,000h,000h,000h	; 8fd0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,01ch,008h	; 8fe0  ................
	defb 000h,000h,000h,000h,000h,000h,03eh,07ch,0f8h,000h,000h,000h,000h,000h,000h,000h	; 8ff0  ......>|........

; ======================================================================
; CODIGO 0x9000..0x922b  (555 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL BUCLE DEL JUEGO =====
; ----------------------------------------------------------------------
v_juega:
	jp bucle		;9000   ; el bucle
v_da_la_vuelta:
	jp da_la_vuelta		;9003   ; le da la vuelta al heroe
v_dibuja_heroe:
	jp dibuja_heroe		;9006   ; dibuja al heroe
v_sigue:
	jp sigue		;9009   ; la segunda mitad del bucle, tras el dragon o el mago
v_anima:
	jp anima		;900c   ; casillas animadas
v_anima_dragon:
	jp anima_dragon		;900f   ; solo las del dragon
v_azar:
	jp azar		;9012   ; un byte al azar
v_hay_sitio:
	jp hay_sitio		;9015   ; si el heroe esta pegado al borde, no sale enemigo
v_dibuja:
	jp dibuja		;9018   ; un dibujo con mascara
v_espeja:
	jp espeja		;901b   ; un dibujo, del reves
v_pinta_sala:
	jp pinta_sala		;901e   ; el fondo
bucle:		; Una vuelta: mandos, fondo, enemigo, heroe, pantalla y lo que haya pasado
	call mueve_heroe		;9021   ; mandos y movimiento
	call pinta_sala		;9024   ; el trozo del mapa que se ve
	call v_enemigos		;9027   ; el enemigo
	call dibuja_heroe		;902a   ; el heroe
	call v_vuelca		;902d   ; a la pantalla del MSX
	ld a,(05b12h)		;9030   ; lo ha tocado algo
	and a			;9033   ; 0x5B12 distinto de 0
	jp nz,v_muere		;9034   ; una vida menos
	ld hl,059c0h		;9037   ; los atributos de la fila 14: el suelo
	ld a,(05b00h)		;903a   ; la X del heroe
	srl a		;903d   ; a columnas
	srl a		;903f
	srl a		;9041
	inc a			;9043   ; la del medio
	ld e,a			;9044
	ld d,000h		;9045
	add hl,de			;9047   ; la casilla que pisa
	ld a,(hl)			;9048   ; sin color no hay suelo
	cp 000h		;9049
	jp z,cae_por_hueco		;904b   ; se cae
mira_sitios:		; Los dos sitios donde pasa algo
	ld hl,09937h		;904e   ; la tabla
	ld b,002h		;9051
un_sitio:
	ld e,(hl)			;9053   ; la posicion
	inc hl			;9054
	ld d,(hl)			;9055
	inc hl			;9056
	ld a,(hl)			;9057   ; y la rutina
	inc hl			;9058
	ld c,(hl)			;9059
	inc hl			;905a
	push hl			;905b
	ld l,a			;905c   ; en HL
	ld h,c			;905d
	push hl			;905e   ; guarda la rutina
	ld hl,(05b13h)		;905f   ; la posicion en el castillo
	and a			;9062
	sbc hl,de		;9063   ; cuanto falta
	ex de,hl			;9065
	pop hl			;9066   ; recupera la rutina
	ld a,e			;9067   ; cero: es aqui
	or d			;9068   ; es esta
	pop de			;9069   ; y la tabla
	jr nz,otro_sitio		;906a
	jp (hl)			;906c   ; salta a 0x5D94 o a 0x5D97, que vuelven a 0x9009
otro_sitio:
	ex de,hl			;906d
	djnz un_sitio		;906e
sigue:
	ld a,(05b1eh)		;9070   ; lleva la estrella del mago
	and a			;9073   ; 0x5B1E distinto de 0
	jp z,mira_calavera		;9074   ; no
	ld a,(05b1fh)		;9077   ; el destello, uno de cuatro
	inc a			;907a   ; el dibujo siguiente
	and 003h		;907b
	ld (05b1fh),a		;907d   ; el siguiente
	add a,03ch		;9080   ; letras 0x3C a 0x3F
	ld b,001h		;9082
	ld hl,0508fh		;9084   ; en la pagina izquierda del libro
	call v_escribe_letra		;9087   ; lo escribe
	call v_vuelca_icono		;908a   ; al VDP
mira_calavera:
	call anima		;908d   ; anima las casillas
	ld a,038h		;9090   ; el color de las calaveras
	call hay_color		;9092   ; hay una debajo del heroe
	jp z,coge_calavera		;9095   ; si: la coge
	jp bucle		;9098   ; y otra vuelta
anima:		; Cambia el bit 0 de las casillas de la lista: por eso van por parejas
	ld hl,0993fh		;909b   ; antorchas, fuente, tesoro y mago
	ld b,031h		;909e   ; 49 direcciones
anima_casilla:
	ld e,(hl)			;90a0
	inc hl			;90a1
	ld d,(hl)			;90a2
	inc hl			;90a3
	ld a,(de)			;90a4   ; la casilla que hay
	xor 001h		;90a5   ; la pareja
	ld (de),a			;90a7   ; la otra de la pareja
	djnz anima_casilla		;90a8
	ld a,(05b10h)		;90aa   ; una vez si y otra no
	xor 001h		;90ad
	ld (05b10h),a		;90af   ; lo recuerda
	ret z			;90b2   ; el dragon va a la mitad de velocidad
anima_dragon:
	ld hl,099a1h		;90b3
	ld b,009h		;90b6   ; nueve casillas: la cabeza
anima_casilla_dragon:
	ld e,(hl)			;90b8
	inc hl			;90b9
	ld d,(hl)			;90ba
	inc hl			;90bb
	ld a,(de)			;90bc   ; la otra de la pareja
	xor 001h		;90bd
	ld (de),a			;90bf
	djnz anima_casilla_dragon		;90c0
	ret			;90c2
coge_calavera:		; Busca en las columnas que se ven la primera con el color de las calaveras, y la quita
	ld hl,(05b04h)		;90c3   ; desde el borde izquierdo
	ld b,000h		;90c6   ; cuenta columnas
busca_calavera:
	ld a,(hl)			;90c8
	inc hl			;90c9
	cp 0ffh		;90ca   ; fin de columna
	jp z,otra_columna		;90cc   ; no esta en esta columna
	ld a,(hl)			;90cf   ; el atributo
	cp 038h		;90d0   ; el de la calavera
	jp z,quita_calavera		;90d2   ; es esta
	inc hl			;90d5
	inc hl			;90d6
	jp busca_calavera		;90d7
otra_columna:
	inc b			;90da
	ld a,b			;90db   ; la columna siguiente
	cp 01fh		;90dc   ; 31 columnas; si no aparece, nada
	jp z,bucle		;90de
	jp busca_calavera		;90e1
quita_calavera:
	ld (hl),000h		;90e4   ; negra
	inc hl			;90e6
	ld (hl),000h		;90e7   ; y casilla vacia
	ld hl,05be1h		;90e9   ; la cuenta
	ld a,(hl)			;90ec   ; 0x5BE1
	inc a			;90ed
	ld (hl),a			;90ee
	cp 014h		;90ef   ; las 20
	jp nz,bucle		;90f1   ; aun no
	ld a,03bh		;90f4   ; la calavera
	ld hl,0508fh		;90f6   ; en la pagina izquierda del libro
	ld b,001h		;90f9
	call v_escribe_letra		;90fb   ; la calavera del libro
	call v_vuelca_icono		;90fe   ; al VDP
	ld a,001h		;9101   ; el mago ya las puede ver
	ld (05b22h),a		;9103   ; 0x5B22
	ld hl,099fbh		;9106   ; las casillas del mago que se animan
	ld de,09961h		;9109   ; en la lista
	ld bc,00010h		;910c   ; 16 bytes: siete direcciones y lo que hay detras
	ldir		;910f
	jp bucle		;9111
azar:		; Un byte al azar: el siguiente de la ROM del MSX, de 0x0000 a 0x1FFF
	push hl			;9114
	push bc			;9115
	ld hl,(05b27h)		;9116   ; por donde va
	ld b,(hl)			;9119
	inc hl			;911a   ; para la proxima
	ld a,01fh		;911b   ; no pasa de 0x1FFF
	and h			;911d
	ld h,a			;911e
	ld a,b			;911f   ; el byte leido
	ld (05b27h),hl		;9120   ; aqui cambia 0x5B28, que es ademas lo que se resta al morir (0x6157)
	pop bc			;9123
	pop hl			;9124
	ret			;9125
dibuja_heroe:		; El dibujo que le toca segun la postura
	ld a,(05b02h)		;9126   ; la postura
	ld hl,06e80h		;9129   ; agachado
	ld de,01803h		;912c   ; 24 lineas, 3 columnas
	rra			;912f
	jp c,en_su_sitio		;9130   ; bit 0
	ld de,02002h		;9133   ; en la cuerda: 32 lineas, 2 columnas
	ld hl,0992fh		;9136   ; sus dibujos
	rra			;9139
	rra			;913a
	jp c,dibujo_por_numero		;913b   ; bit 2
	ld de,02004h		;913e   ; la patada: 32 lineas, 4 columnas
	ld hl,06d80h		;9141
	rra			;9144
	jp c,en_su_sitio		;9145   ; bit 3
	ld de,02003h		;9148   ; andando, de pie o saltando
	ld hl,098eeh		;914b   ; sus nueve dibujos
dibujo_por_numero:
	ld a,(05b03h)		;914e   ; el numero del dibujo
	add a,a			;9151   ; dos bytes por dibujo
	ld c,a			;9152
	ld b,000h		;9153
	add hl,bc			;9155   ; la entrada de la lista
	ld c,(hl)			;9156   ; su direccion
	inc hl			;9157
	ld h,(hl)			;9158
	ld l,c			;9159
en_su_sitio:
	ld a,007h		;915a   ; blanco
	push de			;915c
	pop bc			;915d   ; el tamano, a BC
	ld de,(05b00h)		;915e   ; X e Y

; ----------------------------------------------------------------------
; --- El dibujo con mascara: HL dibujo, DE X e Y, B lineas, C columnas, A color. La mascara va detras del dibujo
; ----------------------------------------------------------------------
dibuja:
	ld (09230h),hl		;9162   ; guarda los datos en 0x922B-0x9231
	ld (0922bh),de		;9165
	ld (0922dh),bc		;9169
	ld (0922fh),a		;916d   ; el color
	ex de,hl			;9170
	add hl,bc			;9171   ; la Y del pie
	ld a,h			;9172   ; no puede pasar de 128
	cp 081h		;9173   ; no cabe: no se dibuja
	ret nc			;9175
	ld a,001h		;9176
	ld (09232h),a		;9178   ; cuantas filas de casillas ocupa
	ld bc,(0922bh)		;917b   ; X e Y
	ld a,b			;917f   ; la linea
	call direccion_de_pixel		;9180   ; la direccion en la pantalla
	jr dibuja_ya		;9183
direccion_de_pixel:		; De C (X) y A (Y) a la direccion en la pantalla del Spectrum, en HL
	ld b,a			;9185
	and a			;9186   ; los bits de la Y
	rra			;9187
	scf			;9188
	rra			;9189
	and a			;918a
	rra			;918b
	xor b			;918c   ; los tres bits de la linea
	and 0f8h		;918d   ; los de la fila
	xor b			;918f   ; mezclados
	ld h,a			;9190   ; la mitad alta
	ld a,c			;9191
	rlca			;9192   ; y los de la X
	rlca			;9193
	rlca			;9194
	xor b			;9195   ; las tres de la fila
	and 0c7h		;9196
	xor b			;9198
	rlca			;9199
	rlca			;919a   ; la mitad baja
	ld l,a			;919b
	ld a,c			;919c   ; el pixel dentro del byte, que aqui no se usa: todo se mueve de 8 en 8
	and 007h		;919d
	ret			;919f
dibuja_ya:
	push hl			;91a0
	ld hl,(09230h)		;91a1   ; el dibujo
	push hl			;91a4
	ld a,(0922dh)		;91a5   ; columnas
	ld b,a			;91a8
	ld a,(0922eh)		;91a9   ; lineas
	ld c,a			;91ac
	xor a			;91ad
multiplica:		; Columnas por lineas: lo que ocupa el dibujo
	add a,c			;91ae
	djnz multiplica		;91af
	ld c,a			;91b1
	add hl,bc			;91b2   ; detras, la mascara
	ex de,hl			;91b3
	exx			;91b4   ; el dibujo, en el DE de los otros registros
	pop de			;91b5
	exx			;91b6
	pop hl			;91b7
	push hl			;91b8
	ld a,(0922eh)		;91b9   ; las lineas
	ld c,a			;91bc
linea_con_mascara:
	push hl			;91bd
	ld a,(0922dh)		;91be
	ld b,a			;91c1
byte_con_mascara:
	ld a,(de)			;91c2   ; la mascara
	cpl			;91c3
	and (hl)			;91c4   ; abre el hueco en el fondo
	ld (hl),a			;91c5
	exx			;91c6
	ld a,(de)			;91c7   ; el dibujo
	inc de			;91c8   ; el dibujo avanza por su lado
	exx			;91c9   ; dentro del hueco
	or (hl)			;91ca
	ld (hl),a			;91cb
	inc hl			;91cc
	inc de			;91cd
	djnz byte_con_mascara		;91ce
	pop hl			;91d0
	ld a,c			;91d1
	cp 001h		;91d2   ; era la ultima linea
	jp z,colorea_dibujo		;91d4   ; ya no baja mas
	ld a,h			;91d7   ; la linea de abajo
	and 007h		;91d8
	cp 007h		;91da   ; la ultima linea de la casilla
	jp z,fila_de_abajo		;91dc
	inc h			;91df   ; 256 bytes mas
	jp quedan_lineas		;91e0
fila_de_abajo:
	ld a,(09232h)		;91e3   ; otra fila de casillas
	inc a			;91e6
	ld (09232h),a		;91e7   ; lo recuerda para el color
	push de			;91ea
	ld de,006e0h		;91eb   ; la cuenta de 0x888A
	and a			;91ee   ; la fila de abajo
	sbc hl,de		;91ef
	pop de			;91f1
	ld a,h			;91f2
	and 007h		;91f3   ; ha cambiado de tercio
	jp z,quedan_lineas		;91f5
	ld a,007h		;91f8
	add a,h			;91fa   ; si no, siete lineas mas abajo
	ld h,a			;91fb
quedan_lineas:
	dec c			;91fc
	jp nz,linea_con_mascara		;91fd
colorea_dibujo:
	pop hl			;9200
	call atributo_de		;9201   ; los atributos
	ld a,(09232h)		;9204   ; las filas que ha ocupado
	ld c,a			;9207
	ld de,00020h		;9208   ; 32 columnas
colorea_fila:
	ld a,(0922dh)		;920b
	ld b,a			;920e
	ld a,(0922fh)		;920f   ; el color
	push hl			;9212
colorea_columna:
	ld (hl),a			;9213   ; un atributo
	inc hl			;9214
	djnz colorea_columna		;9215
	pop hl			;9217
	add hl,de			;9218
	dec c			;9219
	jp nz,colorea_fila		;921a
	ret			;921d
atributo_de:		; De la direccion del dibujo a la de su atributo
	ld a,h			;921e
	and 008h		;921f   ; el tercio
	srl a		;9221
	srl a		;9223
	srl a		;9225
	or 058h		;9227   ; 0x58, 0x59 o 0x5A
	ld h,a			;9229
	ret			;922a

; ----------------------------------------------------------------------
; DATOS datos_del_dibujo: X e Y; columnas y lineas; color; direccion; filas de
;   casillas; y en 0x9233 los cuadros que quedan de salto, patada o agachado
;   0x922b..0x9235  (10 bytes)
DATA_datos_del_dibujo:
	defb 000h,000h	; 922b
	defb 018h,010h	; 922d
	defb 007h,000h	; 922f
	defb 0b0h,000h	; 9231
	defb 000h,001h	; 9233

; ======================================================================
; CODIGO 0x9235..0x9808  (1491 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; --- Darse la vuelta: no hay dibujos de los dos lados, se espejan en la memoria
; ----------------------------------------------------------------------
da_la_vuelta:
	ld a,(05b08h)		;9235
	xor 001h		;9238   ; el otro lado
	ld (05b08h),a		;923a   ; queda dicho
	ld bc,0f003h		;923d   ; los del heroe andando, tres columnas: 240 filas
	ld hl,066c0h		;9240
	call espeja		;9243   ; y sus mascaras
	ld bc,0f003h		;9246   ; y otras 240. FALLO: hacen falta 512. Las 32 ultimas, la mascara del ultimo dibujo (0x6C60), no se espejan nunca
	ld hl,06990h		;9249
	call espeja		;924c   ; todas menos una
	ld bc,04003h		;924f   ; de pie
	ld hl,06cc0h		;9252
	call espeja		;9255   ; con su mascara
	ld bc,04004h		;9258   ; la patada, cuatro columnas
	ld hl,06d80h		;925b
	call espeja		;925e   ; con su mascara
	ld hl,06e80h		;9261   ; agachado
	ld bc,03003h		;9264
	call espeja		;9267   ; con su mascara
	ld bc,0c002h		;926a   ; en la cuerda, dos columnas
	ld hl,09c40h		;926d   ; los tres dibujos y sus mascaras
espeja:		; B filas de C bytes desde HL, del reves
	ld (0922bh),bc		;9270   ; el tamano
	ld a,(0922ch)		;9274
espeja_fila:
	ex af,af'			;9277
	ld d,h			;9278   ; DE, el primer byte
	ld e,l			;9279
	ld a,(0922bh)		;927a   ; los bytes de la fila
	ld c,a			;927d
	ld b,000h		;927e
	add hl,bc			;9280   ; HL, el siguiente al ultimo
	push hl			;9281
espeja_pareja:
	dec hl			;9282
	ld a,(de)			;9283   ; el de la izquierda
	ld c,(hl)			;9284   ; y el de la derecha
	ld b,0feh		;9285   ; un cero marca cuando han salido los ocho bits
gira_bits:
	sla c		;9287   ; a la vez uno por cada punta
	rra			;9289
	rl b		;928a
	jp c,gira_bits		;928c   ; hasta que salga el cero
	ld (de),a			;928f   ; a la izquierda, el derecho del reves
	ld a,l			;9290
	sub e			;9291   ; lo que separa las dos puntas
	jp z,otra_fila_espejo		;9292   ; era el byte del medio
	ld (hl),b			;9295   ; y a la derecha, el izquierdo
	cp 001h		;9296   ; no queda nada en medio
	jp z,otra_fila_espejo		;9298
	inc de			;929b
	jp espeja_pareja		;929c
otra_fila_espejo:
	pop hl			;929f
	ex af,af'			;92a0
	dec a			;92a1
	jp nz,espeja_fila		;92a2   ; quedan filas
	ret			;92a5

; ----------------------------------------------------------------------
; --- El fondo: 32 columnas del mapa
; ----------------------------------------------------------------------
pinta_sala:
	ld hl,04000h		;92a6   ; borra el dibujo
	push hl			;92a9
	ld de,04001h		;92aa
	ld bc,00fffh		;92ad
	ld (hl),l			;92b0
	ldir		;92b1
	ld hl,05800h		;92b3   ; y los atributos
	ld de,05801h		;92b6
	ld bc,001ffh		;92b9
	ld (hl),l			;92bc
	ldir		;92bd
	pop hl			;92bf
	ld de,(05b04h)		;92c0   ; la columna del borde izquierdo
	ld b,000h		;92c4   ; la columna de la pantalla
una_casilla:		; Tres bytes: sitio, atributo y casilla
	ld a,(de)			;92c6
	inc de			;92c7
	cp 0ffh		;92c8   ; fin de la columna
	jp z,columna_siguiente		;92ca
	ld c,a			;92cd
	and 00fh		;92ce   ; el tercio
	or 040h		;92d0   ; la parte alta de la direccion
	ld h,a			;92d2   ; 0x40 a 0x4F: solo los dos tercios de arriba
	ld a,c			;92d3
	and 0e0h		;92d4   ; la fila dentro del tercio
	or b			;92d6   ; y la columna
	ld l,a			;92d7   ; la direccion en la pantalla
	ld a,(de)			;92d8
	inc de			;92d9   ; el atributo
	ld c,a			;92da
	ld a,(de)			;92db   ; la casilla
	inc de			;92dc
	push de			;92dd
	push hl			;92de
	ld l,a			;92df
	ld h,000h		;92e0   ; ocho bytes por casilla
	add hl,hl			;92e2
	add hl,hl			;92e3
	add hl,hl			;92e4
	ld de,07000h		;92e5   ; el primer juego de casillas
	rl c		;92e8   ; el bit 7 del atributo
	jr nc,casilla_encontrada		;92ea   ; del primero
	ld d,078h		;92ec   ; el segundo, en 0x7800
casilla_encontrada:
	add hl,de			;92ee   ; la casilla
	srl c		;92ef   ; el atributo, sin ese bit
	pop de			;92f1
	push bc			;92f2
	ld b,008h		;92f3   ; ocho lineas
	ex de,hl			;92f5
linea_de_mapa:
	ld a,(de)			;92f6
	ld (hl),a			;92f7
	inc h			;92f8
	inc de			;92f9
	djnz linea_de_mapa		;92fa
	dec h			;92fc
	call atributo_de		;92fd   ; su atributo
	pop bc			;9300
	ld (hl),c			;9301   ; el atributo
	pop de			;9302
	jp una_casilla		;9303
columna_siguiente:
	inc b			;9306
	ld a,b			;9307
	and 020h		;9308   ; 32 columnas
	jp z,una_casilla		;930a   ; quedan columnas
	ld bc,(05b00h)		;930d   ; donde esta el heroe
	ld a,b			;9311
	call direccion_de_pixel		;9312   ; su direccion
	call atributo_de		;9315   ; y la de sus atributos
	ld de,09900h		;9318   ; guarda los atributos que tapa: 3 x 4 casillas
	ld b,004h		;931b   ; cuatro filas
fila_tapada:
	ld c,003h		;931d
L_931F:
	ld a,(hl)			;931f   ; tres columnas
	ld (de),a			;9320
	inc de			;9321
	inc l			;9322
	dec c			;9323
	jr nz,L_931F		;9324
	push de			;9326
	ld de,0001dh		;9327   ; la fila de abajo
	add hl,de			;932a
	pop de			;932b
	djnz fila_tapada		;932c
	ret			;932e

; ----------------------------------------------------------------------
; --- El heroe: segun la postura
; ----------------------------------------------------------------------
mueve_heroe:
	ld a,(05b02h)		;932f
	rra			;9332
	jp c,sigue_agachado		;9333   ; agachado
	rra			;9336
	jp c,sigue_salto		;9337   ; en un salto
	rra			;933a
	jp c,en_la_cuerda		;933b   ; en la cuerda
	rra			;933e
	jp c,sigue_patada		;933f   ; dando una patada
	call v_mandos		;9342   ; los mandos
	ld c,a			;9345
	bit 4,a		;9346   ; patada
	jp nz,da_patada		;9348
	bit 3,a		;934b   ; salto
	jp nz,salta		;934d
	bit 2,a		;9350   ; agacharse
	jp nz,se_agacha		;9352
	rra			;9355
	jp c,a_la_derecha		;9356   ; a la derecha
	rra			;9359
	jp c,a_la_izquierda		;935a   ; a la izquierda
	ld a,(05b02h)		;935d   ; nada pulsado
	bit 2,a		;9360
	ret nz			;9362
	ld a,008h		;9363   ; el dibujo de estar de pie
	ld (05b03h),a		;9365
	ret			;9368

; ----------------------------------------------------------------------
; --- Andar. El heroe va por el centro y se mueve el castillo; en las puntas de cada sala se mueve el
; ----------------------------------------------------------------------
a_la_derecha:
	ld a,(05b08h)		;9369
	and a			;936c   ; 0x5B08: 1 es a la izquierda
	jp nz,da_la_vuelta		;936d   ; miraba al otro lado: solo se vuelve
	ld a,(05b07h)		;9370   ; esta en la punta izquierda de la sala
	and a			;9373   ; 0x5B07
	jp nz,vuelve_del_borde_izquierdo		;9374
	ld a,(05b06h)		;9377   ; esta en la derecha
	and a			;937a   ; 0x5B06
	jp nz,anda_punta_derecha		;937b
corre_castillo_derecha:
	call mira_tope_derecho		;937e   ; el castillo no pasa de aqui
	jp z,entra_punta_derecha		;9381
	call columna_a_la_derecha		;9384   ; una columna del mapa
	ld hl,05b0dh		;9387   ; el enemigo se queda atras
	dec (hl)			;938a   ; una columna menos en la pantalla
	ld hl,05b1ch		;938b   ; y los restos del demonio
	ld a,(hl)			;938e
	sub 008h		;938f   ; 8 pixeles
	ld (hl),a			;9391
	jp nc,paso		;9392   ; siguen en la pantalla
	xor a			;9395
	ld (05b1bh),a		;9396   ; 0x5B1B: ya no hay
paso:
	ld hl,05b03h		;9399   ; el dibujo siguiente
	ld a,(hl)			;939c
	inc a			;939d   ; de 0 a 7
	and 007h		;939e
	ld (hl),a			;93a0
	ld c,a			;93a1
	dec hl			;93a2   ; la postura
	ld a,(hl)			;93a3
	and a			;93a4
	ret nz			;93a5   ; solo suena si anda
	ld b,003h		;93a6   ; uno de cada cuatro
	ld a,b			;93a8
	and c			;93a9
	cp b			;93aa
	jp z,v_ruido		;93ab   ; la pisada, muy corta
	ret			;93ae
vuelve_del_borde_izquierdo:
	ld hl,05b00h		;93af   ; hasta el centro anda el
	ld a,(hl)			;93b2   ; la X
	cp 070h		;93b3
	jp z,suelta_izquierda		;93b5
	add a,008h		;93b8
	ld (hl),a			;93ba
	jp paso		;93bb
suelta_izquierda:
	xor a			;93be   ; y desde ahi, el castillo
	ld (05b07h),a		;93bf   ; ya no esta en la punta
	jp corre_castillo_derecha		;93c2
anda_punta_derecha:
	ld a,(05b00h)		;93c5
	cp 0d8h		;93c8   ; la pared
	ret z			;93ca   ; no se mueve
ocho_a_la_derecha:
	add a,008h		;93cb
	ld (05b00h),a		;93cd   ; la X nueva
	jp paso		;93d0
entra_punta_derecha:
	ld a,001h		;93d3   ; ahora anda el
	ld (05b06h),a		;93d5   ; 0x5B06
	ld a,(05b00h)		;93d8
	jp ocho_a_la_derecha		;93db
a_la_izquierda:		; Lo mismo hacia el otro lado
	ld a,(05b08h)		;93de
	and a			;93e1   ; 0x5B08: 0 es a la derecha
	jp z,da_la_vuelta		;93e2   ; miraba al otro lado
	ld a,(05b06h)		;93e5   ; esta en la punta derecha
	and a			;93e8   ; 0x5B06
	jp nz,vuelve_del_borde_derecho		;93e9
	ld a,(05b07h)		;93ec   ; esta en la izquierda
	and a			;93ef   ; 0x5B07
	jp nz,anda_punta_izquierda		;93f0
corre_castillo_izquierda:
	call mira_tope_izquierdo		;93f3   ; el castillo no pasa de aqui
	jp z,entra_punta_izquierda		;93f6
	call columna_a_la_izquierda		;93f9   ; una columna del mapa
	ld hl,05b0dh		;93fc   ; el enemigo
	inc (hl)			;93ff   ; una columna mas en la pantalla
	ld hl,05b1ch		;9400   ; y los restos del demonio
	ld a,(hl)			;9403
	add a,008h		;9404   ; 8 pixeles
	ld (hl),a			;9406
	jp nc,paso		;9407
	xor a			;940a
	ld (05b1bh),a		;940b
	jp paso		;940e
vuelve_del_borde_derecho:
	ld hl,05b00h		;9411
	ld a,(hl)			;9414   ; la X
	cp 070h		;9415
	jp z,suelta_derecha		;9417
	sub 008h		;941a   ; hasta el centro
	ld (hl),a			;941c
	jp paso		;941d
suelta_derecha:
	xor a			;9420
	ld (05b06h),a		;9421   ; ya no esta en la punta
	jp corre_castillo_izquierda		;9424
anda_punta_izquierda:
	ld a,(05b00h)		;9427
	cp 010h		;942a   ; la pared
	ret z			;942c   ; no se mueve
ocho_a_la_izquierda:
	sub 008h		;942d
	ld (05b00h),a		;942f   ; la X nueva
	jp paso		;9432
entra_punta_izquierda:
	ld a,001h		;9435
	ld (05b07h),a		;9437   ; 0x5B07
	ld a,(05b00h)		;943a
	jp ocho_a_la_izquierda		;943d

; ----------------------------------------------------------------------
; --- El salto: cuatro cuadros subiendo y cuatro bajando
; ----------------------------------------------------------------------
salta:
	and 003h		;9440   ; hacia un lado
	ld (05be7h),a		;9442   ; lo recuerda para todo el salto
	jp z,empieza_salto		;9445   ; en el sitio
	ld e,a			;9448
	ld a,(05b08h)		;9449
	bit 1,e		;944c   ; si salta al otro lado, se vuelve
	jp nz,salta_a_la_izquierda		;944e
	and a			;9451
	call nz,da_la_vuelta		;9452   ; le da la vuelta
	jp empieza_salto		;9455
salta_a_la_izquierda:
	and a			;9458
	call z,da_la_vuelta		;9459   ; le da la vuelta
empieza_salto:
	ld a,002h		;945c   ; la postura
	ld (05b02h),a		;945e   ; el 2
	xor a			;9461
	ld (09233h),a		;9462   ; los cuadros
	ld c,006h		;9465   ; 6 lineas por cuadro: salta 24
	ld a,(05b09h)		;9467   ; ha bebido de la fuente
	and a			;946a
	jp z,pon_altura		;946b
	ld c,009h		;946e   ; entonces 9: salta 36
pon_altura:
	ld a,c			;9470
	ld (094c7h),a		;9471   ; al sub de 0x94C6
	ld (094e0h),a		;9474   ; y al add de 0x94DF
sigue_salto:
	ld a,(09233h)		;9477   ; un cuadro mas
	inc a			;947a
	ld (09233h),a		;947b   ; la recuerda
	cp 005h		;947e   ; los cuatro primeros sube
	jp nc,baja_en_salto		;9480   ; los otros baja
	ld a,047h		;9483   ; el color de las cuerdas
	call hay_color		;9485   ; hay una detras
	jp nz,sube_en_salto		;9488   ; no
	ld de,09900h		;948b   ; que casilla de las doce es
	and a			;948e   ; su sitio entre las guardadas
	sbc hl,de		;948f
	ld c,l			;9491
	ld a,004h		;9492   ; se agarra: la postura
	ld (05b02h),a		;9494   ; el 4
	xor a			;9497
	ld (05b03h),a		;9498   ; el primer dibujo
	ld a,(05b08h)		;949b   ; hacia donde mira
	and a			;949e
	jp z,mira_derecha		;949f
	rr c		;94a2   ; y segun la casilla, lo coloca para que las manos caigan en la cuerda
	jr nc,mira_izquierda_2		;94a4
	jp da_la_vuelta		;94a6   ; y vuelve desde alli
mira_izquierda_2:
	rr c		;94a9
	ret nc			;94ab
	call a_la_derecha		;94ac   ; dos columnas
	call a_la_derecha		;94af
	jp pinta_sala		;94b2   ; y pinta la sala otra vez
mira_derecha:
	rr c		;94b5
	ret c			;94b7
	rr c		;94b8
	jp c,a_la_derecha		;94ba   ; una columna
	call pinta_sala		;94bd
	jp da_la_vuelta		;94c0   ; o se vuelve
sube_en_salto:
	ld a,(05b01h)		;94c3
	sub 004h		;94c6   ; el 4 lo cambia 0x9471 por 6 o 9
	ld (05b01h),a		;94c8   ; la Y nueva
	ld a,(05be7h)		;94cb   ; a un lado, o en el sitio
	and a			;94ce   ; hacia arriba, sin moverse a los lados
	ret z			;94cf
mueve_en_salto:
	rra			;94d0
	jp c,a_la_derecha		;94d1   ; a la derecha
	jp a_la_izquierda		;94d4   ; a la izquierda
baja_en_salto:
	cp 009h		;94d7   ; acabo a los nueve
	jp nc,acaba_salto		;94d9
	ld a,(05b01h)		;94dc
	add a,004h		;94df   ; el 4 lo cambia 0x9474
	ld (05b01h),a		;94e1   ; la Y nueva
y_a_un_lado:
	ld a,(05be7h)		;94e4
	and a			;94e7
	ret z			;94e8
	jp mueve_en_salto		;94e9
acaba_salto:
	xor a			;94ec   ; de pie
	ld (05b02h),a		;94ed   ; la postura
	ld a,050h		;94f0   ; en el suelo
	ld (05b01h),a		;94f2   ; la Y del suelo
	jr y_a_un_lado		;94f5

; ----------------------------------------------------------------------
; --- Agacharse
; ----------------------------------------------------------------------
se_agacha:
	ld a,006h		;94f7   ; seis cuadros
	ld (09233h),a		;94f9
	ld a,001h		;94fc   ; la postura
	ld (05b02h),a		;94fe   ; el 1
	ld a,058h		;9501   ; 8 lineas mas abajo, que es mas bajo
	ld (05b01h),a		;9503   ; la Y, 0x58
sigue_agachado:
	ld a,(05b09h)		;9506   ; ya ha bebido
	and a			;9509
	jp nz,gasta_agachado		;950a
	ld hl,(05b13h)		;950d   ; la posicion en el castillo
	ld de,00040h		;9510   ; 0x40: la punta de la segunda sala
	and a			;9513   ; cuanto falta
	sbc hl,de		;9514
	ld a,h			;9516
	or l			;9517   ; no
	jp nz,gasta_agachado		;9518
	ld a,(05b00h)		;951b   ; la X
	cp 010h		;951e   ; pegado a la pared, donde esta la fuente
	jp nz,gasta_agachado		;9520
	ld a,001h		;9523   ; bebe: los saltos seran mas altos (0x9467)
	ld (05b09h),a		;9525   ; 0x5B09
	ld b,064h		;9528   ; un ruido
	call v_ruido		;952a   ; suena
gasta_agachado:
	ld a,(09233h)		;952d
	dec a			;9530   ; un cuadro menos
	ld (09233h),a		;9531
	ret nz			;9534   ; quedan cuadros
	xor a			;9535   ; de pie
	ld (05b02h),a		;9536   ; la postura
	ld a,050h		;9539
	ld (05b01h),a		;953b   ; la Y del suelo
	ret			;953e

; ----------------------------------------------------------------------
; --- La patada
; ----------------------------------------------------------------------
da_patada:
	ld a,004h		;953f   ; cuatro cuadros
	ld (09233h),a		;9541   ; la cuenta
	add a,a			;9544   ; la postura: 8
	ld (05b02h),a		;9545   ; el 8
	ld a,(05b08h)		;9548
	and a			;954b
	jp z,sigue_patada		;954c   ; a la derecha, el pie sale solo
	ld a,(05b00h)		;954f   ; a la izquierda, el dibujo empieza una columna antes
	sub 008h		;9552
	ld (05b00h),a		;9554   ; la X, 8 menos
	ld hl,(05b13h)		;9557   ; donde esta la entrada del castillo
	ld de,00006h		;955a   ; la posicion 6
	and a			;955d
	sbc hl,de		;955e   ; cuanto falta
	ld a,h			;9560
	or l			;9561
	jr nz,sigue_patada		;9562   ; no
	ld a,(05b20h)		;9564   ; con la llave
	and a			;9567   ; 0x5B20
	jr z,sigue_patada		;9568
	ld a,(05b08h)		;956a   ; y mirando a la izquierda, a la puerta
	and a			;956d
	jp nz,v_final		;956e   ; el final del juego
sigue_patada:
	ld a,(09233h)		;9571
	dec a			;9574   ; un cuadro menos
	ld (09233h),a		;9575
	ret nz			;9578   ; quedan cuadros
	xor a			;9579   ; de pie
	ld (05b02h),a		;957a   ; la postura
	ld a,(05b08h)		;957d
	and a			;9580
	ret z			;9581   ; mirando a la derecha, ya esta
	ld a,(05b00h)		;9582   ; a la izquierda, devuelve la columna
	add a,008h		;9585
	ld (05b00h),a		;9587   ; la X, 8 mas
	ret			;958a

; ----------------------------------------------------------------------
; --- En la cuerda
; ----------------------------------------------------------------------
en_la_cuerda:
	call v_mandos		;958b   ; los mandos
	bit 2,a		;958e   ; abajo
	jp nz,baja_cuerda		;9590
	bit 3,a		;9593   ; arriba
	jp nz,sube_cuerda		;9595
	rra			;9598   ; a la derecha
	jp c,suelta_por_la_derecha		;9599
	rra			;959c   ; a la izquierda
	jp c,suelta_por_la_izquierda		;959d
	ret			;95a0
sube_cuerda:
	ld a,(05b01h)		;95a1   ; 3 lineas
	sub 003h		;95a4   ; hacia arriba
	jp c,sube_de_planta		;95a6   ; se ha salido por arriba
trepa:
	ld (05b01h),a		;95a9   ; la Y nueva
	ld a,(05b03h)		;95ac
	inc a			;95af   ; cuatro dibujos
	and 003h		;95b0   ; de 0 a 3
	ld (05b03h),a		;95b2
	ret			;95b5
baja_cuerda:
	ld a,(05b01h)		;95b6
	add a,003h		;95b9   ; hacia abajo
	cp 050h		;95bb   ; el suelo
	jp c,final_de_la_cuerda		;95bd   ; aun no ha llegado
deja_la_cuerda:
	ld a,001h		;95c0   ; cae agachado
	ld (05b02h),a		;95c2   ; la postura: 1
	ld a,002h		;95c5   ; dos cuadros
	ld (09233h),a		;95c7
	ld a,058h		;95ca
	ld (05b01h),a		;95cc   ; la Y, 0x58
	ld b,019h		;95cf   ; la caida
	jp v_ruido		;95d1
final_de_la_cuerda:
	cp 030h		;95d4   ; la mitad de abajo
	jr c,trepa		;95d6   ; en la mitad de arriba sigue
	ld hl,(05b13h)		;95d8
	ld de,00060h		;95db   ; la cuerda que no llega al suelo, en 0x60
	and a			;95de   ; cuanto falta
	sbc hl,de		;95df
	ld e,a			;95e1
	ld a,h			;95e2
	or l			;95e3
	ld a,e			;95e4
	jr nz,trepa		;95e5   ; las otras si
	ld a,009h		;95e7   ; cae: 9 lineas por cuadro
	ld (094e0h),a		;95e9
	ld a,005h		;95ec   ; como en la segunda mitad de un salto
	ld (09233h),a		;95ee   ; la cuenta, a cinco: bajando
	ld a,002h		;95f1
	ld (05b02h),a		;95f3   ; la postura: 2
	xor a			;95f6   ; sin moverse a los lados
	ld (05be7h),a		;95f7
	ret			;95fa
sube_de_planta:
	xor a			;95fb
	ld (05b0ch),a		;95fc   ; sin enemigo
	ld (05b1bh),a		;95ff   ; ni restos
	ld (05b09h),a		;9602   ; y se acaba el efecto de la fuente
	ld a,(05b08h)		;9605   ; hacia donde mira
	and a			;9608
	jp nz,sube_mirando_izquierda		;9609
	call sube_a_la_del_dragon		;960c   ; salvo la cuerda de la fuente, que va aparte
	ld hl,099b3h		;960f   ; las seis salidas, segun la posicion
	call busca_en_tabla		;9612
	ld a,(05b26h)		;9615   ; no esta en la tabla
	and a			;9618
	ret nz			;9619
	ld (05b04h),hl		;961a   ; la columna del mapa en la planta de arriba
	ld hl,(05b13h)		;961d   ; cada planta son 192 columnas
	ld de,000c0h		;9620
	add hl,de			;9623
	ld (05b13h),hl		;9624   ; la posicion nueva
	call a_la_derecha		;9627   ; lo aparta del hueco
	call a_la_derecha		;962a
	jp deja_la_cuerda		;962d   ; en el suelo
sube_mirando_izquierda:
	call sube_a_la_del_dragon		;9630
	ld hl,099cbh		;9633   ; las salidas mirando a la izquierda, una columna mas alla
	call busca_en_tabla		;9636
	ld a,(05b26h)		;9639
	and a			;963c
	ret nz			;963d
	ld (05b04h),hl		;963e   ; la columna del mapa
	ld hl,(05b13h)		;9641
	ld de,000c0h		;9644
	add hl,de			;9647
	ld (05b13h),hl		;9648   ; la posicion nueva
	call a_la_izquierda		;964b   ; lo aparta por el otro lado
	call a_la_izquierda		;964e
	call a_la_izquierda		;9651
	jp deja_la_cuerda		;9654
sube_a_la_del_dragon:		; La cuerda corta: sale en la sala del dragon, que empieza en 0x120
	ld hl,(05b13h)		;9657
	ld de,00060h		;965a   ; la posicion 0x60
	and a			;965d
	sbc hl,de		;965e   ; es la cuerda corta
	ld a,h			;9660
	or l			;9661
	ret nz			;9662   ; otra cuerda
	pop hl			;9663   ; no vuelve a 0x95FB
	ld hl,0c507h		;9664   ; la columna 0x120 del mapa
	ld (05b04h),hl		;9667
	ld hl,00120h		;966a
	ld (05b13h),hl		;966d   ; la posicion nueva
	xor a			;9670   ; ya no esta en una punta
	ld (05b06h),a		;9671
	ld a,070h		;9674   ; en el centro
	ld (05b00h),a		;9676
	ld a,(05b08h)		;9679
	and a			;967c
	jp nz,sale_izquierda_dragon		;967d
	call a_la_derecha		;9680   ; a la derecha del hueco
	call a_la_derecha		;9683
	call a_la_derecha		;9686
	jp deja_la_cuerda		;9689
sale_izquierda_dragon:
	call a_la_izquierda		;968c
	call a_la_izquierda		;968f
	jp deja_la_cuerda		;9692
busca_en_tabla:		; Seis parejas posicion, columna del mapa. HL la columna; 0x5B26 distinto de 0 si no esta
	xor a			;9695
	ld (05b26h),a		;9696   ; de momento, si
	ld b,006h		;9699   ; seis
una_pareja:
	ld e,(hl)			;969b
	inc hl			;969c
	ld d,(hl)			;969d
	inc hl			;969e
	push hl			;969f   ; la posicion en el castillo
	ld hl,(05b13h)		;96a0
	and a			;96a3
	sbc hl,de		;96a4   ; es esta posicion
	ld a,h			;96a6
	or l			;96a7
	pop hl			;96a8
	jp z,encontrada		;96a9   ; es esta
	inc hl			;96ac
	inc hl			;96ad
	djnz una_pareja		;96ae   ; la pareja siguiente
	ld (05b26h),a		;96b0   ; no esta
	ret			;96b3
encontrada:
	ld a,(hl)			;96b4   ; su columna del mapa
	inc hl			;96b5
	ld h,(hl)			;96b6
	ld l,a			;96b7
	ret			;96b8
suelta_por_la_izquierda:		; En la cuerda, los lados solo sirven para cambiar de lado
	ld a,(05b08h)		;96b9
	and a			;96bc
	ret z			;96bd   ; ya mira a la derecha: nada
	xor a			;96be   ; el primer dibujo
	ld (05b03h),a		;96bf   ; 0x5B03
	call a_la_izquierda		;96c2   ; una columna
	call da_la_vuelta		;96c5   ; y se vuelve
	jp pinta_sala		;96c8   ; y pinta la sala
suelta_por_la_derecha:
	ld a,(05b08h)		;96cb
	and a			;96ce
	ret nz			;96cf   ; ya mira a la izquierda
	ld (05b03h),a		;96d0   ; 0x5B03
	call a_la_derecha		;96d3
	call da_la_vuelta		;96d6   ; se vuelve
	jp pinta_sala		;96d9   ; y pinta la sala
hay_color:		; Z si alguna de las casillas que tapa el heroe tiene el color A
	ld hl,09900h		;96dc   ; lo que guardo 0x9318
	ld b,00fh		;96df   ; 15, tres mas de las que se guardan
mira_color:
	cp (hl)			;96e1   ; el color que busca
	ret z			;96e2
	inc hl			;96e3
	djnz mira_color		;96e4
	and a			;96e6
	ret			;96e7
mira_tope_derecho:		; Z si la sala acaba en esta posicion
	ld ix,0990fh		;96e8   ; las ocho posiciones donde acaba una sala
	jr mira_topes		;96ec
mira_tope_izquierdo:
	ld ix,0991fh		;96ee   ; donde empieza
mira_topes:
	ld hl,(05b13h)		;96f2
	ld b,008h		;96f5
un_tope:
	push hl			;96f7   ; la posicion, a salvo
	ld e,(ix+000h)		;96f8   ; un tope
	ld d,(ix+001h)		;96fb
	and a			;96fe   ; contra el de la tabla
	sbc hl,de		;96ff
	ld a,h			;9701
	or l			;9702
	pop hl			;9703   ; es este
	ret z			;9704
	inc ix		;9705
	inc ix		;9707
	djnz un_tope		;9709   ; el siguiente
	and a			;970b   ; NZ: ninguno
	ret			;970c

; ----------------------------------------------------------------------
; --- El mapa es una lista de columnas de largo distinto, acabadas en 0xFF: hay que recorrerlas
; ----------------------------------------------------------------------
columna_a_la_derecha:
	ld hl,(05b13h)		;970d   ; la posicion
	inc hl			;9710
	ld (05b13h),hl		;9711
	ld hl,(05b04h)		;9714   ; la columna del borde izquierdo
busca_fin:
	ld a,(hl)			;9717
	cp 0ffh		;9718   ; hasta el fin de la columna
	jp z,empieza_columna		;971a
	inc hl			;971d   ; tres bytes por casilla
	inc hl			;971e
	inc hl			;971f
	jp busca_fin		;9720
empieza_columna:
	inc hl			;9723
	ld (05b04h),hl		;9724   ; la siguiente
	ret			;9727
columna_a_la_izquierda:
	ld hl,(05b13h)		;9728   ; la posicion
	dec hl			;972b
	ld (05b13h),hl		;972c
	ld hl,(05b04h)		;972f   ; la columna del borde izquierdo
	dec hl			;9732   ; el fin de la columna anterior
	dec hl			;9733
busca_principio:
	ld a,(hl)			;9734
	cp 0ffh		;9735   ; y hacia atras hasta el de la otra
	jp z,empieza_columna_2		;9737
	dec hl			;973a
	dec hl			;973b
	dec hl			;973c
	jp busca_principio		;973d
empieza_columna_2:
	inc hl			;9740
	ld (05b04h),hl		;9741   ; la anterior
	ret			;9744
hay_sitio:		; No deja salir un enemigo pegado al heroe
	ld hl,05b0bh		;9745
	ld a,(05b00h)		;9748   ; la X del heroe
	cp 030h		;974b   ; el heroe en la parte izquierda
	jr nc,mira_la_derecha		;974d
	ld a,(hl)			;974f
	and a			;9750   ; y el enemigo sale por la derecha: bien
	ret z			;9751   ; el enemigo tambien va por la izquierda
no_sale:
	xor a			;9752   ; sin enemigo
	ld (05b0ch),a		;9753
	pop hl			;9756   ; no vuelve a quien llamo, sino al bucle
	ret			;9757
mira_la_derecha:
	cp 0c7h		;9758   ; el heroe en la parte derecha
	ret c			;975a
	ld a,(hl)			;975b
	and a			;975c   ; el enemigo tambien va por la derecha
	ret nz			;975d   ; y el enemigo sale por la izquierda: bien
	jr no_sale		;975e

; ----------------------------------------------------------------------
; --- Los huecos del suelo: cae a la cuerda de la planta de abajo
; ----------------------------------------------------------------------
cae_por_hueco:
	ld a,(05b02h)		;9760   ; solo de pie: en un salto pasa por encima
	and a			;9763
	jp nz,mira_sitios		;9764   ; nada
	call dibuja_heroe		;9767   ; lo dibuja
	call v_vuelca		;976a
	xor a			;976d
	ld (05b03h),a		;976e   ; el primer dibujo de la cuerda
	ld (05b1bh),a		;9771   ; sin restos
	ld (05b0ch),a		;9774   ; ni enemigo
	ld (05b24h),a		;9777   ; 0x5B24
	ld a,(05b08h)		;977a   ; mirando a la izquierda
	and a			;977d
	call z,da_la_vuelta		;977e   ; se vuelve
	ld hl,(05b13h)		;9781   ; el hueco de la sala del dragon va aparte
	ld de,00120h		;9784   ; de 0x120 a 0x122
	ld b,003h		;9787
mira_hueco_dragon:
	push hl			;9789
	and a			;978a
	sbc hl,de		;978b   ; es una de las tres
	ld a,h			;978d
	or l			;978e
	pop hl			;978f
	jp z,baja_de_la_del_dragon		;9790   ; a su caso
	inc de			;9793
	djnz mira_hueco_dragon		;9794
busca_hueco:
	ld hl,099e3h		;9796   ; las seis posiciones desde las que se cae
	call busca_en_tabla		;9799   ; mira la posicion
	ld a,(05b26h)		;979c   ; esta
	and a			;979f
	jp z,baja_de_planta		;97a0   ; ya la tiene
	call a_la_izquierda		;97a3   ; no: lo corre una columna y vuelve a mirar
	jp busca_hueco		;97a6
baja_de_planta:
	push hl			;97a9
	call da_la_vuelta		;97aa   ; a la derecha
	call a_la_derecha		;97ad   ; y una columna alla
	pop hl			;97b0
	ld (05b04h),hl		;97b1   ; la columna del mapa en la planta de abajo
	ld hl,(05b13h)		;97b4
	ld de,000c0h		;97b7   ; 192 columnas menos
	and a			;97ba   ; tres veces 64
	sbc hl,de		;97bb
	ld (05b13h),hl		;97bd   ; la posicion nueva
	ld a,(05b06h)		;97c0   ; estaba en la punta derecha
	and a			;97c3
	jp z,a_la_cuerda		;97c4
	ld de,000a0h		;97c7   ; si ha caido en la posicion 0xA0
	and a			;97ca
	sbc hl,de		;97cb   ; cuanto falta
	ld a,h			;97cd
	or l			;97ce
	jp z,otra_x		;97cf
	ld a,0a0h		;97d2   ; la X que deja las manos en la cuerda
	jp pon_x		;97d4
otra_x:
	ld a,0b8h		;97d7
pon_x:
	ld (05b00h),a		;97d9
a_la_cuerda:
	xor a			;97dc
	ld (05b01h),a		;97dd   ; arriba del todo
	ld a,004h		;97e0   ; agarrado
	ld (05b02h),a		;97e2   ; la postura: 4
	jp bucle		;97e5   ; y sigue el bucle
baja_de_la_del_dragon:
	ld hl,0b784h		;97e8   ; la columna 0x60 del mapa
	ld (05b04h),hl		;97eb   ; el borde izquierdo
	ld hl,00060h		;97ee
	ld (05b13h),hl		;97f1   ; la posicion nueva
	ld a,001h		;97f4   ; en la punta derecha de la segunda sala
	ld (05b06h),a		;97f6   ; 0x5B06
	ld a,078h		;97f9
	ld (05b00h),a		;97fb   ; la X
	call da_la_vuelta		;97fe   ; mirando a la derecha
	xor a			;9801   ; y no en la izquierda
	ld (05b07h),a		;9802   ; 0x5B07
	jp a_la_cuerda		;9805

; ----------------------------------------------------------------------
; DATOS relleno_5: Un ret y bytes 0x00 y 0xFF: relleno
;   0x9808..0x9857  (79 bytes)
DATA_relleno_5:
	defb 0c9h,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; 9808  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; 9818  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; 9828  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; 9838  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,0f3h,0cdh,038h,001h	; 9848  .............8.

; ======================================================================
; CODIGO 0x9857..0x986c  (21 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; --- Un arranque que no usa nadie: pone en la pagina 1 la misma ranura que en la 2 y llama a 0x84D0
; ----------------------------------------------------------------------
arranque_viejo:
	push af			;9857   ; las ranuras de ahora, para volver
	and 0f3h		;9858   ; quita la de la pagina 1
	ld b,a			;985a
	and 030h		;985b   ; la de la pagina 2
	rra			;985d
	rra			;985e   ; a la 1
	or b			;985f
	call 0013bh		;9860   ; BIOS WSLREG - Writes value to the primary slot register | las cambia
	call v_arranque		;9863   ; el juego
	pop af			;9866
	call 0013bh		;9867   ; BIOS WSLREG - Writes value to the primary slot register | las de antes
	ei			;986a
	ret			;986b

; ----------------------------------------------------------------------
; DATOS relleno_6: Relleno
;   0x986c..0x986d  (1 bytes)
DATA_relleno_6:
	defb 0ffh	; 986c

; ----------------------------------------------------------------------
; DATOS colores: De atributo del Spectrum (0-127) a color del MSX: tinta en
;   los cuatro bits altos. La misma tabla de la pantalla de carga
;   0x986d..0x98ed  (128 bytes)
DATA_colores:
	defb 011h,041h,081h,0d1h,021h,071h,0a1h,0e1h,014h,044h,084h,0d4h,024h,074h,0a4h,0e4h	; 986d  .A..!q...D..$t..
	defb 018h,048h,088h,0d8h,028h,078h,0a8h,0e8h,01dh,04dh,08dh,0ddh,02dh,07dh,0adh,0edh	; 987d  .H..(x...M..-}..
	defb 012h,042h,082h,0d2h,022h,072h,0a2h,0e2h,017h,047h,087h,0d7h,027h,077h,0a7h,0e7h	; 988d  .B.."r...G..'w..
	defb 01ah,04ah,08ah,0dah,02ah,07ah,0aah,0eah,01eh,04eh,08eh,0deh,02eh,07eh,0aeh,0eeh	; 989d  .J..*z...N...~..
	defb 011h,041h,091h,0d1h,031h,051h,0b1h,0f1h,014h,044h,094h,0d4h,034h,054h,0b4h,0f4h	; 98ad  .A..1Q...D..4T..
	defb 019h,049h,099h,0d9h,039h,059h,0b9h,0f9h,01dh,04dh,09dh,0ddh,03dh,05dh,0bdh,0fdh	; 98bd  .I..9Y...M..=]..
	defb 013h,043h,093h,0d3h,033h,053h,0b3h,0f3h,015h,045h,095h,0d5h,035h,055h,0b5h,0f5h	; 98cd  .C..3S...E..5U..
	defb 01bh,04bh,09bh,0dbh,03bh,05bh,0bbh,0fbh,01fh,04fh,09fh,0dfh,03fh,05fh,0bfh,0ffh	; 98dd  .K..;[...O..?_..

; ----------------------------------------------------------------------
; DATOS relleno_7: Relleno
;   0x98ed..0x98ee  (1 bytes)
DATA_relleno_7:
	defb 00dh	; 98ed

; ----------------------------------------------------------------------
; DATOS dibujos_del_heroe: Los nueve dibujos: ocho andando y el de pie
;   0x98ee..0x9900  (18 bytes)
DATA_dibujos_del_heroe:
	defw 066c0h	; 98ee  -> DATA_d_heroe_anda
	defw 06780h	; 98f0
	defw 06840h	; 98f2
	defw 06900h	; 98f4
	defw 069c0h	; 98f6
	defw 06a80h	; 98f8
	defw 06b40h	; 98fa
	defw 06c00h	; 98fc
	defw 06cc0h	; 98fe  -> DATA_d_heroe_de_pie

; ----------------------------------------------------------------------
; DATOS tapadas: Los atributos que tapa el heroe, 3 x 4. Las tres ultimas no
;   se escriben nunca
;   0x9900..0x990f  (15 bytes)
DATA_tapadas:
	defb 0ebh,08fh,099h	; 9900
	defb 000h,000h,001h	; 9903
	defb 042h,041h,04ah	; 9906
	defb 04dh,055h,0d3h	; 9909
	defb 0a2h,0ebh,000h	; 990c

; ----------------------------------------------------------------------
; DATOS topes_derechos: Donde acaba cada sala: la posicion a partir de la que
;   anda el heroe y no el castillo
;   0x990f..0x991f  (16 bytes)
DATA_topes_derechos:
	defw 00020h	; 990f
	defw 00060h	; 9911
	defw 000a0h	; 9913
	defw 00100h	; 9915
	defw 00140h	; 9917
	defw 002e0h	; 9919
	defw 00160h	; 991b
	defw 00220h	; 991d

; ----------------------------------------------------------------------
; DATOS topes_izquierdos: Donde empieza cada sala
;   0x991f..0x992f  (16 bytes)
DATA_topes_izquierdos:
	defw 00000h	; 991f
	defw 00040h	; 9921
	defw 00080h	; 9923
	defw 000c0h	; 9925
	defw 00120h	; 9927
	defw 00160h	; 9929
	defw 00180h	; 992b
	defw 00240h	; 992d

; ----------------------------------------------------------------------
; DATOS dibujos_de_cuerda: Los cuatro dibujos de trepar: el segundo se repite
;   0x992f..0x9937  (8 bytes)
DATA_dibujos_de_cuerda:
	defw 09c40h	; 992f  -> DATA_d_heroe_cuerda
	defw 09cc0h	; 9931
	defw 09d40h	; 9933
	defw 09cc0h	; 9935

; ----------------------------------------------------------------------
; DATOS sitios: Posicion y rutina: el dragon en 0x140 y el mago en 0x2E0
;   0x9937..0x993f  (8 bytes)
DATA_sitios:
	defw 00140h,05d94h	; 9937  -> 0x0140 v_dragon
	defw 002e0h,05d97h	; 993b  -> 0x02e0 v_mago

; ----------------------------------------------------------------------
; DATOS animadas_1: Casillas que se animan: la fuente, el dragon y el mago
;   0x993f..0x9961  (34 bytes)
DATA_animadas_1:
	defw 0b46bh	; 993f
	defw 0b46eh	; 9941
	defw 0c8d6h	; 9943
	defw 0c8d9h	; 9945
	defw 0c901h	; 9947
	defw 0c904h	; 9949
	defw 0c92fh	; 994b
	defw 0c954h	; 994d
	defw 0c976h	; 994f
	defw 0c979h	; 9951
	defw 0c99eh	; 9953
	defw 0c9a1h	; 9955
	defw 0c9a4h	; 9957
	defw 0c9c6h	; 9959
	defw 0c9c9h	; 995b
	defw 0c9cch	; 995d
	defw 0c92ch	; 995f

; ----------------------------------------------------------------------
; DATOS animadas_mago: Aqui entran las del mago con la estrella (0x9106)
;   0x9961..0x9971  (16 bytes)
DATA_animadas_mago:
	defw 0e43ah	; 9961
	defw 0e437h	; 9963
	defw 00000h	; 9965
	defw 00000h	; 9967
	defw 00000h	; 9969
	defw 00000h	; 996b
	defw 00000h	; 996d
	defw 00000h	; 996f

; ----------------------------------------------------------------------
; DATOS animadas_2: Las llamas de lamparas y candelabros
;   0x9971..0x99a1  (48 bytes)
DATA_animadas_2:
	defw 0bc7ch	; 9971
	defw 0bcd1h	; 9973
	defw 0c031h	; 9975
	defw 0c044h	; 9977
	defw 0c3beh	; 9979
	defw 0c3ceh	; 997b
	defw 0c6a7h	; 997d
	defw 0c6fch	; 997f
	defw 0caddh	; 9981
	defw 0caf0h	; 9983
	defw 0cbcah	; 9985
	defw 0cbd7h	; 9987
	defw 0d0bfh	; 9989
	defw 0d114h	; 998b
	defw 0d7afh	; 998d
	defw 0d80dh	; 998f
	defw 0d869h	; 9991
	defw 0d876h	; 9993
	defw 0dcdbh	; 9995
	defw 0dceeh	; 9997
	defw 0ded1h	; 9999
	defw 0df26h	; 999b
	defw 0e0a6h	; 999d
	defw 0e0b9h	; 999f

; ----------------------------------------------------------------------
; DATOS animadas_dragon: La cabeza del dragon
;   0x99a1..0x99b3  (18 bytes)
DATA_animadas_dragon:
	defw 0c89eh	; 99a1
	defw 0c8a1h	; 99a3
	defw 0c8a4h	; 99a5
	defw 0c8c0h	; 99a7
	defw 0c8c3h	; 99a9
	defw 0c8b1h	; 99ab
	defw 0c8c6h	; 99ad
	defw 0c8e8h	; 99af
	defw 0c8ebh	; 99b1

; ----------------------------------------------------------------------
; DATOS subidas_derecha: Subir por una cuerda mirando a la derecha: posicion y
;   columna del mapa en la planta de arriba
;   0x99b3..0x99cb  (24 bytes)
DATA_subidas_derecha:
	defw 00009h,0bfa3h	; 99b3
	defw 00040h,0c2ddh	; 99b7
	defw 000a0h,0ca09h	; 99bb  -> 0x00a0 DATA_mapa_sala_6
	defw 000fbh,0d05bh	; 99bf
	defw 00160h,0d726h	; 99c3
	defw 00201h,0e0cah	; 99c7

; ----------------------------------------------------------------------
; DATOS subidas_izquierda: Lo mismo mirando a la izquierda
;   0x99cb..0x99e3  (24 bytes)
DATA_subidas_izquierda:
	defw 0000ah,0bfb9h	; 99cb
	defw 00041h,0c2f0h	; 99cf
	defw 000a0h,0ca09h	; 99d3  -> 0x00a0 DATA_mapa_sala_6
	defw 000fch,0d065h	; 99d7
	defw 00160h,0d726h	; 99db
	defw 00202h,0e0d4h	; 99df

; ----------------------------------------------------------------------
; DATOS bajadas: Caer por un hueco: posicion y columna del mapa en la planta
;   de abajo
;   0x99e3..0x99fb  (24 bytes)
DATA_bajadas:
	defw 000c8h,0b0a9h	; 99e3
	defw 000ffh,0b413h	; 99e7  -> 0x00ff DATA_mapa_sala_2
	defw 00160h,0bc5ch	; 99eb
	defw 001bah,0c284h	; 99ef
	defw 002c0h,0d578h	; 99f3
	defw 00220h,0ca09h	; 99f7  -> 0x0220 DATA_mapa_sala_6

; ----------------------------------------------------------------------
; DATOS casillas_del_mago: Las siete casillas del mago que se animan con las
;   20 calaveras
;   0x99fb..0x9a09  (14 bytes)
DATA_casillas_del_mago:
	defw 0e39ch	; 99fb
	defw 0e39fh	; 99fd
	defw 0e3afh	; 99ff
	defw 0e3b5h	; 9a01
	defw 0e3b2h	; 9a03
	defw 0e3ach	; 9a05
	defw 0e3b8h	; 9a07

; ----------------------------------------------------------------------
; DATOS relleno_8: Relleno. 0x910F lo copia tambien
;   0x9a09..0x9a0a  (1 bytes)
DATA_relleno_8:
	defb 000h	; 9a09

; ----------------------------------------------------------------------
; DATOS lados: De que lado salio la ultima vez cada tipo de enemigo; cambia en
;   cada salida
;   0x9a0a..0x9a11  (7 bytes)
DATA_lados:
	defb 000h	; 9a0a
	defb 001h	; 9a0b
	defb 000h	; 9a0c
	defb 001h	; 9a0d
	defb 000h	; 9a0e
	defb 000h	; 9a0f
	defb 000h	; 9a10

; ----------------------------------------------------------------------
; DATOS l_esqueleto: Cuatro dibujos andando y el de desaparecer
;   0x9a11..0x9a1b  (10 bytes)
DATA_l_esqueleto:
	defw 0a870h	; 9a11  -> DATA_d_esqueleto
	defw 0aab0h	; 9a13
	defw 0a930h	; 9a15
	defw 0a9f0h	; 9a17
	defw 09b80h	; 9a19  -> DATA_d_esqueleto_se_va

; ----------------------------------------------------------------------
; DATOS l_demonio: Dos dibujos y los tres de encogerse
;   0x9a1b..0x9a25  (10 bytes)
DATA_l_demonio:
	defw 0a090h	; 9a1b  -> DATA_d_demonio
	defw 0a220h	; 9a1d
	defw 0a3b0h	; 9a1f  -> DATA_d_demonio_se_encoge
	defw 0a540h	; 9a21
	defw 0a6d0h	; 9a23

; ----------------------------------------------------------------------
; DATOS l_pajaro: Ocho pasos de aleteo con cinco dibujos, y el de desaparecer
;   0x9a25..0x9a37  (18 bytes)
DATA_l_pajaro:
	defw 09dc0h	; 9a25  -> DATA_d_pajaro
	defw 09e50h	; 9a27
	defw 09ee0h	; 9a29
	defw 09f70h	; 9a2b
	defw 0a000h	; 9a2d
	defw 09f70h	; 9a2f
	defw 09ee0h	; 9a31
	defw 09e50h	; 9a33
	defw 09af0h	; 9a35  -> DATA_d_pajaro_se_va

; ----------------------------------------------------------------------
; DATOS l_hacha: Cuatro giros y el de desaparecer
;   0x9a37..0x9a41  (10 bytes)
DATA_l_hacha:
	defw 0ab70h	; 9a37  -> DATA_d_hacha
	defw 0abb0h	; 9a39
	defw 0abf0h	; 9a3b
	defw 0ac30h	; 9a3d
	defw 09ab0h	; 9a3f  -> DATA_d_hacha_se_va

; ----------------------------------------------------------------------
; DATOS l_rueda: Cuatro giros y el de desaparecer
;   0x9a41..0x9a4b  (10 bytes)
DATA_l_rueda:
	defw 0ac70h	; 9a41  -> DATA_d_rueda
	defw 0acb0h	; 9a43
	defw 0acf0h	; 9a45
	defw 0ad30h	; 9a47
	defw 09a70h	; 9a49  -> DATA_d_rueda_se_va

; ----------------------------------------------------------------------
; DATOS l_puerta: Los once pasos de la puerta al caer
;   0x9a4b..0x9a61  (22 bytes)
DATA_l_puerta:
	defw 0ad70h	; 9a4b  -> DATA_d_puerta
	defw 0ae30h	; 9a4d
	defw 0aef0h	; 9a4f
	defw 0659fh	; 9a51  -> DATA_d_puerta_baja
	defw 06f10h	; 9a53  -> DATA_d_puerta_caida
	defw 0659fh	; 9a55  -> DATA_d_puerta_baja
	defw 0aef0h	; 9a57
	defw 0659fh	; 9a59  -> DATA_d_puerta_baja
	defw 06f10h	; 9a5b  -> DATA_d_puerta_caida
	defw 0659fh	; 9a5d  -> DATA_d_puerta_baja
	defw 06f10h	; 9a5f  -> DATA_d_puerta_caida

; ----------------------------------------------------------------------
; DATOS resto_de_fuente: Un trozo del texto del programa, tal como lo escribia
;   el ensamblador: "070", fin de linea, y "LD", tabulador, "(232"
;   0x9a61..0x9a70  (15 bytes)
DATA_resto_de_fuente:
	defb 000h,030h,037h,030h,00dh,09ch,009h,009h,04ch,044h,009h,028h,032h,033h,032h	; 9a61  .070....LD.(232

; ----------------------------------------------------------------------
; DATOS d_rueda_se_va: La rueda al desaparecer, 16x16
;   0x9a70..0x9ab0  (64 bytes)
DATA_d_rueda_se_va:
	defb 000h,000h	; 9a70
	defb 002h,040h	; 9a72
	defb 00eh,070h	; 9a74
	defb 01ch,038h	; 9a76
	defb 013h,0c8h	; 9a78
	defb 017h,0e8h	; 9a7a
	defb 028h,014h	; 9a7c
	defb 02fh,0f4h	; 9a7e
	defb 02fh,0f4h	; 9a80
	defb 028h,014h	; 9a82
	defb 017h,0e8h	; 9a84
	defb 013h,0c8h	; 9a86
	defb 018h,038h	; 9a88
	defb 00eh,070h	; 9a8a
	defb 002h,040h	; 9a8c
	defb 000h,000h	; 9a8e
	defb 007h,0e0h	; 9a90
	defb 01fh,0f8h	; 9a92
	defb 03fh,0fch	; 9a94
	defb 03fh,0fch	; 9a96
	defb 03fh,0fch	; 9a98
	defb 07fh,0feh	; 9a9a
	defb 07fh,0feh	; 9a9c
	defb 07fh,0feh	; 9a9e
	defb 07fh,0feh	; 9aa0
	defb 07fh,0feh	; 9aa2
	defb 07fh,0feh	; 9aa4
	defb 03fh,0fch	; 9aa6
	defb 03fh,0fch	; 9aa8
	defb 03fh,0fch	; 9aaa
	defb 01fh,0f8h	; 9aac
	defb 007h,0e0h	; 9aae

; ----------------------------------------------------------------------
; DATOS d_hacha_se_va: El hacha
;   0x9ab0..0x9af0  (64 bytes)
DATA_d_hacha_se_va:
	defb 000h,000h	; 9ab0
	defb 000h,000h	; 9ab2
	defb 000h,000h	; 9ab4
	defb 011h,080h	; 9ab6
	defb 00dh,040h	; 9ab8
	defb 006h,0c0h	; 9aba
	defb 00bh,000h	; 9abc
	defb 00dh,080h	; 9abe
	defb 006h,000h	; 9ac0
	defb 000h,020h	; 9ac2
	defb 000h,030h	; 9ac4
	defb 000h,018h	; 9ac6
	defb 000h,008h	; 9ac8
	defb 000h,000h	; 9aca
	defb 000h,000h	; 9acc
	defb 000h,000h	; 9ace
	defb 000h,000h	; 9ad0
	defb 000h,000h	; 9ad2
	defb 03bh,0c0h	; 9ad4
	defb 03fh,0e0h	; 9ad6
	defb 03fh,0e0h	; 9ad8
	defb 01fh,0e0h	; 9ada
	defb 01fh,0e0h	; 9adc
	defb 01fh,0c0h	; 9ade
	defb 01fh,0f0h	; 9ae0
	defb 00fh,078h	; 9ae2
	defb 000h,07ch	; 9ae4
	defb 000h,07ch	; 9ae6
	defb 000h,03ch	; 9ae8
	defb 000h,01ch	; 9aea
	defb 000h,000h	; 9aec
	defb 000h,000h	; 9aee

; ----------------------------------------------------------------------
; DATOS d_pajaro_se_va: El pajaro
;   0x9af0..0x9b80  (144 bytes)
DATA_d_pajaro_se_va:
	defb 000h,000h,000h	; 9af0
	defb 000h,000h,000h	; 9af3
	defb 000h,000h,000h	; 9af6
	defb 000h,000h,000h	; 9af9
	defb 000h,000h,000h	; 9afc
	defb 000h,000h,000h	; 9aff
	defb 000h,000h,000h	; 9b02
	defb 000h,000h,000h	; 9b05
	defb 000h,000h,000h	; 9b08
	defb 000h,000h,000h	; 9b0b
	defb 000h,000h,000h	; 9b0e
	defb 000h,000h,000h	; 9b11
	defb 000h,000h,008h	; 9b14
	defb 000h,000h,014h	; 9b17
	defb 010h,000h,028h	; 9b1a
	defb 02ch,003h,080h	; 9b1d
	defb 02ah,02eh,0b0h	; 9b20
	defb 015h,0ffh,08ch	; 9b23
	defb 00eh,03fh,074h	; 9b26
	defb 011h,0ffh,040h	; 9b29
	defb 00fh,0f5h,000h	; 9b2c
	defb 000h,000h,000h	; 9b2f
	defb 000h,000h,000h	; 9b32
	defb 000h,000h,000h	; 9b35
	defb 000h,000h,000h	; 9b38
	defb 000h,000h,000h	; 9b3b
	defb 000h,000h,000h	; 9b3e
	defb 000h,000h,000h	; 9b41
	defb 000h,000h,000h	; 9b44
	defb 000h,000h,000h	; 9b47
	defb 000h,000h,000h	; 9b4a
	defb 000h,000h,000h	; 9b4d
	defb 000h,000h,000h	; 9b50
	defb 000h,000h,000h	; 9b53
	defb 000h,000h,000h	; 9b56
	defb 000h,000h,01ch	; 9b59
	defb 000h,000h,03eh	; 9b5c
	defb 038h,000h,07eh	; 9b5f
	defb 07eh,007h,0feh	; 9b62
	defb 07fh,07fh,0fch	; 9b65
	defb 07fh,0ffh,0feh	; 9b68
	defb 07fh,0ffh,0feh	; 9b6b
	defb 03fh,0ffh,0feh	; 9b6e
	defb 03fh,0ffh,0feh	; 9b71
	defb 03fh,0ffh,0e0h	; 9b74
	defb 01fh,0ffh,080h	; 9b77
	defb 000h,000h,000h	; 9b7a
	defb 000h,000h,000h	; 9b7d

; ----------------------------------------------------------------------
; DATOS d_esqueleto_se_va: El esqueleto
;   0x9b80..0x9c40  (192 bytes)
DATA_d_esqueleto_se_va:
	defb 000h,000h,000h	; 9b80
	defb 000h,000h,000h	; 9b83
	defb 000h,000h,000h	; 9b86
	defb 000h,000h,000h	; 9b89
	defb 000h,000h,000h	; 9b8c
	defb 000h,000h,000h	; 9b8f
	defb 000h,000h,000h	; 9b92
	defb 000h,000h,000h	; 9b95
	defb 000h,000h,000h	; 9b98
	defb 000h,03ch,000h	; 9b9b
	defb 000h,072h,000h	; 9b9e
	defb 000h,03ah,000h	; 9ba1
	defb 000h,02ch,000h	; 9ba4
	defb 000h,016h,000h	; 9ba7
	defb 000h,020h,000h	; 9baa
	defb 000h,028h,000h	; 9bad
	defb 000h,026h,0c0h	; 9bb0
	defb 000h,019h,020h	; 9bb3
	defb 000h,020h,000h	; 9bb6
	defb 000h,030h,000h	; 9bb9
	defb 000h,018h,000h	; 9bbc
	defb 000h,060h,000h	; 9bbf
	defb 000h,028h,000h	; 9bc2
	defb 000h,010h,000h	; 9bc5
	defb 000h,028h,000h	; 9bc8
	defb 000h,028h,000h	; 9bcb
	defb 000h,008h,000h	; 9bce
	defb 000h,048h,000h	; 9bd1
	defb 000h,000h,000h	; 9bd4
	defb 000h,049h,000h	; 9bd7
	defb 000h,066h,000h	; 9bda
	defb 000h,000h,000h	; 9bdd
	defb 000h,000h,000h	; 9be0
	defb 000h,000h,000h	; 9be3
	defb 000h,000h,000h	; 9be6
	defb 000h,000h,000h	; 9be9
	defb 000h,000h,000h	; 9bec
	defb 000h,000h,000h	; 9bef
	defb 000h,000h,000h	; 9bf2
	defb 000h,000h,000h	; 9bf5
	defb 000h,07eh,000h	; 9bf8
	defb 000h,0ffh,000h	; 9bfb
	defb 000h,0ffh,000h	; 9bfe
	defb 000h,0ffh,000h	; 9c01
	defb 000h,07fh,000h	; 9c04
	defb 000h,07fh,000h	; 9c07
	defb 000h,07fh,000h	; 9c0a
	defb 000h,07fh,0e0h	; 9c0d
	defb 000h,07fh,0f0h	; 9c10
	defb 000h,07fh,0f0h	; 9c13
	defb 000h,07fh,0f0h	; 9c16
	defb 000h,07ch,000h	; 9c19
	defb 000h,0fch,000h	; 9c1c
	defb 000h,0fch,000h	; 9c1f
	defb 000h,0fch,000h	; 9c22
	defb 000h,07ch,000h	; 9c25
	defb 000h,07ch,000h	; 9c28
	defb 000h,07ch,000h	; 9c2b
	defb 000h,0fch,000h	; 9c2e
	defb 000h,0fch,000h	; 9c31
	defb 000h,0ffh,080h	; 9c34
	defb 000h,0ffh,080h	; 9c37
	defb 000h,0ffh,080h	; 9c3a
	defb 000h,0ffh,000h	; 9c3d

; ----------------------------------------------------------------------
; DATOS d_heroe_cuerda: El heroe trepando, tres dibujos de 16x32
;   0x9c40..0x9dc0  (384 bytes)
DATA_d_heroe_cuerda:
	defb 000h,000h	; 9c40
	defb 000h,000h	; 9c42
	defb 008h,000h	; 9c44
	defb 01ch,020h	; 9c46
	defb 01ch,030h	; 9c48
	defb 030h,030h	; 9c4a
	defb 02ch,040h	; 9c4c
	defb 02ch,0c0h	; 9c4e
	defb 005h,080h	; 9c50
	defb 039h,080h	; 9c52
	defb 079h,000h	; 9c54
	defb 05eh,000h	; 9c56
	defb 067h,020h	; 9c58
	defb 039h,0f8h	; 9c5a
	defb 03eh,030h	; 9c5c
	defb 01ch,000h	; 9c5e
	defb 000h,000h	; 9c60
	defb 001h,000h	; 9c62
	defb 00fh,080h	; 9c64
	defb 00fh,0c0h	; 9c66
	defb 007h,0e0h	; 9c68
	defb 000h,0f0h	; 9c6a
	defb 001h,038h	; 9c6c
	defb 000h,0d8h	; 9c6e
	defb 000h,018h	; 9c70
	defb 000h,060h	; 9c72
	defb 000h,04ch	; 9c74
	defb 000h,00ch	; 9c76
	defb 000h,006h	; 9c78
	defb 000h,003h	; 9c7a
	defb 000h,000h	; 9c7c
	defb 000h,000h	; 9c7e
	defb 000h,000h	; 9c80
	defb 01ch,000h	; 9c82
	defb 03eh,060h	; 9c84
	defb 03eh,070h	; 9c86
	defb 07eh,070h	; 9c88
	defb 07eh,0f0h	; 9c8a
	defb 07fh,0f0h	; 9c8c
	defb 07fh,0e0h	; 9c8e
	defb 07fh,0e0h	; 9c90
	defb 0ffh,0c0h	; 9c92
	defb 0ffh,0c0h	; 9c94
	defb 0ffh,0f0h	; 9c96
	defb 0ffh,0fch	; 9c98
	defb 0ffh,0fch	; 9c9a
	defb 07fh,0fch	; 9c9c
	defb 07fh,078h	; 9c9e
	defb 03fh,080h	; 9ca0
	defb 01fh,0c0h	; 9ca2
	defb 01fh,0e0h	; 9ca4
	defb 01fh,0f0h	; 9ca6
	defb 01fh,0f8h	; 9ca8
	defb 00fh,0fch	; 9caa
	defb 003h,0fch	; 9cac
	defb 003h,0fch	; 9cae
	defb 001h,0fch	; 9cb0
	defb 000h,0feh	; 9cb2
	defb 000h,0feh	; 9cb4
	defb 000h,0ffh	; 9cb6
	defb 000h,01fh	; 9cb8
	defb 000h,00fh	; 9cba
	defb 000h,007h	; 9cbc
	defb 000h,000h	; 9cbe
	defb 000h,000h	; 9cc0
	defb 008h,000h	; 9cc2
	defb 01ch,000h	; 9cc4
	defb 01ch,000h	; 9cc6
	defb 030h,000h	; 9cc8
	defb 02ch,000h	; 9cca
	defb 02ch,000h	; 9ccc
	defb 004h,058h	; 9cce
	defb 010h,030h	; 9cd0
	defb 03ah,0e0h	; 9cd2
	defb 037h,080h	; 9cd4
	defb 038h,000h	; 9cd6
	defb 03fh,008h	; 9cd8
	defb 01fh,048h	; 9cda
	defb 01eh,080h	; 9cdc
	defb 00eh,000h	; 9cde
	defb 000h,000h	; 9ce0
	defb 000h,040h	; 9ce2
	defb 007h,008h	; 9ce4
	defb 003h,0e8h	; 9ce6
	defb 000h,0f0h	; 9ce8
	defb 000h,030h	; 9cea
	defb 003h,030h	; 9cec
	defb 001h,030h	; 9cee
	defb 000h,098h	; 9cf0
	defb 000h,00ch	; 9cf2
	defb 000h,000h	; 9cf4
	defb 000h,000h	; 9cf6
	defb 000h,000h	; 9cf8
	defb 000h,000h	; 9cfa
	defb 000h,000h	; 9cfc
	defb 000h,000h	; 9cfe
	defb 01ch,000h	; 9d00
	defb 03eh,000h	; 9d02
	defb 03eh,000h	; 9d04
	defb 07eh,000h	; 9d06
	defb 07eh,000h	; 9d08
	defb 07eh,000h	; 9d0a
	defb 07eh,0fch	; 9d0c
	defb 07eh,0fch	; 9d0e
	defb 07fh,0fch	; 9d10
	defb 07fh,0f8h	; 9d12
	defb 07fh,0f0h	; 9d14
	defb 07fh,0e8h	; 9d16
	defb 07fh,0ech	; 9d18
	defb 07fh,0ech	; 9d1a
	defb 07fh,0e8h	; 9d1c
	defb 03fh,0c0h	; 9d1e
	defb 01fh,0e0h	; 9d20
	defb 00fh,0fch	; 9d22
	defb 00fh,0fch	; 9d24
	defb 00fh,0fch	; 9d26
	defb 007h,0fch	; 9d28
	defb 007h,0f8h	; 9d2a
	defb 007h,0f8h	; 9d2c
	defb 007h,0fch	; 9d2e
	defb 003h,0feh	; 9d30
	defb 001h,0feh	; 9d32
	defb 000h,01eh	; 9d34
	defb 000h,000h	; 9d36
	defb 000h,000h	; 9d38
	defb 000h,000h	; 9d3a
	defb 000h,000h	; 9d3c
	defb 000h,000h	; 9d3e
	defb 000h,000h	; 9d40
	defb 000h,000h	; 9d42
	defb 008h,000h	; 9d44
	defb 01ch,020h	; 9d46
	defb 01ch,030h	; 9d48
	defb 030h,030h	; 9d4a
	defb 02ch,040h	; 9d4c
	defb 02ch,0c0h	; 9d4e
	defb 005h,080h	; 9d50
	defb 03bh,080h	; 9d52
	defb 07fh,000h	; 9d54
	defb 036h,000h	; 9d56
	defb 078h,040h	; 9d58
	defb 03eh,0c8h	; 9d5a
	defb 03eh,048h	; 9d5c
	defb 01ch,000h	; 9d5e
	defb 000h,000h	; 9d60
	defb 001h,000h	; 9d62
	defb 00fh,080h	; 9d64
	defb 00fh,0c0h	; 9d66
	defb 007h,0e0h	; 9d68
	defb 000h,0f0h	; 9d6a
	defb 001h,038h	; 9d6c
	defb 000h,0d8h	; 9d6e
	defb 000h,018h	; 9d70
	defb 000h,060h	; 9d72
	defb 000h,04ch	; 9d74
	defb 000h,00ch	; 9d76
	defb 000h,006h	; 9d78
	defb 000h,003h	; 9d7a
	defb 000h,000h	; 9d7c
	defb 000h,000h	; 9d7e
	defb 000h,000h	; 9d80
	defb 01ch,000h	; 9d82
	defb 03eh,070h	; 9d84
	defb 03eh,078h	; 9d86
	defb 07eh,078h	; 9d88
	defb 07eh,0f8h	; 9d8a
	defb 07fh,0f8h	; 9d8c
	defb 07fh,0e0h	; 9d8e
	defb 07fh,0e0h	; 9d90
	defb 0ffh,0c0h	; 9d92
	defb 0ffh,0c0h	; 9d94
	defb 0ffh,0c0h	; 9d96
	defb 0ffh,0dch	; 9d98
	defb 0ffh,0dch	; 9d9a
	defb 07fh,0dch	; 9d9c
	defb 07fh,0dch	; 9d9e
	defb 03fh,080h	; 9da0
	defb 01fh,0c0h	; 9da2
	defb 01fh,0e0h	; 9da4
	defb 01fh,0f0h	; 9da6
	defb 01fh,0f8h	; 9da8
	defb 00fh,0fch	; 9daa
	defb 003h,0fch	; 9dac
	defb 003h,0fch	; 9dae
	defb 001h,0fch	; 9db0
	defb 000h,0feh	; 9db2
	defb 000h,0feh	; 9db4
	defb 000h,0ffh	; 9db6
	defb 000h,01fh	; 9db8
	defb 000h,00fh	; 9dba
	defb 000h,007h	; 9dbc
	defb 000h,000h	; 9dbe

; ----------------------------------------------------------------------
; DATOS d_pajaro: El pajaro, cinco dibujos de 24x24
;   0x9dc0..0xa090  (720 bytes)
DATA_d_pajaro:
	defb 000h,000h,000h	; 9dc0
	defb 012h,000h,000h	; 9dc3
	defb 019h,001h,040h	; 9dc6
	defb 00dh,084h,0a0h	; 9dc9
	defb 006h,086h,0a0h	; 9dcc
	defb 032h,0c2h,0a0h	; 9dcf
	defb 01ah,0c3h,0a0h	; 9dd2
	defb 00ah,0c1h,0e0h	; 9dd5
	defb 02ah,042h,0c0h	; 9dd8
	defb 029h,0c1h,0c0h	; 9ddb
	defb 02eh,083h,0c0h	; 9dde
	defb 015h,085h,080h	; 9de1
	defb 00bh,083h,080h	; 9de4
	defb 00dh,004h,000h	; 9de7
	defb 006h,083h,080h	; 9dea
	defb 00fh,06eh,058h	; 9ded
	defb 006h,0bfh,05eh	; 9df0
	defb 003h,0ffh,0c3h	; 9df3
	defb 004h,07fh,0b9h	; 9df6
	defb 01bh,0ffh,0a0h	; 9df9
	defb 075h,0f5h,080h	; 9dfc
	defb 0beh,0aah,000h	; 9dff
	defb 063h,0f0h,000h	; 9e02
	defb 000h,000h,000h	; 9e05
	defb 03fh,000h,000h	; 9e08
	defb 03fh,083h,0e0h	; 9e0b
	defb 03fh,0cfh,0f0h	; 9e0e
	defb 03fh,0cfh,0f0h	; 9e11
	defb 07fh,0efh,0f0h	; 9e14
	defb 07fh,0efh,0f0h	; 9e17
	defb 07fh,0e7h,0f0h	; 9e1a
	defb 07fh,0e7h,0f0h	; 9e1d
	defb 07fh,0e7h,0f0h	; 9e20
	defb 07fh,0e7h,0e0h	; 9e23
	defb 07fh,0efh,0e0h	; 9e26
	defb 07fh,0cfh,0e0h	; 9e29
	defb 03fh,0cfh,0c0h	; 9e2c
	defb 01fh,0cfh,0c0h	; 9e2f
	defb 01fh,0ffh,0fch	; 9e32
	defb 01fh,0ffh,0ffh	; 9e35
	defb 01fh,0ffh,0ffh	; 9e38
	defb 00fh,0ffh,0ffh	; 9e3b
	defb 03fh,0ffh,0ffh	; 9e3e
	defb 0ffh,0ffh,0ffh	; 9e41
	defb 0ffh,0ffh,0f0h	; 9e44
	defb 0ffh,0ffh,0c0h	; 9e47
	defb 0ffh,0ffh,000h	; 9e4a
	defb 0f7h,0f8h,000h	; 9e4d
	defb 000h,000h,000h	; 9e50
	defb 000h,000h,000h	; 9e53
	defb 000h,000h,000h	; 9e56
	defb 000h,000h,000h	; 9e59
	defb 000h,000h,000h	; 9e5c
	defb 000h,000h,008h	; 9e5f
	defb 000h,000h,024h	; 9e62
	defb 068h,000h,094h	; 9e65
	defb 02ch,000h,0ach	; 9e68
	defb 024h,000h,078h	; 9e6b
	defb 092h,000h,0d0h	; 9e6e
	defb 049h,003h,0a0h	; 9e71
	defb 02ah,004h,000h	; 9e74
	defb 03fh,083h,080h	; 9e77
	defb 00eh,0eeh,058h	; 9e7a
	defb 007h,0bfh,05eh	; 9e7d
	defb 003h,0ffh,0c3h	; 9e80
	defb 005h,07fh,0b9h	; 9e83
	defb 01bh,0ffh,0a0h	; 9e86
	defb 075h,0f5h,080h	; 9e89
	defb 0beh,0aah,000h	; 9e8c
	defb 063h,0f0h,000h	; 9e8f
	defb 000h,000h,000h	; 9e92
	defb 000h,000h,000h	; 9e95
	defb 000h,000h,000h	; 9e98
	defb 000h,000h,000h	; 9e9b
	defb 000h,000h,000h	; 9e9e
	defb 000h,000h,000h	; 9ea1
	defb 000h,000h,01ch	; 9ea4
	defb 000h,000h,07eh	; 9ea7
	defb 0fch,001h,0feh	; 9eaa
	defb 0feh,001h,0feh	; 9ead
	defb 0feh,001h,0feh	; 9eb0
	defb 0ffh,001h,0feh	; 9eb3
	defb 0ffh,087h,0fch	; 9eb6
	defb 0ffh,08fh,0f8h	; 9eb9
	defb 0ffh,0cfh,0f0h	; 9ebc
	defb 07fh,0ffh,0fch	; 9ebf
	defb 07fh,0ffh,0ffh	; 9ec2
	defb 01fh,0ffh,0ffh	; 9ec5
	defb 00fh,0ffh,0ffh	; 9ec8
	defb 03fh,0ffh,0ffh	; 9ecb
	defb 0ffh,0ffh,0ffh	; 9ece
	defb 0ffh,0ffh,0f0h	; 9ed1
	defb 0ffh,0ffh,0c0h	; 9ed4
	defb 0ffh,0ffh,000h	; 9ed7
	defb 0f7h,0f8h,000h	; 9eda
	defb 000h,000h,000h	; 9edd
	defb 000h,000h,000h	; 9ee0
	defb 000h,000h,000h	; 9ee3
	defb 000h,000h,000h	; 9ee6
	defb 000h,000h,000h	; 9ee9
	defb 000h,000h,000h	; 9eec
	defb 000h,000h,000h	; 9eef
	defb 000h,000h,000h	; 9ef2
	defb 000h,000h,000h	; 9ef5
	defb 000h,000h,001h	; 9ef8
	defb 000h,000h,00ah	; 9efb
	defb 000h,000h,00dh	; 9efe
	defb 050h,000h,016h	; 9f01
	defb 0a8h,003h,0c4h	; 9f04
	defb 0ach,06eh,058h	; 9f07
	defb 0d6h,0bfh,05eh	; 9f0a
	defb 07bh,0ffh,0c3h	; 9f0d
	defb 02ch,07fh,0b9h	; 9f10
	defb 043h,0ffh,0a0h	; 9f13
	defb 03fh,0f5h,080h	; 9f16
	defb 000h,0aah,000h	; 9f19
	defb 000h,000h,000h	; 9f1c
	defb 000h,000h,000h	; 9f1f
	defb 000h,000h,000h	; 9f22
	defb 000h,000h,000h	; 9f25
	defb 000h,000h,000h	; 9f28
	defb 000h,000h,000h	; 9f2b
	defb 000h,000h,000h	; 9f2e
	defb 000h,000h,000h	; 9f31
	defb 000h,000h,000h	; 9f34
	defb 000h,000h,000h	; 9f37
	defb 000h,000h,000h	; 9f3a
	defb 000h,000h,003h	; 9f3d
	defb 000h,000h,01fh	; 9f40
	defb 000h,000h,01fh	; 9f43
	defb 0f8h,000h,03fh	; 9f46
	defb 0fch,007h,0ffh	; 9f49
	defb 0feh,0ffh,0ffh	; 9f4c
	defb 0ffh,0ffh,0ffh	; 9f4f
	defb 0ffh,0ffh,0ffh	; 9f52
	defb 0ffh,0ffh,0ffh	; 9f55
	defb 0ffh,0ffh,0ffh	; 9f58
	defb 0ffh,0ffh,0ffh	; 9f5b
	defb 0ffh,0ffh,0f0h	; 9f5e
	defb 07fh,0ffh,0c0h	; 9f61
	defb 001h,0ffh,000h	; 9f64
	defb 000h,000h,000h	; 9f67
	defb 000h,000h,000h	; 9f6a
	defb 000h,000h,000h	; 9f6d
	defb 000h,000h,000h	; 9f70
	defb 000h,000h,000h	; 9f73
	defb 000h,000h,000h	; 9f76
	defb 000h,000h,000h	; 9f79
	defb 000h,000h,000h	; 9f7c
	defb 000h,000h,000h	; 9f7f
	defb 000h,000h,000h	; 9f82
	defb 000h,000h,000h	; 9f85
	defb 000h,000h,000h	; 9f88
	defb 000h,000h,000h	; 9f8b
	defb 000h,000h,000h	; 9f8e
	defb 000h,003h,0c0h	; 9f91
	defb 000h,02eh,058h	; 9f94
	defb 000h,0bfh,05eh	; 9f97
	defb 001h,0ffh,0c3h	; 9f9a
	defb 005h,0dfh,0b9h	; 9f9d
	defb 01bh,0dfh,0a0h	; 9fa0
	defb 07ah,0b5h,084h	; 9fa3
	defb 0b5h,0aah,00eh	; 9fa6
	defb 067h,070h,03bh	; 9fa9
	defb 01eh,080h,014h	; 9fac
	defb 032h,080h,012h	; 9faf
	defb 000h,000h,000h	; 9fb2
	defb 000h,000h,008h	; 9fb5
	defb 000h,000h,000h	; 9fb8
	defb 000h,000h,000h	; 9fbb
	defb 000h,000h,000h	; 9fbe
	defb 000h,000h,000h	; 9fc1
	defb 000h,000h,000h	; 9fc4
	defb 000h,000h,000h	; 9fc7
	defb 000h,000h,000h	; 9fca
	defb 000h,000h,000h	; 9fcd
	defb 000h,000h,000h	; 9fd0
	defb 000h,000h,000h	; 9fd3
	defb 000h,007h,0e0h	; 9fd6
	defb 000h,07fh,0fch	; 9fd9
	defb 001h,0ffh,0ffh	; 9fdc
	defb 003h,0ffh,0ffh	; 9fdf
	defb 00fh,0ffh,0ffh	; 9fe2
	defb 03fh,0ffh,0ffh	; 9fe5
	defb 0ffh,0ffh,0ffh	; 9fe8
	defb 0ffh,0ffh,0ffh	; 9feb
	defb 0ffh,0ffh,0ffh	; 9fee
	defb 0ffh,0ffh,07fh	; 9ff1
	defb 0ffh,0f8h,07fh	; 9ff4
	defb 07fh,0c0h,03fh	; 9ff7
	defb 07fh,0c0h,03fh	; 9ffa
	defb 000h,000h,000h	; 9ffd
	defb 000h,000h,000h	; a000
	defb 000h,000h,000h	; a003
	defb 000h,000h,000h	; a006
	defb 000h,000h,000h	; a009
	defb 000h,000h,000h	; a00c
	defb 000h,000h,000h	; a00f
	defb 000h,000h,000h	; a012
	defb 000h,000h,000h	; a015
	defb 000h,000h,000h	; a018
	defb 000h,000h,000h	; a01b
	defb 000h,003h,0c0h	; a01e
	defb 000h,02eh,058h	; a021
	defb 000h,0bfh,05eh	; a024
	defb 001h,0ffh,0c3h	; a027
	defb 005h,0dfh,0b9h	; a02a
	defb 01dh,0afh,0e0h	; a02d
	defb 07bh,06dh,080h	; a030
	defb 0bdh,0aah,060h	; a033
	defb 062h,0d1h,0e0h	; a036
	defb 004h,0c0h,0e0h	; a039
	defb 001h,041h,070h	; a03c
	defb 001h,0a2h,050h	; a03f
	defb 002h,0a0h,000h	; a042
	defb 000h,000h,000h	; a045
	defb 000h,000h,000h	; a048
	defb 000h,000h,000h	; a04b
	defb 000h,000h,000h	; a04e
	defb 000h,000h,000h	; a051
	defb 000h,000h,000h	; a054
	defb 000h,000h,000h	; a057
	defb 000h,000h,000h	; a05a
	defb 000h,000h,000h	; a05d
	defb 000h,000h,000h	; a060
	defb 000h,007h,0e0h	; a063
	defb 000h,07fh,0fch	; a066
	defb 001h,0ffh,0ffh	; a069
	defb 003h,0ffh,0ffh	; a06c
	defb 00fh,0ffh,0ffh	; a06f
	defb 03fh,0ffh,0ffh	; a072
	defb 0ffh,0ffh,0ffh	; a075
	defb 0ffh,0ffh,0f0h	; a078
	defb 0ffh,0ffh,0f0h	; a07b
	defb 0ffh,0ffh,0f0h	; a07e
	defb 0ffh,0fbh,0f8h	; a081
	defb 00fh,0f7h,0f8h	; a084
	defb 007h,0f7h,0f8h	; a087
	defb 007h,0f7h,0f8h	; a08a
	defb 007h,0f0h,000h	; a08d

; ----------------------------------------------------------------------
; DATOS d_demonio: El demonio, dos dibujos de 40x40
;   0xa090..0xa3b0  (800 bytes)
DATA_d_demonio:
	defb 000h,000h,0f8h,000h,000h	; a090
	defb 000h,00fh,006h,000h,000h	; a095
	defb 000h,018h,001h,080h,000h	; a09a
	defb 036h,007h,0c0h,040h,000h	; a09f
	defb 049h,00fh,0a0h,020h,000h	; a0a4
	defb 0ddh,0f4h,020h,010h,000h	; a0a9
	defb 0ffh,0f9h,090h,089h,000h	; a0ae
	defb 027h,0fch,068h,0e6h,000h	; a0b3
	defb 000h,06fh,0f5h,01ch,018h	; a0b8
	defb 001h,00dh,0d9h,000h,070h	; a0bd
	defb 001h,001h,0d4h,081h,0f0h	; a0c2
	defb 006h,040h,008h,080h,070h	; a0c7
	defb 007h,068h,004h,040h,070h	; a0cc
	defb 003h,0a9h,048h,020h,0d0h	; a0d1
	defb 001h,0ddh,0d0h,020h,0c0h	; a0d6
	defb 001h,0e7h,028h,021h,0c0h	; a0db
	defb 000h,0f8h,0f0h,011h,0a0h	; a0e0
	defb 000h,07fh,0e0h,011h,0c0h	; a0e5
	defb 000h,01fh,081h,089h,0e0h	; a0ea
	defb 000h,004h,003h,048h,0d0h	; a0ef
	defb 000h,004h,003h,0a4h,0e8h	; a0f4
	defb 000h,008h,003h,0d4h,0f0h	; a0f9
	defb 000h,008h,001h,0e2h,068h	; a0fe
	defb 001h,0e8h,000h,0d2h,074h	; a103
	defb 03fh,0f0h,000h,06ah,03ah	; a108
	defb 04bh,090h,000h,031h,03dh	; a10d
	defb 012h,010h,003h,0e9h,01ah	; a112
	defb 011h,021h,0ffh,0d1h,01dh	; a117
	defb 000h,022h,05ch,006h,03ah	; a11c
	defb 000h,040h,098h,009h,0f5h	; a121
	defb 000h,040h,0a0h,037h,0fah	; a126
	defb 000h,038h,003h,0cfh,0f5h	; a12b
	defb 000h,007h,0fch,03fh,0eah	; a130
	defb 000h,010h,003h,03fh,0d4h	; a135
	defb 000h,00ah,09fh,09fh,0e8h	; a13a
	defb 000h,005h,04fh,0cfh,0d0h	; a13f
	defb 000h,00ah,087h,063h,080h	; a144
	defb 001h,0b5h,030h,0f0h,000h	; a149
	defb 003h,0dah,07bh,0f0h,000h	; a14e
	defb 007h,0ech,0fdh,0f0h,000h	; a153
	defb 000h,01fh,0ffh,000h,000h	; a158
	defb 000h,03fh,0ffh,0c0h,000h	; a15d
	defb 07fh,03fh,0ffh,0e0h,000h	; a162
	defb 0ffh,0bfh,0ffh,0f0h,000h	; a167
	defb 0ffh,0ffh,0ffh,0f8h,000h	; a16c
	defb 0ffh,0ffh,0ffh,0ffh,080h	; a171
	defb 0ffh,0ffh,0ffh,0ffh,080h	; a176
	defb 0ffh,0ffh,0ffh,0ffh,0bch	; a17b
	defb 07fh,0ffh,0ffh,0ffh,0fch	; a180
	defb 003h,0ffh,0ffh,0ffh,0fch	; a185
	defb 00fh,0ffh,0ffh,0c3h,0f8h	; a18a
	defb 00fh,0ffh,0ffh,0e3h,0f8h	; a18f
	defb 00fh,0ffh,0ffh,0f1h,0f8h	; a194
	defb 00fh,0ffh,0ffh,0f1h,0f8h	; a199
	defb 007h,0ffh,0ffh,0f3h,0f8h	; a19e
	defb 003h,0ffh,0ffh,0fbh,0f0h	; a1a3
	defb 003h,0ffh,0ffh,0fbh,0f0h	; a1a8
	defb 001h,0ffh,0ffh,0ffh,0f0h	; a1ad
	defb 000h,0ffh,0ffh,0ffh,0f8h	; a1b2
	defb 000h,03fh,0ffh,0ffh,0fch	; a1b7
	defb 000h,01fh,0ffh,0ffh,0fch	; a1bc
	defb 000h,01fh,0ffh,0ffh,0fch	; a1c1
	defb 003h,0ffh,0ffh,0ffh,0feh	; a1c6
	defb 07fh,0ffh,0ffh,0ffh,0ffh	; a1cb
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; a1d0
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; a1d5
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; a1da
	defb 03fh,0ffh,0ffh,0ffh,0ffh	; a1df
	defb 03bh,0ffh,0ffh,0ffh,0ffh	; a1e4
	defb 000h,0ffh,0ffh,0ffh,0ffh	; a1e9
	defb 000h,0ffh,0ffh,0ffh,0ffh	; a1ee
	defb 000h,0ffh,0ffh,0ffh,0ffh	; a1f3
	defb 000h,07fh,0ffh,0ffh,0ffh	; a1f8
	defb 000h,03fh,0ffh,0ffh,0ffh	; a1fd
	defb 000h,03fh,0ffh,0ffh,0feh	; a202
	defb 000h,01fh,0ffh,0ffh,0fch	; a207
	defb 003h,0ffh,0ffh,0ffh,0f8h	; a20c
	defb 007h,0ffh,0ffh,0ffh,0c0h	; a211
	defb 00fh,0ffh,0ffh,0f8h,000h	; a216
	defb 00fh,0ffh,0ffh,0f8h,000h	; a21b
	defb 000h,000h,0f8h,000h,000h	; a220
	defb 000h,00fh,006h,000h,000h	; a225
	defb 000h,018h,001h,080h,000h	; a22a
	defb 036h,007h,0c0h,040h,000h	; a22f
	defb 049h,00fh,0a0h,020h,000h	; a234
	defb 0ddh,0f4h,020h,010h,000h	; a239
	defb 0ffh,0fbh,050h,089h,000h	; a23e
	defb 027h,0fch,0e8h,0e6h,000h	; a243
	defb 000h,06fh,0f5h,01ch,006h	; a248
	defb 001h,00dh,0d9h,000h,01ch	; a24d
	defb 001h,001h,0d4h,080h,07ch	; a252
	defb 006h,040h,008h,080h,01ch	; a257
	defb 007h,068h,004h,040h,03ch	; a25c
	defb 003h,0a9h,048h,020h,064h	; a261
	defb 001h,0ddh,0d0h,020h,0c0h	; a266
	defb 001h,0e7h,028h,020h,0c0h	; a26b
	defb 000h,0f8h,0f0h,011h,080h	; a270
	defb 000h,07fh,0e0h,011h,040h	; a275
	defb 000h,01fh,083h,089h,080h	; a27a
	defb 000h,004h,007h,049h,0c0h	; a27f
	defb 000h,004h,007h,085h,0a0h	; a284
	defb 000h,008h,007h,045h,0d0h	; a289
	defb 000h,008h,00eh,082h,0e0h	; a28e
	defb 000h,0f8h,00dh,002h,0d0h	; a293
	defb 001h,030h,01ah,002h,068h	; a298
	defb 000h,050h,03ch,001h,074h	; a29d
	defb 000h,003h,0f8h,001h,03ah	; a2a2
	defb 001h,0ffh,0e0h,001h,034h	; a2a7
	defb 002h,05eh,000h,003h,07ah	; a2ac
	defb 000h,098h,000h,009h,0f4h	; a2b1
	defb 000h,0b0h,000h,037h,0eah	; a2b6
	defb 000h,008h,003h,0cfh,0f4h	; a2bb
	defb 000h,007h,0fch,03fh,0e8h	; a2c0
	defb 000h,000h,002h,03fh,0d4h	; a2c5
	defb 000h,007h,0e5h,01fh,0a8h	; a2ca
	defb 000h,007h,0cah,08fh,0c0h	; a2cf
	defb 000h,00fh,081h,040h,000h	; a2d4
	defb 003h,077h,0b6h,0a0h,000h	; a2d9
	defb 007h,0bfh,0bbh,040h,000h	; a2de
	defb 00fh,0dfh,0bdh,0a0h,000h	; a2e3
	defb 000h,01fh,0ffh,000h,000h	; a2e8
	defb 000h,03fh,0ffh,0c0h,000h	; a2ed
	defb 07fh,03fh,0ffh,0e0h,000h	; a2f2
	defb 0ffh,0bfh,0ffh,0f0h,000h	; a2f7
	defb 0ffh,0ffh,0ffh,0f8h,000h	; a2fc
	defb 0ffh,0ffh,0ffh,0ffh,080h	; a301
	defb 0ffh,0ffh,0ffh,0ffh,080h	; a306
	defb 0ffh,0ffh,0ffh,0ffh,08fh	; a30b
	defb 07fh,0ffh,0ffh,0ffh,03fh	; a310
	defb 003h,0ffh,0ffh,0feh,0ffh	; a315
	defb 00fh,0ffh,0ffh,0c0h,0feh	; a31a
	defb 00fh,0ffh,0ffh,0e0h,0feh	; a31f
	defb 00fh,0ffh,0ffh,0f0h,0feh	; a324
	defb 00fh,0ffh,0ffh,0f1h,0feh	; a329
	defb 007h,0ffh,0ffh,0f1h,0feh	; a32e
	defb 003h,0ffh,0ffh,0fbh,0e0h	; a333
	defb 003h,0ffh,0ffh,0fbh,0e0h	; a338
	defb 001h,0ffh,0ffh,0ffh,0e0h	; a33d
	defb 000h,0ffh,0ffh,0ffh,0e0h	; a342
	defb 000h,03fh,0ffh,0ffh,0f0h	; a347
	defb 000h,01fh,0ffh,0ffh,0f8h	; a34c
	defb 000h,01fh,0ffh,0ffh,0f8h	; a351
	defb 001h,0ffh,0ffh,0ffh,0f8h	; a356
	defb 003h,0ffh,0ffh,0ffh,0fch	; a35b
	defb 003h,0ffh,0ffh,0ffh,0feh	; a360
	defb 003h,0ffh,0ffh,0ffh,0ffh	; a365
	defb 003h,0ffh,0ffh,0ffh,0ffh	; a36a
	defb 007h,0ffh,0ffh,0ffh,0ffh	; a36f
	defb 007h,0ffh,0ffh,0ffh,0ffh	; a374
	defb 007h,0ffh,0ffh,0ffh,0ffh	; a379
	defb 001h,0ffh,0ffh,0ffh,0ffh	; a37e
	defb 001h,0ffh,0ffh,0ffh,0ffh	; a383
	defb 000h,01fh,0ffh,0ffh,0feh	; a388
	defb 000h,00fh,0ffh,0ffh,0feh	; a38d
	defb 000h,00fh,0ffh,0ffh,0feh	; a392
	defb 000h,01fh,0ffh,0ffh,0fch	; a397
	defb 007h,0ffh,0ffh,0ffh,0e0h	; a39c
	defb 00fh,0ffh,0ffh,0f0h,000h	; a3a1
	defb 01fh,0ffh,0ffh,0f0h,000h	; a3a6
	defb 01fh,0ffh,0ffh,0f0h,000h	; a3ab

; ----------------------------------------------------------------------
; DATOS d_demonio_se_encoge: El demonio al morir, tres dibujos de 40x40
;   0xa3b0..0xa860  (1200 bytes)
DATA_d_demonio_se_encoge:
	defb 000h,000h,000h,000h,000h	; a3b0
	defb 000h,000h,000h,000h,000h	; a3b5
	defb 000h,000h,000h,000h,000h	; a3ba
	defb 000h,000h,000h,000h,000h	; a3bf
	defb 000h,000h,000h,000h,000h	; a3c4
	defb 000h,000h,000h,000h,000h	; a3c9
	defb 000h,000h,000h,000h,000h	; a3ce
	defb 000h,000h,000h,000h,000h	; a3d3
	defb 000h,000h,03eh,000h,000h	; a3d8
	defb 000h,003h,0c1h,080h,000h	; a3dd
	defb 000h,006h,000h,040h,000h	; a3e2
	defb 000h,0d1h,0f0h,040h,000h	; a3e7
	defb 003h,07fh,0e8h,020h,000h	; a3ec
	defb 003h,0feh,064h,064h,000h	; a3f1
	defb 000h,09fh,01ah,078h,000h	; a3f6
	defb 000h,01bh,0ffh,071h,0e0h	; a3fb
	defb 000h,018h,077h,047h,0c0h	; a400
	defb 000h,01ah,001h,041h,0c0h	; a405
	defb 000h,01fh,076h,023h,040h	; a40a
	defb 000h,019h,0cah,027h,000h	; a40f
	defb 000h,00eh,03ch,026h,080h	; a414
	defb 000h,00fh,0f8h,027h,000h	; a419
	defb 000h,007h,0e0h,067h,080h	; a41e
	defb 000h,001h,000h,0e3h,040h	; a423
	defb 000h,001h,000h,0f3h,0a0h	; a428
	defb 000h,002h,000h,0f3h,0c0h	; a42d
	defb 000h,01ah,000h,069h,0f0h	; a432
	defb 001h,0fch,000h,06ch,0fch	; a437
	defb 000h,054h,000h,0e4h,068h	; a43c
	defb 000h,058h,07fh,0e4h,074h	; a441
	defb 000h,008h,097h,018h,0e8h	; a446
	defb 000h,00eh,02eh,0ffh,0fch	; a44b
	defb 000h,001h,0ffh,03fh,0a8h	; a450
	defb 000h,004h,000h,0ffh,050h	; a455
	defb 000h,002h,0a7h,0ffh,0a0h	; a45a
	defb 000h,001h,053h,0ffh,040h	; a45f
	defb 000h,002h,0a1h,0eeh,000h	; a464
	defb 000h,01dh,04ch,060h,000h	; a469
	defb 000h,01eh,09eh,0e0h,000h	; a46e
	defb 000h,01bh,03fh,060h,000h	; a473
	defb 000h,000h,000h,000h,000h	; a478
	defb 000h,000h,000h,000h,000h	; a47d
	defb 000h,000h,000h,000h,000h	; a482
	defb 000h,000h,000h,000h,000h	; a487
	defb 000h,000h,000h,000h,000h	; a48c
	defb 000h,000h,000h,000h,000h	; a491
	defb 000h,000h,000h,000h,000h	; a496
	defb 000h,000h,07fh,000h,000h	; a49b
	defb 000h,007h,0ffh,0c0h,000h	; a4a0
	defb 000h,00fh,0ffh,0e0h,000h	; a4a5
	defb 001h,0ffh,0ffh,0e0h,000h	; a4aa
	defb 007h,0ffh,0ffh,0f0h,000h	; a4af
	defb 007h,0ffh,0ffh,0feh,000h	; a4b4
	defb 007h,0ffh,0ffh,0feh,000h	; a4b9
	defb 007h,0ffh,0ffh,0ffh,0f0h	; a4be
	defb 001h,0ffh,0ffh,0ffh,0f0h	; a4c3
	defb 000h,03fh,0ffh,0ffh,0f0h	; a4c8
	defb 000h,03fh,0ffh,0ffh,0e0h	; a4cd
	defb 000h,03fh,0ffh,0ffh,0e0h	; a4d2
	defb 000h,03fh,0ffh,0ffh,0e0h	; a4d7
	defb 000h,03fh,0ffh,0ffh,0c0h	; a4dc
	defb 000h,01fh,0ffh,0ffh,0c0h	; a4e1
	defb 000h,01fh,0ffh,0ffh,0e0h	; a4e6
	defb 000h,00fh,0ffh,0ffh,0f0h	; a4eb
	defb 000h,007h,0ffh,0ffh,0f0h	; a4f0
	defb 000h,03fh,0ffh,0ffh,0f8h	; a4f5
	defb 003h,0ffh,0ffh,0ffh,0feh	; a4fa
	defb 003h,0ffh,0ffh,0ffh,0feh	; a4ff
	defb 003h,0ffh,0ffh,0ffh,0feh	; a504
	defb 000h,0ffh,0ffh,0ffh,0feh	; a509
	defb 000h,0ffh,0ffh,0ffh,0feh	; a50e
	defb 000h,01fh,0ffh,0ffh,0feh	; a513
	defb 000h,01fh,0ffh,0ffh,0feh	; a518
	defb 000h,00fh,0ffh,0ffh,0fch	; a51d
	defb 000h,00fh,0ffh,0ffh,0f8h	; a522
	defb 000h,007h,0ffh,0ffh,0f0h	; a527
	defb 000h,03fh,0ffh,0ffh,0e0h	; a52c
	defb 000h,03fh,0ffh,0ffh,000h	; a531
	defb 000h,03fh,0ffh,0f0h,000h	; a536
	defb 000h,03fh,0ffh,0f0h,000h	; a53b
	defb 000h,000h,000h,000h,000h	; a540
	defb 000h,000h,000h,000h,000h	; a545
	defb 000h,000h,000h,000h,000h	; a54a
	defb 000h,000h,000h,000h,000h	; a54f
	defb 000h,000h,000h,000h,000h	; a554
	defb 000h,000h,000h,000h,000h	; a559
	defb 000h,000h,000h,000h,000h	; a55e
	defb 000h,000h,000h,000h,000h	; a563
	defb 000h,000h,000h,000h,000h	; a568
	defb 000h,000h,000h,000h,000h	; a56d
	defb 000h,000h,000h,000h,000h	; a572
	defb 000h,000h,000h,000h,000h	; a577
	defb 000h,000h,000h,000h,000h	; a57c
	defb 000h,000h,000h,000h,000h	; a581
	defb 000h,000h,000h,000h,000h	; a586
	defb 000h,000h,000h,000h,000h	; a58b
	defb 000h,000h,000h,000h,000h	; a590
	defb 000h,000h,000h,000h,000h	; a595
	defb 000h,001h,0ffh,080h,000h	; a59a
	defb 000h,003h,000h,080h,000h	; a59f
	defb 000h,008h,0f8h,080h,000h	; a5a4
	defb 000h,01fh,0f4h,040h,000h	; a5a9
	defb 000h,01fh,0ffh,0fch,000h	; a5ae
	defb 000h,00ch,03bh,0f8h,000h	; a5b3
	defb 000h,00dh,000h,0b8h,000h	; a5b8
	defb 000h,00fh,0ffh,068h,000h	; a5bd
	defb 000h,007h,01eh,070h,000h	; a5c2
	defb 000h,007h,0fch,0f0h,000h	; a5c7
	defb 000h,000h,080h,0e8h,000h	; a5cc
	defb 000h,001h,080h,0fch,000h	; a5d1
	defb 000h,00dh,000h,0feh,000h	; a5d6
	defb 000h,01eh,000h,0dfh,080h	; a5db
	defb 000h,00eh,03fh,0cfh,080h	; a5e0
	defb 000h,007h,05fh,0ffh,080h	; a5e5
	defb 000h,000h,0ffh,0f5h,000h	; a5ea
	defb 000h,002h,000h,0eah,000h	; a5ef
	defb 000h,001h,053h,0f4h,000h	; a5f4
	defb 000h,00fh,0ffh,0e8h,000h	; a5f9
	defb 000h,00fh,04fh,0c0h,000h	; a5fe
	defb 000h,00dh,09fh,0c0h,000h	; a603
	defb 000h,000h,000h,000h,000h	; a608
	defb 000h,000h,000h,000h,000h	; a60d
	defb 000h,000h,000h,000h,000h	; a612
	defb 000h,000h,000h,000h,000h	; a617
	defb 000h,000h,000h,000h,000h	; a61c
	defb 000h,000h,000h,000h,000h	; a621
	defb 000h,000h,000h,000h,000h	; a626
	defb 000h,000h,000h,000h,000h	; a62b
	defb 000h,000h,000h,000h,000h	; a630
	defb 000h,000h,000h,000h,000h	; a635
	defb 000h,000h,000h,000h,000h	; a63a
	defb 000h,000h,000h,000h,000h	; a63f
	defb 000h,000h,000h,000h,000h	; a644
	defb 000h,000h,000h,000h,000h	; a649
	defb 000h,000h,000h,000h,000h	; a64e
	defb 000h,000h,000h,000h,000h	; a653
	defb 000h,000h,000h,000h,000h	; a658
	defb 000h,003h,0ffh,0c0h,000h	; a65d
	defb 000h,007h,0ffh,0c0h,000h	; a662
	defb 000h,01fh,0ffh,0c0h,000h	; a667
	defb 000h,03fh,0ffh,0e0h,000h	; a66c
	defb 000h,03fh,0ffh,0feh,000h	; a671
	defb 000h,03fh,0ffh,0feh,000h	; a676
	defb 000h,03fh,0ffh,0feh,000h	; a67b
	defb 000h,01fh,0ffh,0fch,000h	; a680
	defb 000h,01fh,0ffh,0fch,000h	; a685
	defb 000h,01fh,0ffh,0fch,000h	; a68a
	defb 000h,00fh,0ffh,0fch,000h	; a68f
	defb 000h,00fh,0ffh,0feh,000h	; a694
	defb 000h,01fh,0ffh,0ffh,000h	; a699
	defb 000h,03fh,0ffh,0ffh,0c0h	; a69e
	defb 000h,03fh,0ffh,0ffh,0c0h	; a6a3
	defb 000h,03fh,0ffh,0ffh,0c0h	; a6a8
	defb 000h,01fh,0ffh,0ffh,0c0h	; a6ad
	defb 000h,00fh,0ffh,0ffh,0c0h	; a6b2
	defb 000h,007h,0ffh,0ffh,080h	; a6b7
	defb 000h,01fh,0ffh,0ffh,000h	; a6bc
	defb 000h,01fh,0ffh,0feh,000h	; a6c1
	defb 000h,01fh,0ffh,0fch,000h	; a6c6
	defb 000h,01fh,0ffh,0e0h,000h	; a6cb
	defb 000h,000h,000h,000h,000h	; a6d0
	defb 000h,000h,000h,000h,000h	; a6d5
	defb 000h,000h,000h,000h,000h	; a6da
	defb 000h,000h,000h,000h,000h	; a6df
	defb 000h,000h,000h,000h,000h	; a6e4
	defb 000h,000h,000h,000h,000h	; a6e9
	defb 000h,000h,000h,000h,000h	; a6ee
	defb 000h,000h,000h,000h,000h	; a6f3
	defb 000h,000h,000h,000h,000h	; a6f8
	defb 000h,000h,000h,000h,000h	; a6fd
	defb 000h,000h,000h,000h,000h	; a702
	defb 000h,000h,000h,000h,000h	; a707
	defb 000h,000h,000h,000h,000h	; a70c
	defb 000h,000h,000h,000h,000h	; a711
	defb 000h,000h,000h,000h,000h	; a716
	defb 000h,000h,000h,000h,000h	; a71b
	defb 000h,000h,000h,000h,000h	; a720
	defb 000h,000h,000h,000h,000h	; a725
	defb 000h,000h,000h,000h,000h	; a72a
	defb 000h,000h,000h,000h,000h	; a72f
	defb 000h,000h,000h,000h,000h	; a734
	defb 000h,000h,000h,000h,000h	; a739
	defb 000h,000h,000h,000h,000h	; a73e
	defb 000h,000h,000h,000h,000h	; a743
	defb 000h,000h,000h,000h,000h	; a748
	defb 000h,000h,000h,000h,000h	; a74d
	defb 000h,000h,000h,000h,000h	; a752
	defb 000h,003h,0ffh,0c0h,000h	; a757
	defb 000h,003h,0ffh,0e0h,000h	; a75c
	defb 000h,003h,0ffh,0e0h,000h	; a761
	defb 000h,001h,0c7h,0e0h,000h	; a766
	defb 000h,001h,0ffh,060h,000h	; a76b
	defb 000h,000h,060h,060h,000h	; a770
	defb 000h,003h,0c0h,070h,000h	; a775
	defb 000h,003h,08fh,0f0h,000h	; a77a
	defb 000h,001h,0d7h,0f0h,000h	; a77f
	defb 000h,000h,03fh,0f0h,000h	; a784
	defb 000h,003h,0ffh,0f0h,000h	; a789
	defb 000h,003h,0d3h,0c0h,000h	; a78e
	defb 000h,003h,067h,0c0h,000h	; a793
	defb 000h,000h,000h,000h,000h	; a798
	defb 000h,000h,000h,000h,000h	; a79d
	defb 000h,000h,000h,000h,000h	; a7a2
	defb 000h,000h,000h,000h,000h	; a7a7
	defb 000h,000h,000h,000h,000h	; a7ac
	defb 000h,000h,000h,000h,000h	; a7b1
	defb 000h,000h,000h,000h,000h	; a7b6
	defb 000h,000h,000h,000h,000h	; a7bb
	defb 000h,000h,000h,000h,000h	; a7c0
	defb 000h,000h,000h,000h,000h	; a7c5
	defb 000h,000h,000h,000h,000h	; a7ca
	defb 000h,000h,000h,000h,000h	; a7cf
	defb 000h,000h,000h,000h,000h	; a7d4
	defb 000h,000h,000h,000h,000h	; a7d9
	defb 000h,000h,000h,000h,000h	; a7de
	defb 000h,000h,000h,000h,000h	; a7e3
	defb 000h,000h,000h,000h,000h	; a7e8
	defb 000h,000h,000h,000h,000h	; a7ed
	defb 000h,000h,000h,000h,000h	; a7f2
	defb 000h,000h,000h,000h,000h	; a7f7
	defb 000h,000h,000h,000h,000h	; a7fc
	defb 000h,000h,000h,000h,000h	; a801
	defb 000h,000h,000h,000h,000h	; a806
	defb 000h,000h,000h,000h,000h	; a80b
	defb 000h,000h,000h,000h,000h	; a810
	defb 000h,000h,000h,000h,000h	; a815
	defb 000h,007h,0ffh,0e0h,000h	; a81a
	defb 000h,007h,0ffh,0f0h,000h	; a81f
	defb 000h,007h,0ffh,0f0h,000h	; a824
	defb 000h,007h,0ffh,0f0h,000h	; a829
	defb 000h,007h,0ffh,0f0h,000h	; a82e
	defb 000h,003h,0ffh,0f0h,000h	; a833
	defb 000h,007h,0ffh,0f8h,000h	; a838
	defb 000h,007h,0ffh,0f8h,000h	; a83d
	defb 000h,007h,0ffh,0f8h,000h	; a842
	defb 000h,007h,0ffh,0f8h,000h	; a847
	defb 000h,007h,0ffh,0f8h,000h	; a84c
	defb 000h,007h,0ffh,0f8h,000h	; a851
	defb 000h,007h,0ffh,0f8h,000h	; a856
	defb 000h,007h,0ffh,0e0h,000h	; a85b

; ----------------------------------------------------------------------
; DATOS d_resto: Lo que queda de el, 8x8
;   0xa860..0xa870  (16 bytes)
DATA_d_resto:
	defb 07ah	; a860
	defb 0f5h	; a861
	defb 0fah	; a862
	defb 0f5h	; a863
	defb 0fah	; a864
	defb 0f5h	; a865
	defb 0fah	; a866
	defb 074h	; a867
	defb 0ffh	; a868
	defb 0ffh	; a869
	defb 0ffh	; a86a
	defb 0ffh	; a86b
	defb 0ffh	; a86c
	defb 0ffh	; a86d
	defb 0ffh	; a86e
	defb 0ffh	; a86f

; ----------------------------------------------------------------------
; DATOS d_esqueleto: El esqueleto, cuatro dibujos de 24x32
;   0xa870..0xab70  (768 bytes)
DATA_d_esqueleto:
	defb 000h,000h,000h	; a870
	defb 000h,000h,000h	; a873
	defb 000h,03fh,000h	; a876
	defb 000h,05ch,080h	; a879
	defb 000h,07ch,080h	; a87c
	defb 000h,03dh,080h	; a87f
	defb 000h,017h,000h	; a882
	defb 000h,033h,080h	; a885
	defb 000h,02bh,080h	; a888
	defb 000h,050h,000h	; a88b
	defb 000h,064h,000h	; a88e
	defb 000h,03fh,07ch	; a891
	defb 000h,051h,08ah	; a894
	defb 000h,00ch,004h	; a897
	defb 000h,032h,000h	; a89a
	defb 000h,00ch,000h	; a89d
	defb 000h,03ah,000h	; a8a0
	defb 000h,00ch,000h	; a8a3
	defb 000h,078h,000h	; a8a6
	defb 000h,040h,000h	; a8a9
	defb 000h,050h,000h	; a8ac
	defb 000h,028h,000h	; a8af
	defb 000h,014h,000h	; a8b2
	defb 000h,04ch,000h	; a8b5
	defb 001h,082h,000h	; a8b8
	defb 00eh,001h,000h	; a8bb
	defb 018h,003h,000h	; a8be
	defb 014h,001h,010h	; a8c1
	defb 00bh,001h,0b0h	; a8c4
	defb 004h,081h,040h	; a8c7
	defb 002h,001h,080h	; a8ca
	defb 000h,000h,000h	; a8cd
	defb 000h,000h,000h	; a8d0
	defb 000h,07fh,080h	; a8d3
	defb 000h,0ffh,0c0h	; a8d6
	defb 000h,0ffh,0c0h	; a8d9
	defb 000h,0ffh,0c0h	; a8dc
	defb 000h,0ffh,0c0h	; a8df
	defb 000h,07fh,0c0h	; a8e2
	defb 000h,07fh,0c0h	; a8e5
	defb 000h,0ffh,0c0h	; a8e8
	defb 000h,0ffh,0c0h	; a8eb
	defb 000h,0ffh,0feh	; a8ee
	defb 000h,0ffh,0ffh	; a8f1
	defb 000h,0ffh,0ffh	; a8f4
	defb 000h,0ffh,0dfh	; a8f7
	defb 000h,07fh,00eh	; a8fa
	defb 000h,07fh,000h	; a8fd
	defb 000h,07fh,000h	; a900
	defb 000h,0ffh,000h	; a903
	defb 000h,0feh,000h	; a906
	defb 000h,0fch,000h	; a909
	defb 000h,0fch,000h	; a90c
	defb 000h,0feh,000h	; a90f
	defb 000h,0feh,000h	; a912
	defb 003h,0ffh,000h	; a915
	defb 01fh,0ffh,080h	; a918
	defb 03fh,0c7h,080h	; a91b
	defb 03fh,007h,0b8h	; a91e
	defb 03fh,087h,0f8h	; a921
	defb 03fh,0c3h,0f8h	; a924
	defb 01fh,0c3h,0f8h	; a927
	defb 00fh,0c3h,0e0h	; a92a
	defb 007h,003h,0c0h	; a92d
	defb 000h,000h,000h	; a930
	defb 000h,03fh,000h	; a933
	defb 000h,05ch,080h	; a936
	defb 000h,07ch,080h	; a939
	defb 000h,03dh,080h	; a93c
	defb 000h,017h,000h	; a93f
	defb 000h,033h,080h	; a942
	defb 000h,02bh,080h	; a945
	defb 000h,050h,000h	; a948
	defb 000h,064h,000h	; a94b
	defb 000h,03fh,07ch	; a94e
	defb 000h,051h,08ah	; a951
	defb 000h,00ch,004h	; a954
	defb 000h,032h,000h	; a957
	defb 000h,00ch,000h	; a95a
	defb 000h,03ah,000h	; a95d
	defb 000h,00ch,000h	; a960
	defb 000h,070h,000h	; a963
	defb 000h,044h,000h	; a966
	defb 000h,014h,000h	; a969
	defb 000h,018h,000h	; a96c
	defb 000h,014h,000h	; a96f
	defb 000h,014h,000h	; a972
	defb 000h,094h,000h	; a975
	defb 000h,0a4h,000h	; a978
	defb 000h,058h,000h	; a97b
	defb 000h,090h,000h	; a97e
	defb 000h,020h,000h	; a981
	defb 000h,061h,000h	; a984
	defb 000h,045h,000h	; a987
	defb 000h,0bah,000h	; a98a
	defb 000h,000h,000h	; a98d
	defb 000h,07fh,080h	; a990
	defb 000h,0ffh,0c0h	; a993
	defb 000h,0ffh,0c0h	; a996
	defb 000h,0ffh,0c0h	; a999
	defb 000h,0ffh,0c0h	; a99c
	defb 000h,07fh,0c0h	; a99f
	defb 000h,07fh,0c0h	; a9a2
	defb 000h,0ffh,0c0h	; a9a5
	defb 000h,0ffh,0c0h	; a9a8
	defb 000h,0ffh,0feh	; a9ab
	defb 000h,0ffh,0ffh	; a9ae
	defb 000h,0ffh,0ffh	; a9b1
	defb 000h,0ffh,0dfh	; a9b4
	defb 000h,07fh,00eh	; a9b7
	defb 000h,07fh,000h	; a9ba
	defb 000h,07fh,000h	; a9bd
	defb 000h,0ffh,000h	; a9c0
	defb 000h,0feh,000h	; a9c3
	defb 000h,0feh,000h	; a9c6
	defb 000h,0feh,000h	; a9c9
	defb 000h,03eh,000h	; a9cc
	defb 000h,03eh,000h	; a9cf
	defb 001h,0feh,000h	; a9d2
	defb 001h,0feh,000h	; a9d5
	defb 001h,0feh,000h	; a9d8
	defb 001h,0feh,000h	; a9db
	defb 001h,0fch,000h	; a9de
	defb 001h,0fbh,080h	; a9e1
	defb 000h,0ffh,080h	; a9e4
	defb 001h,0ffh,080h	; a9e7
	defb 001h,0ffh,080h	; a9ea
	defb 001h,0ffh,000h	; a9ed
	defb 000h,000h,000h	; a9f0
	defb 000h,000h,000h	; a9f3
	defb 000h,03fh,000h	; a9f6
	defb 000h,05ch,080h	; a9f9
	defb 000h,07ch,080h	; a9fc
	defb 000h,03dh,080h	; a9ff
	defb 000h,017h,000h	; aa02
	defb 000h,033h,080h	; aa05
	defb 000h,02bh,080h	; aa08
	defb 000h,050h,000h	; aa0b
	defb 000h,064h,000h	; aa0e
	defb 000h,03fh,07ch	; aa11
	defb 000h,051h,08ah	; aa14
	defb 000h,00ch,004h	; aa17
	defb 000h,032h,000h	; aa1a
	defb 000h,00ch,000h	; aa1d
	defb 000h,03ah,000h	; aa20
	defb 000h,00ch,000h	; aa23
	defb 000h,078h,000h	; aa26
	defb 000h,040h,000h	; aa29
	defb 000h,034h,000h	; aa2c
	defb 000h,012h,000h	; aa2f
	defb 000h,06dh,000h	; aa32
	defb 000h,021h,000h	; aa35
	defb 000h,043h,000h	; aa38
	defb 000h,082h,010h	; aa3b
	defb 000h,0c2h,0d0h	; aa3e
	defb 001h,085h,0a0h	; aa41
	defb 003h,000h,000h	; aa44
	defb 006h,080h,000h	; aa47
	defb 005h,0e0h,000h	; aa4a
	defb 000h,000h,000h	; aa4d
	defb 000h,000h,000h	; aa50
	defb 000h,07fh,080h	; aa53
	defb 000h,0ffh,0c0h	; aa56
	defb 000h,0ffh,0c0h	; aa59
	defb 000h,0ffh,0c0h	; aa5c
	defb 000h,0ffh,0c0h	; aa5f
	defb 000h,07fh,0c0h	; aa62
	defb 000h,07fh,0c0h	; aa65
	defb 000h,0ffh,0c0h	; aa68
	defb 000h,0ffh,0c0h	; aa6b
	defb 000h,0ffh,0feh	; aa6e
	defb 000h,0ffh,0ffh	; aa71
	defb 000h,0ffh,0ffh	; aa74
	defb 000h,0ffh,0dfh	; aa77
	defb 000h,07fh,00eh	; aa7a
	defb 000h,07fh,000h	; aa7d
	defb 000h,07fh,000h	; aa80
	defb 000h,0ffh,000h	; aa83
	defb 000h,0feh,000h	; aa86
	defb 000h,0feh,000h	; aa89
	defb 000h,0ffh,000h	; aa8c
	defb 000h,0ffh,080h	; aa8f
	defb 000h,0ffh,080h	; aa92
	defb 000h,0ffh,080h	; aa95
	defb 001h,0f7h,0b8h	; aa98
	defb 001h,0e7h,0f8h	; aa9b
	defb 003h,0efh,0f8h	; aa9e
	defb 007h,0efh,0f8h	; aaa1
	defb 00fh,0cfh,0f0h	; aaa4
	defb 00fh,0f0h,000h	; aaa7
	defb 00fh,0f0h,000h	; aaaa
	defb 00fh,0f0h,000h	; aaad
	defb 000h,000h,000h	; aab0
	defb 000h,03fh,000h	; aab3
	defb 000h,05ch,080h	; aab6
	defb 000h,07ch,080h	; aab9
	defb 000h,03dh,080h	; aabc
	defb 000h,017h,000h	; aabf
	defb 000h,033h,080h	; aac2
	defb 000h,02bh,080h	; aac5
	defb 000h,050h,000h	; aac8
	defb 000h,064h,000h	; aacb
	defb 000h,03fh,07ch	; aace
	defb 000h,051h,08ah	; aad1
	defb 000h,00ch,004h	; aad4
	defb 000h,032h,000h	; aad7
	defb 000h,00ch,000h	; aada
	defb 000h,03ah,000h	; aadd
	defb 000h,00ch,000h	; aae0
	defb 000h,070h,000h	; aae3
	defb 000h,048h,000h	; aae6
	defb 000h,028h,000h	; aae9
	defb 000h,028h,000h	; aaec
	defb 000h,028h,000h	; aaef
	defb 000h,014h,000h	; aaf2
	defb 001h,0e4h,000h	; aaf5
	defb 00fh,00ch,000h	; aaf8
	defb 00ch,004h,000h	; aafb
	defb 005h,08ch,000h	; aafe
	defb 002h,058h,000h	; ab01
	defb 001h,010h,040h	; ab04
	defb 000h,013h,040h	; ab07
	defb 000h,02eh,080h	; ab0a
	defb 000h,000h,000h	; ab0d
	defb 000h,07fh,080h	; ab10
	defb 000h,0ffh,0c0h	; ab13
	defb 000h,0ffh,0c0h	; ab16
	defb 000h,0ffh,0c0h	; ab19
	defb 000h,0ffh,0c0h	; ab1c
	defb 000h,07fh,0c0h	; ab1f
	defb 000h,07fh,0c0h	; ab22
	defb 000h,0ffh,0c0h	; ab25
	defb 000h,0ffh,0c0h	; ab28
	defb 000h,0ffh,0feh	; ab2b
	defb 000h,0ffh,0ffh	; ab2e
	defb 000h,0ffh,0ffh	; ab31
	defb 000h,0ffh,0dfh	; ab34
	defb 000h,07fh,00eh	; ab37
	defb 000h,07fh,000h	; ab3a
	defb 000h,07fh,000h	; ab3d
	defb 000h,0ffh,000h	; ab40
	defb 000h,0feh,000h	; ab43
	defb 000h,0fch,000h	; ab46
	defb 000h,0fch,000h	; ab49
	defb 000h,07ch,000h	; ab4c
	defb 000h,07eh,000h	; ab4f
	defb 003h,0feh,000h	; ab52
	defb 01fh,0feh,000h	; ab55
	defb 01fh,0feh,000h	; ab58
	defb 01fh,0deh,000h	; ab5b
	defb 01fh,0feh,000h	; ab5e
	defb 00fh,0feh,0e0h	; ab61
	defb 007h,0ffh,0e0h	; ab64
	defb 003h,0ffh,0e0h	; ab67
	defb 000h,07fh,0e0h	; ab6a
	defb 000h,07fh,0c0h	; ab6d

; ----------------------------------------------------------------------
; DATOS d_hacha: El hacha, cuatro dibujos de 16x16
;   0xab70..0xac70  (256 bytes)
DATA_d_hacha:
	defb 001h,0e1h	; ab70
	defb 003h,02ah	; ab72
	defb 006h,0ech	; ab74
	defb 005h,0deh	; ab76
	defb 005h,0b8h	; ab78
	defb 007h,070h	; ab7a
	defb 000h,0ech	; ab7c
	defb 001h,0d2h	; ab7e
	defb 002h,090h	; ab80
	defb 005h,008h	; ab82
	defb 00ah,000h	; ab84
	defb 014h,000h	; ab86
	defb 038h,000h	; ab88
	defb 070h,000h	; ab8a
	defb 0e0h,000h	; ab8c
	defb 0c0h,000h	; ab8e
	defb 007h,0ffh	; ab90
	defb 00fh,0ffh	; ab92
	defb 00fh,0ffh	; ab94
	defb 00fh,0ffh	; ab96
	defb 00fh,0ffh	; ab98
	defb 00fh,0feh	; ab9a
	defb 00fh,0ffh	; ab9c
	defb 007h,0ffh	; ab9e
	defb 00fh,0ffh	; aba0
	defb 01fh,0fch	; aba2
	defb 03fh,09ch	; aba4
	defb 07fh,000h	; aba6
	defb 0feh,000h	; aba8
	defb 0fch,000h	; abaa
	defb 0f8h,000h	; abac
	defb 0f0h,000h	; abae
	defb 080h,000h	; abb0
	defb 051h,000h	; abb2
	defb 032h,000h	; abb4
	defb 07ah,040h	; abb6
	defb 01dh,080h	; abb8
	defb 0eeh,000h	; abba
	defb 0b7h,000h	; abbc
	defb 0bbh,080h	; abbe
	defb 0ddh,040h	; abc0
	defb 064h,0a0h	; abc2
	defb 03ch,050h	; abc4
	defb 000h,028h	; abc6
	defb 000h,01ch	; abc8
	defb 000h,00eh	; abca
	defb 000h,007h	; abcc
	defb 000h,003h	; abce
	defb 0f3h,080h	; abd0
	defb 0ffh,080h	; abd2
	defb 0ffh,0e0h	; abd4
	defb 0ffh,0e0h	; abd6
	defb 0ffh,0e0h	; abd8
	defb 0ffh,0c0h	; abda
	defb 0ffh,0c0h	; abdc
	defb 0ffh,0e0h	; abde
	defb 0ffh,0f0h	; abe0
	defb 0ffh,0f8h	; abe2
	defb 0ffh,0fch	; abe4
	defb 07eh,0feh	; abe6
	defb 000h,07fh	; abe8
	defb 000h,03fh	; abea
	defb 000h,01fh	; abec
	defb 000h,00fh	; abee
	defb 000h,003h	; abf0
	defb 000h,007h	; abf2
	defb 000h,00eh	; abf4
	defb 000h,01ch	; abf6
	defb 000h,028h	; abf8
	defb 000h,050h	; abfa
	defb 010h,0a0h	; abfc
	defb 009h,040h	; abfe
	defb 04bh,080h	; ac00
	defb 037h,000h	; ac02
	defb 00eh,0e0h	; ac04
	defb 01dh,0a0h	; ac06
	defb 07bh,0a0h	; ac08
	defb 037h,060h	; ac0a
	defb 054h,0c0h	; ac0c
	defb 087h,080h	; ac0e
	defb 000h,00fh	; ac10
	defb 000h,01fh	; ac12
	defb 000h,03fh	; ac14
	defb 000h,07fh	; ac16
	defb 000h,0feh	; ac18
	defb 039h,0fch	; ac1a
	defb 03fh,0f8h	; ac1c
	defb 0ffh,0f0h	; ac1e
	defb 0ffh,0e0h	; ac20
	defb 0ffh,0f0h	; ac22
	defb 07fh,0f0h	; ac24
	defb 0ffh,0f0h	; ac26
	defb 0ffh,0f0h	; ac28
	defb 0ffh,0f0h	; ac2a
	defb 0ffh,0f0h	; ac2c
	defb 0ffh,0e0h	; ac2e
	defb 0c0h,000h	; ac30
	defb 0e0h,000h	; ac32
	defb 070h,000h	; ac34
	defb 038h,000h	; ac36
	defb 014h,000h	; ac38
	defb 00ah,03ch	; ac3a
	defb 005h,026h	; ac3c
	defb 002h,0bbh	; ac3e
	defb 001h,0ddh	; ac40
	defb 000h,0edh	; ac42
	defb 000h,077h	; ac44
	defb 001h,0b8h	; ac46
	defb 002h,05eh	; ac48
	defb 000h,04ch	; ac4a
	defb 000h,08ah	; ac4c
	defb 000h,001h	; ac4e
	defb 0f0h,000h	; ac50
	defb 0f8h,000h	; ac52
	defb 0fch,000h	; ac54
	defb 0feh,000h	; ac56
	defb 07fh,07eh	; ac58
	defb 03fh,0ffh	; ac5a
	defb 01fh,0ffh	; ac5c
	defb 00fh,0ffh	; ac5e
	defb 007h,0ffh	; ac60
	defb 003h,0ffh	; ac62
	defb 003h,0ffh	; ac64
	defb 007h,0ffh	; ac66
	defb 007h,0ffh	; ac68
	defb 007h,0ffh	; ac6a
	defb 001h,0ffh	; ac6c
	defb 001h,0dfh	; ac6e

; ----------------------------------------------------------------------
; DATOS d_rueda: La rueda, cuatro dibujos de 16x16
;   0xac70..0xad70  (256 bytes)
DATA_d_rueda:
	defb 000h,000h	; ac70
	defb 003h,060h	; ac72
	defb 00fh,078h	; ac74
	defb 01ch,01ch	; ac76
	defb 033h,0e6h	; ac78
	defb 035h,056h	; ac7a
	defb 06dh,0dbh	; ac7c
	defb 00dh,0d8h	; ac7e
	defb 06ah,0abh	; ac80
	defb 00dh,0d8h	; ac82
	defb 06dh,0dbh	; ac84
	defb 035h,056h	; ac86
	defb 033h,0e6h	; ac88
	defb 018h,01ch	; ac8a
	defb 00fh,078h	; ac8c
	defb 003h,060h	; ac8e
	defb 007h,0f0h	; ac90
	defb 01fh,0fch	; ac92
	defb 03fh,0feh	; ac94
	defb 07fh,0ffh	; ac96
	defb 07fh,0ffh	; ac98
	defb 0ffh,0ffh	; ac9a
	defb 0ffh,0ffh	; ac9c
	defb 0ffh,0ffh	; ac9e
	defb 0ffh,0ffh	; aca0
	defb 0ffh,0ffh	; aca2
	defb 0ffh,0ffh	; aca4
	defb 0ffh,0ffh	; aca6
	defb 07fh,0ffh	; aca8
	defb 07fh,0ffh	; acaa
	defb 03fh,0feh	; acac
	defb 01fh,0fch	; acae
	defb 003h,0e0h	; acb0
	defb 00fh,0f8h	; acb2
	defb 014h,004h	; acb4
	defb 039h,0eeh	; acb6
	defb 036h,0f4h	; acb8
	defb 065h,059h	; acba
	defb 06bh,0bbh	; acbc
	defb 06dh,0dbh	; acbe
	defb 06eh,0ebh	; acc0
	defb 04dh,053h	; acc2
	defb 017h,0b6h	; acc4
	defb 03bh,0cah	; acc6
	defb 010h,01ch	; acc8
	defb 00fh,0f8h	; acca
	defb 003h,0e0h	; accc
	defb 000h,000h	; acce
	defb 01fh,0fch	; acd0
	defb 03fh,0feh	; acd2
	defb 07fh,0ffh	; acd4
	defb 07fh,0ffh	; acd6
	defb 0ffh,0ffh	; acd8
	defb 0ffh,0ffh	; acda
	defb 0ffh,0ffh	; acdc
	defb 0ffh,0ffh	; acde
	defb 0ffh,0ffh	; ace0
	defb 0ffh,0ffh	; ace2
	defb 0ffh,0ffh	; ace4
	defb 07fh,0ffh	; ace6
	defb 07fh,0ffh	; ace8
	defb 03fh,0feh	; acea
	defb 01fh,0fch	; acec
	defb 007h,0f0h	; acee
	defb 000h,000h	; acf0
	defb 002h,0a0h	; acf2
	defb 00eh,0b8h	; acf4
	defb 01ch,01ch	; acf6
	defb 033h,0e6h	; acf8
	defb 037h,076h	; acfa
	defb 068h,08bh	; acfc
	defb 06fh,07bh	; acfe
	defb 00bh,0e8h	; ad00
	defb 06fh,07bh	; ad02
	defb 068h,08bh	; ad04
	defb 037h,076h	; ad06
	defb 033h,0e6h	; ad08
	defb 018h,01ch	; ad0a
	defb 00eh,0b8h	; ad0c
	defb 002h,0a0h	; ad0e
	defb 007h,0f0h	; ad10
	defb 01fh,0fch	; ad12
	defb 03fh,0feh	; ad14
	defb 07fh,0ffh	; ad16
	defb 07fh,0ffh	; ad18
	defb 0ffh,0ffh	; ad1a
	defb 0ffh,0ffh	; ad1c
	defb 0ffh,0ffh	; ad1e
	defb 0ffh,0ffh	; ad20
	defb 0ffh,0ffh	; ad22
	defb 0ffh,0ffh	; ad24
	defb 0ffh,0ffh	; ad26
	defb 07fh,0ffh	; ad28
	defb 07fh,0ffh	; ad2a
	defb 03fh,0feh	; ad2c
	defb 01fh,0fch	; ad2e
	defb 003h,0e0h	; ad30
	defb 00fh,0f8h	; ad32
	defb 010h,014h	; ad34
	defb 03bh,0ceh	; ad36
	defb 017h,0b6h	; ad38
	defb 04dh,053h	; ad3a
	defb 06eh,0ebh	; ad3c
	defb 06dh,0dbh	; ad3e
	defb 06bh,0bbh	; ad40
	defb 065h,059h	; ad42
	defb 036h,0f4h	; ad44
	defb 029h,0eeh	; ad46
	defb 01ch,004h	; ad48
	defb 00fh,0f8h	; ad4a
	defb 003h,0e0h	; ad4c
	defb 000h,000h	; ad4e
	defb 01fh,0fch	; ad50
	defb 03fh,0feh	; ad52
	defb 07fh,0ffh	; ad54
	defb 07fh,0ffh	; ad56
	defb 0ffh,0ffh	; ad58
	defb 0ffh,0ffh	; ad5a
	defb 0ffh,0ffh	; ad5c
	defb 0ffh,0ffh	; ad5e
	defb 0ffh,0ffh	; ad60
	defb 0ffh,0ffh	; ad62
	defb 0ffh,0ffh	; ad64
	defb 07fh,0ffh	; ad66
	defb 07fh,0ffh	; ad68
	defb 03fh,0feh	; ad6a
	defb 01fh,0fch	; ad6c
	defb 007h,0f0h	; ad6e

; ----------------------------------------------------------------------
; DATOS d_puerta: La hoja de la puerta, tres dibujos de 32x48 sin mascara
;   0xad70..0xafb0  (576 bytes)
DATA_d_puerta:
	defb 079h,000h,000h,07eh	; ad70
	defb 0f8h,000h,000h,03eh	; ad74
	defb 0e8h,000h,000h,017h	; ad78
	defb 050h,000h,000h,00ah	; ad7c
	defb 0b0h,000h,000h,005h	; ad80
	defb 060h,000h,000h,007h	; ad84
	defb 0c0h,000h,000h,002h	; ad88
	defb 080h,000h,000h,001h	; ad8c
	defb 000h,000h,000h,000h	; ad90
	defb 000h,006h,0e0h,000h	; ad94
	defb 000h,016h,0e8h,000h	; ad98
	defb 000h,074h,0aeh,000h	; ad9c
	defb 000h,076h,0eeh,000h	; ada0
	defb 001h,064h,0a6h,080h	; ada4
	defb 003h,076h,0eeh,0c0h	; ada8
	defb 003h,064h,0a6h,0c0h	; adac
	defb 003h,076h,0eeh,0c0h	; adb0
	defb 006h,064h,0a6h,040h	; adb4
	defb 007h,076h,0eeh,0e0h	; adb8
	defb 006h,066h,0e6h,060h	; adbc
	defb 007h,076h,0eeh,0e0h	; adc0
	defb 00eh,066h,0e6h,070h	; adc4
	defb 00fh,054h,0aah,0f0h	; adc8
	defb 00eh,066h,0e6h,070h	; adcc
	defb 01ch,0d6h,0ebh,030h	; add0
	defb 01eh,0f6h,0efh,078h	; add4
	defb 01ch,0d6h,0ebh,038h	; add8
	defb 01eh,0f6h,0efh,078h	; addc
	defb 01ch,0ceh,0f3h,038h	; ade0
	defb 01eh,0eeh,067h,078h	; ade4
	defb 014h,0eeh,0f7h,028h	; ade8
	defb 01eh,0eeh,0f7h,078h	; adec
	defb 03ch,0c6h,0e3h,03ch	; adf0
	defb 02eh,0e8h,097h,074h	; adf4
	defb 038h,0ceh,003h,01ch	; adf8
	defb 03eh,0eeh,097h,07ch	; adfc
	defb 03ah,0cch,0f3h,05ch	; ae00
	defb 03eh,0aeh,0f5h,07ch	; ae04
	defb 03eh,0eeh,0f3h,09ch	; ae08
	defb 035h,0eeh,0f7h,0ach	; ae0c
	defb 03dh,0e6h,0e7h,0bch	; ae10
	defb 075h,0eeh,0f7h,0aeh	; ae14
	defb 069h,0ceh,0f3h,096h	; ae18
	defb 075h,0eeh,0f7h,0aeh	; ae1c
	defb 079h,0ceh,0f3h,09eh	; ae20
	defb 07dh,0aeh,0f5h,0beh	; ae24
	defb 069h,0ceh,0f3h,096h	; ae28
	defb 055h,0eah,057h,0aah	; ae2c
	defb 079h,000h,000h,07eh	; ae30
	defb 0f8h,000h,000h,03eh	; ae34
	defb 0e8h,000h,000h,017h	; ae38
	defb 050h,000h,000h,00ah	; ae3c
	defb 0b0h,000h,000h,005h	; ae40
	defb 060h,000h,000h,007h	; ae44
	defb 0c0h,000h,000h,002h	; ae48
	defb 080h,000h,000h,001h	; ae4c
	defb 000h,000h,000h,000h	; ae50
	defb 000h,000h,000h,000h	; ae54
	defb 000h,000h,000h,000h	; ae58
	defb 000h,000h,000h,000h	; ae5c
	defb 000h,000h,000h,000h	; ae60
	defb 000h,000h,000h,000h	; ae64
	defb 000h,000h,000h,000h	; ae68
	defb 000h,000h,000h,000h	; ae6c
	defb 000h,000h,000h,000h	; ae70
	defb 000h,006h,0e0h,000h	; ae74
	defb 000h,016h,0e8h,000h	; ae78
	defb 000h,036h,06ch,000h	; ae7c
	defb 000h,036h,0ech,000h	; ae80
	defb 000h,036h,06eh,000h	; ae84
	defb 000h,0b4h,0aeh,000h	; ae88
	defb 000h,0b6h,06eh,000h	; ae8c
	defb 001h,056h,0eah,080h	; ae90
	defb 001h,076h,0eeh,080h	; ae94
	defb 003h,056h,0eah,0c0h	; ae98
	defb 003h,076h,06eh,0c0h	; ae9c
	defb 003h,04eh,0f2h,0c0h	; aea0
	defb 007h,06eh,076h,0e0h	; aea4
	defb 007h,06eh,0f6h,0e0h	; aea8
	defb 007h,06eh,096h,0e0h	; aeac
	defb 007h,046h,002h,0e0h	; aeb0
	defb 00eh,0e8h,097h,070h	; aeb4
	defb 00ah,0ceh,0f3h,050h	; aeb8
	defb 006h,0eeh,077h,060h	; aebc
	defb 00ah,0cch,0b3h,050h	; aec0
	defb 00eh,0aeh,075h,070h	; aec4
	defb 019h,0ceh,0f3h,098h	; aec8
	defb 015h,0eeh,077h,0a8h	; aecc
	defb 01dh,0e6h,0e7h,0b8h	; aed0
	defb 015h,0eeh,0f7h,0a8h	; aed4
	defb 029h,0ceh,0f3h,094h	; aed8
	defb 035h,0eeh,0f7h,0ach	; aedc
	defb 039h,0ceh,0f3h,09ch	; aee0
	defb 03dh,0aeh,0f5h,0bch	; aee4
	defb 069h,0ceh,0f3h,096h	; aee8
	defb 055h,0eah,057h,0aah	; aeec
	defb 079h,000h,000h,07eh	; aef0
	defb 0f8h,000h,000h,03eh	; aef4
	defb 0e8h,000h,000h,017h	; aef8
	defb 050h,000h,000h,00ah	; aefc
	defb 0b0h,000h,000h,005h	; af00
	defb 060h,000h,000h,007h	; af04
	defb 0c0h,000h,000h,002h	; af08
	defb 080h,000h,000h,001h	; af0c
	defb 000h,000h,000h,000h	; af10
	defb 000h,000h,000h,000h	; af14
	defb 000h,000h,000h,000h	; af18
	defb 000h,000h,000h,000h	; af1c
	defb 000h,000h,000h,000h	; af20
	defb 000h,000h,000h,000h	; af24
	defb 000h,000h,000h,000h	; af28
	defb 000h,000h,000h,000h	; af2c
	defb 000h,000h,000h,000h	; af30
	defb 000h,000h,000h,000h	; af34
	defb 000h,000h,000h,000h	; af38
	defb 000h,000h,000h,000h	; af3c
	defb 000h,000h,000h,000h	; af40
	defb 000h,000h,000h,000h	; af44
	defb 000h,000h,000h,000h	; af48
	defb 000h,000h,000h,000h	; af4c
	defb 000h,000h,000h,000h	; af50
	defb 000h,00ah,0d0h,000h	; af54
	defb 000h,01ah,0d8h,000h	; af58
	defb 000h,01ah,058h,000h	; af5c
	defb 000h,01ah,0d8h,000h	; af60
	defb 000h,05ah,05ah,000h	; af64
	defb 000h,036h,0ech,000h	; af68
	defb 000h,0b6h,06dh,000h	; af6c
	defb 000h,092h,0e9h,000h	; af70
	defb 000h,0b6h,06dh,000h	; af74
	defb 001h,096h,0e9h,080h	; af78
	defb 001h,0b6h,04dh,080h	; af7c
	defb 003h,050h,082h,0c0h	; af80
	defb 003h,036h,04ch,0c0h	; af84
	defb 007h,056h,0eah,0e0h	; af88
	defb 006h,0eah,077h,060h	; af8c
	defb 00ah,066h,0e7h,050h	; af90
	defb 00eh,0eeh,0f6h,070h	; af94
	defb 00ah,0ceh,0e3h,050h	; af98
	defb 015h,0eeh,077h,0a8h	; af9c
	defb 019h,0c6h,0f3h,098h	; afa0
	defb 03dh,0eeh,067h,03ch	; afa4
	defb 028h,0ceh,0f3h,094h	; afa8
	defb 055h,0eah,057h,0aah	; afac

; ----------------------------------------------------------------------
; DATOS mapa_sala_1: Planta baja, sala 1: la entrada. Columnas 0x000-0x03F,
;   una por linea
;   0xafb0..0xb413  (1123 bytes)

; ----------------------------------------------------------------------
; ===== EL MAPA DEL CASTILLO =====
; 768 columnas de casillas, 192 por planta, de abajo arriba. Cada casilla son tres bytes: sitio (bits 7-5 la fila,
; bit 3 el tercio), atributo y numero de casilla; con el bit 7 del atributo, del segundo juego (0x7800). Cada columna
; acaba en 0xFF. Subir una planta es sumar 192 a la posicion; bajarla, restarlos (0x9620, 0x97B7).
; ----------------------------------------------------------------------
DATA_mapa_sala_1:
	defb 000h,001h,038h,088h,007h,032h,068h,007h,02fh,048h,007h,02ch,028h,007h,029h,008h,007h,026h,0c0h,007h,032h,0a0h,007h,02fh,080h,007h,02ch,060h,007h,029h,040h,007h,026h,020h,005h,035h,0e0h,005h,035h,0a8h,005h,035h,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; afb0  ..8..2h./H.,(.)..&..2../..,`.)@.& .5..5..5..8..?.
	defb 000h,001h,039h,088h,007h,033h,068h,007h,030h,048h,007h,02dh,028h,007h,02ah,008h,007h,027h,0c0h,007h,033h,0a0h,007h,030h,080h,007h,02dh,060h,007h,02ah,040h,007h,027h,020h,005h,036h,0e0h,005h,036h,0a8h,005h,036h,0c8h,006h,039h,0e8h,010h,040h,0ffh	; afe1  ..9..3h.0H.-(.*..'..3..0..-`.*@.' .6..6..6..9..@.
	defb 0a8h,005h,037h,000h,001h,03ah,088h,007h,034h,068h,007h,031h,048h,007h,02eh,028h,007h,02bh,008h,007h,028h,0c0h,007h,034h,0a0h,007h,031h,080h,007h,02eh,060h,007h,02bh,040h,007h,028h,020h,005h,037h,0e0h,005h,037h,0c8h,006h,03ah,0e8h,002h,03fh,0ffh	; b012  ..7..:..4h.1H..(.+..(..4..1...`.+@.( .7..7..:..?.
	defb 000h,001h,03bh,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; b043  ..;..;..@.
	defb 000h,001h,03ch,0c8h,006h,03bh,0e8h,002h,040h,0ffh	; b04d  ..<..;..@.
	defb 000h,001h,038h,0c8h,006h,03ch,0e8h,002h,03fh,0ffh	; b057  ..8..<..?.
	defb 0a8h,005h,060h,088h,005h,05eh,068h,005h,05ch,048h,005h,05ah,028h,005h,058h,008h,005h,056h,0e0h,006h,054h,000h,001h,03dh,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; b061  ..`..^h.\H.Z(.X..V..T..=..:..?.
	defb 0a8h,007h,061h,088h,007h,05fh,068h,007h,05dh,048h,007h,05bh,028h,007h,059h,008h,007h,057h,0e0h,007h,055h,000h,001h,03eh,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; b080  ..a.._h.]H.[(.Y..W..U..>..=..@.
	defb 000h,001h,03ah,0c8h,006h,03eh,0e8h,002h,03fh,0ffh	; b09f  ..:..>..?.
	defb 000h,001h,03bh,0c8h,006h,038h,0e8h,010h,040h,0ffh	; b0a9  ..;..8..@.
	defb 000h,001h,03ch,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; b0b3  ..<..9..?.
	defb 0a0h,006h,086h,0c0h,006h,088h,0e0h,006h,08ah,000h,001h,038h,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; b0bd  ...........8..:..?.
	defb 0a0h,006h,087h,0c0h,006h,089h,0e0h,006h,08bh,000h,001h,03bh,0c8h,006h,03bh,0e8h,002h,040h,0ffh	; b0d0  ...........;..;..@.
	defb 000h,001h,03dh,0c8h,006h,03dh,0e8h,002h,040h,0ffh	; b0e3  ..=..=..@.
	defb 000h,001h,039h,0c8h,006h,03eh,0e8h,010h,040h,0ffh	; b0ed  ..9..>..@.
	defb 000h,001h,03ah,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; b0f7  ..:..8..?.
	defb 000h,001h,03bh,0c8h,006h,039h,0e8h,002h,040h,0ffh	; b101  ..;..9..@.
	defb 048h,005h,07ah,0a8h,005h,083h,088h,006h,080h,068h,005h,07dh,000h,001h,03ch,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; b10b  H.z......h.}..<..:..@.
	defb 0a8h,005h,084h,088h,006h,081h,068h,005h,07eh,048h,004h,07bh,000h,001h,038h,0c8h,006h,03dh,0e8h,010h,03fh,0ffh	; b121  ......h.~H.{..8..=..?.
	defb 0a8h,004h,085h,088h,006h,082h,068h,004h,07fh,048h,004h,07ch,000h,001h,03bh,0c8h,006h,03eh,0e8h,002h,040h,0ffh	; b137  ......h..H.|..;..>..@.
	defb 000h,001h,03ch,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; b14d  ..<..:..@.
	defb 000h,001h,038h,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; b157  ..8..;..@.
	defb 000h,001h,039h,0c8h,006h,03dh,0e8h,002h,03fh,0ffh	; b161  ..9..=..?.
	defb 0c8h,006h,03eh,0e8h,002h,040h,0ffh	; b16b
	defb 088h,047h,079h,068h,047h,078h,048h,047h,078h,028h,047h,078h,008h,047h,078h,0e0h,047h,078h,0c0h,047h,078h,0a0h,047h,078h,080h,047h,078h,060h,047h,078h,040h,047h,078h,020h,047h,078h,000h,005h,077h,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; b172  .GyhGxHGx(Gx.Gx.Gx.Gx.Gx.Gx`Gx@Gx Gx..w..8..?.
	defb 0c8h,006h,039h,0e8h,002h,03fh,0ffh	; b1a0
	defb 000h,001h,038h,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; b1a7  ..8..:..@.
	defb 000h,001h,039h,0c8h,006h,03bh,0e8h,002h,03fh,0ffh	; b1b1  ..9..;..?.
	defb 000h,001h,03ah,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; b1bb  ..:..<..?.
	defb 000h,001h,03bh,0c8h,006h,038h,0e8h,002h,040h,0ffh	; b1c5  ..;..8..@.
	defb 000h,001h,03bh,0c8h,006h,03dh,0e8h,010h,03fh,0ffh	; b1cf  ..;..=..?.
	defb 000h,001h,03ch,0c8h,006h,03eh,0e8h,002h,040h,0ffh	; b1d9  ..<..>..@.
	defb 000h,001h,038h,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; b1e3  ..8..8..?.
	defb 000h,001h,039h,0c8h,006h,039h,0e8h,002h,040h,0ffh	; b1ed  ..9..9..@.
	defb 088h,006h,09bh,0a8h,006h,0a0h,000h,001h,03ah,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; b1f7  ........:..:..?.
	defb 0a8h,005h,0a1h,088h,006h,09ch,000h,001h,03bh,0c8h,006h,03ch,0e8h,010h,040h,0ffh	; b207  ........;..<..@.
	defb 0a8h,005h,0a1h,088h,006h,09dh,000h,001h,03eh,0c8h,006h,03ah,0e8h,002h,040h,0ffh	; b217  ........>..:..@.
	defb 0a8h,005h,0a1h,088h,006h,09eh,080h,002h,06eh,060h,002h,06bh,040h,002h,068h,020h,002h,065h,000h,006h,062h,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; b227  ........n`.k@.h .e..b..;..@.
	defb 0c8h,006h,039h,0a8h,006h,0a2h,088h,006h,09fh,080h,002h,06fh,060h,002h,06ch,040h,002h,069h,020h,002h,066h,000h,006h,063h,0e8h,002h,040h,0ffh	; b243  ..9........o`.l@.i .f..c..@.
	defb 0c8h,006h,038h,080h,002h,070h,060h,002h,06dh,040h,002h,06ah,020h,002h,067h,000h,006h,064h,0e8h,002h,040h,0ffh	; b25f  ..8..p`.m@.j .g..d..@.
	defb 0c8h,006h,03bh,068h,006h,092h,088h,006h,094h,0a8h,006h,096h,000h,001h,03ah,0e8h,010h,03fh,0ffh	; b275  ..;h..........:..?.
	defb 0c8h,006h,03dh,0a8h,006h,097h,088h,006h,095h,068h,006h,093h,000h,001h,03bh,0e8h,010h,040h,0ffh	; b288  ..=......h....;..@.
	defb 0c8h,006h,039h,000h,001h,03ch,0e8h,010h,03fh,0ffh	; b29b  ..9..<..?.
	defb 0c8h,006h,03ah,000h,001h,038h,0e8h,010h,03fh,0ffh	; b2a5  ..:..8..?.
	defb 000h,001h,039h,0c8h,006h,03eh,0e8h,002h,03fh,0ffh	; b2af  ..9..>..?.
	defb 000h,001h,03ah,0c8h,006h,038h,0e8h,010h,040h,0ffh	; b2b9  ..:..8..@.
	defb 000h,001h,03bh,0c8h,006h,039h,0e8h,002h,040h,0ffh	; b2c3  ..;..9..@.
	defb 000h,001h,03dh,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; b2cd  ..=..:..?.
	defb 000h,001h,03ch,0c8h,006h,03bh,0e8h,002h,03fh,0ffh	; b2d7  ..<..;..?.
	defb 000h,001h,03ah,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; b2e1  ..:..<..?.
	defb 000h,001h,039h,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; b2eb  ..9..:..@.
	defb 0c0h,005h,0a7h,0a0h,005h,0a3h,000h,001h,038h,0c8h,006h,03dh,0e8h,002h,040h,0ffh	; b2f5  ........8..=..@.
	defb 008h,007h,0adh,0e0h,002h,0b1h,0c0h,007h,0afh,0a0h,005h,0a4h,000h,001h,03bh,0c8h,006h,03eh,0e8h,010h,040h,0ffh	; b305  ..............;..>..@.
	defb 008h,007h,0aeh,0e0h,007h,0b2h,0c0h,002h,0b0h,0a0h,005h,0a5h,000h,001h,03eh,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; b31b  ..............>..8..?.
	defb 0c0h,005h,0aah,0a0h,005h,0a6h,000h,001h,038h,0c8h,006h,03eh,0e8h,002h,03fh,0ffh	; b331  ........8..>..?.
	defb 000h,001h,039h,0c8h,006h,038h,0e8h,002h,040h,0ffh	; b341  ..9..8..@.
	defb 0a8h,038h,0e9h,000h,001h,03ah,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; b34b  .8...:..;..@.
	defb 000h,001h,03bh,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; b358  ..;..>..?.
	defb 000h,001h,03ch,0c8h,006h,038h,0e8h,010h,040h,0ffh	; b362  ..<..8..@.
	defb 000h,001h,03ah,0c8h,006h,039h,0e8h,002h,040h,0ffh	; b36c  ..:..9..@.
	defb 000h,001h,039h,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; b376  ..9..:..?.
	defb 0a8h,005h,035h,068h,007h,02fh,088h,007h,032h,048h,007h,02ch,028h,007h,029h,008h,007h,026h,0c0h,007h,032h,0a0h,007h,02fh,080h,007h,02ch,060h,007h,029h,040h,007h,026h,020h,005h,035h,0e0h,005h,035h,000h,001h,03ah,0c8h,006h,03dh,0e8h,002h,040h,0ffh	; b380  ..5h./..2H.,(.)..&..2../..,`.)@.& .5..5..:..=..@.
	defb 088h,007h,033h,068h,007h,030h,048h,007h,02dh,028h,007h,02ah,008h,007h,027h,0c0h,007h,033h,0a0h,007h,030h,080h,007h,02dh,060h,007h,02ah,040h,007h,027h,020h,005h,036h,0e0h,005h,036h,0a8h,005h,036h,000h,001h,03bh,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; b3b1  ..3h.0H.-(.*..'..3..0..-`.*@.' .6..6..6..;..;..?.
	defb 020h,004h,037h,0e0h,004h,037h,0a8h,004h,037h,088h,007h,034h,068h,007h,031h,048h,007h,02eh,028h,007h,02bh,008h,007h,028h,0c0h,007h,034h,0a0h,007h,031h,080h,007h,02eh,060h,007h,02bh,040h,007h,028h,000h,001h,03eh,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; b3e2   .7..7..7..4h.1H..(.+..(..4..1...`.+@.(..>..<..?.

; ----------------------------------------------------------------------
; DATOS mapa_sala_2: Planta baja, sala 2: la fuente. Columnas 0x040-0x07F, una
;   por linea
;   0xb413..0xba17  (1540 bytes)
DATA_mapa_sala_2:
	defb 000h,004h,0eah,040h,006h,003h,080h,006h,001h,060h,006h,001h,0a0h,006h,001h,0c0h,006h,001h,0e0h,006h,001h,028h,006h,001h,008h,006h,001h,048h,006h,001h,068h,006h,001h,088h,006h,001h,0a8h,006h,001h,0c8h,010h,03fh,0e8h,002h,03fh,0ffh	; b413  ...@.....`...........(.....H..h..........?..?.
	defb 000h,004h,0ebh,020h,006h,008h,040h,006h,004h,0a8h,007h,01fh,088h,007h,01eh,068h,007h,01dh,0a0h,006h,008h,0c0h,006h,004h,0e8h,002h,040h,0c8h,002h,040h,0ffh	; b441  ... ..@........h..........@..@.
	defb 000h,004h,0ech,020h,006h,009h,040h,006h,005h,068h,005h,022h,088h,005h,024h,0a8h,007h,020h,0a0h,006h,009h,0c0h,006h,005h,0e8h,010h,040h,0c8h,010h,03fh,0ffh	; b460  ... ..@..h."..$.. ........@..?.
	defb 000h,004h,0edh,020h,006h,00ah,040h,006h,006h,0a8h,007h,021h,0a0h,006h,00ah,0c0h,006h,006h,0e8h,002h,03fh,0c8h,010h,040h,0ffh	; b47f  ... ..@....!........?..@.
	defb 000h,004h,0eah,020h,006h,00bh,040h,006h,007h,0a0h,006h,00bh,0c0h,006h,007h,0e8h,010h,03fh,0c8h,010h,03fh,0ffh	; b498  ... ..@..........?..?.
	defb 000h,004h,0ebh,0e0h,006h,002h,040h,006h,003h,060h,006h,002h,080h,006h,002h,0a0h,006h,002h,0c0h,006h,002h,0e8h,002h,040h,0c8h,010h,040h,0ffh	; b4ae  ......@..`.............@..@.
	defb 000h,004h,0ech,020h,006h,008h,040h,006h,004h,0a0h,006h,008h,0c0h,006h,004h,0e8h,010h,040h,0c8h,010h,040h,0ffh	; b4ca  ... ..@..........@..@.
	defb 000h,004h,0edh,020h,006h,009h,040h,006h,005h,0a0h,006h,009h,0c0h,006h,005h,0e8h,002h,03fh,0c8h,010h,03fh,0ffh	; b4e0  ... ..@..........?..?.
	defb 000h,004h,0ech,020h,006h,00ah,040h,006h,006h,0a0h,006h,00ah,0c0h,006h,006h,0e8h,002h,040h,0c8h,010h,040h,0ffh	; b4f6  ... ..@..........@..@.
	defb 000h,004h,0edh,020h,006h,00bh,040h,006h,007h,0a0h,006h,00bh,0c0h,006h,007h,0e8h,010h,03fh,0c8h,010h,040h,0ffh	; b50c  ... ..@..........?..@.
	defb 040h,006h,0eeh,0c8h,010h,03fh,000h,004h,0eah,060h,006h,002h,080h,006h,002h,0a0h,006h,002h,0c0h,006h,002h,0a8h,006h,002h,088h,006h,002h,068h,006h,002h,048h,006h,002h,028h,006h,002h,008h,006h,002h,0e0h,006h,002h,0e8h,010h,040h,0ffh	; b522  @....?...`.................h..H..(..........@.
	defb 0c8h,010h,040h,0e8h,010h,040h,000h,004h,0ebh,0ffh	; b550  ..@..@....
	defb 000h,004h,0eah,0c8h,010h,040h,0e8h,002h,03fh,0ffh	; b55a  .....@..?.
	defb 000h,004h,0ebh,0e8h,010h,03fh,0c8h,002h,040h,0ffh	; b564  .....?..@.
	defb 0e8h,010h,03fh,0c8h,010h,040h,0ffh	; b56e
	defb 088h,047h,079h,068h,047h,078h,048h,047h,078h,028h,047h,078h,008h,047h,078h,0e0h,047h,078h,0c0h,047h,078h,0a0h,047h,078h,080h,047h,078h,060h,047h,078h,040h,047h,078h,020h,047h,078h,000h,005h,077h,0e8h,002h,040h,0c8h,002h,03fh,0ffh	; b575  .GyhGxHGx(Gx.Gx.Gx.Gx.Gx.Gx`Gx@Gx Gx..w..@..?.
	defb 0e8h,002h,03fh,0c8h,002h,03fh,0ffh	; b5a3
	defb 000h,004h,0ebh,0c8h,010h,03fh,0e8h,010h,040h,0ffh	; b5aa  .....?..@.
	defb 040h,006h,0efh,060h,006h,002h,080h,006h,002h,0a0h,006h,002h,0e0h,006h,002h,0c0h,006h,002h,008h,006h,002h,028h,006h,002h,048h,006h,002h,068h,006h,002h,088h,006h,002h,0a8h,006h,002h,000h,004h,0ech,0c8h,010h,03fh,0e8h,002h,040h,0ffh	; b5b4  @..`.................(..H..h.............?..@.
	defb 0a0h,006h,008h,0c0h,006h,004h,020h,006h,008h,040h,006h,004h,000h,004h,0ech,0e8h,010h,03fh,0c8h,010h,040h,0ffh	; b5e2  ...... ..@.......?..@.
	defb 0a0h,006h,009h,0c0h,006h,005h,020h,006h,009h,040h,006h,005h,000h,004h,0ebh,0c8h,002h,040h,0e8h,010h,040h,0ffh	; b5f8  ...... ..@.......@..@.
	defb 048h,004h,013h,068h,004h,012h,088h,004h,012h,0a8h,004h,012h,0a0h,006h,00ah,0c0h,006h,006h,020h,006h,00ah,040h,006h,006h,000h,004h,0ech,0c8h,010h,040h,0e8h,002h,040h,0ffh	; b60e  H..h.............. ..@.......@..@.
	defb 048h,004h,014h,068h,007h,00ch,088h,006h,00eh,0a8h,006h,010h,0a0h,006h,00bh,0c0h,006h,007h,020h,006h,00bh,040h,006h,007h,000h,004h,0ebh,0e8h,010h,040h,0c8h,010h,040h,0ffh	; b630  H..h.............. ..@.......@..@.
	defb 0a8h,006h,011h,088h,006h,00fh,068h,007h,00dh,040h,006h,003h,060h,006h,002h,080h,006h,002h,0a0h,006h,002h,0c0h,006h,002h,0e0h,006h,002h,008h,006h,002h,028h,006h,002h,048h,006h,002h,000h,004h,0ech,0e8h,002h,03fh,0c8h,010h,040h,0ffh	; b652  ......h..@..`.................(..H.......?..@.
	defb 028h,004h,017h,048h,004h,012h,0a8h,006h,010h,088h,006h,00eh,068h,007h,00ch,020h,006h,008h,040h,006h,004h,0c8h,010h,03fh,000h,004h,0ech,0e8h,002h,03fh,0ffh	; b680  (..H........h.. ..@....?.....?.
	defb 028h,004h,019h,048h,004h,014h,0a8h,006h,011h,088h,006h,00fh,068h,007h,00dh,020h,006h,009h,040h,006h,005h,0c8h,010h,040h,000h,004h,0edh,0e8h,010h,040h,0ffh	; b69f  (..H........h.. ..@....@.....@.
	defb 028h,004h,01ah,048h,004h,015h,0a8h,006h,010h,088h,006h,00eh,068h,007h,00ch,020h,006h,00ah,040h,006h,006h,000h,004h,0eah,0e8h,010h,040h,0c8h,002h,040h,0ffh	; b6be  (..H........h.. ..@.......@..@.
	defb 0a0h,038h,0e9h,0c0h,006h,006h,028h,004h,01bh,048h,004h,016h,0a8h,006h,011h,088h,006h,00fh,068h,007h,00dh,020h,006h,00bh,040h,006h,007h,000h,004h,0ebh,0e8h,010h,03fh,0c8h,010h,040h,0ffh	; b6dd  .8....(..H........h.. ..@.......?..@.
	defb 048h,004h,01ah,0a8h,006h,010h,088h,006h,00eh,068h,007h,00ch,040h,006h,0eeh,060h,006h,002h,080h,006h,002h,0a0h,006h,002h,0c0h,006h,002h,028h,006h,002h,008h,006h,002h,0e0h,006h,002h,000h,004h,0ech,0e8h,010h,03fh,0c8h,002h,040h,0ffh	; b702  H........h..@..`...........(.............?..@.
	defb 048h,004h,01bh,0a8h,006h,011h,088h,006h,00fh,068h,007h,00dh,0a0h,006h,008h,0c0h,006h,004h,000h,004h,0eah,0e8h,010h,040h,0c8h,010h,040h,0ffh	; b730  H........h.............@..@.
	defb 048h,004h,019h,0a8h,006h,010h,088h,006h,00eh,068h,007h,00ch,0a0h,006h,009h,0c0h,006h,005h,0c8h,010h,040h,000h,004h,0ebh,0e8h,002h,03fh,0ffh	; b74c  H........h..........@.....?.
	defb 0a8h,006h,011h,088h,006h,00fh,068h,007h,00dh,0a0h,006h,00ah,0c0h,006h,006h,048h,004h,013h,000h,004h,0edh,0e8h,010h,040h,0c8h,010h,040h,0ffh	; b768  ......h........H.......@..@.
	defb 0a0h,006h,00bh,0c0h,006h,007h,000h,004h,087h,048h,004h,014h,068h,007h,00ch,088h,006h,00eh,0a8h,006h,010h,0c8h,010h,03fh,0e8h,002h,03fh,0ffh	; b784  .........H..h..........?..?.
	defb 0c0h,006h,0eeh,0e0h,006h,002h,008h,006h,002h,028h,006h,002h,048h,006h,002h,000h,004h,0ech,068h,007h,00dh,088h,006h,00fh,0a8h,006h,011h,0c8h,010h,040h,0e8h,002h,040h,0ffh	; b7a0  .........(..H.....h..........@..@.
	defb 000h,004h,0edh,028h,004h,01ah,048h,004h,016h,068h,007h,00ch,088h,006h,00eh,0a8h,006h,010h,0c8h,010h,03fh,0e8h,010h,040h,0ffh	; b7c2  ...(..H..h..........?..@.
	defb 000h,004h,0eah,048h,004h,017h,068h,007h,00dh,088h,006h,00fh,0a8h,006h,011h,0c8h,010h,040h,0e8h,010h,040h,0ffh	; b7db  ...H..h..........@..@.
	defb 000h,004h,0ebh,0c0h,006h,0efh,0e0h,006h,002h,028h,006h,002h,008h,006h,002h,048h,006h,002h,068h,007h,00ch,088h,006h,00eh,0a8h,006h,010h,0c8h,010h,03fh,0e8h,010h,03fh,0ffh	; b7f1  .........(.....H..h..........?..?.
	defb 000h,004h,0ech,0a0h,006h,008h,0c0h,006h,004h,048h,004h,019h,068h,007h,00dh,088h,006h,00fh,0a8h,006h,011h,0c8h,010h,040h,0e8h,010h,03fh,0ffh	; b813  .........H..h..........@..?.
	defb 000h,004h,0edh,0a0h,006h,009h,0c0h,006h,005h,048h,004h,01ah,068h,007h,00ch,088h,006h,00eh,0a8h,006h,010h,0c8h,002h,03fh,0e8h,010h,040h,0ffh	; b82f  .........H..h..........?..@.
	defb 000h,004h,0ebh,0a0h,006h,00ah,0c0h,006h,006h,048h,004h,01bh,068h,007h,00dh,088h,006h,00fh,0a8h,006h,011h,0c8h,002h,040h,0e8h,010h,03fh,0ffh	; b84b  .........H..h..........@..?.
	defb 000h,004h,0eah,0a0h,006h,00bh,0c0h,006h,007h,0c8h,002h,03fh,0e8h,002h,03fh,0ffh	; b867  ...........?..?.
	defb 0c0h,006h,0eeh,000h,004h,0ebh,0a8h,006h,002h,088h,006h,002h,068h,006h,002h,028h,006h,002h,048h,006h,002h,008h,006h,002h,0e0h,006h,002h,0c8h,002h,040h,0e8h,002h,040h,0ffh	; b877  ............h..(..H..........@..@.
	defb 000h,004h,0ech,0c8h,002h,03fh,0e8h,002h,040h,0ffh	; b899  .....?..@.
	defb 088h,007h,0d2h,068h,007h,0cfh,048h,007h,0cch,028h,007h,0c9h,0a8h,004h,0d4h,000h,004h,0edh,0c8h,002h,040h,0e8h,002h,03fh,0ffh	; b8a3  ...h..H..(..........@..?.
	defb 088h,007h,0d3h,068h,007h,0d0h,048h,007h,0cdh,028h,007h,0cah,0a8h,004h,0d5h,000h,004h,0eah,0c8h,002h,03fh,0e8h,010h,040h,0ffh	; b8bc  ...h..H..(..........?..@.
	defb 068h,007h,0d1h,048h,007h,0ceh,028h,007h,0cbh,0a8h,004h,0d6h,000h,004h,0ebh,0c8h,010h,03fh,0e8h,010h,03fh,0ffh	; b8d5  h..H..(..........?..?.
	defb 000h,004h,0ech,0c8h,002h,040h,0e8h,010h,040h,0ffh	; b8eb  .....@..@.
	defb 0c8h,002h,03fh,0e8h,010h,040h,0ffh	; b8f5
	defb 088h,000h,000h,068h,000h,000h,048h,000h,000h,028h,007h,079h,008h,007h,078h,0e0h,007h,078h,0c0h,047h,078h,0a0h,047h,078h,080h,047h,078h,060h,047h,078h,040h,047h,078h,020h,047h,078h,000h,005h,077h,0c8h,002h,040h,0e8h,010h,03fh,0ffh	; b8fc  ...h..H..(.y..x..x.Gx.Gx.Gx`Gx@Gx Gx..w..@..?.
	defb 0c8h,002h,040h,0e8h,002h,03fh,0ffh	; b92a
	defb 000h,004h,0ebh,0c8h,002h,040h,0e8h,002h,040h,0ffh	; b931  .....@..@.
	defb 000h,004h,0ech,0c8h,002h,03fh,0e8h,010h,03fh,0ffh	; b93b  .....?..?.
	defb 000h,004h,0edh,0c8h,010h,040h,0e8h,010h,040h,0ffh	; b945  .....@..@.
	defb 000h,004h,087h,0c8h,002h,040h,0e8h,010h,03fh,0ffh	; b94f  .....@..?.
	defb 000h,004h,0ech,0c8h,002h,03fh,0e8h,010h,040h,0ffh	; b959  .....?..@.
	defb 000h,004h,0edh,0c8h,010h,03fh,0e8h,010h,03fh,0ffh	; b963  .....?..?.
	defb 0c0h,006h,0efh,0e0h,006h,002h,008h,006h,002h,028h,006h,002h,048h,006h,002h,068h,006h,002h,088h,006h,002h,0a8h,006h,002h,000h,004h,0eah,0c8h,002h,03fh,0e8h,010h,03fh,0ffh	; b96d  .........(..H..h.............?..?.
	defb 0a0h,006h,008h,0c0h,006h,004h,000h,004h,0ebh,0c8h,002h,040h,0e8h,010h,03fh,0ffh	; b98f  ...........@..?.
	defb 0a0h,006h,009h,0c0h,006h,005h,000h,004h,0ech,0c8h,010h,040h,0e8h,010h,040h,0ffh	; b99f  ...........@..@.
	defb 0a0h,006h,00ah,0c0h,006h,006h,000h,004h,0ebh,0c8h,010h,03fh,0e8h,010h,040h,0ffh	; b9af  ...........?..@.
	defb 028h,038h,0e9h,048h,006h,002h,0a0h,006h,00bh,0c0h,006h,007h,000h,004h,0ech,0c8h,002h,03fh,0e8h,010h,040h,0ffh	; b9bf  (8.H.............?..@.
	defb 0c0h,006h,003h,0e0h,006h,002h,008h,006h,002h,028h,006h,002h,048h,006h,002h,068h,006h,002h,088h,006h,002h,0a8h,006h,002h,000h,004h,0edh,0c8h,002h,040h,0e8h,010h,040h,0ffh	; b9d5  .........(..H..h.............@..@.
	defb 0a0h,006h,008h,0c0h,006h,004h,000h,004h,0ebh,0c8h,010h,040h,0e8h,010h,03fh,0ffh	; b9f7  ...........@..?.
	defb 0a0h,006h,009h,0c0h,006h,005h,000h,004h,0ech,0c8h,010h,03fh,0e8h,010h,03fh,0ffh	; ba07  ...........?..?.

; ----------------------------------------------------------------------
; DATOS mapa_sala_3: Planta baja, sala 3. Columnas 0x080-0x0BF, una por linea
;   0xba17..0xbecb  (1204 bytes)
DATA_mapa_sala_3:
	defb 020h,003h,035h,0e0h,003h,035h,0a8h,003h,035h,000h,001h,038h,088h,007h,032h,048h,007h,02ch,068h,007h,02fh,028h,007h,029h,008h,007h,026h,0c0h,007h,032h,0a0h,007h,02fh,080h,007h,02ch,060h,007h,029h,040h,007h,026h,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; ba17   .5..5..5..8..2H.,h./(.)..&..2../..,`.)@.&..8..?.
	defb 020h,003h,036h,0e0h,003h,036h,0a8h,003h,036h,000h,001h,039h,088h,007h,033h,068h,007h,030h,048h,007h,02dh,028h,007h,02ah,008h,007h,027h,0c0h,007h,033h,0a0h,007h,030h,080h,007h,02dh,060h,007h,02ah,040h,007h,027h,0c8h,006h,039h,0e8h,010h,040h,0ffh	; ba48   .6..6..6..9..3h.0H.-(.*..'..3..0..-`.*@.'..9..@.
	defb 020h,003h,037h,0e0h,003h,037h,0a8h,003h,037h,000h,001h,03ah,088h,007h,034h,068h,007h,031h,048h,007h,02eh,028h,007h,02bh,008h,007h,028h,0c0h,007h,034h,0a0h,007h,031h,080h,007h,02eh,060h,007h,02bh,040h,007h,028h,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; ba79   .7..7..7..:..4h.1H..(.+..(..4..1...`.+@.(..:..@.
	defb 000h,001h,03bh,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; baaa  ..;..;..?.
	defb 000h,001h,03ch,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; bab4  ..<..<..?.
	defb 088h,006h,080h,0a8h,005h,083h,068h,005h,07dh,048h,004h,07ah,000h,001h,03ah,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; babe  ......h.}H.z..:..8..?.
	defb 028h,038h,0e9h,088h,006h,081h,048h,004h,07bh,0a8h,005h,084h,068h,005h,07eh,000h,001h,03dh,0c8h,006h,039h,0e8h,010h,040h,0ffh	; bad4  (8....H.{...h.~..=..9..@.
	defb 048h,004h,07ch,088h,006h,082h,0a8h,004h,085h,068h,004h,07fh,000h,001h,03eh,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; baed  H.|......h....>..:..?.
	defb 000h,001h,03ah,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; bb03  ..:..;..@.
	defb 000h,001h,03dh,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; bb0d  ..=..<..?.
	defb 000h,001h,03bh,0c8h,006h,038h,0e8h,010h,040h,0ffh	; bb17  ..;..8..@.
	defb 000h,001h,03eh,0c8h,006h,03dh,0e8h,010h,03fh,0ffh	; bb21  ..>..=..?.
	defb 000h,001h,038h,0c8h,006h,03eh,0e8h,010h,040h,0ffh	; bb2b  ..8..>..@.
	defb 000h,001h,039h,0c8h,006h,038h,0e8h,010h,040h,0ffh	; bb35  ..9..8..@.
	defb 0e0h,005h,08ah,0c0h,005h,088h,0a0h,005h,086h,000h,001h,03ah,0c8h,006h,039h,0e8h,010h,040h,0ffh	; bb3f  ...........:..9..@.
	defb 0e0h,005h,08bh,0c0h,005h,089h,0a0h,005h,087h,000h,001h,03bh,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; bb52  ...........;..:..?.
	defb 000h,001h,03ch,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; bb65  ..<..=..@.
	defb 000h,001h,038h,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; bb6f  ..8..>..?.
	defb 000h,001h,039h,0c8h,006h,038h,0e8h,010h,040h,0ffh	; bb79  ..9..8..@.
	defb 000h,001h,03ah,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; bb83  ..:..;..?.
	defb 000h,001h,03bh,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; bb8d  ..;..<..?.
	defb 0a8h,005h,060h,088h,005h,05eh,068h,005h,05ch,048h,005h,05ah,028h,005h,058h,008h,005h,056h,0e0h,006h,054h,000h,001h,03ch,0c8h,006h,038h,0e8h,002h,040h,0ffh	; bb97  ..`..^h.\H.Z(.X..V..T..<..8..@.
	defb 0a8h,007h,061h,088h,007h,05fh,068h,007h,05dh,048h,007h,05bh,028h,007h,059h,008h,007h,057h,0e0h,007h,055h,000h,001h,03ah,0c8h,006h,039h,0e8h,002h,03fh,0ffh	; bbb6  ..a.._h.]H.[(.Y..W..U..:..9..?.
	defb 000h,001h,03dh,0c8h,006h,03ah,0e8h,002h,03fh,0ffh	; bbd5  ..=..:..?.
	defb 000h,001h,03eh,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; bbdf  ..>..=..@.
	defb 000h,001h,038h,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; bbe9  ..8..;..?.
	defb 000h,001h,03ch,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; bbf3  ..<..<..?.
	defb 0a0h,002h,06eh,080h,002h,06bh,060h,002h,068h,040h,002h,074h,020h,002h,071h,000h,006h,062h,0c8h,006h,038h,0e8h,002h,03fh,0ffh	; bbfd  ..n..k`.h@.t .q..b..8..?.
	defb 0a0h,002h,06fh,080h,002h,06ch,060h,002h,069h,040h,002h,075h,020h,002h,072h,000h,006h,063h,0c8h,006h,03bh,0e8h,002h,040h,0ffh	; bc16  ..o..l`.i@.u .r..c..;..@.
	defb 0a0h,002h,070h,080h,002h,06dh,060h,002h,06ah,040h,002h,076h,020h,002h,073h,000h,006h,064h,0c8h,006h,039h,0e8h,010h,040h,0ffh	; bc2f  ..p..m`.j@.v .s..d..9..@.
	defb 000h,001h,038h,0c8h,006h,038h,0e8h,002h,03fh,0ffh	; bc48  ..8..8..?.
	defb 000h,001h,039h,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; bc52  ..9..<..?.
	defb 0c8h,006h,038h,0e8h,010h,03fh,000h,001h,03ah,0ffh	; bc5c  ..8..?..:.
	defb 0c8h,006h,039h,0e8h,010h,040h,000h,001h,03bh,0ffh	; bc66  ..9..@..;.
	defb 0c8h,006h,03ah,0e8h,010h,03fh,000h,001h,03ch,0ffh	; bc70  ..:..?..<.
	defb 040h,082h,032h,0a0h,006h,04fh,080h,006h,04ah,060h,007h,047h,0c8h,006h,03bh,0e8h,010h,03fh,000h,001h,038h,0ffh	; bc7a  @.2..O..J`.G..;..?..8.
	defb 0a0h,006h,050h,080h,006h,04bh,020h,003h,041h,0c8h,006h,03ch,0e8h,010h,03fh,000h,001h,039h,0ffh	; bc90  ..P..K .A..<..?..9.
	defb 0a0h,006h,051h,080h,006h,04ch,060h,006h,048h,040h,006h,045h,020h,003h,042h,0c8h,006h,038h,0e8h,010h,040h,000h,001h,03ah,0ffh	; bca3  ..Q..L`.H@.E .B..8..@..:.
	defb 0a0h,006h,052h,080h,006h,04dh,020h,003h,043h,0c8h,006h,03dh,0e8h,010h,03fh,000h,001h,03dh,0ffh	; bcbc  ..R..M .C..=..?..=.
	defb 040h,082h,034h,0a0h,006h,053h,080h,006h,04eh,060h,007h,049h,0c8h,006h,03eh,0e8h,010h,040h,000h,001h,03eh,0ffh	; bccf  @.4..S..N`.I..>..@..>.
	defb 0c8h,006h,03ah,0e8h,010h,03fh,000h,001h,03ah,0ffh	; bce5  ..:..?..:.
	defb 088h,005h,09bh,0a8h,005h,0a0h,0c8h,006h,03bh,0e8h,010h,03fh,000h,001h,03bh,0ffh	; bcef  ........;..?..;.
	defb 0a8h,007h,0a1h,088h,005h,09ch,0c8h,006h,03dh,0e8h,002h,040h,000h,001h,03dh,0ffh	; bcff  ........=..@..=.
	defb 068h,038h,0e9h,088h,005h,09dh,0a8h,007h,0a1h,0c8h,006h,03ch,0e8h,002h,040h,000h,001h,03eh,0ffh	; bd0f  h8.........<..@..>.
	defb 0a8h,007h,0a1h,088h,005h,09eh,0c8h,006h,038h,0e8h,010h,03fh,000h,001h,038h,0ffh	; bd22  ........8..?..8.
	defb 0a8h,005h,0a2h,088h,005h,09fh,0c8h,006h,039h,0e8h,010h,03fh,000h,001h,039h,0ffh	; bd32  ........9..?..9.
	defb 0c8h,006h,038h,0e8h,010h,040h,000h,001h,03ah,0ffh	; bd42  ..8..@..:.
	defb 0c8h,006h,03bh,0e8h,002h,03fh,000h,001h,03bh,0ffh	; bd4c  ..;..?..;.
	defb 0e0h,004h,0c0h,008h,007h,0c0h,0c0h,003h,0c7h,0a0h,001h,0c3h,080h,006h,0bfh,0c8h,006h,039h,0e8h,010h,03fh,000h,001h,03ch,0ffh	; bd56  .................9..?..<.
	defb 0e0h,001h,0c1h,008h,006h,0c1h,0c0h,002h,0c0h,0a0h,005h,0c4h,080h,007h,0c0h,060h,005h,0bdh,0c8h,006h,038h,0e8h,002h,040h,000h,001h,038h,0ffh	; bd6f  ...............`....8..@..8.
	defb 0e0h,007h,0c4h,008h,004h,0c4h,0c0h,006h,0c1h,0a0h,004h,0c5h,080h,003h,0c1h,060h,004h,0beh,0c8h,006h,03ch,0e8h,010h,040h,000h,001h,03bh,0ffh	; bd8b  ...............`....<..@..;.
	defb 0e0h,002h,0c5h,008h,003h,0c5h,0c0h,001h,0c8h,0a0h,007h,0c6h,080h,002h,0c2h,0c8h,006h,03ah,0e8h,010h,040h,000h,001h,039h,0ffh	; bda7  .................:..@..9.
	defb 0c8h,006h,03bh,0e8h,010h,03fh,000h,001h,038h,0ffh	; bdc0  ..;..?..8.
	defb 000h,001h,03bh,0c8h,006h,03ch,0e8h,010h,040h,0ffh	; bdca  ..;..<..@.
	defb 000h,001h,03ch,0c8h,006h,038h,0e8h,010h,040h,0ffh	; bdd4  ..<..8..@.
	defb 0c8h,006h,039h,0e8h,002h,040h,0ffh	; bdde
	defb 088h,047h,079h,068h,047h,078h,048h,047h,078h,028h,047h,078h,008h,047h,078h,0e0h,047h,078h,0c0h,047h,078h,0a0h,047h,078h,080h,047h,078h,060h,047h,078h,040h,047h,078h,020h,047h,078h,000h,005h,077h,0c8h,006h,03ah,0e8h,002h,03fh,0ffh	; bde5  .GyhGxHGx(Gx.Gx.Gx.Gx.Gx.Gx`Gx@Gx Gx..w..:..?.
	defb 0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; be13
	defb 000h,001h,038h,0c8h,006h,03ch,0e8h,002h,03fh,0ffh	; be1a  ..8..<..?.
	defb 000h,001h,03dh,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; be24  ..=..:..@.
	defb 0c8h,006h,03bh,0e8h,002h,040h,000h,001h,03dh,0ffh	; be2e  ..;..@..=.
	defb 088h,007h,032h,068h,007h,02fh,048h,007h,02ch,028h,007h,029h,008h,007h,026h,0e0h,005h,035h,0c0h,007h,032h,0a0h,007h,02fh,080h,007h,02ch,060h,007h,029h,040h,007h,026h,020h,005h,035h,0a8h,005h,035h,0c8h,006h,03ch,0e8h,002h,03fh,000h,001h,03eh,0ffh	; be38  ..2h./H.,(.)..&..5..2../..,`.)@.& .5..5..<..?..>.
	defb 088h,007h,033h,048h,007h,02dh,068h,007h,030h,028h,007h,02ah,008h,007h,027h,0e0h,005h,036h,0c0h,007h,033h,0a0h,007h,030h,080h,007h,02dh,060h,007h,02ah,040h,007h,027h,020h,005h,036h,0a8h,005h,036h,0c8h,006h,038h,0e8h,010h,03fh,000h,001h,038h,0ffh	; be69  ..3H.-h.0(.*..'..6..3..0..-`.*@.' .6..6..8..?..8.
	defb 088h,007h,034h,068h,007h,031h,048h,007h,02eh,028h,007h,02bh,008h,007h,028h,0e0h,004h,037h,0c0h,007h,034h,0a0h,007h,031h,080h,007h,02eh,060h,007h,02bh,040h,007h,028h,020h,004h,037h,0a8h,004h,037h,0c8h,006h,03dh,000h,001h,03bh,0e8h,002h,040h,0ffh	; be9a  ..4h.1H..(.+..(..7..4..1...`.+@.( .7..7..=..;..@.

; ----------------------------------------------------------------------
; DATOS mapa_sala_4: Primera planta, sala 4. Columnas 0x0C0-0x11F, una por
;   linea
;   0xbecb..0xc507  (1596 bytes)
DATA_mapa_sala_4:
	defb 088h,007h,032h,068h,007h,02fh,048h,007h,02ch,028h,007h,029h,008h,007h,026h,0c0h,007h,032h,0a0h,007h,02fh,080h,007h,02ch,060h,007h,029h,040h,007h,026h,0e0h,005h,035h,020h,005h,035h,0a8h,005h,035h,0c8h,006h,03ch,000h,001h,03ch,0e8h,002h,040h,0ffh	; becb  ..2h./H.,(.)..&..2../..,`.)@.&..5 .5..5..<..<..@.
	defb 088h,007h,033h,068h,007h,030h,048h,007h,02dh,028h,007h,02ah,008h,007h,027h,0c0h,007h,033h,0a0h,007h,030h,080h,007h,02dh,060h,007h,02ah,040h,007h,027h,0e0h,005h,036h,020h,005h,036h,0a8h,005h,036h,000h,001h,038h,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; befc  ..3h.0H.-(.*..'..3..0..-`.*@.'..6 .6..6..8..8..?.
	defb 088h,007h,034h,068h,007h,031h,048h,007h,02eh,028h,007h,02bh,008h,007h,028h,0c0h,007h,034h,0a0h,007h,031h,080h,007h,02eh,060h,007h,02bh,040h,007h,028h,0e0h,005h,037h,020h,005h,037h,0a8h,005h,037h,000h,001h,03bh,0c8h,006h,039h,0e8h,010h,040h,0ffh	; bf2d  ..4h.1H..(.+..(..4..1...`.+@.(..7 .7..7..;..9..@.
	defb 000h,001h,03dh,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; bf5e  ..=..:..?.
	defb 0a8h,038h,0e9h,000h,001h,03eh,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; bf68  .8...>..;..@.
	defb 000h,001h,038h,0e8h,010h,03fh,0c8h,006h,03ch,0ffh	; bf75  ..8..?..<.
	defb 000h,001h,039h,0c8h,006h,038h,0e8h,010h,040h,0ffh	; bf7f  ..9..8..@.
	defb 000h,001h,03ah,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; bf89  ..:..;..?.
	defb 0c0h,005h,0a7h,0a0h,005h,0a3h,000h,001h,03bh,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; bf93  ........;..=..@.
	defb 008h,005h,0adh,0e0h,007h,0abh,0c0h,002h,0a8h,0a0h,005h,0a4h,000h,001h,03ch,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; bfa3  ..............<..>..?.
	defb 008h,005h,0aeh,0e0h,002h,0ach,0c0h,007h,0a9h,0a0h,005h,0a5h,000h,001h,03ah,0c8h,006h,038h,0e8h,010h,040h,0ffh	; bfb9  ..............:..8..@.
	defb 0c0h,005h,0aah,0a0h,005h,0a6h,000h,001h,03dh,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; bfcf  ........=..>..?.
	defb 088h,005h,09bh,0a8h,005h,0a0h,000h,001h,03eh,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; bfdf  ........>..:..@.
	defb 0a8h,007h,0a1h,088h,005h,09ch,000h,001h,038h,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; bfef  ........8..;..?.
	defb 0a8h,007h,0a1h,088h,005h,09dh,000h,001h,039h,0c8h,006h,039h,0e8h,010h,040h,0ffh	; bfff  ........9..9..@.
	defb 0a8h,007h,0a1h,088h,005h,09eh,000h,001h,03ah,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; c00f  ........:..8..?.
	defb 0a8h,005h,0a2h,088h,005h,09fh,000h,001h,03bh,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; c01f  ........;..=..@.
	defb 0a0h,082h,02fh,0c0h,004h,0b5h,0e0h,004h,0b7h,000h,001h,039h,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; c02f  ../........9..<..?.
	defb 0a0h,086h,031h,0c0h,004h,0b6h,0e0h,004h,0b8h,000h,001h,03ah,0c8h,006h,038h,0e8h,010h,040h,0ffh	; c042  ..1........:..8..@.
	defb 000h,001h,03ch,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; c055  ..<..;..?.
	defb 000h,001h,03ah,0c8h,006h,03ch,0e8h,010h,040h,0ffh	; c05f  ..:..<..@.
	defb 000h,001h,03dh,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; c069  ..=..8..?.
	defb 0e8h,002h,040h,000h,001h,039h,0c8h,006h,039h,0ffh	; c073  ..@..9..9.
	defb 000h,001h,03ah,0ffh	; c07d
	defb 000h,001h,03dh,0ffh	; c081
	defb 000h,001h,03eh,0ffh	; c085
	defb 0e8h,002h,040h,0e0h,005h,090h,0c0h,005h,08eh,0a0h,005h,08ch,000h,001h,038h,0c8h,006h,038h,0ffh	; c089  ..@...........8..8.
	defb 0e0h,005h,091h,0c0h,005h,08fh,0a0h,005h,08dh,000h,001h,03dh,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; c09c  ...........=..=..@.
	defb 000h,001h,03eh,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; c0af  ..>..;..@.
	defb 000h,001h,038h,0c8h,006h,039h,0e8h,010h,040h,0ffh	; c0b9  ..8..9..@.
	defb 000h,001h,03dh,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; c0c3  ..=..8..?.
	defb 000h,001h,039h,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; c0cd  ..9..9..?.
	defb 000h,001h,038h,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; c0d7  ..8..8..?.
	defb 000h,001h,039h,0c8h,006h,039h,0e8h,010h,040h,0ffh	; c0e1  ..9..9..@.
	defb 000h,001h,03ah,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; c0eb  ..:..:..?.
	defb 000h,001h,03bh,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; c0f5  ..;..;..@.
	defb 000h,001h,03ch,0c8h,006h,03ch,0e8h,010h,040h,0ffh	; c0ff  ..<..<..@.
	defb 000h,001h,038h,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; c109  ..8..:..@.
	defb 0e0h,004h,054h,0a8h,005h,060h,088h,005h,05eh,068h,005h,05ch,048h,005h,05ah,028h,005h,058h,008h,005h,056h,000h,001h,03dh,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; c113  ..T..`..^h.\H.Z(.X..V..=..=..@.
	defb 0a8h,007h,061h,088h,007h,05fh,068h,007h,05dh,048h,007h,05bh,028h,007h,059h,008h,007h,057h,0e0h,007h,055h,000h,001h,03eh,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; c132  ..a.._h.]H.[(.Y..W..U..>..>..?.
	defb 000h,001h,038h,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; c151  ..8..8..?.
	defb 0c0h,005h,0bbh,0a0h,004h,0b9h,000h,001h,039h,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; c15b  ........9..=..@.
	defb 0c0h,003h,0bch,0a0h,006h,0bah,000h,001h,03ah,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; c16b  ........:..;..@.
	defb 000h,001h,03bh,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; c17b  ..;..9..?.
	defb 000h,001h,03dh,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; c185  ..=..8..?.
	defb 000h,001h,03eh,0c8h,006h,039h,0e8h,010h,040h,0ffh	; c18f  ..>..9..@.
	defb 0e0h,007h,0c1h,0c0h,003h,0c7h,0a0h,006h,0c3h,080h,002h,0bfh,000h,001h,038h,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; c199  ..............8..:..@.
	defb 0e0h,001h,0c0h,0c0h,004h,0c1h,0a0h,007h,0c4h,080h,003h,0c0h,060h,007h,0bdh,000h,001h,03dh,0c8h,006h,03dh,0e8h,010h,03fh,0ffh	; c1af  ............`....=..=..?.
	defb 0a8h,038h,0e9h,0e0h,002h,0c4h,0c0h,005h,0c1h,0a0h,001h,0c5h,080h,004h,0c1h,060h,001h,0beh,000h,001h,039h,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; c1c8  .8.............`....9..;..@.
	defb 0e0h,003h,0c5h,0c0h,006h,0c8h,0a0h,002h,0c6h,080h,005h,0c2h,000h,001h,038h,0c8h,006h,03dh,0e8h,010h,03fh,0ffh	; c1e4  ..............8..=..?.
	defb 000h,001h,03eh,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; c1fa  ..>..<..?.
	defb 000h,001h,038h,0c8h,006h,038h,0e8h,010h,040h,0ffh	; c204  ..8..8..@.
	defb 000h,001h,03bh,0c8h,006h,03dh,0e8h,010h,03fh,0ffh	; c20e  ..;..=..?.
	defb 068h,007h,092h,088h,007h,094h,0a8h,007h,096h,0c0h,004h,0bbh,0a0h,005h,0b9h,000h,001h,03ch,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; c218  h................<..9..?.
	defb 0a8h,007h,097h,068h,007h,093h,088h,007h,095h,0c0h,006h,0bch,0a0h,003h,0bah,000h,001h,038h,0c8h,006h,038h,0e8h,010h,040h,0ffh	; c231  ...h.............8..8..@.
	defb 000h,001h,03dh,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; c24a  ..=..9..?.
	defb 088h,007h,09bh,0a8h,007h,0a0h,000h,001h,03eh,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; c254  ........>..:..?.
	defb 0a8h,005h,0a1h,088h,007h,09ch,000h,001h,038h,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; c264  ........8..;..@.
	defb 0a8h,005h,0a1h,088h,007h,09dh,000h,001h,039h,0c8h,006h,039h,0e8h,010h,040h,0ffh	; c274  ........9..9..@.
	defb 0a8h,005h,0a1h,088h,007h,09eh,0e8h,010h,03fh,0c8h,006h,038h,000h,001h,03ah,0ffh	; c284  ........?..8..:.
	defb 0a8h,007h,0a2h,088h,007h,09fh,0e8h,010h,040h,0c8h,006h,03bh,000h,001h,03bh,0ffh	; c294  ........@..;..;.
	defb 0c8h,006h,03bh,0e8h,010h,03fh,000h,001h,03ch,0ffh	; c2a4  ..;..?..<.
	defb 068h,005h,092h,088h,005h,094h,0a8h,005h,096h,0c8h,006h,039h,000h,001h,038h,0e8h,010h,03fh,0ffh	; c2ae  h..........9..8..?.
	defb 0a8h,005h,097h,088h,005h,095h,068h,005h,093h,0e0h,005h,090h,0c0h,005h,08eh,0a0h,005h,08ch,0c8h,006h,038h,000h,001h,03eh,0e8h,010h,040h,0ffh	; c2c1  ......h.............8..>..@.
	defb 0e0h,005h,091h,0c0h,005h,08fh,0a0h,005h,08dh,0c8h,006h,03bh,000h,001h,038h,0e8h,010h,03fh,0ffh	; c2dd  ...........;..8..?.
	defb 000h,001h,039h,0c8h,006h,039h,0e8h,010h,040h,0ffh	; c2f0  ..9..9..@.
	defb 000h,001h,03ah,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; c2fa  ..:..:..?.
	defb 000h,001h,03ch,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; c304  ..<..;..@.
	defb 080h,002h,06eh,060h,002h,06bh,040h,002h,068h,020h,002h,065h,000h,006h,062h,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; c30e  ..n`.k@.h .e..b..<..?.
	defb 080h,002h,06fh,060h,002h,06ch,040h,002h,069h,020h,002h,066h,000h,006h,063h,0c8h,006h,038h,0e8h,010h,040h,0ffh	; c324  ..o`.l@.i .f..c..8..@.
	defb 080h,002h,070h,060h,002h,06dh,040h,002h,06ah,020h,002h,067h,000h,006h,064h,0c8h,006h,03dh,0e8h,010h,03fh,0ffh	; c33a  ..p`.m@.j .g..d..=..?.
	defb 000h,001h,038h,0c8h,006h,03eh,0e8h,010h,040h,0ffh	; c350  ..8..>..@.
	defb 000h,001h,03ch,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; c35a  ..<..:..?.
	defb 0c8h,006h,03dh,0e8h,010h,03fh,0ffh	; c364
	defb 088h,047h,079h,068h,047h,078h,048h,047h,078h,028h,047h,078h,008h,047h,078h,0e0h,047h,078h,0c0h,047h,078h,0a0h,047h,078h,080h,047h,078h,060h,047h,078h,040h,047h,078h,020h,047h,078h,000h,005h,077h,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; c36b  .GyhGxHGx(Gx.Gx.Gx.Gx.Gx.Gx`Gx@Gx Gx..w..;..@.
	defb 0c8h,006h,039h,0e8h,010h,03fh,0ffh	; c399
	defb 0e8h,010h,03fh,0c8h,006h,038h,000h,001h,038h,0ffh	; c3a0  ..?..8..8.
	defb 0e8h,002h,040h,0c8h,006h,039h,000h,001h,039h,0ffh	; c3aa  ..@..9..9.
	defb 000h,001h,038h,0ffh	; c3b4
	defb 000h,001h,03bh,0ffh	; c3b8
	defb 0a0h,082h,02fh,0e0h,004h,0b7h,0c0h,004h,0b5h,000h,001h,03ch,0ffh	; c3bc  ../........<.
	defb 0e8h,002h,03fh,0a0h,086h,031h,0c8h,006h,038h,0e0h,004h,0b8h,0c0h,004h,0b6h,000h,001h,038h,0ffh	; c3c9  ..?..1..8........8.
	defb 0c8h,006h,03bh,000h,001h,039h,0e8h,010h,03fh,0ffh	; c3dc  ..;..9..?.
	defb 000h,001h,03ah,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; c3e6  ..:..9..?.
	defb 000h,001h,03bh,0c8h,006h,038h,0e8h,010h,040h,0ffh	; c3f0  ..;..8..@.
	defb 000h,001h,039h,0c8h,006h,03dh,0e8h,010h,03fh,0ffh	; c3fa  ..9..=..?.
	defb 000h,001h,038h,0c8h,006h,03eh,0e8h,010h,040h,0ffh	; c404  ..8..>..@.
	defb 0a8h,005h,060h,088h,005h,05eh,068h,005h,05ch,048h,005h,05ah,028h,005h,058h,008h,005h,056h,0e0h,004h,054h,000h,001h,03dh,0c8h,006h,038h,0e8h,010h,040h,0ffh	; c40e  ..`..^h.\H.Z(.X..V..T..=..8..@.
	defb 0a8h,007h,061h,088h,007h,05fh,068h,007h,05dh,048h,007h,05bh,028h,007h,059h,008h,007h,057h,0e0h,007h,055h,000h,001h,03eh,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; c42d  ..a.._h.]H.[(.Y..W..U..>..;..?.
	defb 000h,001h,03ah,0c8h,006h,039h,0e8h,010h,040h,0ffh	; c44c  ..:..9..@.
	defb 0e8h,010h,040h,0c8h,006h,038h,000h,001h,03dh,0ffh	; c456  ..@..8..=.
	defb 0e8h,010h,03fh,0c8h,006h,03bh,000h,001h,03ch,0ffh	; c460  ..?..;..<.
	defb 0e8h,010h,03fh,0c8h,006h,03ch,000h,001h,03ah,0ffh	; c46a  ..?..<..:.
	defb 0e8h,010h,040h,0c8h,006h,038h,088h,007h,032h,068h,007h,02fh,048h,007h,02ch,028h,007h,029h,008h,007h,026h,0e0h,003h,035h,0c0h,007h,032h,080h,007h,02ch,0a0h,007h,02fh,060h,007h,029h,040h,007h,026h,020h,003h,035h,0a8h,003h,035h,000h,001h,03bh,0ffh	; c474  ..@..8..2h./H.,(.)..&..5..2..,../`.)@.& .5..5..;.
	defb 088h,007h,033h,068h,007h,030h,048h,007h,02dh,028h,007h,02ah,008h,007h,027h,0e0h,003h,036h,0c0h,007h,033h,0a0h,007h,030h,080h,007h,02dh,060h,007h,02ah,040h,007h,027h,020h,003h,036h,0a8h,003h,036h,000h,001h,03dh,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; c4a5  ..3h.0H.-(.*..'..6..3..0..-`.*@.' .6..6..=..;..@.
	defb 088h,007h,034h,068h,007h,031h,048h,007h,02eh,028h,007h,02bh,008h,007h,028h,0e0h,003h,037h,0c0h,007h,034h,0a0h,007h,031h,080h,007h,02eh,060h,007h,02bh,040h,007h,028h,020h,003h,037h,0a8h,003h,037h,000h,001h,03eh,0c8h,006h,039h,0e8h,010h,040h,0ffh	; c4d6  ..4h.1H..(.+..(..7..4..1...`.+@.( .7..7..>..9..@.

; ----------------------------------------------------------------------
; DATOS mapa_sala_5: Primera planta, sala 5: el tesoro y el dragon. Columnas
;   0x120-0x15F, una por linea
;   0xc507..0xca09  (1282 bytes)
DATA_mapa_sala_5:
	defb 0c8h,005h,038h,088h,007h,032h,068h,007h,02fh,028h,007h,029h,048h,007h,02ch,008h,007h,026h,0e0h,003h,035h,0c0h,007h,032h,0a0h,007h,02fh,080h,007h,02ch,060h,007h,029h,040h,007h,026h,020h,003h,035h,000h,005h,038h,0a8h,003h,035h,0e8h,010h,03fh,0ffh	; c507  ..8..2h./(.)H.,..&..5..2../..,`.)@.& .5..8..5..?.
	defb 0c8h,005h,039h,088h,007h,033h,068h,007h,030h,048h,007h,02dh,028h,007h,02ah,008h,007h,027h,0e0h,003h,036h,0c0h,007h,033h,0a0h,007h,030h,080h,007h,02dh,060h,007h,02ah,040h,007h,027h,020h,003h,036h,000h,005h,039h,0a8h,003h,036h,0e8h,010h,040h,0ffh	; c538  ..9..3h.0H.-(.*..'..6..3..0..-`.*@.' .6..9..6..@.
	defb 0c8h,005h,03ah,020h,003h,037h,0e0h,003h,037h,088h,007h,034h,068h,007h,031h,048h,007h,02eh,028h,007h,02bh,008h,007h,028h,0c0h,007h,034h,0a0h,007h,031h,080h,007h,02eh,060h,007h,02bh,040h,007h,028h,000h,005h,03ah,0a8h,003h,037h,0e8h,010h,03fh,0ffh	; c569  ..: .7..7..4h.1H..(.+..(..4..1...`.+@.(..:..7..?.
	defb 0a8h,006h,0e0h,088h,006h,0d7h,0c8h,005h,03bh,000h,005h,03bh,0e8h,010h,040h,0ffh	; c59a  ........;..;..@.
	defb 0a8h,006h,0e1h,088h,006h,0d8h,0c8h,005h,03ch,000h,005h,03ch,0e8h,010h,03fh,0ffh	; c5aa  ........<..<..?.
	defb 0a8h,002h,0e2h,088h,002h,0d9h,0c8h,005h,03ah,000h,005h,03ah,0e8h,010h,040h,0ffh	; c5ba  ........:..:..@.
	defb 0a8h,002h,0e3h,088h,002h,0dah,0c8h,005h,03dh,000h,005h,03bh,0e8h,010h,040h,0ffh	; c5ca  ........=..;..@.
	defb 0a8h,002h,0e4h,088h,002h,0dbh,0c8h,005h,03bh,000h,005h,03dh,0e8h,010h,03fh,0ffh	; c5da  ........;..=..?.
	defb 0a8h,006h,0e5h,088h,006h,0dch,0c8h,005h,03eh,000h,005h,03eh,0e8h,010h,040h,0ffh	; c5ea  ........>..>..@.
	defb 0a8h,006h,0e6h,088h,006h,0ddh,0c8h,005h,038h,000h,005h,038h,0e8h,010h,03fh,0ffh	; c5fa  ........8..8..?.
	defb 088h,002h,0deh,0a8h,006h,0e7h,0c8h,005h,039h,000h,005h,03dh,0e8h,010h,03fh,0ffh	; c60a  ........9..=..?.
	defb 0a8h,038h,0e9h,0c8h,005h,03ah,000h,005h,039h,0e8h,010h,040h,0ffh	; c61a  .8...:..9..@.
	defb 088h,004h,0dfh,0a8h,004h,0e8h,0c8h,005h,03bh,0e0h,006h,08ah,0c0h,006h,088h,0a0h,006h,086h,000h,005h,038h,0e8h,010h,03fh,0ffh	; c627  ........;...........8..?.
	defb 0c8h,005h,03dh,0e0h,006h,08bh,0c0h,006h,089h,0a0h,006h,087h,000h,005h,039h,0e8h,010h,040h,0ffh	; c640  ..=...........9..@.
	defb 0e8h,002h,040h,0c8h,005h,03ch,000h,005h,03ah,0ffh	; c653  ..@..<..:.
	defb 000h,005h,03dh,0ffh	; c65d
	defb 000h,005h,03bh,0ffh	; c661
	defb 000h,005h,039h,0ffh	; c665
	defb 0e8h,002h,03fh,0c8h,005h,038h,000h,005h,03ah,0ffh	; c669  ..?..8..:.
	defb 0c8h,005h,039h,000h,005h,03dh,0e8h,010h,040h,0ffh	; c673  ..9..=..@.
	defb 0c8h,005h,03ah,000h,005h,03ch,0e8h,010h,03fh,0ffh	; c67d  ..:..<..?.
	defb 0c8h,005h,03bh,000h,005h,038h,0e8h,010h,040h,0ffh	; c687  ..;..8..@.
	defb 0c8h,005h,03ch,000h,005h,039h,0e8h,010h,03fh,0ffh	; c691  ..<..9..?.
	defb 0c8h,005h,03ah,000h,005h,03ah,0e8h,010h,040h,0ffh	; c69b  ..:..:..@.
	defb 040h,082h,032h,0a0h,006h,04fh,080h,046h,04ah,060h,007h,047h,0c8h,005h,03bh,000h,005h,03bh,0e8h,010h,040h,0ffh	; c6a5  @.2..O.FJ`.G..;..;..@.
	defb 0a0h,006h,050h,080h,006h,04bh,020h,003h,041h,0c8h,005h,03dh,000h,005h,03ch,0e8h,010h,040h,0ffh	; c6bb  ..P..K .A..=..<..@.
	defb 0a0h,046h,051h,080h,046h,04ch,060h,006h,048h,040h,006h,045h,020h,003h,042h,0c8h,005h,03eh,000h,005h,038h,0e8h,010h,03fh,0ffh	; c6ce  .FQ.FL`.H@.E .B..>..8..?.
	defb 0a0h,006h,052h,080h,006h,04dh,020h,003h,043h,0c8h,005h,038h,000h,005h,03dh,0e8h,010h,040h,0ffh	; c6e7  ..R..M .C..8..=..@.
	defb 040h,082h,034h,0a0h,006h,053h,080h,046h,04eh,060h,007h,049h,0c8h,005h,03bh,000h,005h,03eh,0e8h,010h,03fh,0ffh	; c6fa  @.4..S.FN`.I..;..>..?.
	defb 0c8h,005h,03eh,000h,005h,038h,0e8h,010h,03fh,0ffh	; c710  ..>..8..?.
	defb 0c8h,005h,038h,000h,005h,03bh,0e8h,010h,040h,0ffh	; c71a  ..8..;..@.
	defb 0c8h,005h,039h,000h,005h,039h,0e8h,010h,03fh,0ffh	; c724  ..9..9..?.
	defb 0e0h,006h,090h,0c0h,006h,08eh,0a0h,006h,08ch,0c8h,005h,03ah,000h,005h,038h,0e8h,010h,03fh,0ffh	; c72e  ...........:..8..?.
	defb 0c0h,006h,08fh,0e0h,006h,091h,0a0h,006h,08dh,0c8h,005h,03bh,000h,005h,039h,0e8h,010h,040h,0ffh	; c741  ...........;..9..@.
	defb 0c8h,005h,03ch,000h,005h,03ah,0e8h,010h,03fh,0ffh	; c754  ..<..:..?.
	defb 0c8h,005h,03ah,000h,005h,03bh,0e8h,010h,040h,0ffh	; c75e  ..:..;..@.
	defb 088h,007h,032h,068h,007h,02fh,048h,007h,02ch,028h,007h,029h,008h,007h,026h,0e0h,003h,035h,0c0h,007h,032h,0a0h,007h,02fh,080h,007h,02ch,060h,007h,029h,040h,007h,026h,020h,003h,035h,0a8h,003h,035h,0c8h,005h,03bh,000h,005h,03ch,0e8h,010h,03fh,0ffh	; c768  ..2h./H.,(.)..&..5..2../..,`.)@.& .5..5..;..<..?.
	defb 088h,007h,033h,068h,007h,030h,048h,007h,02dh,028h,007h,02ah,008h,007h,027h,0e0h,003h,036h,0c0h,007h,033h,0a0h,007h,030h,080h,007h,02dh,060h,007h,02ah,040h,007h,027h,020h,003h,036h,0a8h,003h,036h,0c8h,005h,03dh,000h,005h,038h,0e8h,010h,03fh,0ffh	; c799  ..3h.0H.-(.*..'..6..3..0..-`.*@.' .6..6..=..8..?.
	defb 088h,007h,034h,068h,007h,031h,048h,007h,02eh,028h,007h,02bh,008h,007h,028h,0e0h,003h,037h,0c0h,007h,034h,0a0h,007h,031h,080h,007h,02eh,060h,007h,02bh,040h,007h,028h,020h,003h,037h,0a8h,003h,037h,0c8h,005h,03eh,000h,005h,039h,0e8h,010h,040h,0ffh	; c7ca  ..4h.1H..(.+..(..7..4..1...`.+@.( .7..7..>..9..@.
	defb 0c8h,005h,038h,000h,005h,03ah,0e8h,010h,040h,0ffh	; c7fb  ..8..:..@.
	defb 0c8h,005h,039h,000h,005h,03bh,0e8h,010h,03fh,0ffh	; c805  ..9..;..?.
	defb 0c8h,005h,03ah,000h,005h,03dh,0e8h,010h,03fh,0ffh	; c80f  ..:..=..?.
	defb 0a8h,038h,0e9h,0c8h,005h,03bh,000h,005h,03eh,0e8h,010h,040h,0ffh	; c819  .8...;..>..@.
	defb 0c8h,005h,03ch,000h,005h,038h,0e8h,010h,040h,0ffh	; c826  ..<..8..@.
	defb 0e0h,006h,08ah,0c0h,006h,088h,0a0h,006h,086h,0c8h,005h,03ah,000h,005h,03bh,0e8h,010h,03fh,0ffh	; c830  ...........:..;..?.
	defb 0e0h,006h,08bh,0c0h,006h,089h,0a0h,006h,087h,0c8h,005h,03dh,000h,005h,03eh,0e8h,010h,03fh,0ffh	; c843  ...........=..>..?.
	defb 0c8h,005h,03eh,000h,005h,038h,0e8h,010h,040h,0ffh	; c856  ..>..8..@.
	defb 0c8h,005h,038h,000h,005h,039h,0e8h,010h,03fh,0ffh	; c860  ..8..9..?.
	defb 0c8h,005h,039h,000h,005h,03ah,0e8h,010h,040h,0ffh	; c86a  ..9..:..@.
	defb 0c8h,005h,03ah,000h,005h,03bh,0e8h,010h,03fh,0ffh	; c874  ..:..;..?.
	defb 0c8h,005h,03bh,000h,005h,03ch,0e8h,010h,03fh,0ffh	; c87e  ..;..<..?.
	defb 0c8h,005h,03ch,000h,005h,038h,0e8h,010h,03fh,0ffh	; c888  ..<..8..?.
	defb 0c8h,005h,038h,000h,005h,03dh,0e8h,010h,040h,0ffh	; c892  ..8..=..@.
	defb 008h,084h,0a0h,028h,084h,0a4h,068h,084h,0aeh,0c8h,005h,03bh,000h,005h,039h,0e8h,010h,03fh,0ffh	; c89c  ...(..h....;..9..?.
	defb 048h,082h,0aah,080h,084h,060h,0a0h,084h,061h,0c0h,084h,064h,0e0h,084h,06ch,008h,084h,0a2h,028h,084h,0a6h,068h,084h,0b0h,088h,081h,08ah,0c8h,005h,03dh,000h,005h,038h,0e8h,010h,040h,0ffh	; c8af  H....`..a..d..l...(..h.......=..8..@.
	defb 060h,084h,043h,080h,084h,04bh,0a0h,084h,062h,0c0h,084h,065h,0e0h,084h,06dh,008h,084h,073h,028h,084h,0a8h,048h,084h,0ach,068h,084h,0b2h,088h,084h,08bh,0a8h,084h,094h,0c8h,005h,039h,000h,005h,039h,0e8h,010h,03fh,0ffh	; c8d4  `.C..K..b..e..m..s(..H..h..........9..9..?.
	defb 060h,084h,045h,080h,084h,04dh,0a0h,084h,063h,0c0h,084h,066h,0e0h,086h,06eh,008h,086h,074h,028h,086h,078h,048h,086h,07dh,068h,084h,083h,088h,084h,08ch,0a8h,084h,095h,0c8h,010h,03fh,000h,005h,03ah,0e8h,010h,03fh,0ffh	; c8ff  `.E..M..c..f..n..t(.xH.}h..........?..:..?.
	defb 080h,084h,04fh,0a0h,084h,057h,0c0h,084h,067h,0e0h,084h,06fh,008h,084h,075h,028h,084h,079h,048h,084h,07eh,068h,084h,084h,088h,084h,08dh,0a8h,084h,096h,000h,005h,039h,0c8h,010h,040h,0e8h,010h,040h,0ffh	; c92a  ..O..W..g..o..u(.yH.~h..........9..@..@.
	defb 0a0h,084h,059h,0c0h,084h,068h,0e0h,084h,070h,008h,084h,076h,028h,084h,07ah,048h,084h,07fh,068h,084h,085h,088h,084h,08eh,0a8h,084h,097h,0c8h,010h,03fh,0e8h,010h,03fh,0ffh	; c952  ..Y..h..p..v(.zH..h..........?..?.
	defb 080h,084h,051h,0a0h,084h,05bh,0c0h,084h,069h,0e0h,084h,071h,008h,084h,077h,028h,084h,07bh,048h,084h,080h,068h,084h,086h,088h,084h,08fh,0a8h,084h,098h,0c8h,010h,040h,000h,005h,03ah,0e8h,010h,040h,0ffh	; c974  ..Q..[..i..q..w(.{H..h..........@..:..@.
	defb 060h,084h,047h,080h,084h,053h,0a0h,084h,05dh,0c0h,084h,06ah,0e0h,084h,072h,028h,081h,07ch,048h,084h,081h,068h,084h,087h,088h,084h,090h,0a8h,084h,099h,0c8h,010h,03fh,000h,005h,03bh,0e8h,010h,03fh,0ffh	; c99c  `.G..S..]..j..r(.|H..h..........?..;..?.
	defb 060h,084h,049h,080h,084h,055h,0a0h,084h,05fh,0c0h,084h,06bh,048h,081h,082h,068h,084h,088h,088h,084h,091h,0a8h,084h,09ah,0c8h,005h,03ah,000h,005h,039h,0e8h,010h,03fh,0ffh	; c9c4  `.I..U.._..kH..h..........:..9..?.
	defb 068h,081h,089h,088h,084h,092h,0a8h,084h,09bh,0c8h,005h,03dh,000h,005h,038h,0e8h,010h,03fh,0ffh	; c9e6  h..........=..8..?.
	defb 088h,081h,093h,0a8h,084h,09ch,0c8h,005h,03eh,000h,005h,039h,0e8h,010h,040h,0ffh	; c9f9  ........>..9..@.

; ----------------------------------------------------------------------
; DATOS mapa_sala_6: Primera planta, sala 6: una sola pantalla. Columnas
;   0x160-0x17F, una por linea
;   0xca09..0xcc93  (650 bytes)
DATA_mapa_sala_6:
	defb 088h,007h,032h,0a8h,005h,035h,068h,007h,02fh,048h,007h,02ch,028h,007h,029h,008h,007h,026h,0c0h,007h,032h,0a0h,007h,02fh,080h,007h,02ch,060h,007h,029h,040h,007h,026h,0e0h,005h,035h,020h,005h,035h,000h,001h,038h,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; ca09  ..2..5h./H.,(.)..&..2../..,`.)@.&..5 .5..8..8..?.
	defb 088h,007h,033h,068h,007h,030h,048h,007h,02dh,028h,007h,02ah,008h,007h,027h,0c0h,007h,033h,0a0h,007h,030h,080h,007h,02dh,060h,007h,02ah,040h,007h,027h,0e0h,005h,036h,020h,005h,036h,0a8h,005h,036h,000h,001h,039h,0c8h,006h,039h,0e8h,010h,040h,0ffh	; ca3a  ..3h.0H.-(.*..'..3..0..-`.*@.'..6 .6..6..9..9..@.
	defb 088h,007h,034h,068h,007h,031h,048h,007h,02eh,028h,007h,02bh,008h,007h,028h,0c0h,007h,034h,0a0h,007h,031h,080h,007h,02eh,060h,007h,02bh,040h,007h,028h,0e0h,005h,037h,020h,005h,037h,0a8h,005h,037h,000h,001h,03ah,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; ca6b  ..4h.1H..(.+..(..4..1...`.+@.(..7 .7..7..:..:..?.
	defb 000h,001h,03bh,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; ca9c  ..;..;..@.
	defb 000h,001h,03ch,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; caa6  ..<..<..?.
	defb 000h,001h,03ah,0c8h,006h,038h,0e8h,010h,040h,0ffh	; cab0  ..:..8..@.
	defb 0a8h,038h,0e9h,000h,001h,03bh,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; caba  .8...;..;..@.
	defb 000h,001h,03eh,0c8h,006h,03dh,0e8h,010h,03fh,0ffh	; cac7  ..>..=..?.
	defb 000h,001h,038h,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; cad1  ..8..>..?.
	defb 060h,082h,02eh,0a0h,004h,0b7h,080h,004h,0b5h,000h,001h,03bh,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; cadb  `..........;..:..@.
	defb 060h,086h,030h,0a0h,004h,0b8h,080h,004h,0b6h,000h,001h,039h,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; caee  `.0........9..;..?.
	defb 000h,001h,03ah,0c8h,006h,03eh,0e8h,010h,040h,0ffh	; cb01  ..:..>..@.
	defb 000h,001h,03dh,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; cb0b  ..=..8..?.
	defb 000h,001h,03bh,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; cb15  ..;..9..?.
	defb 000h,001h,039h,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; cb1f  ..9..:..@.
	defb 000h,001h,03ah,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; cb29  ..:..;..?.
	defb 028h,002h,06eh,008h,002h,06bh,0e0h,002h,068h,0c0h,002h,065h,0a0h,006h,062h,000h,001h,03bh,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; cb33  (.n..k..h..e..b..;..=..@.
	defb 028h,002h,06fh,008h,002h,06ch,0e0h,002h,069h,0c0h,002h,066h,0a0h,006h,063h,000h,001h,03ch,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; cb4c  (.o..l..i..f..c..<..>..?.
	defb 028h,002h,070h,008h,002h,06dh,0e0h,002h,06ah,0c0h,002h,067h,0a0h,006h,064h,000h,001h,038h,0c8h,006h,038h,0e8h,010h,040h,0ffh	; cb65  (.p..m..j..g..d..8..8..@.
	defb 000h,001h,039h,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; cb7e  ..9..9..?.
	defb 0c8h,006h,03ah,0e8h,010h,040h,0ffh	; cb88
	defb 088h,047h,079h,068h,047h,078h,048h,047h,078h,028h,047h,078h,008h,047h,078h,0e0h,047h,078h,0c0h,047h,078h,0a0h,047h,078h,080h,047h,078h,060h,047h,078h,040h,047h,078h,020h,047h,078h,000h,005h,077h,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; cb8f  .GyhGxHGx(Gx.Gx.Gx.Gx.Gx.Gx`Gx@Gx Gx..w..;..?.
	defb 0e8h,002h,040h,0c8h,006h,03ch,0ffh	; cbbd
	defb 000h,001h,03ah,0ffh	; cbc4
	defb 060h,082h,02fh,0a0h,004h,0b7h,080h,004h,0b5h,000h,001h,03dh,0ffh	; cbc8  `./........=.
	defb 060h,086h,031h,0a0h,004h,0b8h,080h,004h,0b6h,000h,001h,03dh,0ffh	; cbd5  `.1........=.
	defb 0e8h,002h,03fh,000h,001h,03eh,0c8h,006h,038h,0ffh	; cbe2  ..?..>..8.
	defb 000h,001h,038h,0c8h,006h,03ch,0e8h,010h,040h,0ffh	; cbec  ..8..<..@.
	defb 000h,001h,039h,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; cbf6  ..9..:..?.
	defb 088h,007h,032h,068h,007h,02fh,048h,007h,02ch,028h,007h,029h,008h,007h,026h,0c0h,007h,032h,0a0h,007h,02fh,080h,007h,02ch,040h,007h,026h,060h,007h,029h,0e0h,005h,035h,020h,005h,035h,0a8h,005h,035h,000h,001h,03ah,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; cc00  ..2h./H.,(.)..&..2../..,@.&`.)..5 .5..5..:..=..@.
	defb 088h,007h,033h,068h,007h,030h,048h,007h,02dh,028h,007h,02ah,008h,007h,027h,0c0h,007h,033h,0a0h,007h,030h,080h,007h,02dh,060h,007h,02ah,040h,007h,027h,0e0h,005h,036h,020h,005h,036h,0a8h,005h,036h,000h,001h,03bh,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; cc31  ..3h.0H.-(.*..'..3..0..-`.*@.'..6 .6..6..;..;..?.
	defb 088h,007h,034h,068h,007h,031h,048h,007h,02eh,028h,007h,02bh,008h,007h,028h,0c0h,007h,034h,0a0h,007h,031h,080h,007h,02eh,060h,007h,02bh,040h,007h,028h,0e0h,005h,037h,020h,005h,037h,0a8h,005h,037h,000h,001h,03ch,0c8h,006h,039h,0e8h,010h,040h,0ffh	; cc62  ..4h.1H..(.+..(..4..1...`.+@.(..7 .7..7..<..9..@.

; ----------------------------------------------------------------------
; DATOS mapa_sala_7: Segunda planta, sala 7. Columnas 0x180-0x23F, una por
;   linea
;   0xcc93..0xd971  (3294 bytes)
DATA_mapa_sala_7:
	defb 088h,007h,032h,068h,007h,02fh,048h,007h,02ch,028h,007h,029h,008h,007h,026h,0e0h,003h,035h,0c0h,007h,032h,0a0h,007h,02fh,080h,007h,02ch,060h,007h,029h,040h,007h,026h,020h,003h,035h,0a8h,003h,035h,000h,006h,038h,0c8h,005h,038h,0e8h,010h,03fh,0ffh	; cc93  ..2h./H.,(.)..&..5..2../..,`.)@.& .5..5..8..8..?.
	defb 088h,007h,033h,068h,007h,030h,048h,007h,02dh,028h,007h,02ah,008h,007h,027h,0e0h,003h,036h,0c0h,007h,033h,0a0h,007h,030h,080h,007h,02dh,060h,007h,02ah,040h,007h,027h,020h,003h,036h,0a8h,003h,036h,000h,006h,039h,0c8h,005h,039h,0e8h,010h,040h,0ffh	; ccc4  ..3h.0H.-(.*..'..6..3..0..-`.*@.' .6..6..9..9..@.
	defb 088h,007h,034h,068h,007h,031h,048h,007h,02eh,028h,007h,02bh,008h,007h,028h,0e0h,003h,037h,0c0h,007h,034h,0a0h,007h,031h,080h,007h,02eh,060h,007h,02bh,040h,007h,028h,020h,003h,037h,0a8h,003h,037h,000h,006h,03ah,0c8h,005h,03ah,0e8h,010h,03fh,0ffh	; ccf5  ..4h.1H..(.+..(..7..4..1...`.+@.( .7..7..:..:..?.
	defb 0a8h,038h,0e9h,000h,006h,03bh,0c8h,005h,03bh,0e8h,010h,040h,0ffh	; cd26  .8...;..;..@.
	defb 088h,006h,080h,0a8h,005h,083h,068h,005h,07dh,048h,007h,07ah,000h,004h,03ch,0c8h,005h,03ch,0e8h,010h,03fh,0ffh	; cd33  ......h.}H.z..<..<..?.
	defb 088h,006h,081h,0a8h,005h,084h,068h,005h,07eh,048h,004h,07bh,000h,006h,03ah,0c8h,005h,03ah,0e8h,010h,03fh,0ffh	; cd49  ......h.~H.{..:..:..?.
	defb 088h,006h,082h,0a8h,004h,085h,068h,004h,07fh,048h,004h,07ch,000h,006h,03bh,0c8h,005h,03dh,0e8h,010h,040h,0ffh	; cd5f  ......h..H.|..;..=..@.
	defb 000h,006h,03dh,0c8h,005h,03eh,0e8h,010h,03fh,0ffh	; cd75  ..=..>..?.
	defb 000h,006h,03eh,0c8h,005h,038h,0e8h,010h,040h,0ffh	; cd7f  ..>..8..@.
	defb 000h,006h,038h,0c8h,005h,03bh,0e8h,010h,03fh,0ffh	; cd89  ..8..;..?.
	defb 0e0h,005h,08ah,0c0h,005h,088h,0a0h,005h,086h,000h,006h,039h,0c8h,005h,03dh,0e8h,010h,040h,0ffh	; cd93  ...........9..=..@.
	defb 0e0h,005h,08bh,0c0h,005h,089h,0a0h,005h,087h,000h,006h,03ah,0c8h,005h,03eh,0e8h,010h,03fh,0ffh	; cda6  ...........:..>..?.
	defb 000h,006h,03bh,0c8h,005h,038h,0e8h,010h,040h,0ffh	; cdb9  ..;..8..@.
	defb 000h,006h,03eh,0c8h,005h,039h,0e8h,010h,040h,0ffh	; cdc3  ..>..9..@.
	defb 000h,006h,038h,0c8h,005h,03ah,0e8h,010h,040h,0ffh	; cdcd  ..8..:..@.
	defb 000h,006h,03bh,0c8h,005h,03bh,0e8h,010h,03fh,0ffh	; cdd7  ..;..;..?.
	defb 000h,006h,03dh,0c8h,005h,03ch,0e8h,010h,03fh,0ffh	; cde1  ..=..<..?.
	defb 000h,006h,03eh,0c8h,005h,03ah,0e8h,010h,03fh,0ffh	; cdeb  ..>..:..?.
	defb 0e0h,002h,06bh,008h,002h,06eh,0c0h,002h,068h,0a0h,002h,065h,080h,006h,062h,000h,006h,038h,0c8h,005h,03bh,0e8h,010h,040h,0ffh	; cdf5  ..k..n..h..e..b..8..;..@.
	defb 008h,002h,06fh,0e0h,002h,06ch,0c0h,002h,069h,0a0h,002h,066h,080h,006h,063h,000h,006h,039h,0c8h,005h,03eh,0e8h,010h,040h,0ffh	; ce0e  ..o..l..i..f..c..9..>..@.
	defb 008h,002h,070h,0e0h,002h,06dh,0c0h,002h,06ah,0a0h,002h,067h,080h,006h,064h,000h,006h,03ah,0c8h,005h,038h,0e8h,010h,03fh,0ffh	; ce27  ..p..m..j..g..d..:..8..?.
	defb 000h,006h,03bh,0c8h,005h,039h,0e8h,010h,03fh,0ffh	; ce40  ..;..9..?.
	defb 000h,006h,03ch,0c8h,005h,03ah,0e8h,010h,040h,0ffh	; ce4a  ..<..:..@.
	defb 000h,006h,03ah,0c8h,005h,03bh,0e8h,010h,040h,0ffh	; ce54  ..:..;..@.
	defb 088h,007h,09bh,0a8h,007h,0a0h,000h,006h,03dh,0c8h,005h,03dh,0e8h,010h,03fh,0ffh	; ce5e  ........=..=..?.
	defb 0a8h,006h,0a1h,088h,007h,09ch,000h,006h,03bh,0c8h,005h,039h,0e8h,010h,03fh,0ffh	; ce6e  ........;..9..?.
	defb 0a8h,006h,0a1h,088h,007h,09dh,000h,006h,03eh,0c8h,005h,038h,0e8h,010h,040h,0ffh	; ce7e  ........>..8..@.
	defb 0a8h,006h,0a1h,088h,007h,09eh,000h,006h,038h,0c8h,005h,03bh,0e8h,010h,040h,0ffh	; ce8e  ........8..;..@.
	defb 0a8h,007h,0a2h,088h,007h,09fh,000h,006h,039h,0c8h,005h,03ch,0e8h,010h,03fh,0ffh	; ce9e  ........9..<..?.
	defb 000h,006h,03ah,0c8h,005h,03ah,0e8h,010h,040h,0ffh	; ceae  ..:..:..@.
	defb 000h,006h,03bh,0c8h,005h,03dh,0e8h,010h,040h,0ffh	; ceb8  ..;..=..@.
	defb 000h,006h,03ch,0c8h,005h,03eh,0e8h,010h,03fh,0ffh	; cec2  ..<..>..?.
	defb 000h,006h,038h,0c8h,005h,038h,0e8h,010h,03fh,0ffh	; cecc  ..8..8..?.
	defb 000h,006h,039h,0c8h,005h,039h,0e8h,010h,03fh,0ffh	; ced6  ..9..9..?.
	defb 000h,006h,03ah,0c8h,005h,03ah,0e8h,010h,040h,0ffh	; cee0  ..:..:..@.
	defb 000h,006h,03bh,0c8h,005h,03bh,0e8h,010h,03fh,0ffh	; ceea  ..;..;..?.
	defb 000h,006h,03ch,0c8h,005h,03ch,0e8h,010h,040h,0ffh	; cef4  ..<..<..@.
	defb 0c0h,005h,0a7h,0a0h,005h,0a3h,000h,006h,03ah,0c8h,005h,03ah,0e8h,010h,03fh,0ffh	; cefe  ........:..:..?.
	defb 008h,005h,0adh,0e0h,004h,0b1h,0c0h,007h,0afh,0a0h,005h,0a4h,000h,006h,03bh,0c8h,005h,03bh,0e8h,010h,03fh,0ffh	; cf0e  ..............;..;..?.
	defb 008h,005h,0aeh,0e0h,007h,0b2h,0c0h,004h,0b0h,0a0h,005h,0a5h,000h,006h,03dh,0c8h,005h,03dh,0e8h,010h,03fh,0ffh	; cf24  ..............=..=..?.
	defb 0c0h,005h,0aah,0a0h,005h,0a6h,000h,006h,03eh,0c8h,005h,03eh,0e8h,010h,040h,0ffh	; cf3a  ........>..>..@.
	defb 000h,006h,038h,0c8h,005h,038h,0e8h,010h,040h,0ffh	; cf4a  ..8..8..@.
	defb 000h,006h,039h,0c8h,005h,039h,0e8h,010h,040h,0ffh	; cf54  ..9..9..@.
	defb 000h,006h,03ah,0c8h,005h,03ah,0e8h,010h,040h,0ffh	; cf5e  ..:..:..@.
	defb 000h,006h,03bh,0c8h,005h,03bh,0e8h,010h,03fh,0ffh	; cf68  ..;..;..?.
	defb 0e0h,007h,0c4h,0c0h,003h,0c7h,0a0h,006h,0c3h,080h,003h,0bfh,000h,006h,03ch,0c8h,005h,039h,0e8h,010h,040h,0ffh	; cf72  ..............<..9..@.
	defb 0e0h,001h,0c5h,0c0h,004h,0c0h,0a0h,007h,0c4h,080h,003h,0c0h,060h,001h,0bdh,000h,006h,03ah,0c8h,005h,038h,0e8h,002h,040h,0ffh	; cf88  ............`....:..8..@.
	defb 0e0h,002h,0c0h,0c0h,005h,0c1h,0a0h,001h,0c5h,080h,004h,0c1h,060h,002h,0beh,000h,006h,03dh,0c8h,005h,03dh,0e8h,010h,040h,0ffh	; cfa1  ............`....=..=..@.
	defb 0a8h,038h,0e9h,0e0h,003h,0c1h,0c0h,006h,0c8h,0a0h,002h,0c6h,080h,005h,0c2h,000h,006h,03eh,0c8h,005h,03ch,0e8h,010h,040h,0ffh	; cfba  .8...............>..<..@.
	defb 000h,006h,038h,0c8h,005h,038h,0e8h,010h,03fh,0ffh	; cfd3  ..8..8..?.
	defb 000h,006h,039h,0c8h,005h,039h,0e8h,010h,040h,0ffh	; cfdd  ..9..9..@.
	defb 000h,006h,03ah,0c8h,005h,03ah,0e8h,010h,03fh,0ffh	; cfe7  ..:..:..?.
	defb 000h,006h,03bh,0c8h,005h,03bh,0e8h,010h,03fh,0ffh	; cff1  ..;..;..?.
	defb 000h,006h,03ch,0c8h,005h,03ch,0e8h,010h,040h,0ffh	; cffb  ..<..<..@.
	defb 0c0h,005h,0a7h,0a0h,005h,0a3h,000h,006h,03ah,0c8h,005h,038h,0e8h,010h,040h,0ffh	; d005  ........:..8..@.
	defb 008h,005h,0adh,0e0h,007h,0abh,0c0h,002h,0a8h,0a0h,005h,0a4h,000h,006h,03bh,0c8h,005h,039h,0e8h,010h,03fh,0ffh	; d015  ..............;..9..?.
	defb 008h,005h,0aeh,0e0h,002h,0ach,0c0h,007h,0a9h,0a0h,005h,0a5h,000h,006h,03dh,0c8h,005h,03ah,0e8h,010h,03fh,0ffh	; d02b  ..............=..:..?.
	defb 0c0h,005h,0aah,0a0h,005h,0a6h,000h,006h,039h,0c8h,005h,03bh,0e8h,010h,040h,0ffh	; d041  ........9..;..@.
	defb 000h,006h,038h,0c8h,005h,039h,0e8h,010h,03fh,0ffh	; d051  ..8..9..?.
	defb 000h,006h,039h,0c8h,005h,038h,0e8h,010h,040h,0ffh	; d05b  ..9..8..@.
	defb 000h,006h,03ah,0c8h,005h,03ch,0e8h,010h,03fh,0ffh	; d065  ..:..<..?.
	defb 068h,007h,092h,088h,007h,094h,0a8h,007h,096h,000h,006h,03bh,0c8h,005h,038h,0e8h,010h,040h,0ffh	; d06f  h..........;..8..@.
	defb 068h,007h,093h,088h,007h,095h,0a8h,007h,097h,000h,006h,03bh,0c8h,005h,03bh,0e8h,010h,03fh,0ffh	; d082  h..........;..;..?.
	defb 000h,006h,03ch,0c8h,005h,039h,0e8h,010h,03fh,0ffh	; d095  ..<..9..?.
	defb 000h,006h,038h,0c8h,005h,038h,0e8h,010h,03fh,0ffh	; d09f  ..8..8..?.
	defb 000h,006h,039h,0c8h,005h,039h,0e8h,010h,040h,0ffh	; d0a9  ..9..9..@.
	defb 000h,006h,03ah,0c8h,005h,03ah,0e8h,010h,03fh,0ffh	; d0b3  ..:..:..?.
	defb 040h,082h,032h,0a0h,006h,04fh,080h,006h,04ah,060h,007h,047h,000h,006h,03bh,0c8h,005h,03bh,0e8h,010h,03fh,0ffh	; d0bd  @.2..O..J`.G..;..;..?.
	defb 0a0h,006h,050h,080h,006h,04bh,020h,003h,041h,000h,006h,03ch,0c8h,005h,03ch,0e8h,010h,040h,0ffh	; d0d3  ..P..K .A..<..<..@.
	defb 0a0h,046h,051h,080h,046h,04ch,060h,006h,048h,040h,006h,045h,020h,003h,042h,000h,006h,038h,0c8h,005h,03ah,0e8h,010h,03fh,0ffh	; d0e6  .FQ.FL`.H@.E .B..8..:..?.
	defb 0a0h,006h,052h,080h,006h,04dh,020h,003h,043h,000h,006h,03dh,0c8h,005h,03bh,0e8h,010h,03fh,0ffh	; d0ff  ..R..M .C..=..;..?.
	defb 040h,082h,034h,0a0h,006h,053h,080h,006h,04eh,060h,007h,049h,000h,006h,03eh,0c8h,005h,03dh,0e8h,010h,03fh,0ffh	; d112  @.4..S..N`.I..>..=..?.
	defb 0e8h,002h,03fh,000h,006h,038h,0c8h,005h,03eh,0ffh	; d128  ..?..8..>.
	defb 000h,006h,039h,0ffh	; d132
	defb 000h,006h,03ah,0ffh	; d136
	defb 000h,006h,03bh,0ffh	; d13a
	defb 0e8h,002h,040h,0c8h,005h,038h,000h,006h,03dh,0ffh	; d13e  ..@..8..=.
	defb 000h,006h,03ch,0c8h,005h,03ch,0e8h,010h,040h,0ffh	; d148  ..<..<..@.
	defb 020h,003h,0f0h,040h,007h,0f2h,060h,007h,0f2h,080h,007h,0f2h,0a0h,007h,0f2h,0c0h,007h,0f2h,0e0h,003h,0f0h,008h,007h,0f2h,028h,007h,0f2h,088h,007h,0f2h,068h,007h,0f2h,048h,007h,0f2h,0a8h,003h,0f0h,000h,006h,038h,0c8h,005h,038h,0e8h,010h,040h,0ffh	; d152   ..@..`.................(.....h..H.......8..8..@.
	defb 020h,003h,0f1h,040h,007h,0f3h,060h,007h,0f3h,0a0h,007h,0f3h,080h,007h,0f3h,0c0h,007h,0f3h,0e0h,003h,0f1h,008h,007h,0f3h,048h,007h,0f3h,028h,007h,0f3h,068h,007h,0f3h,088h,007h,0f3h,0a8h,003h,0f1h,000h,006h,03bh,0c8h,005h,03bh,0e8h,010h,040h,0ffh	; d183   ..@..`.................H..(..h..........;..;..@.
	defb 000h,006h,03eh,0c8h,005h,03eh,0e8h,010h,03fh,0ffh	; d1b4  ..>..>..?.
	defb 000h,006h,038h,0c8h,005h,038h,0e8h,010h,03fh,0ffh	; d1be  ..8..8..?.
	defb 000h,006h,039h,0c8h,005h,039h,0e8h,010h,03fh,0ffh	; d1c8  ..9..9..?.
	defb 000h,006h,03ah,0c8h,005h,03ah,0e8h,010h,03fh,0ffh	; d1d2  ..:..:..?.
	defb 0a8h,038h,0e9h,000h,006h,03bh,0c8h,005h,03bh,0e8h,010h,040h,0ffh	; d1dc  .8...;..;..@.
	defb 000h,006h,03ch,0c8h,005h,03ch,0e8h,010h,03fh,0ffh	; d1e9  ..<..<..?.
	defb 028h,002h,06eh,008h,002h,06bh,0e0h,002h,068h,0c0h,002h,074h,0a0h,002h,071h,080h,006h,062h,0e8h,010h,03fh,0c8h,005h,038h,000h,006h,03ah,0ffh	; d1f3  (.n..k..h..t..q..b..?..8..:.
	defb 028h,002h,06fh,008h,002h,06ch,0e0h,002h,069h,0c0h,002h,075h,0a0h,002h,072h,080h,006h,063h,0e8h,010h,040h,0c8h,005h,039h,000h,006h,03dh,0ffh	; d20f  (.o..l..i..u..r..c..@..9..=.
	defb 028h,002h,070h,008h,002h,06dh,0e0h,002h,06ah,0c0h,002h,076h,0a0h,002h,073h,080h,006h,064h,0e8h,010h,040h,0c8h,005h,03ah,000h,006h,03eh,0ffh	; d22b  (.p..m..j..v..s..d..@..:..>.
	defb 0c8h,005h,03dh,000h,006h,038h,0e8h,010h,040h,0ffh	; d247  ..=..8..@.
	defb 000h,006h,039h,0c8h,005h,039h,0e8h,010h,03fh,0ffh	; d251  ..9..9..?.
	defb 000h,006h,03ah,0c8h,005h,03ah,0e8h,010h,03fh,0ffh	; d25b  ..:..:..?.
	defb 000h,006h,03bh,0c8h,005h,03bh,0e8h,010h,03fh,0ffh	; d265  ..;..;..?.
	defb 000h,006h,03ch,0c8h,005h,03ch,0e8h,010h,040h,0ffh	; d26f  ..<..<..@.
	defb 000h,006h,038h,0c8h,005h,038h,0e8h,010h,03fh,0ffh	; d279  ..8..8..?.
	defb 000h,006h,039h,0c8h,005h,03ch,0e8h,010h,040h,0ffh	; d283  ..9..<..@.
	defb 000h,006h,038h,0c8h,005h,038h,0e8h,010h,03fh,0ffh	; d28d  ..8..8..?.
	defb 000h,006h,039h,0c8h,005h,039h,0e8h,010h,040h,0ffh	; d297  ..9..9..@.
	defb 0a8h,005h,060h,088h,005h,05eh,048h,005h,05ah,068h,005h,05ch,028h,005h,058h,008h,005h,056h,0e0h,003h,054h,000h,006h,03ah,0c8h,005h,03ah,0e8h,010h,03fh,0ffh	; d2a1  ..`..^H.Zh.\(.X..V..T..:..:..?.
	defb 0a8h,007h,061h,088h,007h,05fh,068h,007h,05dh,048h,007h,05bh,028h,007h,059h,008h,007h,057h,0e0h,006h,055h,000h,006h,03ch,0c8h,005h,03bh,0e8h,010h,03fh,0ffh	; d2c0  ..a.._h.]H.[(.Y..W..U..<..;..?.
	defb 000h,006h,03ah,0c8h,005h,03ch,0e8h,010h,03fh,0ffh	; d2df  ..:..<..?.
	defb 000h,006h,03bh,0c8h,005h,03ah,0e8h,010h,03fh,0ffh	; d2e9  ..;..:..?.
	defb 0e0h,005h,035h,088h,007h,032h,068h,007h,02fh,048h,007h,02ch,028h,007h,029h,008h,007h,026h,0c0h,007h,032h,0a0h,007h,02fh,080h,007h,02ch,060h,007h,029h,040h,007h,026h,020h,003h,035h,0a8h,003h,035h,000h,006h,03ch,0c8h,005h,03bh,0e8h,010h,03fh,0ffh	; d2f3  ..5..2h./H.,(.)..&..2../..,`.)@.& .5..5..<..;..?.
	defb 0e0h,005h,036h,088h,007h,033h,068h,007h,030h,048h,007h,02dh,028h,007h,02ah,008h,007h,027h,0c0h,007h,033h,0a0h,007h,030h,080h,007h,02dh,060h,007h,02ah,040h,007h,027h,020h,003h,036h,0a8h,003h,036h,000h,006h,03ah,0c8h,005h,03dh,0e8h,010h,03fh,0ffh	; d324  ..6..3h.0H.-(.*..'..3..0..-`.*@.' .6..6..:..=..?.
	defb 0e0h,005h,037h,088h,007h,034h,068h,007h,031h,048h,007h,02eh,028h,007h,02bh,008h,007h,028h,0c0h,007h,034h,0a0h,007h,031h,080h,007h,02eh,060h,007h,02bh,040h,007h,028h,020h,003h,037h,0a8h,003h,037h,000h,006h,03bh,0c8h,005h,03eh,0e8h,010h,03fh,0ffh	; d355  ..7..4h.1H..(.+..(..4..1...`.+@.( .7..7..;..>..?.
	defb 000h,006h,03dh,0c8h,005h,038h,0e8h,010h,040h,0ffh	; d386  ..=..8..@.
	defb 000h,006h,03eh,0c8h,005h,039h,0e8h,010h,03fh,0ffh	; d390  ..>..9..?.
	defb 000h,006h,038h,0c8h,005h,03ah,0e8h,010h,040h,0ffh	; d39a  ..8..:..@.
	defb 000h,006h,039h,0c8h,005h,03bh,0e8h,010h,03fh,0ffh	; d3a4  ..9..;..?.
	defb 000h,006h,03ah,0c8h,005h,03ch,0e8h,010h,040h,0ffh	; d3ae  ..:..<..@.
	defb 008h,007h,0c1h,0e0h,004h,0c0h,0c0h,005h,0c7h,0a0h,007h,0c3h,080h,003h,0bfh,000h,006h,03bh,0c8h,005h,03ah,0e8h,010h,03fh,0ffh	; d3b8  .................;..:..?.
	defb 008h,001h,0c0h,0e0h,003h,0c4h,0c0h,002h,0c0h,0a0h,006h,0c4h,080h,004h,0c0h,060h,001h,0bdh,000h,006h,03ch,0c8h,005h,03dh,0e8h,010h,040h,0ffh	; d3d1  ...............`....<..=..@.
	defb 008h,005h,0c4h,0e0h,006h,0c5h,0c0h,007h,0c1h,0a0h,001h,0c5h,080h,005h,0c1h,060h,002h,0beh,000h,006h,038h,0c8h,005h,039h,0e8h,010h,03fh,0ffh	; d3ed  ...............`....8..9..?.
	defb 008h,003h,0c5h,0e0h,002h,0c0h,0c0h,004h,0c8h,0a0h,003h,0c6h,080h,006h,0c2h,000h,006h,03dh,0c8h,005h,038h,0e8h,010h,040h,0ffh	; d409  .................=..8..@.
	defb 000h,006h,03eh,0c8h,005h,039h,0e8h,010h,03fh,0ffh	; d422  ..>..9..?.
	defb 068h,006h,092h,088h,006h,094h,0a8h,006h,096h,000h,006h,038h,0c8h,005h,03ah,0e8h,010h,040h,0ffh	; d42c  h..........8..:..@.
	defb 0a8h,006h,097h,088h,006h,095h,068h,006h,093h,000h,006h,039h,0c8h,005h,03bh,0e8h,010h,03fh,0ffh	; d43f  ......h....9..;..?.
	defb 000h,006h,03ah,0c8h,005h,03ch,0e8h,010h,040h,0ffh	; d452  ..:..<..@.
	defb 0a8h,038h,0e9h,000h,006h,03bh,0c8h,005h,038h,0e8h,010h,03fh,0ffh	; d45c  .8...;..8..?.
	defb 088h,007h,032h,068h,007h,02fh,048h,007h,02ch,028h,007h,029h,008h,007h,026h,0e0h,005h,035h,0c0h,007h,032h,0a0h,007h,02fh,080h,007h,02ch,060h,007h,029h,040h,007h,026h,020h,003h,035h,0a8h,003h,035h,000h,006h,03ch,0c8h,005h,039h,0e8h,010h,040h,0ffh	; d469  ..2h./H.,(.)..&..5..2../..,`.)@.& .5..5..<..9..@.
	defb 088h,007h,033h,068h,007h,030h,048h,007h,02dh,028h,007h,02ah,008h,007h,027h,0e0h,005h,036h,0c0h,007h,033h,0a0h,007h,030h,080h,007h,02dh,060h,007h,02ah,040h,007h,027h,020h,003h,036h,0a8h,003h,036h,000h,006h,038h,0c8h,005h,03ah,0e8h,010h,040h,0ffh	; d49a  ..3h.0H.-(.*..'..6..3..0..-`.*@.' .6..6..8..:..@.
	defb 088h,007h,034h,068h,007h,031h,048h,007h,02eh,028h,007h,02bh,008h,007h,028h,0e0h,005h,037h,0c0h,007h,034h,0a0h,007h,031h,080h,007h,02eh,060h,007h,02bh,040h,007h,028h,020h,003h,037h,0a8h,003h,037h,000h,006h,039h,0c8h,005h,03bh,0e8h,010h,03fh,0ffh	; d4cb  ..4h.1H..(.+..(..7..4..1...`.+@.( .7..7..9..;..?.
	defb 000h,006h,03ah,0c8h,005h,03dh,0e8h,010h,040h,0ffh	; d4fc  ..:..=..@.
	defb 000h,006h,03bh,0c8h,005h,03eh,0e8h,010h,03fh,0ffh	; d506  ..;..>..?.
	defb 028h,002h,06eh,008h,002h,06bh,0e0h,002h,068h,0c0h,002h,074h,0a0h,002h,071h,080h,006h,062h,000h,006h,03ch,0c8h,005h,038h,0e8h,010h,03fh,0ffh	; d510  (.n..k..h..t..q..b..<..8..?.
	defb 028h,002h,06fh,008h,002h,06ch,0e0h,002h,069h,0c0h,002h,075h,0a0h,002h,072h,080h,006h,063h,000h,006h,038h,0c8h,005h,03bh,0e8h,010h,040h,0ffh	; d52c  (.o..l..i..u..r..c..8..;..@.
	defb 028h,002h,070h,008h,002h,06dh,0e0h,002h,06ah,0c0h,002h,076h,0a0h,002h,073h,080h,006h,064h,000h,006h,03dh,0c8h,005h,03bh,0e8h,010h,03fh,0ffh	; d548  (.p..m..j..v..s..d..=..;..?.
	defb 000h,006h,039h,0c8h,005h,03ch,0e8h,010h,03fh,0ffh	; d564  ..9..<..?.
	defb 0c8h,005h,038h,000h,006h,038h,0e8h,010h,03fh,0ffh	; d56e  ..8..8..?.
	defb 0c8h,005h,039h,000h,006h,03bh,0e8h,010h,040h,0ffh	; d578  ..9..;..@.
	defb 0c8h,005h,03ah,000h,006h,039h,0e8h,010h,040h,0ffh	; d582  ..:..9..@.
	defb 0c8h,005h,03bh,000h,006h,038h,0e8h,010h,03fh,0ffh	; d58c  ..;..8..?.
	defb 0c8h,005h,03ch,000h,006h,039h,0e8h,010h,03fh,0ffh	; d596  ..<..9..?.
	defb 0c8h,005h,038h,000h,006h,03ah,0e8h,010h,040h,0ffh	; d5a0  ..8..:..@.
	defb 0c8h,005h,03dh,000h,006h,03bh,0e8h,010h,03fh,0ffh	; d5aa  ..=..;..?.
	defb 0c8h,005h,03eh,000h,006h,03ch,0e8h,010h,03fh,0ffh	; d5b4  ..>..<..?.
	defb 0c8h,005h,03ah,000h,006h,038h,0e8h,010h,040h,0ffh	; d5be  ..:..8..@.
	defb 0c8h,005h,03bh,000h,006h,03bh,0e8h,010h,040h,0ffh	; d5c8  ..;..;..@.
	defb 0c8h,005h,03dh,000h,006h,03dh,0e8h,010h,03fh,0ffh	; d5d2  ..=..=..?.
	defb 0c8h,005h,03eh,000h,006h,03eh,0e8h,010h,040h,0ffh	; d5dc  ..>..>..@.
	defb 0c8h,005h,038h,000h,006h,038h,0e8h,010h,040h,0ffh	; d5e6  ..8..8..@.
	defb 0c8h,005h,039h,000h,006h,039h,0e8h,010h,03fh,0ffh	; d5f0  ..9..9..?.
	defb 0c8h,005h,03ah,000h,003h,035h,0c0h,003h,035h,0a8h,003h,035h,0a0h,007h,032h,080h,007h,02fh,0e0h,007h,026h,008h,007h,029h,028h,007h,02ch,048h,007h,02ch,068h,007h,02fh,088h,007h,032h,060h,007h,02ch,040h,007h,029h,020h,007h,026h,0e8h,010h,03fh,0ffh	; d5fa  ..:..5..5..5..2../..&..)(.,H.,h./..2`.,@.) .&..?.
	defb 0c8h,005h,03bh,000h,003h,036h,0c0h,003h,036h,0a8h,003h,036h,0a0h,007h,033h,080h,007h,030h,0e0h,007h,027h,008h,007h,02ah,028h,007h,02dh,048h,007h,02dh,068h,007h,030h,088h,007h,033h,060h,007h,02dh,040h,007h,02ah,020h,007h,027h,0e8h,010h,040h,0ffh	; d62b  ..;..6..6..6..3..0..'..*(.-H.-h.0..3`.-@.* .'..@.
	defb 0c8h,005h,03ch,000h,003h,037h,0c0h,003h,037h,0a8h,003h,037h,008h,047h,02bh,0a0h,007h,034h,080h,007h,031h,0e0h,047h,028h,028h,007h,02eh,048h,007h,02eh,068h,007h,031h,088h,007h,034h,060h,007h,02eh,040h,007h,02bh,020h,007h,028h,0e8h,010h,03fh,0ffh	; d65c  ..<..7..7..7.G+..4..1.G((..H..h.1..4`..@.+ .(..?.
	defb 0c8h,005h,03ah,000h,006h,038h,0e8h,010h,040h,0ffh	; d68d  ..:..8..@.
	defb 0c8h,005h,03dh,000h,006h,039h,0e8h,010h,03fh,0ffh	; d697  ..=..9..?.
	defb 0c8h,005h,03eh,000h,006h,03ah,0e8h,010h,040h,0ffh	; d6a1  ..>..:..@.
	defb 0c8h,005h,038h,000h,006h,03bh,0e8h,010h,03fh,0ffh	; d6ab  ..8..;..?.
	defb 0c8h,005h,039h,000h,006h,03dh,0e8h,010h,03fh,0ffh	; d6b5  ..9..=..?.
	defb 0c8h,005h,03ah,000h,006h,03eh,0e8h,010h,040h,0ffh	; d6bf  ..:..>..@.
	defb 0a8h,038h,0e9h,0c8h,005h,03bh,000h,006h,038h,0e8h,010h,03fh,0ffh	; d6c9  .8...;..8..?.
	defb 0c8h,005h,03dh,000h,006h,03bh,0e8h,010h,03fh,0ffh	; d6d6  ..=..;..?.
	defb 0c8h,005h,039h,000h,006h,039h,0e8h,010h,03fh,0ffh	; d6e0  ..9..9..?.
	defb 0c8h,005h,03ah,000h,006h,038h,0e8h,010h,040h,0ffh	; d6ea  ..:..8..@.
	defb 0c8h,005h,03bh,000h,006h,039h,0e8h,010h,040h,0ffh	; d6f4  ..;..9..@.
	defb 0c8h,005h,03ch,000h,006h,03ah,0e8h,010h,040h,0ffh	; d6fe  ..<..:..@.
	defb 0c8h,005h,038h,000h,006h,03bh,0e8h,010h,03fh,0ffh	; d708  ..8..;..?.
	defb 0c8h,005h,03bh,000h,006h,03bh,0e8h,010h,040h,0ffh	; d712  ..;..;..@.
	defb 0c8h,005h,039h,000h,006h,03ch,0e8h,010h,03fh,0ffh	; d71c  ..9..<..?.
	defb 0c0h,005h,0a7h,0a0h,005h,0a3h,000h,006h,038h,0c8h,005h,038h,0e8h,010h,040h,0ffh	; d726  ........8..8..@.
	defb 008h,005h,0adh,0e0h,002h,0abh,0c0h,007h,0a8h,0a0h,005h,0a4h,000h,006h,039h,0c8h,005h,039h,0e8h,010h,03fh,0ffh	; d736  ..............9..9..?.
	defb 008h,007h,0aeh,0e0h,007h,0ach,0c0h,002h,0a9h,0a0h,005h,0a5h,000h,006h,038h,0c8h,005h,03ah,0e8h,010h,03fh,0ffh	; d74c  ..............8..:..?.
	defb 0c0h,005h,0aah,0a0h,005h,0a6h,000h,006h,03bh,0c8h,005h,03bh,0e8h,010h,040h,0ffh	; d762  ........;..;..@.
	defb 000h,006h,03bh,0c8h,005h,03ch,0e8h,010h,03fh,0ffh	; d772  ..;..<..?.
	defb 000h,006h,03ch,0c8h,005h,03ah,0e8h,010h,03fh,0ffh	; d77c  ..<..:..?.
	defb 000h,006h,03ah,0c8h,005h,03bh,0e8h,010h,040h,0ffh	; d786  ..:..;..@.
	defb 000h,006h,03dh,0c8h,005h,03dh,0e8h,010h,040h,0ffh	; d790  ..=..=..@.
	defb 0a8h,004h,096h,088h,004h,094h,068h,004h,092h,000h,006h,03eh,0c8h,005h,03eh,0e8h,010h,03fh,0ffh	; d79a  ......h....>..>..?.
	defb 040h,082h,032h,0a8h,004h,097h,088h,004h,095h,068h,004h,093h,0a0h,006h,04fh,080h,006h,04ah,060h,007h,047h,000h,006h,038h,0c8h,005h,038h,0e8h,010h,040h,0ffh	; d7ad  @.2......h....O..J`.G..8..8..@.
	defb 0a0h,006h,050h,080h,006h,04bh,020h,003h,041h,000h,006h,039h,0c8h,005h,039h,0e8h,010h,03fh,0ffh	; d7cc  ..P..K .A..9..9..?.
	defb 0a0h,006h,051h,080h,006h,04ch,060h,005h,048h,040h,005h,045h,020h,003h,042h,000h,006h,03ah,0c8h,005h,03ah,0e8h,010h,03fh,0ffh	; d7df  ..Q..L`.H@.E .B..:..:..?.
	defb 0a0h,006h,052h,080h,006h,04dh,020h,003h,043h,000h,006h,03bh,0c8h,005h,03bh,0e8h,010h,03fh,0ffh	; d7f8  ..R..M .C..;..;..?.
	defb 040h,082h,035h,0a0h,006h,053h,080h,006h,04eh,060h,007h,049h,000h,006h,03ch,0c8h,005h,03ch,0e8h,010h,040h,0ffh	; d80b  @.5..S..N`.I..<..<..@.
	defb 000h,006h,038h,0c8h,005h,038h,0e8h,010h,040h,0ffh	; d821  ..8..8..@.
	defb 000h,006h,03dh,0c8h,005h,03bh,0e8h,010h,03fh,0ffh	; d82b  ..=..;..?.
	defb 000h,006h,03eh,0c8h,005h,03eh,0e8h,010h,040h,0ffh	; d835  ..>..>..@.
	defb 000h,006h,038h,0c8h,005h,038h,0e8h,010h,03fh,0ffh	; d83f  ..8..8..?.
	defb 0c8h,005h,03bh,000h,006h,039h,0e8h,010h,03fh,0ffh	; d849  ..;..9..?.
	defb 0e8h,002h,03fh,0c8h,005h,039h,000h,006h,03ah,0ffh	; d853  ..?..9..:.
	defb 000h,006h,03bh,0ffh	; d85d
	defb 0e0h,004h,0b7h,0c0h,004h,0b5h,0a0h,082h,02eh,000h,006h,03ch,0ffh	; d861  ...........<.
	defb 0e0h,004h,0b8h,0c0h,004h,0b6h,0a0h,086h,030h,000h,006h,038h,0ffh	; d86e  ........0..8.
	defb 0e8h,002h,040h,0c8h,005h,038h,0a8h,006h,0a0h,088h,006h,09bh,000h,006h,03dh,0ffh	; d87b  ..@..8........=.
	defb 088h,006h,09ch,0a8h,006h,0a1h,000h,006h,03eh,0c8h,005h,03eh,0e8h,010h,03fh,0ffh	; d88b  ........>..>..?.
	defb 068h,038h,0e9h,0a8h,006h,0a1h,088h,006h,09dh,000h,006h,038h,0c8h,005h,038h,0e8h,010h,040h,0ffh	; d89b  h8.........8..8..@.
	defb 0a8h,006h,0a1h,088h,006h,09dh,000h,006h,039h,0c8h,005h,039h,0e8h,010h,040h,0ffh	; d8ae  ........9..9..@.
	defb 0a8h,006h,0a1h,088h,006h,09eh,000h,006h,03ah,0c8h,005h,03ah,0e8h,010h,040h,0ffh	; d8be  ........:..:..@.
	defb 088h,006h,09fh,0a8h,006h,0a2h,000h,006h,03bh,0c8h,005h,03dh,0e8h,010h,03fh,0ffh	; d8ce  ........;..=..?.
	defb 088h,007h,032h,068h,007h,02fh,048h,007h,02ch,028h,007h,029h,008h,007h,026h,0c0h,007h,032h,0a0h,007h,02fh,080h,007h,02ch,060h,007h,029h,040h,007h,026h,0e0h,003h,035h,020h,003h,035h,0a8h,003h,035h,000h,006h,03ch,0c8h,005h,03ch,0e8h,010h,040h,0ffh	; d8de  ..2h./H.,(.)..&..2../..,`.)@.&..5 .5..5..<..<..@.
	defb 088h,007h,033h,068h,007h,030h,048h,007h,02dh,028h,007h,02ah,008h,007h,027h,0c0h,007h,033h,0a0h,007h,030h,080h,007h,02dh,060h,007h,02ah,040h,007h,027h,0e0h,003h,036h,020h,003h,036h,0a8h,003h,036h,000h,006h,038h,0c8h,005h,038h,0e8h,010h,040h,0ffh	; d90f  ..3h.0H.-(.*..'..3..0..-`.*@.'..6 .6..6..8..8..@.
	defb 088h,007h,034h,068h,007h,031h,048h,007h,02eh,028h,007h,02bh,008h,007h,028h,0c0h,007h,034h,0a0h,007h,031h,080h,007h,02eh,060h,007h,02bh,040h,007h,028h,0e0h,003h,037h,020h,003h,037h,0a8h,003h,037h,000h,006h,039h,0c8h,005h,039h,0e8h,010h,040h,0ffh	; d940  ..4h.1H..(.+..(..4..1...`.+@.(..7 .7..7..9..9..@.

; ----------------------------------------------------------------------
; DATOS mapa_sala_8: Tercera planta, sala 8: el mago. Columnas 0x240-0x2FF,
;   una por linea
;   0xd971..0xe43c  (2763 bytes)
DATA_mapa_sala_8:
	defb 000h,001h,038h,068h,007h,02fh,048h,007h,02ch,028h,007h,029h,008h,007h,026h,0e0h,003h,035h,0c0h,007h,032h,080h,007h,02ch,0a0h,007h,02fh,060h,007h,029h,040h,007h,026h,020h,003h,035h,088h,007h,032h,0a8h,003h,035h,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; d971  ..8h./H.,(.)..&..5..2..,../`.)@.& .5..2..5..8..?.
	defb 000h,001h,039h,068h,007h,030h,048h,007h,02dh,028h,007h,02ah,008h,007h,027h,0e0h,003h,036h,0c0h,007h,033h,0a0h,007h,030h,080h,007h,02dh,060h,007h,02ah,040h,007h,027h,020h,003h,036h,088h,007h,033h,0a8h,003h,036h,0c8h,006h,039h,0e8h,010h,040h,0ffh	; d9a2  ..9h.0H.-(.*..'..6..3..0..-`.*@.' .6..3..6..9..@.
	defb 000h,001h,03ah,068h,007h,031h,048h,007h,02eh,028h,007h,02bh,008h,007h,028h,0e0h,003h,037h,0c0h,007h,034h,0a0h,007h,031h,080h,007h,02eh,060h,007h,02bh,040h,007h,028h,020h,003h,037h,088h,007h,034h,0a8h,003h,037h,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; d9d3  ..:h.1H..(.+..(..7..4..1...`.+@.( .7..4..7..:..@.
	defb 000h,001h,03bh,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; da04  ..;..;..?.
	defb 000h,001h,03ch,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; da0e  ..<..<..?.
	defb 000h,001h,03ah,0c8h,006h,038h,0e8h,010h,040h,0ffh	; da18  ..:..8..@.
	defb 0a8h,004h,096h,088h,004h,094h,068h,004h,092h,000h,001h,03bh,0c8h,006h,039h,0e8h,010h,040h,0ffh	; da22  ......h....;..9..@.
	defb 0a8h,004h,097h,088h,004h,095h,068h,004h,093h,000h,001h,03dh,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; da35  ......h....=..:..?.
	defb 000h,001h,03eh,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; da48  ..>..;..@.
	defb 000h,001h,038h,0c8h,006h,03dh,0e8h,010h,03fh,0ffh	; da52  ..8..=..?.
	defb 0c0h,005h,0a7h,0a0h,005h,0a3h,000h,001h,039h,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; da5c  ........9..>..?.
	defb 008h,005h,0adh,0e0h,002h,0abh,0c0h,007h,0a8h,0a0h,005h,0a4h,000h,001h,03ah,0c8h,006h,038h,0e8h,010h,040h,0ffh	; da6c  ..............:..8..@.
	defb 008h,005h,0aeh,0e0h,007h,0ach,0c0h,002h,0a9h,0a0h,005h,0a5h,000h,001h,039h,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; da82  ..............9..9..?.
	defb 0c0h,005h,0aah,0a0h,005h,0a6h,000h,001h,03ah,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; da98  ........:..:..@.
	defb 000h,001h,03bh,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; daa8  ..;..;..?.
	defb 000h,001h,03ch,0c8h,006h,03ch,0e8h,010h,040h,0ffh	; dab2  ..<..<..@.
	defb 000h,001h,03ah,0c8h,006h,038h,0e8h,010h,040h,0ffh	; dabc  ..:..8..@.
	defb 000h,001h,03dh,0c8h,006h,03dh,0e8h,010h,03fh,0ffh	; dac6  ..=..=..?.
	defb 000h,001h,039h,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; dad0  ..9..>..?.
	defb 000h,001h,038h,0c8h,006h,038h,0e8h,010h,040h,0ffh	; dada  ..8..8..@.
	defb 000h,001h,039h,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; dae4  ..9..9..?.
	defb 088h,005h,05eh,068h,005h,05ch,048h,005h,05ah,028h,005h,058h,008h,005h,056h,0e0h,004h,054h,0a8h,005h,060h,000h,001h,03ah,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; daee  ..^h.\H.Z(.X..V..T..`..:..:..@.
	defb 0a8h,007h,061h,088h,007h,05fh,068h,007h,05dh,048h,007h,05bh,008h,007h,057h,028h,007h,059h,0e0h,007h,055h,000h,001h,03dh,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; db0d  ..a.._h.]H.[..W(.Y..U..=..;..@.
	defb 000h,001h,03bh,0c8h,006h,03dh,0e8h,010h,03fh,0ffh	; db2c  ..;..=..?.
	defb 000h,001h,03eh,0c8h,006h,039h,0e8h,010h,040h,0ffh	; db36  ..>..9..@.
	defb 000h,001h,038h,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; db40  ..8..8..?.
	defb 000h,001h,03bh,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; db4a  ..;..;..@.
	defb 000h,001h,03ch,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; db54  ..<..<..?.
	defb 000h,001h,038h,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; db5e  ..8..8..?.
	defb 000h,001h,039h,0c8h,006h,039h,0e8h,010h,040h,0ffh	; db68  ..9..9..@.
	defb 000h,001h,03ah,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; db72  ..:..8..?.
	defb 000h,001h,03ch,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; db7c  ..<..<..?.
	defb 000h,001h,038h,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; db86  ..8..8..?.
	defb 000h,001h,039h,0c8h,006h,039h,0e8h,010h,040h,0ffh	; db90  ..9..9..@.
	defb 000h,001h,038h,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; db9a  ..8..:..?.
	defb 0a8h,038h,0e9h,000h,001h,039h,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; dba4  .8...9..;..@.
	defb 0e0h,005h,08ah,0c0h,005h,088h,0a0h,005h,086h,000h,001h,03ah,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; dbb1  ...........:..<..?.
	defb 0e0h,005h,08bh,0c0h,005h,089h,0a0h,005h,087h,000h,001h,03bh,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; dbc4  ...........;..8..?.
	defb 000h,001h,03ch,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; dbd7  ..<..;..@.
	defb 000h,001h,038h,0c8h,006h,03dh,0e8h,010h,03fh,0ffh	; dbe1  ..8..=..?.
	defb 000h,001h,03bh,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; dbeb  ..;..>..?.
	defb 000h,001h,03dh,0c8h,006h,038h,0e8h,010h,040h,0ffh	; dbf5  ..=..8..@.
	defb 000h,001h,03ch,0c8h,006h,039h,0e8h,010h,040h,0ffh	; dbff  ..<..9..@.
	defb 000h,001h,038h,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; dc09  ..8..:..?.
	defb 000h,001h,03dh,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; dc13  ..=..;..?.
	defb 080h,007h,0f8h,040h,007h,0f6h,060h,007h,0f8h,0a0h,007h,0f8h,0c0h,007h,0fah,020h,005h,0f4h,0e0h,005h,0f4h,008h,007h,0f6h,028h,007h,0f8h,048h,007h,0f8h,068h,007h,0f8h,088h,007h,0fah,0a8h,005h,0fch,000h,001h,03eh,0c8h,006h,03ch,0e8h,010h,040h,0ffh	; dc1d  ...@..`........ ........(..H..h..........>..<..@.
	defb 0c0h,007h,0fbh,0a0h,007h,0f9h,080h,007h,0f9h,060h,007h,0f9h,040h,007h,0f7h,020h,005h,0f5h,0e0h,005h,0f5h,008h,007h,0f7h,028h,007h,0f9h,048h,007h,0f9h,068h,007h,0f9h,088h,007h,0fbh,0a8h,005h,0fdh,000h,001h,038h,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; dc4e  .........`..@.. ........(..H..h..........8..8..?.
	defb 000h,001h,039h,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; dc7f  ..9..=..@.
	defb 000h,001h,03ah,0c8h,006h,03eh,0e8h,010h,040h,0ffh	; dc89  ..:..>..@.
	defb 000h,001h,03bh,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; dc93  ..;..8..?.
	defb 000h,001h,03ch,0c8h,006h,039h,0e8h,010h,040h,0ffh	; dc9d  ..<..9..@.
	defb 000h,001h,038h,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; dca7  ..8..:..?.
	defb 000h,001h,039h,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; dcb1  ..9..=..@.
	defb 000h,001h,03ah,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; dcbb  ..:..>..?.
	defb 000h,001h,03bh,0c8h,006h,038h,0e8h,010h,040h,0ffh	; dcc5  ..;..8..@.
	defb 000h,001h,03dh,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; dccf  ..=..;..?.
	defb 0a0h,082h,02eh,0c0h,004h,0b5h,0e0h,004h,0b7h,000h,001h,03eh,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; dcd9  ...........>..<..?.
	defb 0a0h,086h,030h,0e0h,004h,0b8h,0c0h,004h,0b6h,000h,001h,038h,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; dcec  ..0........8..8..?.
	defb 000h,001h,039h,0c8h,006h,039h,0e8h,010h,040h,0ffh	; dcff  ..9..9..@.
	defb 000h,001h,03ah,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; dd09  ..:..:..?.
	defb 000h,001h,03bh,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; dd13  ..;..=..@.
	defb 000h,001h,03ch,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; dd1d  ..<..;..?.
	defb 000h,001h,038h,0c8h,006h,03ch,0e8h,010h,040h,0ffh	; dd27  ..8..<..@.
	defb 000h,001h,039h,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; dd31  ..9..8..?.
	defb 088h,005h,09bh,0a8h,005h,0a0h,000h,001h,038h,0e8h,010h,03fh,0c8h,006h,039h,0ffh	; dd3b  ........8..?..9.
	defb 0a8h,007h,0a1h,088h,005h,09ch,000h,001h,039h,0c8h,006h,038h,0e8h,010h,040h,0ffh	; dd4b  ........9..8..@.
	defb 0a8h,007h,0a1h,088h,005h,09dh,000h,001h,03ah,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; dd5b  ........:..9..?.
	defb 0a8h,007h,0a1h,088h,005h,09eh,000h,001h,03bh,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; dd6b  ........;..:..?.
	defb 0a8h,005h,0a2h,0c8h,006h,03bh,088h,005h,09fh,000h,001h,03ch,0e8h,010h,040h,0ffh	; dd7b  .....;.....<..@.
	defb 000h,001h,03ah,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; dd8b  ..:..<..?.
	defb 000h,001h,03dh,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; dd95  ..=..:..?.
	defb 000h,001h,03bh,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; dd9f  ..;..;..@.
	defb 000h,001h,03eh,0c8h,006h,03dh,0e8h,010h,03fh,0ffh	; dda9  ..>..=..?.
	defb 000h,001h,038h,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; ddb3  ..8..>..?.
	defb 000h,001h,039h,0c8h,006h,038h,0e8h,010h,040h,0ffh	; ddbd  ..9..8..@.
	defb 008h,002h,06eh,0e0h,002h,06bh,0c0h,002h,068h,0a0h,002h,065h,080h,006h,062h,000h,001h,03ah,0c8h,006h,039h,0e8h,010h,040h,0ffh	; ddc7  ..n..k..h..e..b..:..9..@.
	defb 008h,002h,06fh,0e0h,002h,06ch,0c0h,002h,069h,0a0h,002h,066h,080h,006h,063h,000h,001h,03bh,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; dde0  ..o..l..i..f..c..;..:..?.
	defb 008h,002h,070h,0e0h,002h,06dh,0c0h,002h,06ah,0a0h,002h,067h,080h,006h,064h,000h,001h,03ch,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; ddf9  ..p..m..j..g..d..<..;..@.
	defb 000h,001h,038h,0c8h,006h,03eh,0e8h,010h,040h,0ffh	; de12  ..8..>..@.
	defb 000h,001h,039h,0c8h,006h,038h,0e8h,010h,040h,0ffh	; de1c  ..9..8..@.
	defb 000h,001h,03ah,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; de26  ..:..=..@.
	defb 000h,001h,03bh,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; de30  ..;..;..?.
	defb 000h,001h,03ch,0c8h,006h,039h,0e8h,010h,040h,0ffh	; de3a  ..<..9..@.
	defb 000h,001h,03ah,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; de44  ..:..:..?.
	defb 000h,001h,03dh,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; de4e  ..=..>..?.
	defb 000h,001h,03eh,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; de58  ..>..:..?.
	defb 000h,001h,038h,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; de62  ..8..;..?.
	defb 0a8h,005h,083h,088h,006h,080h,068h,005h,07dh,048h,005h,07ah,000h,001h,039h,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; de6c  ......h.}H.z..9..<..?.
	defb 028h,038h,0e9h,0a8h,005h,084h,088h,006h,081h,068h,005h,07eh,048h,004h,07bh,000h,001h,03ah,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; de82  (8.......h.~H.{..:..:..?.
	defb 0a8h,004h,085h,088h,006h,082h,068h,004h,07fh,048h,004h,07ch,000h,001h,03bh,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; de9b  ......h..H.|..;..;..?.
	defb 000h,001h,03dh,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; deb1  ..=..=..@.
	defb 000h,001h,03eh,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; debb  ..>..>..?.
	defb 000h,001h,038h,0c8h,006h,038h,0e8h,010h,040h,0ffh	; dec5  ..8..8..@.
	defb 040h,082h,032h,0a0h,006h,04fh,080h,006h,04ah,060h,007h,047h,000h,001h,03dh,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; decf  @.2..O..J`.G..=..9..?.
	defb 0a0h,006h,050h,080h,006h,04bh,020h,003h,041h,000h,001h,039h,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; dee5  ..P..K .A..9..:..?.
	defb 0a0h,006h,051h,080h,006h,04ch,060h,005h,048h,040h,005h,045h,020h,003h,042h,000h,001h,038h,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; def8  ..Q..L`.H@.E .B..8..=..@.
	defb 0a0h,006h,052h,080h,006h,04dh,020h,003h,043h,000h,001h,039h,0c8h,006h,03eh,0e8h,010h,040h,0ffh	; df11  ..R..M .C..9..>..@.
	defb 040h,082h,034h,0a0h,006h,053h,080h,006h,04eh,060h,007h,049h,000h,001h,03ah,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; df24  @.4..S..N`.I..:..8..?.
	defb 000h,001h,03bh,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; df3a  ..;..9..?.
	defb 000h,001h,03ch,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; df44  ..<..:..@.
	defb 000h,001h,03ah,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; df4e  ..:..;..@.
	defb 000h,001h,03bh,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; df58  ..;..9..?.
	defb 000h,001h,03dh,0c8h,006h,038h,0e8h,010h,040h,0ffh	; df62  ..=..8..@.
	defb 0a8h,007h,096h,088h,007h,094h,068h,007h,092h,000h,001h,03eh,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; df6c  ......h....>..;..?.
	defb 0a8h,007h,097h,088h,007h,095h,068h,007h,093h,000h,001h,038h,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; df7f  ......h....8..=..@.
	defb 000h,001h,039h,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; df92  ..9..>..?.
	defb 000h,001h,03ah,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; df9c  ..:..8..?.
	defb 000h,001h,03bh,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; dfa6  ..;..9..?.
	defb 000h,001h,03ch,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; dfb0  ..<..:..?.
	defb 000h,001h,03ah,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; dfba  ..:..;..@.
	defb 000h,001h,03dh,0c8h,006h,03ch,0e8h,010h,040h,0ffh	; dfc4  ..=..<..@.
	defb 000h,001h,03eh,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; dfce  ..>..:..@.
	defb 000h,001h,038h,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; dfd8  ..8..=..@.
	defb 0e0h,007h,0c0h,0c0h,001h,0c7h,0a0h,004h,0c3h,080h,005h,0bfh,000h,001h,039h,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; dfe2  ..............9..>..?.
	defb 0e0h,004h,0c1h,0c0h,003h,0c4h,0a0h,006h,0c4h,080h,007h,0c0h,060h,002h,0bdh,000h,001h,03ah,0c8h,006h,038h,0e8h,010h,040h,0ffh	; dff8  ............`....:..8..@.
	defb 0e0h,001h,0c4h,0c0h,002h,0c4h,0a0h,005h,0c5h,080h,004h,0c1h,060h,006h,0beh,000h,001h,03bh,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; e011  ............`....;..9..?.
	defb 0e0h,004h,0c5h,0c0h,006h,0c8h,0a0h,007h,0c6h,080h,002h,0c2h,000h,001h,03ch,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; e02a  ..............<..:..?.
	defb 000h,001h,038h,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; e040  ..8..;..?.
	defb 000h,001h,039h,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; e04a  ..9..<..?.
	defb 000h,001h,03ah,0c8h,006h,038h,0e8h,010h,040h,0ffh	; e054  ..:..8..@.
	defb 000h,001h,03bh,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; e05e  ..;..=..@.
	defb 000h,001h,03ch,0e8h,010h,03fh,0c8h,006h,03eh,0ffh	; e068  ..<..?..>.
	defb 000h,001h,038h,0c8h,006h,038h,0e8h,010h,040h,0ffh	; e072  ..8..8..@.
	defb 000h,001h,03dh,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; e07c  ..=..9..?.
	defb 000h,001h,03eh,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; e086  ..>..:..@.
	defb 000h,001h,038h,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; e090  ..8..;..?.
	defb 000h,001h,03bh,0c8h,006h,03ch,0e8h,010h,040h,0ffh	; e09a  ..;..<..@.
	defb 0a0h,082h,02eh,0e0h,004h,0b7h,0c0h,004h,0b5h,000h,001h,03ch,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; e0a4  ...........<..8..?.
	defb 0a0h,086h,030h,0e0h,004h,0b8h,0c0h,004h,0b6h,000h,001h,038h,0e8h,010h,03fh,0c8h,006h,039h,0ffh	; e0b7  ..0........8..?..9.
	defb 000h,001h,039h,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; e0ca  ..9..8..?.
	defb 000h,001h,038h,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; e0d4  ..8..9..?.
	defb 0a8h,005h,0a0h,088h,005h,09bh,000h,001h,03bh,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; e0de  ........;..:..@.
	defb 0a8h,007h,0a1h,088h,005h,09ch,000h,001h,03ch,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; e0ee  ........<..;..?.
	defb 068h,038h,0e9h,0a8h,007h,0a1h,088h,005h,09dh,000h,001h,03ah,0c8h,006h,03ch,0e8h,010h,040h,0ffh	; e0fe  h8.........:..<..@.
	defb 0a8h,007h,0a1h,088h,005h,09eh,000h,001h,03bh,0c8h,006h,038h,0e8h,010h,040h,0ffh	; e111  ........;..8..@.
	defb 0a8h,005h,0a2h,088h,005h,09fh,000h,001h,03dh,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; e121  ........=..>..?.
	defb 000h,001h,03eh,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; e131  ..>..:..@.
	defb 000h,001h,038h,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; e13b  ..8..9..?.
	defb 000h,001h,039h,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; e145  ..9..8..?.
	defb 000h,001h,03ah,0c8h,006h,03dh,0e8h,010h,03fh,0ffh	; e14f  ..:..=..?.
	defb 000h,001h,03bh,0c8h,006h,03ch,0e8h,010h,040h,0ffh	; e159  ..;..<..@.
	defb 000h,001h,03ch,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; e163  ..<..8..?.
	defb 0e8h,002h,040h,000h,001h,03ah,0c8h,006h,03ch,0ffh	; e16d  ..@..:..<.
	defb 000h,001h,03dh,0ffh	; e177
	defb 0c0h,005h,0a7h,0a0h,005h,0a3h,000h,001h,03eh,0ffh	; e17b  ........>.
	defb 008h,007h,0adh,0e0h,002h,0b1h,0c0h,007h,0afh,0a0h,005h,0a4h,000h,001h,038h,0ffh	; e185  ..............8.
	defb 0e8h,002h,03fh,008h,007h,0aeh,0e0h,007h,0b2h,0c0h,002h,0b0h,0a0h,005h,0a5h,000h,001h,039h,0c8h,006h,038h,0ffh	; e195  ..?..............9..8.
	defb 0c0h,005h,0aah,0a0h,005h,0a6h,000h,001h,03ah,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; e1ab  ........:..=..@.
	defb 000h,001h,03bh,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; e1bb  ..;..;..?.
	defb 000h,001h,03dh,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; e1c5  ..=..<..?.
	defb 000h,001h,039h,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; e1cf  ..9..8..?.
	defb 000h,001h,03ah,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; e1d9  ..:..;..@.
	defb 000h,001h,03bh,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; e1e3  ..;..=..@.
	defb 000h,001h,03ch,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; e1ed  ..<..>..?.
	defb 000h,001h,038h,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; e1f7  ..8..:..?.
	defb 0c0h,007h,0f2h,0a0h,007h,0f2h,080h,007h,0f2h,060h,007h,0f2h,040h,007h,0f2h,020h,005h,0f0h,0e0h,005h,0f0h,008h,007h,0f2h,028h,007h,0f2h,048h,007h,0f2h,068h,007h,0f2h,088h,007h,0f2h,0a8h,005h,0f0h,000h,001h,039h,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; e201  .........`..@.. ........(..H..h..........9..;..?.
	defb 040h,007h,0f3h,080h,007h,0f3h,060h,007h,0f3h,0a0h,007h,0f3h,0c0h,007h,0f3h,020h,005h,0f1h,068h,007h,0f3h,048h,007h,0f3h,028h,007h,0f3h,008h,007h,0f3h,0e0h,005h,0f1h,088h,007h,0f3h,0a8h,005h,0f1h,000h,001h,03ah,0c8h,006h,03ch,0e8h,010h,040h,0ffh	; e232  @.....`........ ..h..H..(................:..<..@.
	defb 000h,001h,03bh,0c8h,006h,038h,0e8h,010h,040h,0ffh	; e263  ..;..8..@.
	defb 000h,001h,03dh,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; e26d  ..=..9..?.
	defb 000h,001h,03eh,0c8h,006h,038h,0e8h,010h,040h,0ffh	; e277  ..>..8..@.
	defb 000h,001h,038h,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; e281  ..8..8..?.
	defb 000h,001h,039h,0c8h,006h,039h,0e8h,010h,040h,0ffh	; e28b  ..9..9..@.
	defb 000h,001h,03ah,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; e295  ..:..:..?.
	defb 000h,001h,03bh,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; e29f  ..;..;..@.
	defb 000h,001h,03ch,0c8h,006h,03dh,0e8h,010h,03fh,0ffh	; e2a9  ..<..=..?.
	defb 000h,001h,03ah,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; e2b3  ..:..>..?.
	defb 000h,001h,03bh,0c8h,006h,038h,0e8h,010h,040h,0ffh	; e2bd  ..;..8..@.
	defb 000h,001h,03dh,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; e2c7  ..=..>..?.
	defb 000h,001h,03eh,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; e2d1  ..>..:..@.
	defb 000h,001h,038h,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; e2db  ..8..;..@.
	defb 0e0h,005h,090h,0c0h,005h,08eh,0a0h,005h,08ch,000h,001h,039h,0c8h,006h,03ch,0e8h,010h,040h,0ffh	; e2e5  ...........9..<..@.
	defb 0e0h,005h,091h,0c0h,005h,08fh,0a0h,005h,08dh,000h,001h,03ah,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; e2f8  ...........:..:..?.
	defb 000h,001h,03bh,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; e30b  ..;..=..@.
	defb 000h,001h,03ch,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; e315  ..<..>..?.
	defb 000h,001h,03ah,0c8h,006h,038h,0e8h,010h,03fh,0ffh	; e31f  ..:..8..?.
	defb 000h,001h,03dh,0c8h,006h,039h,0e8h,010h,040h,0ffh	; e329  ..=..9..@.
	defb 000h,001h,03ch,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; e333  ..<..:..@.
	defb 0a8h,038h,0e9h,000h,001h,038h,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; e33d  .8...8..;..?.
	defb 000h,001h,03eh,0c8h,006h,03dh,0e8h,010h,040h,0ffh	; e34a  ..>..=..@.
	defb 000h,001h,03ah,0c8h,006h,03eh,0e8h,010h,03fh,0ffh	; e354  ..:..>..?.
	defb 000h,001h,03bh,0c8h,006h,038h,0e8h,010h,040h,0ffh	; e35e  ..;..8..@.
	defb 000h,001h,03ch,0c8h,006h,039h,0e8h,010h,03fh,0ffh	; e368  ..<..9..?.
	defb 000h,001h,03ah,0c8h,006h,03ah,0e8h,010h,040h,0ffh	; e372  ..:..:..@.
	defb 000h,001h,03bh,0c8h,006h,03bh,0e8h,010h,040h,0ffh	; e37c  ..;..;..@.
	defb 000h,001h,03dh,0c8h,006h,03ch,0e8h,010h,03fh,0ffh	; e386  ..=..<..?.
	defb 000h,001h,03eh,0c8h,006h,03ah,0e8h,010h,03fh,0ffh	; e390  ..>..:..?.
	defb 0c0h,007h,0feh,0e0h,087h,002h,000h,001h,038h,0c8h,006h,03bh,0e8h,010h,03fh,0ffh	; e39a  ........8..;..?.
	defb 028h,087h,008h,0c0h,087h,000h,0e0h,082h,004h,008h,086h,006h,048h,086h,00ah,068h,082h,00ch,000h,001h,039h,0c8h,006h,03dh,0e8h,010h,03fh,0ffh	; e3aa  (...........H..h....9..=..?.
	defb 000h,001h,038h,0e8h,010h,03fh,0c8h,006h,039h,0a8h,083h,024h,088h,083h,021h,028h,083h,016h,048h,083h,01ah,008h,087h,012h,0ffh	; e3c6  ..8..?..9..$..!(..H......
	defb 000h,001h,03bh,0e8h,010h,040h,0c8h,006h,038h,0a8h,083h,025h,088h,083h,022h,068h,083h,01eh,048h,083h,01bh,028h,087h,017h,0e0h,083h,00fh,008h,084h,013h,0ffh	; e3df  ..;..@..8..%.."h..H..(.........
	defb 000h,001h,03ch,0e8h,010h,03fh,0c8h,006h,03bh,0a8h,083h,026h,088h,083h,023h,068h,083h,01fh,048h,083h,01ch,028h,087h,018h,0e0h,083h,010h,008h,083h,014h,0ffh	; e3fe  ..<..?..;..&..#h..H..(.........
	defb 000h,001h,03ah,0e8h,010h,040h,0c8h,006h,03ch,0a8h,083h,027h,068h,083h,020h,048h,083h,01dh,0c0h,083h,00eh,0e0h,083h,011h,028h,087h,02ah,008h,087h,028h,0ffh	; e41d  ..:..@..<..'h. H........(.*..(.

; ----------------------------------------------------------------------
; DATOS fin_del_mapa: Relleno
;   0xe43c..0xe43e  (2 bytes)
DATA_fin_del_mapa:
	defb 0ffh,0ffh	; e43c

; ======================================================================
; CODIGO 0xe43e..0xe440  (2 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA MUSICA =====
; Tres voces por el gancho de interrupcion H.TIMI. Solo suena en el menu y en el final: durante la partida, 0xEB04 la
; desconecta. Cada nota son tres bytes: dos de periodo del PSG y la duracion, en pasos de dos interrupciones.
; ----------------------------------------------------------------------
musica:
	jr $+16		;e43e   ; por encima de las variables

; ----------------------------------------------------------------------
; DATOS punteros_de_voz: Por donde va cada voz
;   0xe440..0xe446  (6 bytes)
DATA_punteros_de_voz:
	defw 00000h	; e440
	defw 00000h	; e442
	defw 00000h	; e444

; ----------------------------------------------------------------------
; DATOS lo_que_falta: Lo que le queda a la nota de cada voz
;   0xe446..0xe449  (3 bytes)
DATA_lo_que_falta:
	defb 000h	; e446
	defb 000h	; e447
	defb 000h	; e448

; ----------------------------------------------------------------------
; DATOS volumenes: El volumen de cada voz
;   0xe449..0xe44c  (3 bytes)
DATA_volumenes:
	defb 000h	; e449
	defb 000h	; e44a
	defb 000h	; e44b

; ----------------------------------------------------------------------
; DATOS sube_o_baja: Hacia donde va el volumen: 0 sube, 1 baja
;   0xe44c..0xe44d  (1 bytes)
DATA_sube_o_baja:
	defb 000h	; e44c

; ----------------------------------------------------------------------
; DATOS divisor: Un paso cada dos interrupciones
;   0xe44d..0xe44e  (1 bytes)
DATA_divisor:
	defb 000h	; e44d

; ======================================================================
; CODIGO 0xe44e..0xe65d  (527 bytes)
; ======================================================================


empieza_musica:
	ld hl,0e65dh		;e44e   ; la primera voz
	ld (0e440h),hl		;e451
	ld hl,0e809h		;e454   ; la segunda
	ld (0e442h),hl		;e457
	ld hl,0e937h		;e45a   ; la tercera
	ld (0e444h),hl		;e45d
	ld a,001h		;e460   ; que lean su nota ya
	ld (0e446h),a		;e462   ; a la primera voz
	ld (0e447h),a		;e465   ; a la segunda
	ld (0e448h),a		;e468   ; a la tercera
	call 00090h		;e46b   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | el PSG, a cero
	ld hl,paso_de_musica		;e46e   ; la rutina de cada interrupcion
	ld a,l			;e471
	ld (0fda0h),a		;e472   ; en el gancho H.TIMI
	ld a,h			;e475
	ld (0fda1h),a		;e476
	ld a,0c3h		;e479   ; el codigo de jp
	ld (0fd9fh),a		;e47b
	ret			;e47e
mira_volumen:		; Una tecla sube y baja el volumen de la musica
	nop			;e47f   ; aqui falta la fila: 00 04 es lo que queda de un ld a,4 (3E 04) si el 3E se pone a cero. Asi es un nop y un inc b
	inc b			;e480
	call 00141h		;e481   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | lee la fila de A, que al llegar vale 2 (0xE4CB)
	bit 2,a		;e484   ; el bit 2: en la fila 2, la coma del teclado internacional; en la fila 4 seria la M
	jr nz,volumen_visto		;e486   ; no esta pulsada
	ld a,(0e44ch)		;e488
	dec a			;e48b   ; hacia donde va
	jr z,baja_volumen		;e48c
	ld a,(0e449h)		;e48e
	inc a			;e491   ; uno mas
	cp 010h		;e492   ; 15 es el tope
	jr z,ahora_baja		;e494
	ld (0e449h),a		;e496   ; las tres voces a la vez
	ld (0e44ah),a		;e499
	ld (0e44bh),a		;e49c
	jr volumen_visto		;e49f
ahora_baja:
	ld a,001h		;e4a1
	ld (0e44ch),a		;e4a3
	jr volumen_visto		;e4a6
baja_volumen:
	ld a,(0e449h)		;e4a8
	dec a			;e4ab
	jr z,ahora_sube		;e4ac
	ld (0e449h),a		;e4ae   ; las tres voces a la vez
	ld (0e44ah),a		;e4b1
	ld (0e44bh),a		;e4b4
	jr volumen_visto		;e4b7
ahora_sube:
	ld a,000h		;e4b9
	ld (0e44ch),a		;e4bb
volumen_visto:
	ret			;e4be
paso_de_musica:		; El gancho: 50 o 60 veces por segundo
	push af			;e4bf
	ld a,(0e44dh)		;e4c0
	dec a			;e4c3   ; la cuenta de dos
	ld (0e44dh),a		;e4c4   ; una interrupcion si y otra no
	jr z,toca		;e4c7
	pop af			;e4c9
	ret			;e4ca
toca:
	ld a,002h		;e4cb   ; otras dos
	ld (0e44dh),a		;e4cd
	call mira_volumen		;e4d0   ; la tecla del volumen
	ld a,(0e446h)		;e4d3   ; la primera voz
	dec a			;e4d6
	ld (0e446h),a		;e4d7   ; un paso menos
	or a			;e4da
	jr nz,voz_2		;e4db   ; la nota sigue
	ld a,007h		;e4dd   ; cierra el tono mientras cambia
	call 00096h		;e4df   ; BIOS RDPSG - Reads value from PSG-register
	or 001h		;e4e2
	ld e,a			;e4e4
	ld a,007h		;e4e5
	call 00093h		;e4e7   ; BIOS WRTPSG - Writes data to PSG-register
	ld ix,(0e440h)		;e4ea   ; la nota
	ld e,(ix+000h)		;e4ee   ; la mitad baja del periodo
	ld a,000h		;e4f1
	call 00093h		;e4f3   ; BIOS WRTPSG - Writes data to PSG-register | registro 0
	ld a,(ix+001h)		;e4f6   ; la mitad alta
	cp 0ffh		;e4f9   ; 0xFF: fin de la cancion
	jr nz,voz_1		;e4fb
	call empieza_musica		;e4fd   ; vuelve a empezar, las tres voces a la vez
	pop af			;e500
	ret			;e501
voz_1:
	ld e,a			;e502
	ld a,001h		;e503
	call 00093h		;e505   ; BIOS WRTPSG - Writes data to PSG-register | registro 1
	ld a,(ix+002h)		;e508   ; la duracion
	ld (0e446h),a		;e50b
	ld a,(0e449h)		;e50e   ; el volumen
	ld e,a			;e511
	ld a,008h		;e512
	call 00093h		;e514   ; BIOS WRTPSG - Writes data to PSG-register | registro 8
	ld a,007h		;e517   ; abre el tono
	call 00096h		;e519   ; BIOS RDPSG - Reads value from PSG-register
	and 0feh		;e51c
	ld e,a			;e51e
	ld a,007h		;e51f
	call 00093h		;e521   ; BIOS WRTPSG - Writes data to PSG-register
	inc ix		;e524   ; la nota siguiente
	inc ix		;e526
	inc ix		;e528
	ld (0e440h),ix		;e52a
voz_2:		; Lo mismo, sin mirar el final: la primera manda
	ld a,(0e447h)		;e52e
	dec a			;e531
	ld (0e447h),a		;e532   ; un paso menos
	or a			;e535   ; la nota sigue
	jr nz,voz_3		;e536
	ld a,007h		;e538   ; cierra el tono
	call 00096h		;e53a   ; BIOS RDPSG - Reads value from PSG-register
	or 002h		;e53d
	ld e,a			;e53f
	ld a,007h		;e540
	call 00093h		;e542   ; BIOS WRTPSG - Writes data to PSG-register
	ld ix,(0e442h)		;e545   ; la nota
	ld e,(ix+000h)		;e549   ; el periodo
	ld a,002h		;e54c
	call 00093h		;e54e   ; BIOS WRTPSG - Writes data to PSG-register | registro 2
	ld e,(ix+001h)		;e551
	ld a,003h		;e554
	call 00093h		;e556   ; BIOS WRTPSG - Writes data to PSG-register | registro 3
	ld a,(0e44ah)		;e559   ; el volumen
	ld e,a			;e55c
	ld a,009h		;e55d
	call 00093h		;e55f   ; BIOS WRTPSG - Writes data to PSG-register | registro 9
	ld a,007h		;e562   ; abre el tono
	call 00096h		;e564   ; BIOS RDPSG - Reads value from PSG-register
	and 0fdh		;e567
	ld e,a			;e569
	ld a,007h		;e56a
	call 00093h		;e56c   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,(ix+002h)		;e56f   ; la duracion
	ld (0e447h),a		;e572   ; lo que durara
	inc ix		;e575   ; la nota siguiente
	inc ix		;e577
	inc ix		;e579
	ld (0e442h),ix		;e57b
voz_3:
	ld a,(0e448h)		;e57f
	dec a			;e582
	ld (0e448h),a		;e583   ; un paso menos
	or a			;e586   ; la nota sigue
	jr nz,musica_fin		;e587
	ld a,007h		;e589   ; cierra el tono
	call 00096h		;e58b   ; BIOS RDPSG - Reads value from PSG-register
	or 004h		;e58e
	ld e,a			;e590
	ld a,007h		;e591
	call 00093h		;e593   ; BIOS WRTPSG - Writes data to PSG-register
	ld ix,(0e444h)		;e596   ; la nota
	ld e,(ix+000h)		;e59a
	ld a,004h		;e59d
	call 00093h		;e59f   ; BIOS WRTPSG - Writes data to PSG-register | registro 4
	ld e,(ix+001h)		;e5a2
	ld a,005h		;e5a5
	call 00093h		;e5a7   ; BIOS WRTPSG - Writes data to PSG-register | registro 5
	ld a,(ix+002h)		;e5aa   ; la duracion
	ld (0e448h),a		;e5ad   ; lo que durara
	ld a,(0e44bh)		;e5b0   ; el volumen
	ld e,a			;e5b3
	ld a,00ah		;e5b4
	call 00093h		;e5b6   ; BIOS WRTPSG - Writes data to PSG-register | registro 10
	ld a,007h		;e5b9   ; abre el tono
	call 00096h		;e5bb   ; BIOS RDPSG - Reads value from PSG-register
	and 0fbh		;e5be
	ld e,a			;e5c0
	ld a,007h		;e5c1
	call 00093h		;e5c3   ; BIOS WRTPSG - Writes data to PSG-register
	inc ix		;e5c6   ; la nota siguiente
	inc ix		;e5c8
	inc ix		;e5ca
	ld (0e444h),ix		;e5cc
musica_fin:
	pop af			;e5d0
	ret			;e5d1

; ----------------------------------------------------------------------
; --- Otro reproductor, de una sola voz. Solo se llama a si mismo, y donde busca la cancion (0xD400) ahora hay mapa
; ----------------------------------------------------------------------
otra_musica:
	ld hl,0d400h		;e5d2   ; la cancion, que ya no esta
	ld (0e440h),hl		;e5d5
	ld a,001h		;e5d8
	ld (0e446h),a		;e5da
	ld hl,paso_de_otra_musica		;e5dd   ; su propio gancho
	ld a,l			;e5e0
	ld (0fda0h),a		;e5e1
	ld a,h			;e5e4
	ld (0fda1h),a		;e5e5
	ld a,0c3h		;e5e8
	ld (0fd9fh),a		;e5ea
	ret			;e5ed
paso_de_otra_musica:
	push af			;e5ee
	ld a,(0e44dh)		;e5ef
	dec a			;e5f2
	ld (0e44dh),a		;e5f3
	jr nz,otra_musica_fin		;e5f6   ; una interrupcion si y otra no
	ld a,002h		;e5f8
	ld (0e44dh),a		;e5fa
	call mira_volumen		;e5fd   ; el volumen
	ld a,(0e446h)		;e600
	dec a			;e603
	ld (0e446h),a		;e604
	or a			;e607
	jr nz,otra_musica_fin		;e608   ; la nota sigue
	ld a,007h		;e60a
	call 00096h		;e60c   ; BIOS RDPSG - Reads value from PSG-register
	or 001h		;e60f
	ld e,a			;e611
	ld a,007h		;e612
	call 00093h		;e614   ; BIOS WRTPSG - Writes data to PSG-register
	ld ix,(0e440h)		;e617   ; la nota
	ld e,(ix+000h)		;e61b
	ld a,000h		;e61e
	call 00093h		;e620   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,(ix+001h)		;e623
	cp 0ffh		;e626   ; el final
	jr nz,otra_voz		;e628
	call otra_musica		;e62a   ; vuelve a empezar
	pop af			;e62d
	ret			;e62e
otra_voz:
	ld e,a			;e62f
	ld a,001h		;e630
	call 00093h		;e632   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,(ix+002h)		;e635   ; la duracion
	ld (0e446h),a		;e638
	ld a,(0e449h)		;e63b   ; el volumen
	ld e,a			;e63e
	ld a,008h		;e63f
	call 00093h		;e641   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,007h		;e644
	call 00096h		;e646   ; BIOS RDPSG - Reads value from PSG-register
	and 0feh		;e649
	ld e,a			;e64b
	ld a,007h		;e64c
	call 00093h		;e64e   ; BIOS WRTPSG - Writes data to PSG-register
	inc ix		;e651   ; la nota siguiente
	inc ix		;e653
	inc ix		;e655
	ld (0e440h),ix		;e657
otra_musica_fin:
	pop af			;e65b
	ret			;e65c

; ----------------------------------------------------------------------
; DATOS m_voz_1: La primera voz: 142 notas, y 0xFFFF
;   0xe65d..0xe809  (428 bytes)
DATA_m_voz_1:
	defb 0feh,000h,00ch	; e65d
	defb 0a0h,000h,006h	; e660
	defb 0a9h,000h,006h	; e663
	defb 0beh,000h,006h	; e666
	defb 0c9h,000h,006h	; e669
	defb 0beh,000h,00ch	; e66c
	defb 0feh,000h,00ch	; e66f
	defb 0dfh,001h,00ch	; e672
	defb 093h,001h,006h	; e675
	defb 0a6h,002h,006h	; e678
	defb 03ah,002h,006h	; e67b
	defb 0dfh,001h,006h	; e67e
	defb 0fch,001h,006h	; e681
	defb 03ah,002h,006h	; e684
	defb 040h,001h,00ch	; e687
	defb 053h,001h,006h	; e68a
	defb 040h,001h,006h	; e68d
	defb 07ch,001h,00ch	; e690
	defb 040h,001h,00ch	; e693
	defb 0efh,000h,006h	; e696
	defb 0feh,000h,006h	; e699
	defb 0beh,000h,006h	; e69c
	defb 0d5h,000h,006h	; e69f
	defb 0a0h,000h,00ch	; e6a2
	defb 0a9h,000h,006h	; e6a5
	defb 07ch,001h,006h	; e6a8
	defb 0abh,001h,006h	; e6ab
	defb 0efh,000h,006h	; e6ae
	defb 0feh,000h,006h	; e6b1
	defb 0dfh,001h,003h	; e6b4
	defb 057h,003h,003h	; e6b7
	defb 080h,002h,00ch	; e6ba
	defb 0a6h,002h,00ch	; e6bd
	defb 080h,002h,024h	; e6c0
	defb 0feh,000h,00ch	; e6c3
	defb 0a0h,000h,006h	; e6c6
	defb 0a9h,000h,006h	; e6c9
	defb 0beh,000h,006h	; e6cc
	defb 0c9h,000h,006h	; e6cf
	defb 0beh,000h,00ch	; e6d2
	defb 0feh,000h,00ch	; e6d5
	defb 0efh,000h,00ch	; e6d8
	defb 093h,001h,006h	; e6db
	defb 053h,001h,006h	; e6de
	defb 01dh,001h,006h	; e6e1
	defb 0efh,000h,006h	; e6e4
	defb 0feh,000h,006h	; e6e7
	defb 01dh,001h,006h	; e6ea
	defb 040h,001h,00ch	; e6ed
	defb 053h,001h,006h	; e6f0
	defb 040h,001h,006h	; e6f3
	defb 07ch,001h,00ch	; e6f6
	defb 040h,001h,00ch	; e6f9
	defb 0efh,000h,006h	; e6fc
	defb 0feh,000h,006h	; e6ff
	defb 0beh,000h,006h	; e702
	defb 0d5h,000h,006h	; e705
	defb 0a0h,000h,00ch	; e708
	defb 0a9h,000h,006h	; e70b
	defb 0beh,000h,006h	; e70e
	defb 0d5h,000h,006h	; e711
	defb 0efh,000h,006h	; e714
	defb 0feh,000h,006h	; e717
	defb 0efh,000h,003h	; e71a
	defb 0d5h,000h,003h	; e71d
	defb 040h,001h,00ch	; e720
	defb 053h,001h,00ch	; e723
	defb 040h,001h,024h	; e726
	defb 07fh,000h,00ch	; e729
	defb 040h,001h,006h	; e72c
	defb 07fh,000h,006h	; e72f
	defb 08eh,000h,006h	; e732
	defb 0a0h,000h,006h	; e735
	defb 0a9h,000h,003h	; e738
	defb 0a0h,000h,003h	; e73b
	defb 08eh,000h,006h	; e73e
	defb 0d5h,000h,018h	; e741
	defb 0a0h,000h,00ch	; e744
	defb 07fh,000h,006h	; e747
	defb 0a0h,000h,006h	; e74a
	defb 0a9h,000h,006h	; e74d
	defb 0beh,000h,006h	; e750
	defb 0c9h,000h,003h	; e753
	defb 0beh,000h,003h	; e756
	defb 0a9h,000h,006h	; e759
	defb 0feh,000h,00ch	; e75c
	defb 0aeh,006h,00ch	; e75f
	defb 0feh,000h,006h	; e762
	defb 0e2h,000h,006h	; e765
	defb 0c9h,000h,006h	; e768
	defb 0beh,000h,006h	; e76b
	defb 0a9h,000h,006h	; e76e
	defb 0a0h,000h,006h	; e771
	defb 08eh,000h,006h	; e774
	defb 0a9h,000h,006h	; e777
	defb 0c9h,000h,006h	; e77a
	defb 077h,000h,006h	; e77d
	defb 07fh,000h,006h	; e780
	defb 08eh,000h,006h	; e783
	defb 0a0h,000h,003h	; e786
	defb 0a9h,000h,003h	; e789
	defb 0beh,000h,006h	; e78c
	defb 0a9h,000h,00ch	; e78f
	defb 0c9h,000h,00ch	; e792
	defb 0beh,000h,024h	; e795
	defb 07fh,000h,00ch	; e798
	defb 0a0h,000h,006h	; e79b
	defb 03fh,000h,006h	; e79e
	defb 047h,000h,006h	; e7a1
	defb 050h,000h,006h	; e7a4
	defb 054h,000h,003h	; e7a7
	defb 050h,000h,003h	; e7aa
	defb 047h,000h,006h	; e7ad
	defb 0d5h,000h,018h	; e7b0
	defb 050h,000h,00ch	; e7b3
	defb 03fh,000h,006h	; e7b6
	defb 050h,000h,006h	; e7b9
	defb 054h,000h,006h	; e7bc
	defb 05fh,000h,006h	; e7bf
	defb 064h,000h,003h	; e7c2
	defb 05fh,000h,003h	; e7c5
	defb 054h,000h,006h	; e7c8
	defb 07fh,000h,00ch	; e7cb
	defb 0aeh,006h,00ch	; e7ce
	defb 07fh,000h,006h	; e7d1
	defb 071h,000h,006h	; e7d4
	defb 064h,000h,006h	; e7d7
	defb 05fh,000h,006h	; e7da
	defb 054h,000h,006h	; e7dd
	defb 050h,000h,006h	; e7e0
	defb 047h,000h,006h	; e7e3
	defb 054h,000h,006h	; e7e6
	defb 064h,000h,006h	; e7e9
	defb 03bh,000h,006h	; e7ec
	defb 03fh,000h,006h	; e7ef
	defb 047h,000h,006h	; e7f2
	defb 050h,000h,003h	; e7f5
	defb 054h,000h,003h	; e7f8
	defb 05fh,000h,006h	; e7fb
	defb 054h,000h,00ch	; e7fe
	defb 064h,000h,00ch	; e801
	defb 0beh,000h,024h	; e804
	defb 0ffh,0ffh	; e807

; ----------------------------------------------------------------------
; DATOS m_voz_2: La segunda voz: 85 notas. FALLO: suman 984 pasos y no 1.152,
;   y la ultima lleva duracion 0, que son 256: se queda puesta los 168 que
;   faltan
;   0xe809..0xe908  (255 bytes)
DATA_m_voz_2:
	defb 0f9h,002h,018h	; e809
	defb 0a6h,002h,00ch	; e80c
	defb 080h,002h,018h	; e80f
	defb 03ah,002h,00ch	; e812
	defb 0fch,001h,018h	; e815
	defb 0f8h,003h,00ch	; e818
	defb 0f9h,002h,00ch	; e81b
	defb 0f8h,003h,00ch	; e81e
	defb 0f3h,005h,00ch	; e821
	defb 0f9h,002h,00ch	; e824
	defb 0aeh,006h,00ch	; e827
	defb 0bfh,003h,00ch	; e82a
	defb 0f8h,003h,018h	; e82d
	defb 0a6h,002h,00ch	; e830
	defb 080h,002h,00ch	; e833
	defb 0f8h,003h,00ch	; e836
	defb 0aeh,006h,00ch	; e839
	defb 001h,005h,00ch	; e83c
	defb 080h,002h,006h	; e83f
	defb 0a6h,002h,006h	; e842
	defb 0f9h,002h,006h	; e845
	defb 04eh,006h,006h	; e848
	defb 0f9h,002h,018h	; e84b
	defb 0a6h,002h,00ch	; e84e
	defb 080h,002h,018h	; e851
	defb 03ah,002h,00ch	; e854
	defb 0fch,001h,018h	; e857
	defb 0f8h,003h,00ch	; e85a
	defb 0f9h,002h,00ch	; e85d
	defb 0f8h,003h,00ch	; e860
	defb 0f3h,005h,00ch	; e863
	defb 0f9h,002h,00ch	; e866
	defb 0aeh,006h,00ch	; e869
	defb 0bfh,003h,00ch	; e86c
	defb 0f8h,003h,018h	; e86f
	defb 0a6h,002h,00ch	; e872
	defb 080h,002h,00ch	; e875
	defb 0f8h,003h,00ch	; e878
	defb 0aeh,006h,00ch	; e87b
	defb 080h,002h,00ch	; e87e
	defb 0aeh,006h,00ch	; e881
	defb 001h,005h,00ch	; e884
	defb 080h,002h,00ch	; e887
	defb 0abh,001h,00ch	; e88a
	defb 0dfh,001h,00ch	; e88d
	defb 0abh,001h,012h	; e890
	defb 03ah,002h,006h	; e893
	defb 0a6h,002h,006h	; e896
	defb 057h,003h,006h	; e899
	defb 0f9h,002h,00ch	; e89c
	defb 057h,003h,00ch	; e89f
	defb 0bfh,003h,00ch	; e8a2
	defb 0f8h,003h,006h	; e8a5
	defb 089h,003h,006h	; e8a8
	defb 027h,003h,006h	; e8ab
	defb 0f9h,002h,006h	; e8ae
	defb 0a6h,002h,006h	; e8b1
	defb 080h,002h,006h	; e8b4
	defb 03ah,002h,00ch	; e8b7
	defb 0a6h,002h,00ch	; e8ba
	defb 027h,003h,00ch	; e8bd
	defb 0f8h,003h,00ch	; e8c0
	defb 0fch,001h,00ch	; e8c3
	defb 0abh,001h,00ch	; e8c6
	defb 07ch,001h,00ch	; e8c9
	defb 03ah,002h,00ch	; e8cc
	defb 0fch,001h,00ch	; e8cf
	defb 0f9h,002h,00ch	; e8d2
	defb 0f3h,005h,006h	; e8d5
	defb 0fch,001h,006h	; e8d8
	defb 0f9h,002h,006h	; e8db
	defb 0a6h,002h,006h	; e8de
	defb 080h,002h,00ch	; e8e1
	defb 0fch,001h,00ch	; e8e4
	defb 0dfh,001h,00ch	; e8e7
	defb 0abh,001h,012h	; e8ea
	defb 03ah,002h,006h	; e8ed
	defb 0a6h,002h,006h	; e8f0
	defb 057h,003h,006h	; e8f3
	defb 0f9h,002h,00ch	; e8f6
	defb 057h,003h,00ch	; e8f9
	defb 0bfh,003h,00ch	; e8fc
	defb 0f8h,003h,006h	; e8ff
	defb 089h,003h,006h	; e902
	defb 027h,003h,000h	; e905

; ----------------------------------------------------------------------
; DATOS m_vacio: Ceros donde faltan las ultimas notas de la segunda voz
;   0xe908..0xe937  (47 bytes)
DATA_m_vacio:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e908  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e918  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e928  ...............

; ----------------------------------------------------------------------
; DATOS m_voz_3: La tercera voz: 65 notas
;   0xe937..0xe9fa  (195 bytes)
DATA_m_voz_3:
	defb 080h,002h,018h	; e937
	defb 0fch,001h,006h	; e93a
	defb 03ah,002h,006h	; e93d
	defb 0fch,001h,018h	; e940
	defb 0f9h,002h,00ch	; e943
	defb 03ah,002h,024h	; e946
	defb 0f9h,002h,024h	; e949
	defb 0f8h,003h,018h	; e94c
	defb 080h,002h,00ch	; e94f
	defb 057h,003h,006h	; e952
	defb 057h,003h,006h	; e955
	defb 03ah,002h,018h	; e958
	defb 0a6h,002h,018h	; e95b
	defb 03ah,002h,00ch	; e95e
	defb 0fch,001h,024h	; e961
	defb 080h,002h,018h	; e964
	defb 0fch,001h,006h	; e967
	defb 03ah,002h,006h	; e96a
	defb 0fch,001h,018h	; e96d
	defb 0f9h,002h,00ch	; e970
	defb 03ah,002h,024h	; e973
	defb 0f9h,002h,024h	; e976
	defb 0f8h,003h,018h	; e979
	defb 080h,002h,00ch	; e97c
	defb 057h,003h,006h	; e97f
	defb 057h,003h,006h	; e982
	defb 03ah,002h,018h	; e985
	defb 0a6h,002h,018h	; e988
	defb 03ah,002h,00ch	; e98b
	defb 0fch,001h,024h	; e98e
	defb 0abh,001h,006h	; e991
	defb 0abh,001h,006h	; e994
	defb 0abh,001h,00ch	; e997
	defb 07ch,001h,00ch	; e99a
	defb 03ah,002h,024h	; e99d
	defb 0f8h,003h,018h	; e9a0
	defb 075h,004h,00ch	; e9a3
	defb 03ah,002h,00ch	; e9a6
	defb 03ah,002h,00ch	; e9a9
	defb 03ah,002h,00ch	; e9ac
	defb 0a6h,002h,00ch	; e9af
	defb 03ah,002h,018h	; e9b2
	defb 093h,001h,00ch	; e9b5
	defb 053h,001h,018h	; e9b8
	defb 0feh,000h,00ch	; e9bb
	defb 053h,001h,00ch	; e9be
	defb 01dh,001h,00ch	; e9c1
	defb 040h,001h,024h	; e9c4
	defb 0abh,001h,006h	; e9c7
	defb 0abh,001h,006h	; e9ca
	defb 0abh,001h,00ch	; e9cd
	defb 07ch,001h,00ch	; e9d0
	defb 03ah,002h,024h	; e9d3
	defb 0f8h,003h,018h	; e9d6
	defb 075h,004h,00ch	; e9d9
	defb 03ah,002h,00ch	; e9dc
	defb 03ah,002h,018h	; e9df
	defb 0a6h,002h,00ch	; e9e2
	defb 03ah,002h,018h	; e9e5
	defb 093h,001h,00ch	; e9e8
	defb 053h,001h,018h	; e9eb
	defb 0feh,000h,00ch	; e9ee
	defb 053h,001h,00ch	; e9f1
	defb 01dh,001h,00ch	; e9f4
	defb 040h,001h,024h	; e9f7

; ----------------------------------------------------------------------
; DATOS relleno_10: Relleno
;   0xe9fa..0xe9fd  (3 bytes)
DATA_relleno_10:
	defb 000h	; e9fa
	defb 0ffh	; e9fb
	defb 0ffh	; e9fc

; ----------------------------------------------------------------------
; DATOS columna_del_marcador: En la cinta, restos de un mapa mas viejo. 0x850F
;   guarda aqui la primera columna del marcador
;   0xe9fd..0xea3d  (64 bytes)
DATA_columna_del_marcador:
	defb 0c8h,005h,03dh,0e8h,010h,040h,0ffh,008h,005h,0c4h,0e0h,006h,0c5h,0c0h,007h,0c1h,0a0h,001h,0c5h,080h,005h,0c1h,060h,002h,0beh,000h,006h,038h,0c8h,005h,039h,0e8h	; e9fd  ..=..@................`....8..9.
	defb 010h,03fh,0ffh,008h,003h,0c5h,0e0h,002h,0c0h,0c0h,004h,0c8h,0a0h,003h,0c6h,080h,006h,0c2h,000h,006h,03dh,0c8h,005h,038h,0e8h,010h,040h,0ffh,000h,006h,03eh,00dh	; ea1d  .?..................=..8..@...>.

; ======================================================================
; CODIGO 0xea3d..0xeb77  (314 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LAS RUTINAS DEL MSX: PANTALLA Y SONIDO =====
; ----------------------------------------------------------------------
v2_vuelca:
	jp vuelca		;ea3d   ; los dos tercios de arriba
v2_marcador:
	jp vuelca_marcador		;ea40   ; el marcador
v2_icono:
	jp vuelca_icono		;ea43   ; el icono del libro
v2_vuelca_abajo:
	jp vuelca_abajo		;ea46   ; la pantalla, al tercio de abajo
v2_borra:
	jp borra		;ea49   ; borra
v2_ruido:
	jp ruido		;ea4c   ; un ruido
v2_tono:
	jp tono		;ea4f   ; un tono
v2_silencio:
	jp silencio		;ea52   ; calla la voz B
v2_calla_musica:
	jp calla_musica		;ea55   ; apaga la musica. La llaman en 0xEA54: un ex de,hl de mas, que no estorba
v2_prepara_musica:
	jp prepara_musica		;ea58   ; prepara la musica. La llaman en 0xEA56, dentro del salto de antes: inc b, ex de,hl y aqui
vuelca:		; La pantalla en RAM a la del MSX, dos tercios
	ld hl,04000h		;ea5b   ; el dibujo del tercio de arriba
	ld (0eb77h),hl		;ea5e
	ld hl,05800h		;ea61   ; y sus atributos
	ld (0eb79h),hl		;ea64   ; los colores de ahi
	call vuelca_tercio		;ea67   ; un tercio
	ld hl,04800h		;ea6a   ; el del medio
	ld (0eb77h),hl		;ea6d
	ld hl,05900h		;ea70
	ld (0eb79h),hl		;ea73
	call vuelca_tercio		;ea76   ; el otro
	ret			;ea79
ruido:		; B marca lo que dura, y el volumen baja con el
	ld a,007h		;ea7a   ; el mezclador
	call 00096h		;ea7c   ; BIOS RDPSG - Reads value from PSG-register
	push af			;ea7f
	and 0efh		;ea80   ; ruido en la voz B
	ld e,a			;ea82
	ld a,007h		;ea83
	call 00093h		;ea85   ; BIOS WRTPSG - Writes data to PSG-register | lo abre
	ld e,00fh		;ea88   ; a todo volumen
	ld a,009h		;ea8a
	call 00093h		;ea8c   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,0c8h		;ea8f   ; el grano del ruido
	ld a,006h		;ea91
	call 00093h		;ea93   ; BIOS WRTPSG - Writes data to PSG-register | registro 6
baja_ruido:
	ld c,0ffh		;ea96
espera_ruido:
	dec c			;ea98   ; una espera de 255 vueltas
	jr nz,espera_ruido		;ea99
	ld e,b			;ea9b   ; lo que queda
	srl e		;ea9c   ; entre 16
	srl e		;ea9e
	srl e		;eaa0
	srl e		;eaa2
	ld a,009h		;eaa4   ; es el volumen
	call 00093h		;eaa6   ; BIOS WRTPSG - Writes data to PSG-register | registro 9
	djnz baja_ruido		;eaa9   ; hasta que B llegue a cero
	pop af			;eaab   ; el mezclador de antes
	ld e,a			;eaac
	ld a,007h		;eaad
	call 00093h		;eaaf   ; BIOS WRTPSG - Writes data to PSG-register | como estaba
	ret			;eab2
vuelca_marcador:
	ld hl,05000h		;eab3   ; la primera columna del marcador
	ld de,0e9fdh		;eab6   ; la que se guardo al arrancar
	ld b,040h		;eab9
repon_columna:
	push bc			;eabb
	ld a,(de)			;eabc
	ld (hl),a			;eabd   ; un byte de la columna
	ld bc,00020h		;eabe   ; la siguiente
	add hl,bc			;eac1
	inc de			;eac2
	pop bc			;eac3
	djnz repon_columna		;eac4
	ld hl,05000h		;eac6   ; el tercio de abajo
	ld (0eb77h),hl		;eac9
	ld hl,05a00h		;eacc
	ld (0eb79h),hl		;eacf
	call vuelca_tercio		;ead2   ; y al VDP
	ret			;ead5
vuelca_icono:		; Solo dos casillas de ancho y dos de alto: el icono del libro
	ld hl,05478h		;ead6   ; su sitio en el VDP
	call 00053h		;ead9   ; BIOS SETWRT - Enables VDP to write
	ld hl,0508fh		;eadc   ; y en la RAM
	ld b,002h		;eadf   ; dos casillas
	call vuelca_casillas		;eae1   ; las vuelca
	ld hl,05578h		;eae4   ; las dos de debajo
	call 00053h		;eae7   ; BIOS SETWRT - Enables VDP to write
	ld hl,050afh		;eaea
	ld b,002h		;eaed
	call vuelca_casillas		;eaef   ; las vuelca
	ret			;eaf2
prepara_musica:
	ld a,006h		;eaf3   ; volumen 6 en las tres voces
	ld (0e449h),a		;eaf5   ; la primera
	ld (0e44ah),a		;eaf8
	ld (0e44bh),a		;eafb
	ld a,001h		;eafe   ; que empiece ya
	ld (0e44dh),a		;eb00
	ret			;eb03
calla_musica:
	push af			;eb04
	xor a			;eb05   ; la fila 0 del teclado
	call 00141h		;eb06   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	and 001h		;eb09   ; la tecla 0
	ld (05b28h),a		;eb0b   ; TRUCO: si esta pulsada queda un 0, y al morir se restan cero vidas (0x6154)
	ld a,0c9h		;eb0e   ; un ret en el gancho H.TIMI
	ld (0fd9fh),a		;eb10
	ld e,0ffh		;eb13   ; y las voces, cerradas
	ld a,007h		;eb15   ; registro 7: todo cerrado
	call 00093h		;eb17   ; BIOS WRTPSG - Writes data to PSG-register
	pop af			;eb1a
	ret			;eb1b
tono:		; HL, el periodo, a la voz B
	ld a,007h		;eb1c   ; abre el tono B
	call 00096h		;eb1e   ; BIOS RDPSG - Reads value from PSG-register
	and 0fdh		;eb21   ; el bit 1 a cero abre el tono
	ld e,a			;eb23
	ld a,007h		;eb24
	call 00093h		;eb26   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,h			;eb29   ; el periodo
	ld a,003h		;eb2a
	call 00093h		;eb2c   ; BIOS WRTPSG - Writes data to PSG-register | registro 3
	ld e,l			;eb2f
	ld a,002h		;eb30
	call 00093h		;eb32   ; BIOS WRTPSG - Writes data to PSG-register | registro 2
	ld e,00fh		;eb35   ; a todo volumen
	ld a,009h		;eb37
	call 00093h		;eb39   ; BIOS WRTPSG - Writes data to PSG-register | registro 9
	ret			;eb3c
silencio:		; Cierra el tono B
	ld a,007h		;eb3d
	call 00096h		;eb3f   ; BIOS RDPSG - Reads value from PSG-register
	or 002h		;eb42   ; el bit 1 a uno lo cierra
	ld e,a			;eb44
	ld a,007h		;eb45
	call 00093h		;eb47   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;eb4a
vuelca_abajo:		; Los creditos del menu: la pantalla en RAM, al tercio de abajo del VDP, y la borra
	ld hl,04000h		;eb4b
	ld (0eb77h),hl		;eb4e   ; el dibujo
	ld hl,05800h		;eb51
	ld (0eb79h),hl		;eb54   ; los colores
	ld hl,01000h		;eb57   ; el tercio de abajo
	call vuelca_en_hl		;eb5a   ; el volcado, con otra direccion
	xor a			;eb5d   ; de negro
borra:		; Los dos tercios de arriba; el color, en A
	ld hl,04000h		;eb5e   ; 4.096 bytes de dibujo
	ld de,04001h		;eb61
	ld bc,00fffh		;eb64
	ld (hl),l			;eb67
	ldir		;eb68
	ld hl,05800h		;eb6a   ; y 512 atributos
	ld de,05801h		;eb6d
	ld bc,001ffh		;eb70
	ld (hl),a			;eb73   ; del color que se pida
	ldir		;eb74
	ret			;eb76

; ----------------------------------------------------------------------
; DATOS origen_dibujo: De donde sale el dibujo
;   0xeb77..0xeb79  (2 bytes)
DATA_origen_dibujo:
	defw 00000h	; eb77

; ----------------------------------------------------------------------
; DATOS origen_colores: De donde salen los atributos
;   0xeb79..0xeb7b  (2 bytes)
DATA_origen_colores:
	defw 00000h	; eb79

; ======================================================================
; CODIGO 0xeb7b..0xebf2  (119 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; --- El volcado de un tercio. Es la rutina de la pantalla de carga (0x9ECD), algo retocada
; ----------------------------------------------------------------------
vuelca_tercio:
	ld hl,(0eb77h)		;eb7b   ; el dibujo
	or a			;eb7e
	ld bc,04000h		;eb7f   ; la pantalla en RAM empieza en 0x4000
	sbc hl,bc		;eb82   ; lo que queda es la direccion en el VDP
vuelca_en_hl:
	ld de,00020h		;eb84   ; sin uso
	ld a,008h		;eb87   ; ocho filas
vuelca_fila:
	push af			;eb89
	push hl			;eb8a
	ld a,l			;eb8b
	di			;eb8c   ; que la interrupcion no toque el VDP a medias
	out (099h),a		;eb8d   ; la direccion
	ld a,h			;eb8f
	or 040h		;eb90   ; bit 6: para escribir
	out (099h),a		;eb92   ; listo para escribir
	or 020h		;eb94   ; la misma fila en la tabla de colores
	ld h,a			;eb96
	ld (vuelca_colores+1),hl		;eb97   ; al ld hl,nn de 0xEBC8
	ld hl,(0eb77h)		;eb9a   ; la fila de la pantalla
	ld b,020h		;eb9d   ; 32 casillas
	call vuelca_casillas		;eb9f   ; las 32
	jr sigue_fila		;eba2
vuelca_casillas:		; B casillas desde HL, linea a linea
	push hl			;eba4
	push bc			;eba5
	ld b,008h		;eba6
vuelca_linea:
	ld a,(hl)			;eba8
	inc h			;eba9   ; la linea de abajo esta 256 bytes mas alla
	out (098h),a		;ebaa   ; al VDP
	djnz vuelca_linea		;ebac
	pop bc			;ebae
	pop hl			;ebaf
	inc hl			;ebb0
	djnz vuelca_casillas		;ebb1
	ret			;ebb3
sigue_fila:
	call vuelca_colores		;ebb4   ; los colores
	ld hl,(0eb77h)		;ebb7
	ld bc,00020h		;ebba   ; 32 casillas mas
	add hl,bc			;ebbd
	ld (0eb77h),hl		;ebbe   ; la fila siguiente
	pop hl			;ebc1
	inc h			;ebc2   ; y 256 bytes mas en el VDP
	pop af			;ebc3
	dec a			;ebc4
	jr nz,vuelca_fila		;ebc5   ; las ocho filas
	ret			;ebc7
vuelca_colores:
	ld hl,00000h		;ebc8   ; el 0 lo cambia 0xEB97
	ld a,l			;ebcb
	di			;ebcc
	out (099h),a		;ebcd   ; la direccion de los colores
	ld a,h			;ebcf
	out (099h),a		;ebd0
	ld hl,(0eb79h)		;ebd2   ; los atributos
	ld b,020h		;ebd5
	ld ix,0986dh		;ebd7   ; la tabla de atributo a color
un_color:
	ld a,(hl)			;ebdb
	ld (0ebe1h),a		;ebdc   ; al indice de la instruccion siguiente
	ld a,(ix+000h)		;ebdf   ; su color
	push bc			;ebe2
	ld b,008h		;ebe3   ; el mismo en las ocho lineas
ocho_iguales:
	out (098h),a		;ebe5   ; el mismo color
	nop			;ebe7
	djnz ocho_iguales		;ebe8
	pop bc			;ebea
	inc hl			;ebeb
	djnz un_color		;ebec
	ld (0eb79h),hl		;ebee   ; por donde sigue la fila siguiente
	ret			;ebf1

; ----------------------------------------------------------------------
; DATOS resto_de_rutinas: Trozos de una version anterior de estas rutinas
;   0xebf2..0xec1b  (41 bytes)
DATA_resto_de_rutinas:
	defb 0ebh,021h,000h,010h,0cdh,083h,0eah,0afh,021h,000h,040h,011h,001h,040h,001h,0ffh	; ebf2  .!......!.@..@..
	defb 00fh,075h,0edh,0b0h,021h,000h,058h,011h,001h,058h,001h,0ffh,001h,077h,0edh,0b0h	; ec02  .u..!.X..X...w..
	defb 0c9h,058h,001h,0ffh,001h,077h,0edh,0b0h,0c9h	; ec12  .X...w...

; ----------------------------------------------------------------------
; DATOS resto_de_mapa: Trozos de un mapa mas viejo, algunas variables y ceros
;   0xec1b..0xecf0  (213 bytes)
DATA_resto_de_mapa:
	defb 003h,035h,0a0h,007h,032h,080h,007h,02fh,0e0h,007h,026h,008h,007h,029h,028h,007h	; ec1b  .5..2../..&..)(.
	defb 02ch,048h,007h,02ch,068h,007h,02fh,088h,007h,032h,060h,007h,02ch,040h,007h,029h	; ec2b  ,H.,h./..2`.,@.)
	defb 020h,007h,026h,0e8h,010h,03fh,0ffh,0c8h,005h,03bh,000h,003h,036h,0c0h,003h,036h	; ec3b   .&..?...;..6..6
	defb 0a8h,003h,036h,0a0h,007h,033h,080h,007h,030h,0e0h,007h,027h,008h,007h,02ah,021h	; ec4b  ..6..3..0..'..*!
	defb 008h,000h,000h,040h,026h,044h,001h,044h,001h,000h,000h,000h,00eh,000h,000h,000h	; ec5b  ...@&D.D........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ec6b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ec7b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ec8b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ec9b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ecab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ecbb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; eccb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ecdb  ................
	defb 000h,000h,000h,000h,000h	; eceb
