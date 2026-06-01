.data

.text
.globl main
main:
	li $t0, 4
	li $t1, 5
	sll $t0, $t0, 1
	add $t0, $t0, $t1
	move $a0, $t0
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t1, 0
	li $t2, 10
	sll $t1, $t1, 1
	add $t1, $t1, $t2
	move $a0, $t1
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t2, 1
	li $t3, 1
	sll $t2, $t2, 1
	add $t2, $t2, $t3
	move $a0, $t2
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall

	li $v0, 10
	syscall
