.data

.text
.globl main
main:
	li $t0, 2
	li $t1, 3
	li $t2, 4
	mult $t1, $t2
	mflo $t2
	add $t2, $t0, $t2
	move $a0, $t2
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t0, 3
	li $t1, 4
	mult $t0, $t1
	mflo $t1
	li $t0, 2
	add $t0, $t1, $t0
	move $a0, $t0
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t1, 10
	li $t3, 6
	li $t4, 3
	div $t3, $t4
	mflo $t4
	sub $t4, $t1, $t4
	move $a0, $t4
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t1, 6
	li $t3, 3
	div $t1, $t3
	mflo $t3
	li $t1, 2
	sub $t1, $t3, $t1
	move $a0, $t1
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall

	li $v0, 10
	syscall
