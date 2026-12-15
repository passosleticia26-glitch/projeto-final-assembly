.data
vetor:      .word 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15
msg_in:     .asciiz "Digite um numero entre 1 e 15: "
espaco:     .asciiz " "
newline:    .asciiz "\n"

.text
.globl main
main:
    li $v0, 4
    la $a0, msg_in
    syscall
    li $v0, 5
    syscall
    move $t0, $v0        # $t0 = valor lido (ex: 10 -> imprime posicoes 11..15)

    move $t1, $t0        # indice 0-based inicial: para posicao K+1, indice e K
    li $t2, 15           # tamanho do vetor
    la $t3, vetor        # endereco base

loop_vet:
    bge $t1, $t2, fim_vet

    sll $t4, $t1, 2      # offset = indice * 4
    add $t5, $t3, $t4
    lw $a0, 0($t5)       # carrega vetor[indice]

    li $v0, 1
    syscall

    li $v0, 4
    la $a0, espaco
    syscall

    addi $t1, $t1, 1
    j loop_vet

fim_vet:
    li $v0, 4
    la $a0, newline
    syscall
    li $v0, 10
    syscall
