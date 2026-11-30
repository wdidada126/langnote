  .option norelax
  .data
  .text
  .globl main
main:
  andi t0, sp, 15
  bnez t0, .Labi_fail
  li t3, 8336
  sub sp, sp, t3
.L0_entry:
  li t3, 124
  add t0, sp, t3
  li t1, 0
  li t2, 4
  mul t1, t1, t2
  add t0, t0, t1
  sw t0, 0(sp)
  li t0, 0
  li t3, 8316
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L0_array_zero_cond_1
  jr t3
.L0_array_zero_cond_1:
  li t3, 8316
  add t3, sp, t3
  lw t0, 0(t3)
  sw t0, 4(sp)
  lw t0, 4(sp)
  li t1, 2048
  slt t0, t0, t1
  sw t0, 8(sp)
  lw t0, 8(sp)
  beqz t0, .Lbranch_skip_0
  la t3, .L0_array_zero_body_2
  jr t3
.Lbranch_skip_0:
  la t3, .L0_array_zero_end_3
  jr t3
.L0_array_zero_body_2:
  lw t0, 0(sp)
  lw t1, 4(sp)
  li t2, 4
  mul t1, t1, t2
  add t0, t0, t1
  sw t0, 12(sp)
  lw t1, 12(sp)
  li t0, 0
  sw t0, 0(t1)
  lw t0, 4(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 16(sp)
  lw t0, 16(sp)
  li t3, 8316
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L0_array_zero_cond_1
  jr t3
.L0_array_zero_end_3:
  li t0, 0
  li t3, 8320
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 0
  li t3, 8324
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L0_while_cond_4
  jr t3
.L0_while_cond_4:
  li t3, 8320
  add t3, sp, t3
  lw t0, 0(t3)
  sw t0, 20(sp)
  lw t0, 20(sp)
  li t1, 2048
  slt t0, t0, t1
  sw t0, 24(sp)
  lw t0, 24(sp)
  beqz t0, .Lbranch_skip_1
  la t3, .L0_while_body_5
  jr t3
.Lbranch_skip_1:
  la t3, .L0_while_end_6
  jr t3
.L0_while_body_5:
  li t3, 8324
  add t3, sp, t3
  lw t0, 0(t3)
  sw t0, 28(sp)
  li t3, 8320
  add t3, sp, t3
  lw t0, 0(t3)
  sw t0, 32(sp)
  li t3, 124
  add t0, sp, t3
  lw t1, 32(sp)
  li t2, 4
  mul t1, t1, t2
  add t0, t0, t1
  sw t0, 36(sp)
  lw t0, 36(sp)
  lw t0, 0(t0)
  sw t0, 40(sp)
  lw t0, 28(sp)
  lw t1, 40(sp)
  add t0, t0, t1
  sw t0, 44(sp)
  lw t0, 44(sp)
  li t3, 8324
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 8320
  add t3, sp, t3
  lw t0, 0(t3)
  sw t0, 48(sp)
  lw t0, 48(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 52(sp)
  lw t0, 52(sp)
  li t3, 8320
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L0_while_cond_4
  jr t3
.L0_while_end_6:
  li t0, 0
  li t3, 8320
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L0_while_cond_7
  jr t3
.L0_while_cond_7:
  li t3, 8320
  add t3, sp, t3
  lw t0, 0(t3)
  sw t0, 56(sp)
  lw t0, 56(sp)
  li t1, 2048
  slt t0, t0, t1
  sw t0, 60(sp)
  lw t0, 60(sp)
  beqz t0, .Lbranch_skip_2
  la t3, .L0_while_body_8
  jr t3
.Lbranch_skip_2:
  la t3, .L0_while_end_9
  jr t3
.L0_while_body_8:
  li t3, 8320
  add t3, sp, t3
  lw t0, 0(t3)
  sw t0, 64(sp)
  li t3, 124
  add t0, sp, t3
  lw t1, 64(sp)
  li t2, 4
  mul t1, t1, t2
  add t0, t0, t1
  sw t0, 68(sp)
  li t3, 8320
  add t3, sp, t3
  lw t0, 0(t3)
  sw t0, 72(sp)
  lw t0, 72(sp)
  li t1, 31
  rem t0, t0, t1
  sw t0, 76(sp)
  lw t1, 68(sp)
  lw t0, 76(sp)
  sw t0, 0(t1)
  li t3, 8324
  add t3, sp, t3
  lw t0, 0(t3)
  sw t0, 80(sp)
  li t3, 8320
  add t3, sp, t3
  lw t0, 0(t3)
  sw t0, 84(sp)
  li t3, 124
  add t0, sp, t3
  lw t1, 84(sp)
  li t2, 4
  mul t1, t1, t2
  add t0, t0, t1
  sw t0, 88(sp)
  lw t0, 88(sp)
  lw t0, 0(t0)
  sw t0, 92(sp)
  lw t0, 80(sp)
  lw t1, 92(sp)
  add t0, t0, t1
  sw t0, 96(sp)
  lw t0, 96(sp)
  li t3, 8324
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 8320
  add t3, sp, t3
  lw t0, 0(t3)
  sw t0, 100(sp)
  lw t0, 100(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 104(sp)
  lw t0, 104(sp)
  li t3, 8320
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L0_while_cond_7
  jr t3
.L0_while_end_9:
  li t3, 8324
  add t3, sp, t3
  lw t0, 0(t3)
  sw t0, 108(sp)
  li t3, 124
  add t0, sp, t3
  li t1, 2047
  li t2, 4
  mul t1, t1, t2
  add t0, t0, t1
  sw t0, 112(sp)
  lw t0, 112(sp)
  lw t0, 0(t0)
  sw t0, 116(sp)
  lw t0, 108(sp)
  lw t1, 116(sp)
  add t0, t0, t1
  sw t0, 120(sp)
  lw a0, 120(sp)
  li t3, 8336
  add sp, sp, t3
  ret

.Labi_fail:
  li a0, 1
  li a7, 93
  ecall
