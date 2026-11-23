  .option norelax
  .data
  .text
  .globl main
main:
  andi t0, sp, 15
  bnez t0, .Labi_fail
  li t3, 416
  sub sp, sp, t3
.L0_entry:
  li t0, 0
  li t3, 112
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 0
  li t3, 116
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L0_while_cond_1
  jr t3
.L0_while_cond_1:
  li t3, 112
  add t3, sp, t3
  lw t0, 0(t3)
  sw t0, 0(sp)
  lw t0, 0(sp)
  li t1, 4
  slt t0, t0, t1
  sw t0, 4(sp)
  lw t0, 4(sp)
  beqz t0, .Lbranch_skip_0
  la t3, .L0_while_body_2
  jr t3
.Lbranch_skip_0:
  la t3, .L0_while_end_3
  jr t3
.L0_while_body_2:
  li t3, 120
  add t0, sp, t3
  li t1, 0
  li t2, 36
  mul t1, t1, t2
  add t0, t0, t1
  sw t0, 8(sp)
  lw t0, 8(sp)
  li t1, 0
  li t2, 4
  mul t1, t1, t2
  add t0, t0, t1
  sw t0, 12(sp)
  li t0, 0
  li t3, 408
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L0_array_zero_cond_4
  jr t3
.L0_while_end_3:
  li t3, 116
  add t3, sp, t3
  lw t0, 0(t3)
  sw t0, 108(sp)
  lw a0, 108(sp)
  li t3, 416
  add sp, sp, t3
  ret
.L0_array_zero_cond_4:
  li t3, 408
  add t3, sp, t3
  lw t0, 0(t3)
  sw t0, 16(sp)
  lw t0, 16(sp)
  li t1, 72
  slt t0, t0, t1
  sw t0, 20(sp)
  lw t0, 20(sp)
  beqz t0, .Lbranch_skip_1
  la t3, .L0_array_zero_body_5
  jr t3
.Lbranch_skip_1:
  la t3, .L0_array_zero_end_6
  jr t3
.L0_array_zero_body_5:
  lw t0, 12(sp)
  lw t1, 16(sp)
  li t2, 4
  mul t1, t1, t2
  add t0, t0, t1
  sw t0, 24(sp)
  lw t1, 24(sp)
  li t0, 0
  sw t0, 0(t1)
  lw t0, 16(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 28(sp)
  lw t0, 28(sp)
  li t3, 408
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L0_array_zero_cond_4
  jr t3
.L0_array_zero_end_6:
  li t3, 120
  add t0, sp, t3
  li t1, 0
  li t2, 36
  mul t1, t1, t2
  add t0, t0, t1
  sw t0, 32(sp)
  lw t0, 32(sp)
  li t1, 0
  li t2, 4
  mul t1, t1, t2
  add t0, t0, t1
  sw t0, 36(sp)
  li t3, 120
  add t0, sp, t3
  li t1, 0
  li t2, 36
  mul t1, t1, t2
  add t0, t0, t1
  sw t0, 40(sp)
  lw t0, 40(sp)
  li t1, 0
  li t2, 4
  mul t1, t1, t2
  add t0, t0, t1
  sw t0, 44(sp)
  lw t0, 44(sp)
  lw t0, 0(t0)
  sw t0, 48(sp)
  lw t0, 48(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 52(sp)
  lw t1, 36(sp)
  lw t0, 52(sp)
  sw t0, 0(t1)
  li t3, 116
  add t3, sp, t3
  lw t0, 0(t3)
  sw t0, 56(sp)
  li t3, 120
  add t0, sp, t3
  li t1, 0
  li t2, 36
  mul t1, t1, t2
  add t0, t0, t1
  sw t0, 60(sp)
  lw t0, 60(sp)
  li t1, 0
  li t2, 4
  mul t1, t1, t2
  add t0, t0, t1
  sw t0, 64(sp)
  lw t0, 64(sp)
  lw t0, 0(t0)
  sw t0, 68(sp)
  lw t0, 56(sp)
  lw t1, 68(sp)
  add t0, t0, t1
  sw t0, 72(sp)
  li t3, 120
  add t0, sp, t3
  li t1, 7
  li t2, 36
  mul t1, t1, t2
  add t0, t0, t1
  sw t0, 76(sp)
  lw t0, 76(sp)
  li t1, 8
  li t2, 4
  mul t1, t1, t2
  add t0, t0, t1
  sw t0, 80(sp)
  lw t0, 80(sp)
  lw t0, 0(t0)
  sw t0, 84(sp)
  lw t0, 72(sp)
  lw t1, 84(sp)
  add t0, t0, t1
  sw t0, 88(sp)
  lw t0, 88(sp)
  li t3, 116
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 120
  add t0, sp, t3
  li t1, 7
  li t2, 36
  mul t1, t1, t2
  add t0, t0, t1
  sw t0, 92(sp)
  lw t0, 92(sp)
  li t1, 8
  li t2, 4
  mul t1, t1, t2
  add t0, t0, t1
  sw t0, 96(sp)
  lw t1, 96(sp)
  li t0, 99
  sw t0, 0(t1)
  li t3, 112
  add t3, sp, t3
  lw t0, 0(t3)
  sw t0, 100(sp)
  lw t0, 100(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 104(sp)
  lw t0, 104(sp)
  li t3, 112
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L0_while_cond_1
  jr t3

.Labi_fail:
  li a0, 1
  li a7, 93
  ecall
