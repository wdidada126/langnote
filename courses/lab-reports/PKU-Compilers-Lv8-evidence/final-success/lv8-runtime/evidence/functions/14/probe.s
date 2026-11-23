  .option norelax
  .data
__sysy_global_0:
  .word 1
  .text
  .globl __sysy_function_0
__sysy_function_0:
  andi t0, sp, 15
  bnez t0, .Labi_fail
  li t3, 16
  sub sp, sp, t3
.L0_entry:
  la t3, __sysy_global_0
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
  li t3, 16
  add sp, sp, t3
  ret
.L0_if_else_2:
  la t3, .L0_if_end_3
  jr t3
.L0_if_end_3:
  li t0, 4
  la t3, __sysy_global_0
  sw t0, 0(t3)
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
  call __sysy_function_0
  la t3, __sysy_global_0
  lw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 0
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
