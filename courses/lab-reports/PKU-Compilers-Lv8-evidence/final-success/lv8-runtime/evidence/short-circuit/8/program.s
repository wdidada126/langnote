  .option norelax
  .data
  .text
  .globl main
main:
  li t3, 48
  sub sp, sp, t3
.L0_entry:
  li t0, 1
  li t3, 28
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 0
  li t3, 32
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 7
  li t3, 36
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 28
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 0
  li t3, 40
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  lw t0, 0(t3)
  beqz t0, .Lbranch_skip_0
  la t3, .L0_sc_rhs_1
  jr t3
.Lbranch_skip_0:
  la t3, .L0_sc_end_2
  jr t3
.L0_sc_rhs_1:
  li t3, 32
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 4
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 1
  li t3, 44
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 4
  add t3, sp, t3
  lw t0, 0(t3)
  beqz t0, .Lbranch_skip_1
  la t3, .L0_sc_end_4
  jr t3
.Lbranch_skip_1:
  la t3, .L0_sc_rhs_3
  jr t3
.L0_sc_end_2:
  li t3, 40
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 24
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 24
  add t3, sp, t3
  lw a0, 0(t3)
  li t3, 48
  add sp, sp, t3
  ret
.L0_sc_rhs_3:
  ebreak
  li t3, 36
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 0
  xor t0, t0, t1
  snez t0, t0
  li t3, 12
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 12
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 44
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L0_sc_end_4
  jr t3
.L0_sc_end_4:
  li t3, 44
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 16
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 16
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 0
  xor t0, t0, t1
  snez t0, t0
  li t3, 20
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 20
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 40
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L0_sc_end_2
  jr t3
