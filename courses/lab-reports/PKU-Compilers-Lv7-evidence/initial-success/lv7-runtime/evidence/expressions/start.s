.text
.globl _start
_start:
 mv s1, sp
 li s0, 305419896
 call main
 li t0, 0
 bne a0, t0, fail
 bne sp, s1, fail
 li t0, 305419896
 bne s0, t0, fail
 li a0, 0
 j exit
fail:
 li a0, 1
exit:
 li a7, 93
 ecall
