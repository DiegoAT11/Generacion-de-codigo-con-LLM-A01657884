.data
_var_add: .word 0
_var_sub: .word 0

.text
.globl main
main:
	li $t0, 5
	la $a1, _var_add
	sw $t0, 0($a1)
	li $t1, 3
	la $a1, _var_sub
	sw $t1, 0($a1)
	lw $t2, _var_add
	move $a0, $t2
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	lw $t3, _var_sub
	move $a0, $t3
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall

	li $v0, 10
	syscall
