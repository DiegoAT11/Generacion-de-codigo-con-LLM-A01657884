.data
_var_x: .word 0

.text
.globl main
main:
	li $t0, 255
	la $a1, _var_x
	sw $t0, 0($a1)
	lw $t1, _var_x
	move $a0, $t1
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t2, 10
	la $a1, _var_x
	sw $t2, 0($a1)
	lw $t3, _var_x
	move $a0, $t3
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall

	li $v0, 10
	syscall
