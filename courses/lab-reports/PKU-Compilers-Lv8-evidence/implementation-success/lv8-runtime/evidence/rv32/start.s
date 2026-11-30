.text
.globl _start
_start:
 call main
 li t0, 2147483647
 bne a0, t0, fail
 li a0, 0
 j exit
fail:
 li a0, 1
exit:
 li a7, 93
 ecall
