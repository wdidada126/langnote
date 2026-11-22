  .option norelax
  .data
  .text
  .globl __sysy_function_0
__sysy_function_0:
  andi t0, sp, 15
  bnez t0, .Labi_fail
  li t3, 48
  sub sp, sp, t3
.L0_entry:
  mv t0, a0
  li t3, 36
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 0
  li t3, 40
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L0_while_cond_1
  jr t3
.L0_while_cond_1:
  li t3, 36
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  lw t0, 0(t3)
  beqz t0, .Lbranch_skip_0
  la t3, .L0_while_body_2
  jr t3
.Lbranch_skip_0:
  la t3, .L0_while_end_3
  jr t3
.L0_while_body_2:
  li t3, 36
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 4
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 4
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 1
  sub t0, t0, t1
  li t3, 8
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 36
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 36
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 12
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 12
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 2
  rem t0, t0, t1
  li t3, 16
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 16
  add t3, sp, t3
  lw t0, 0(t3)
  beqz t0, .Lbranch_skip_1
  la t3, .L0_if_then_4
  jr t3
.Lbranch_skip_1:
  la t3, .L0_if_else_5
  jr t3
.L0_while_end_3:
  li t3, 40
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 32
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 32
  add t3, sp, t3
  lw a0, 0(t3)
  li t3, 48
  add sp, sp, t3
  ret
.L0_if_then_4:
  la t3, .L0_while_cond_1
  jr t3
.L0_if_else_5:
  la t3, .L0_if_end_6
  jr t3
.L0_if_end_6:
  li t3, 40
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 20
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 36
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 24
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 20
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 24
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 28
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 28
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 40
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L0_while_cond_1
  jr t3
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
  li a0, 10
  call __sysy_function_0
  li t3, 0
  add t3, sp, t3
  sw a0, 0(t3)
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
