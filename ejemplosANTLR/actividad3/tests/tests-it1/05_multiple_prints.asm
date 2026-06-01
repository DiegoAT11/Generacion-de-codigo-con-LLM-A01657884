.data
_str0: .asciiz "done"

.text
.globl main
main:
	li $t0, 1
	move $a0, $t0
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t1, 2
	move $a0, $t1
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t2, 3
	move $a0, $t2
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t3, 4
	move $a0, $t3
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t4, 5
	move $a0, $t4
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t5, 10
	move $a0, $t5
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t6, 11
	move $a0, $t6
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t7, 12
	move $a0, $t7
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t8, 13
	move $a0, $t8
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t9, 14
	move $a0, $t9
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t10, 15
	move $a0, $t10
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	li $t11, 16
	move $a0, $t11
	li $v0, 1
	syscall
	li $a0, 10
	li $v0, 11
	syscall
	la $a0, _str0
	li $v0, 4
	syscall
	li $a0, 10
	li $v0, 11
	syscall

	li $v0, 10
	syscall
