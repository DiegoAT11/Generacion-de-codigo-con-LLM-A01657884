.data

.text
.globl main
main:
	li $t0, 255
	li $t1, 1
	add $t1, $t0, $t1
	move $a0, $t1
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t0, 10
	li $t2, 10
	mult $t0, $t2
	mflo $t2
	move $a0, $t2
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t0, 2
	li $t3, 2
	add $t3, $t0, $t3
	move $a0, $t3
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t0, 10
	li $t4, 10
	mult $t0, $t4
	mflo $t4
	move $a0, $t4
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall

	li $v0, 10
	syscall
