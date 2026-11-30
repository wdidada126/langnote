  .option norelax
  .data
  .text
  .globl __sysy_function_0
__sysy_function_0:
  andi t0, sp, 15
  bnez t0, .Labi_fail
  li t3, 16
  sub sp, sp, t3
.L0_entry:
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
  li t1, 3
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
  .globl __sysy_function_1
__sysy_function_1:
  andi t0, sp, 15
  bnez t0, .Labi_fail
  li t3, 32
  sub sp, sp, t3
  li t3, 28
  add t3, sp, t3
  sw ra, 0(t3)
.L1_entry:
  mv t0, a0
  li t3, 24
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 24
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 4
  add t3, sp, t3
  sw a0, 0(t3)
  li t3, 24
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 1
  add t0, t0, t1
  li t3, 12
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 12
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 16
  add t3, sp, t3
  sw a0, 0(t3)
  li t3, 4
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 16
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 20
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 20
  add t3, sp, t3
  lw a0, 0(t3)
  li t3, 28
  add t3, sp, t3
  lw ra, 0(t3)
  li t3, 32
  add sp, sp, t3
  ret
  .globl main
main:
  andi t0, sp, 15
  bnez t0, .Labi_fail
  li t3, 32
  sub sp, sp, t3
  li t3, 28
  add t3, sp, t3
  sw ra, 0(t3)
.L2_entry:
  li a0, 2
  call __sysy_function_0
  li t3, 0
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 3
  call __sysy_function_0
  li t3, 4
  add t3, sp, t3
  sw a0, 0(t3)
  li t3, 4
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_1
  li t3, 8
  add t3, sp, t3
  sw a0, 0(t3)
  li t3, 0
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 12
  add t3, sp, t3
  sw t0, 0(t3)
  li a0, 4
  call __sysy_function_1
  li t3, 16
  add t3, sp, t3
  sw a0, 0(t3)
  li t3, 16
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 20
  add t3, sp, t3
  sw a0, 0(t3)
  li t3, 12
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 20
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 24
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 24
  add t3, sp, t3
  lw a0, 0(t3)
  li t3, 28
  add t3, sp, t3
  lw ra, 0(t3)
  li t3, 32
  add sp, sp, t3
  ret

.Labi_fail:
  li a0, 1
  li a7, 93
  ecall
