.data

.text
.globl main
main:
	li $t0, 2
	li $t1, 3
	li $t2, 4
	sll $t1, $t1, 1
	add $t1, $t1, $t2
	add $t1, $t0, $t1
	move $a0, $t1
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t0, 10
	li $t2, 3
	div $t0, $t2
	mfhi $t2
	li $t0, 2
	add $t0, $t2, $t0
	move $a0, $t0
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t2, 5
	sub $t2, $zero, $t2
	li $t3, 3
	div $t2, $t3
	mfhi $t3
	move $a0, $t3
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t2, 10
	li $t4, 5
	li $t5, 2
	sll $t4, $t4, 1
	add $t4, $t4, $t5
	div $t2, $t4
	mfhi $t4
	move $a0, $t4
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall

	li $v0, 10
	syscall
