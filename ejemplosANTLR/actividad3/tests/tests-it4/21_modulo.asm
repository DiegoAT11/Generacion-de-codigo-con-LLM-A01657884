.data

.text
.globl main
main:
	li $t0, 10
	li $t1, 3
	div $t0, $t1
	mfhi $t1
	move $a0, $t1
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t0, 0
	li $t2, 5
	div $t0, $t2
	mfhi $t2
	move $a0, $t2
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t0, 7
	li $t3, 7
	div $t0, $t3
	mfhi $t3
	move $a0, $t3
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall

	li $v0, 10
	syscall
