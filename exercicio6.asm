.data
vetor:      .word 10, 3, 7, 8, 2, 5, 12, 9
tam:        .word 8
msg_par:    .asciiz "Soma dos pares: "
msg_impar:  .asciiz "\nSoma dos impares: "
newline:    .asciiz "\n"

.text
.globl main
main:
    la $t0, vetor        # ponteiro do vetor
    lw $t1, tam          # quantidade de elementos
    li $t2, 0            # i = 0
    li $t3, 0            # soma_pares = 0
    li $t4, 0            # soma_impares = 0
    li $t5, 2

loop_soma:
    beq $t2, $t1, imprime_somas

    lw $t6, 0($t0)       # elemento atual
    div $t6, $t5
    mfhi $t7             # resto da divisao por 2

    bne $t7, $zero, eh_impar
    add $t3, $t3, $t6    # soma_pares += elem
    j prox_elem

eh_impar:
    add $t4, $t4, $t6    # soma_impares += elem

prox_elem:
    addi $t0, $t0, 4     # proximo word (4 bytes)
    addi $t2, $t2, 1
    j loop_soma

imprime_somas:
    li $v0, 4
    la $a0, msg_par
    syscall
    li $v0, 1
    move $a0, $t3
    syscall

    li $v0, 4
    la $a0, msg_impar
    syscall
    li $v0, 1
    move $a0, $t4
    syscall

    li $v0, 4
    la $a0, newline
    syscall

    li $v0, 10
    syscall
