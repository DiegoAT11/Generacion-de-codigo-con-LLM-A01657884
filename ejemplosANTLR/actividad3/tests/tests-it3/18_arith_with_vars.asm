.data
_var_x: .word 0
_var_y: .word 0

.text
.globl main
main:
	li $t0, 10
	la $a1, _var_x
	sw $t0, 0($a1)
	li $t1, 3
	la $a1, _var_y
	sw $t1, 0($a1)
	lw $t2, _var_x
	lw $t3, _var_y
	add $t3, $t2, $t3
	move $a0, $t3
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	lw $t2, _var_x
	lw $t4, _var_y
	sub $t4, $t2, $t4
	move $a0, $t4
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	lw $t2, _var_x
	lw $t5, _var_y
	mult $t2, $t5
	mflo $t5
	move $a0, $t5
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	lw $t2, _var_x
	lw $t6, _var_y
	div $t2, $t6
	mflo $t6
	move $a0, $t6
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall

	li $v0, 10
	syscall
