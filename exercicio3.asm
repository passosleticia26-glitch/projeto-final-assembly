.data
msg_r:      .asciiz "Digite a razao R: "
msg_x:      .asciiz "Digite X (0 = PA, 1 = PG): "
espaco:     .asciiz " "
newline:    .asciiz "\n"

.text
.globl main
main:
    li $v0, 4
    la $a0, msg_r
    syscall
    li $v0, 5
    syscall
    move $t0, $v0        # $t0 = R

    li $v0, 4
    la $a0, msg_x
    syscall
    li $v0, 5
    syscall
    move $t1, $v0        # $t1 = X

    li $t3, 0            # contador = 0
    li $t4, 10           # 10 termos

    beq $t1, $zero, init_pa
    li $t2, 1            # PG comeca em 1
    j loop_seq

init_pa:
    li $t2, 0            # PA comeca em 0

loop_seq:
    beq $t3, $t4, fim_seq

    li $v0, 1
    move $a0, $t2
    syscall

    li $v0, 4
    la $a0, espaco
    syscall

    beq $t1, $zero, passo_pa
    mul $t2, $t2, $t0    # PG: termo *= R
    j prox_iter

passo_pa:
    add $t2, $t2, $t0    # PA: termo += R

prox_iter:
    addi $t3, $t3, 1
    j loop_seq

fim_seq:
    li $v0, 4
    la $a0, newline
    syscall
    li $v0, 10
    syscall
