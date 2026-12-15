.data
msg_r:      .asciiz "Digite a razao R: "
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

    li $t1, 0            # $t1 = termo atual (comeca em 0)
    li $t2, 0            # $t2 = contador (0 a 9)
    li $t3, 10           # limite de 10 termos

loop_pa:
    beq $t2, $t3, fim_pa

    li $v0, 1
    move $a0, $t1
    syscall

    li $v0, 4
    la $a0, espaco
    syscall

    add $t1, $t1, $t0    # termo += R
    addi $t2, $t2, 1     # contador++
    j loop_pa

fim_pa:
    li $v0, 4
    la $a0, newline
    syscall
    li $v0, 10
    syscall
