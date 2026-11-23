.option norelax
.data
saved_sp:.word 0
.text
.globl _start
_start:
 la t0,saved_sp
 sw sp,0(t0)
 li s0,305419896
 li s1,305419897
 li s2,305419898
 li s3,305419899
 li s4,305419900
 li s5,305419901
 li s6,305419902
 li s7,305419903
 li s8,305419904
 li s9,305419905
 li s10,305419906
 li s11,305419907
 call main
 li t0,123456789
 bne a0,t0,fail
 la t0,saved_sp
 lw t1,0(t0)
 bne sp,t1,fail
 li t0,305419896
 bne s0,t0,fail
 li t0,305419897
 bne s1,t0,fail
 li t0,305419898
 bne s2,t0,fail
 li t0,305419899
 bne s3,t0,fail
 li t0,305419900
 bne s4,t0,fail
 li t0,305419901
 bne s5,t0,fail
 li t0,305419902
 bne s6,t0,fail
 li t0,305419903
 bne s7,t0,fail
 li t0,305419904
 bne s8,t0,fail
 li t0,305419905
 bne s9,t0,fail
 li t0,305419906
 bne s10,t0,fail
 li t0,305419907
 bne s11,t0,fail
 li a0,0
 j exit
fail:
 li a0,1
exit:
 li a7,93
 ecall
