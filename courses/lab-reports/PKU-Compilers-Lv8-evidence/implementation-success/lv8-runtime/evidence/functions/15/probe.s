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
  beqz t0, .Lbranch_skip_0
  la t3, .L0_if_then_1
  jr t3
.Lbranch_skip_0:
  la t3, .L0_if_else_2
  jr t3
.L0_if_then_1:
  li t3, 8
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 4
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 4
  add t3, sp, t3
  lw a0, 0(t3)
  li t3, 16
  add sp, sp, t3
  ret
.L0_if_else_2:
  li a0, 9
  li t3, 16
  add sp, sp, t3
  ret
  .globl main
main:
  andi t0, sp, 15
  bnez t0, .Labi_fail
  li t3, 16
  sub sp, sp, t3
  li t3, 12
  add t3, sp, t3
  sw ra, 0(t3)
.L1_entry:
  li a0, 0
  call __sysy_function_0
  li t3, 0
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 8
  call __sysy_function_0
  li t3, 4
  add t3, sp, t3
  sw a0, 0(t3)
  li t3, 0
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 4
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 8
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  lw a0, 0(t3)
  li t3, 12
  add t3, sp, t3
  lw ra, 0(t3)
  li t3, 16
  add sp, sp, t3
  ret

.Labi_fail:
  li a0, 1
  li a7, 93
  ecall
