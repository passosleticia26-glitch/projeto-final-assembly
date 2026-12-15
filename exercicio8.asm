.data
msg_x:      .asciiz "Digite o numero x (float): "
msg_it:     .asciiz "Iteracao "
msg_sep:    .asciiz ": "
newline:    .asciiz "\n"
dois:       .float 2.0
meio:       .float 0.5

.text
.globl main
main:
    li $v0, 4
    la $a0, msg_x
    syscall

    li $v0, 6            # le float em $f0
    syscall
    mov.s $f2, $f0       # $f2 = x

    l.s $f4, dois        # $f4 = 2.0
    l.s $f6, meio        # $f6 = 0.5

    div.s $f8, $f2, $f4  # $f8 = y0 = x / 2.0

    li $t0, 1            # iteracao = 1
    li $t1, 5            # total de 5 iteracoes

loop_newton:
    bgt $t0, $t1, fim_newton

    # y_{n+1} = 0.5 * (y_n + x / y_n)
    div.s $f10, $f2, $f8 # $f10 = x / y_n
    add.s $f10, $f8, $f10# $f10 = y_n + (x / y_n)
    mul.s $f8, $f6, $f10 # $f8 = 0.5 * (...)

    # Imprime "Iteracao k: valor"
    li $v0, 4
    la $a0, msg_it
    syscall

    li $v0, 1
    move $a0, $t0
    syscall

    li $v0, 4
    la $a0, msg_sep
    syscall

    li $v0, 2            # imprime float em $f12
    mov.s $f12, $f8
    syscall

    li $v0, 4
    la $a0, newline
    syscall

    addi $t0, $t0, 1
    j loop_newton

fim_newton:
    li $v0, 10
    syscall
