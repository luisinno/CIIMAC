ASxxxx Assembler V05.00  (Motorola 6809), page 1.
Hexidecimal [16-Bits]



                              1 .area PROG(ABS)
                     FF01     2 fin .equ 0xFF01
                     FF02     3 teclado .equ 0xFF02
                     FF00     4 pantalla .equ 0xFF00
                              5 
                              6 
                              7 
   0000 00 00                 8 num: .word 0
   0002                       9 programa:
                             10 ;C5*50*200
   0002 F6 FF 02      [ 5]   11 	ldb teclado
   0005 C0 30         [ 2]   12 	subb #'0
   0007 86 32         [ 2]   13 	lda #50
   0009 3D            [11]   14 	mul
                             15 
   000A 86 C8         [ 2]   16 	lda #200
   000C 3D            [11]   17 	mul
   000D FD 00 00      [ 6]   18 	std num
                             19 
                             20 ;C4*20*50
   0010 F6 FF 02      [ 5]   21 	ldb teclado
   0013 C0 30         [ 2]   22 	subb #'0
   0015 86 14         [ 2]   23 	lda #20
   0017 3D            [11]   24 	mul
   0018 86 32         [ 2]   25 	lda #50
   001A 3D            [11]   26 	mul
   001B F3 00 00      [ 7]   27 	addd num
   001E FD 00 00      [ 6]   28 	std num
                             29 
                             30 ;C3*100
   0021 F6 FF 02      [ 5]   31 	ldb teclado
   0024 C0 30         [ 2]   32 	subb #'0
   0026 86 64         [ 2]   33 	lda #100
   0028 F3 00 00      [ 7]   34 	addd num
   002B FD 00 00      [ 6]   35 	std num
                             36 
                             37 ;C2*10
   002E F6 FF 02      [ 5]   38 	ldb teclado
   0031 C0 30         [ 2]   39 	subb #'0
   0033 86 0A         [ 2]   40 	lda #10
   0035 F3 00 00      [ 7]   41 	addd num
   0038 FD 00 00      [ 6]   42 	std num
                             43 
                             44 ;C1
   003B F6 FF 02      [ 5]   45 	ldb teclado
   003E C0 30         [ 2]   46 	subb #'0
   0040 4F            [ 2]   47 	clra 
   0041 F3 00 00      [ 7]   48 	addd num
   0044 FD 00 00      [ 6]   49 	std num
                             50 
                             51 
   0047 4F            [ 2]   52 clra
   0048 5F            [ 2]   53 clrb
   0049                      54 bucle:
   0049 1F 01         [ 6]   55 	tfr d,x
ASxxxx Assembler V05.00  (Motorola 6809), page 2.
Hexidecimal [16-Bits]



   004B 3D            [11]   56 	mul
   004C 10 B3 00 00   [ 8]   57 	cmpd num
   0050 27 08         [ 3]   58 	beq perfecto
   0052 2B 0D         [ 3]   59 	bmi no_perfecto
                             60 
   0054 1F 10         [ 6]   61 	tfr x,d
   0056 4C            [ 2]   62 	inca
   0057 5C            [ 2]   63 	incb
   0058 20 EF         [ 3]   64 	bra bucle
   005A                      65 perfecto:
   005A 86 35         [ 2]   66 	lda #'5
   005C B7 FF 00      [ 5]   67 	sta pantalla
   005F 20 05         [ 3]   68 	bra acabar
   0061                      69 no_perfecto:
   0061 86 4E         [ 2]   70 	lda #'N
   0063 B7 FF 00      [ 5]   71 	sta pantalla
                             72 
   0066                      73 acabar: 
   0066 4F            [ 2]   74 clra
   0067 B7 FF 01      [ 5]   75 	sta 		0xFF01
                             76 
   FFFE                      77 	.org 		0xFFFE	; Vector de RESET
   FFFE 00 02                78 	.word		programa
   0000 B7 FF 01      [ 5]   79 	sta fin
ASxxxx Assembler V05.00  (Motorola 6809), page 3.
Hexidecimal [16-Bits]

Symbol Table

    .__.$$$.       =   2710 L   |     .__.ABS.       =   0000 G
    .__.CPU.       =   0000 L   |     .__.H$L.       =   0001 L
  2 acabar             0066 GR  |   2 bucle              0049 GR
    fin            =   FF01 G   |   2 no_perfecto        0061 GR
  2 num                0000 GR  |     pantalla       =   FF00 G
  2 perfecto           005A GR  |   2 programa           0002 GR
    teclado        =   FF02 G

ASxxxx Assembler V05.00  (Motorola 6809), page 4.
Hexidecimal [16-Bits]

Area Table

[_CSEG]
   0 _CODE            size    0   flags C080
   2 PROG             size    3   flags  908
[_DSEG]
   1 _DATA            size    0   flags C0C0

