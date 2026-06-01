.data

.text
.globl main
main:
	li $t0, 5
	sub $t0, $zero, $t0
	move $a0, $t0
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t1, 5
	sub $t1, $zero, $t1
	sub $t1, $zero, $t1
	move $a0, $t1
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t2, 0
	sub $t2, $zero, $t2
	move $a0, $t2
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t3, 3
	sub $t3, $zero, $t3
	li $t4, 4
	add $t4, $t3, $t4
	move $a0, $t4
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t3, 2
	sub $t3, $zero, $t3
	li $t5, 3
	mult $t3, $t5
	mflo $t5
	move $a0, $t5
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall

	li $v0, 10
	syscall
