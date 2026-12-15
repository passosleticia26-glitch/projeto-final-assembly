.data
msg_base:   .asciiz "Digite a base: "
msg_alt:    .asciiz "Digite a altura: "
msg_area:   .asciiz "Area: "
newline:    .asciiz "\n"

.text
.globl main
main:
    # Ler base
    li $v0, 4
    la $a0, msg_base
    syscall
    li $v0, 5
    syscall
    move $t0, $v0        # $t0 = base

    # Ler altura
    li $v0, 4
    la $a0, msg_alt
    syscall
    li $v0, 5
    syscall
    move $t1, $v0        # $t1 = altura

    # Calcular (base * altura) / 2
    mul $t2, $t0, $t1    # $t2 = base * altura
    li $t3, 2
    div $t2, $t3
    mflo $t4             # $t4 = area

    # Imprimir resultado
    li $v0, 4
    la $a0, msg_area
    syscall
    li $v0, 1
    move $a0, $t4
    syscall
    li $v0, 4
    la $a0, newline
    syscall

    li $v0, 10
    syscall
