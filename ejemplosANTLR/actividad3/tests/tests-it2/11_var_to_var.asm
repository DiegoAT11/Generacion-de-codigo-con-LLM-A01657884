.data
_var_x: .word 0
_var_y: .word 0

.text
.globl main
main:
	li $t0, 42
	la $a1, _var_x
	sw $t0, 0($a1)
	lw $t1, _var_x
	la $a1, _var_y
	sw $t1, 0($a1)
	lw $t2, _var_y
	move $a0, $t2
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall

	li $v0, 10
	syscall
