.area PROG(ABS)
fin .equ 0xFF01
teclado .equ 0xFF02
pantalla .equ 0xFF00



num: .word 0
programa:
;C5*50*200
	ldb teclado
	subb #'0
	lda #50
	mul

	lda #200
	mul
	std num

;C4*20*50
	ldb teclado
	subb #'0
	lda #20
	mul
	lda #50
	mul
	addd num
	std num

;C3*100
	ldb teclado
	subb #'0
	lda #100
	addd num
	std num

;C2*10
	ldb teclado
	subb #'0
	lda #10
	addd num
	std num

;C1
	ldb teclado
	subb #'0
	clra 
	addd num
	std num


clra
clrb
bucle:
	tfr d,x
	mul
	cmpd num
	beq perfecto
	bmi no_perfecto

	tfr x,d
	inca
	incb
	bra bucle
perfecto:
	lda #'5
	sta pantalla
	bra acabar
no_perfecto:
	lda #'N
	sta pantalla

acabar: 
clra
	sta 		0xFF01

	.org 		0xFFFE	; Vector de RESET
	.word		programa
	sta fin