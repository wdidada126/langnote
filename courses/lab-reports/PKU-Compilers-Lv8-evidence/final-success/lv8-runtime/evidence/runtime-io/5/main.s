  .option norelax
  .data
__sysy_global_0:
  .word 0
  .text
  .globl __sysy_function_0
__sysy_function_0:
  li t3, 16
  sub sp, sp, t3
  li t3, 12
  add t3, sp, t3
  sw ra, 0(t3)
.L0_entry:
  call getint
  li t3, 0
  add t3, sp, t3
  sw a0, 0(t3)
  li t3, 0
  add t3, sp, t3
  lw t0, 0(t3)
  la t3, __sysy_global_0
  sw t0, 0(t3)
  li t3, 12
  add t3, sp, t3
  lw ra, 0(t3)
  li t3, 16
  add sp, sp, t3
  ret
  .globl __sysy_function_1
__sysy_function_1:
  li t3, 16
  sub sp, sp, t3
.L1_entry:
  mv t0, a0
  li t3, 8
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 2
  mul t0, t0, t1
  li t3, 4
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 4
  add t3, sp, t3
  lw a0, 0(t3)
  li t3, 16
  add sp, sp, t3
  ret
  .globl main
main:
  li t3, 16
  sub sp, sp, t3
  li t3, 12
  add t3, sp, t3
  sw ra, 0(t3)
.L2_entry:
  call __sysy_function_0
  la t3, __sysy_global_0
  lw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_1
  li t3, 4
  add t3, sp, t3
  sw a0, 0(t3)
  li t3, 4
  add t3, sp, t3
  lw a0, 0(t3)
  call putint
  li a0, 10
  call putch
  li a0, 0
  li t3, 12
  add t3, sp, t3
  lw ra, 0(t3)
  li t3, 16
  add sp, sp, t3
  ret
