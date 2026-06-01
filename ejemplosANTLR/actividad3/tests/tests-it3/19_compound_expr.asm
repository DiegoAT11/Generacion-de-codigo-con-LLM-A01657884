.data

.text
.globl main
main:
	li $t0, 2
	li $t1, 3
	add $t1, $t0, $t1
	li $t0, 4
	li $t2, 1
	sub $t2, $t0, $t2
	mult $t1, $t2
	mflo $t2
	move $a0, $t2
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t1, 10
	li $t0, 20
	add $t0, $t1, $t0
	li $t1, 5
	sub $t1, $t0, $t1
	move $a0, $t1
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t0, 100
	li $t3, 2
	mult $t0, $t3
	mflo $t3
	li $t0, 10
	div $t3, $t0
	mflo $t0
	move $a0, $t0
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t3, 2
	li $t4, 3
	li $t5, 4
	mult $t4, $t5
	mflo $t5
	add $t5, $t3, $t5
	li $t3, 6
	li $t4, 2
	div $t3, $t4
	mflo $t4
	sub $t4, $t5, $t4
	move $a0, $t4
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall

	li $v0, 10
	syscall
