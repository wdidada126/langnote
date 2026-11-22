.option norelax
.data
.globl rhs_count_probe
rhs_count_probe:.word 0
probe_output:.word 0,0
.text
.globl _start
_start:
 call main
 la t0,probe_output
 sw a0,0(t0)
 la t2,rhs_count_probe
 lw t1,0(t2)
 sw t1,4(t0)
 li a0,1
 mv a1,t0
 li a2,8
 li a7,64
 ecall
 li a0,0
 li a7,93
 ecall
