.data
msg_n:      .asciiz "Digite N: "
espaco:     .asciiz " "
newline:    .asciiz "\n"

.text
.globl main
main:
    li $v0, 4
    la $a0, msg_n
    syscall
    li $v0, 5
    syscall
    move $t0, $v0        # $t0 = N

    blez $t0, fim_fib    # se N <= 0, encerra

    li $t1, 0            # a = 0
    li $t2, 1            # b = 1
    li $t3, 0            # contador = 0

loop_fib:
    beq $t3, $t0, fim_fib

    li $v0, 1
    move $a0, $t1        # imprime termo atual (a)
    syscall

    li $v0, 4
    la $a0, espaco
    syscall

    add $t4, $t1, $t2    # proximo = a + b
    move $t1, $t2        # a = b
    move $t2, $t4        # b = proximo

    addi $t3, $t3, 1
    j loop_fib

fim_fib:
    li $v0, 4
    la $a0, newline
    syscall
    li $v0, 10
    syscall
