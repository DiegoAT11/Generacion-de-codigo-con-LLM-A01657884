.data

.text
.globl main
main:
	li $t0, 2
	li $t1, 3
	add $t1, $t0, $t1
	li $t0, 4
	mult $t1, $t0
	mflo $t0
	move $a0, $t0
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t1, 10
	li $t2, 3
	li $t3, 1
	sub $t3, $t2, $t3
	sub $t3, $t1, $t3
	move $a0, $t3
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t1, 10
	li $t2, 2
	div $t1, $t2
	mflo $t2
	li $t1, 3
	mult $t2, $t1
	mflo $t1
	move $a0, $t1
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t2, 2
	li $t4, 3
	li $t5, 4
	add $t5, $t4, $t5
	mult $t2, $t5
	mflo $t5
	move $a0, $t5
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall

	li $v0, 10
	syscall
