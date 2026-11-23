  .option norelax
  .data
__sysy_global_0:
  .word 0
  .text
  .globl main
main:
  andi t0, sp, 15
  bnez t0, .Labi_fail
  li t3, 48
  sub sp, sp, t3
  li t3, 44
  add t3, sp, t3
  sw ra, 0(t3)
.L0_entry:
  la t3, __sysy_global_0
  lw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 1
  add t0, t0, t1
  li t3, 4
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 4
  add t3, sp, t3
  lw t0, 0(t3)
  la t3, __sysy_global_0
  sw t0, 0(t3)
  la t3, __sysy_global_0
  lw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 5
  slt t0, t0, t1
  li t3, 12
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 12
  add t3, sp, t3
  lw t0, 0(t3)
  beqz t0, .Lbranch_skip_0
  la t3, .L0_if_then_1
  jr t3
.Lbranch_skip_0:
  la t3, .L0_if_else_2
  jr t3
.L0_if_then_1:
  call main
  li t3, 16
  add t3, sp, t3
  sw a0, 0(t3)
  li t3, 16
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 36
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 36
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 20
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, __sysy_global_0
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
  lw a0, 0(t3)
  li t3, 44
  add t3, sp, t3
  lw ra, 0(t3)
  li t3, 48
  add sp, sp, t3
  ret
.L0_if_else_2:
  la t3, .L0_if_end_3
  jr t3
.L0_if_end_3:
  la t3, __sysy_global_0
  lw t0, 0(t3)
  li t3, 32
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 32
  add t3, sp, t3
  lw a0, 0(t3)
  li t3, 44
  add t3, sp, t3
  lw ra, 0(t3)
  li t3, 48
  add sp, sp, t3
  ret

.Labi_fail:
  li a0, 1
  li a7, 93
  ecall
