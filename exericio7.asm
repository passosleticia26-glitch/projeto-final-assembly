.data
msg_a:      .asciiz "Digite A: "
msg_b:      .asciiz "Digite B (menor ou igual a A): "
msg_mdc:    .asciiz "MDC: "
newline:    .asciiz "\n"

.text
.globl main
main:
    li $v0, 4
    la $a0, msg_a
    syscall
    li $v0, 5
    syscall
    move $t0, $v0        # $t0 = A

    li $v0, 4
    la $a0, msg_b
    syscall
    li $v0, 5
    syscall
    move $t1, $v0        # $t1 = B

loop_mdc:
    beq $t1, $zero, fim_mdc

    div $t0, $t1
    mfhi $t2             # $t2 = A mod B
    move $t0, $t1        # A = B
    move $t1, $t2        # B = resto
    j loop_mdc

fim_mdc:
    li $v0, 4
    la $a0, msg_mdc
    syscall
    li $v0, 1
    move $a0, $t0        # resposta e A
    syscall
    li $v0, 4
    la $a0, newline
    syscall

    li $v0, 10
    syscall
