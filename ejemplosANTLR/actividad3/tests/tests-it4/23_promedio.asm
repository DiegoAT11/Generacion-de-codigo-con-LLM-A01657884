.data

.text
.globl main
main:
	li $t0, 10
	li $t1, 4
	add $t1, $t0, $t1
	sra $t1, $t1, 1
	move $a0, $t1
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t0, 3
	li $t2, 1
	add $t2, $t0, $t2
	sra $t2, $t2, 1
	move $a0, $t2
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t0, 3
	sub $t0, $zero, $t0
	li $t3, 1
	sub $t3, $zero, $t3
	add $t3, $t0, $t3
	sra $t3, $t3, 1
	move $a0, $t3
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t0, 5
	sub $t0, $zero, $t0
	li $t4, 3
	sub $t4, $zero, $t4
	add $t4, $t0, $t4
	sra $t4, $t4, 1
	move $a0, $t4
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall

	li $v0, 10
	syscall
