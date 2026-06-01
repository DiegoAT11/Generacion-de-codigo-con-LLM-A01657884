.data

.text
.globl main
main:
	li $t0, 10
	li $t1, 3
	add $t1, $t0, $t1
	move $a0, $t1
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t0, 10
	li $t2, 3
	sub $t2, $t0, $t2
	move $a0, $t2
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t0, 10
	li $t3, 3
	mult $t0, $t3
	mflo $t3
	move $a0, $t3
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t0, 10
	li $t4, 3
	div $t0, $t4
	mflo $t4
	move $a0, $t4
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall

	li $v0, 10
	syscall
