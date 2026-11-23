  .option norelax
  .data
  .text
  .globl main
main:
  li t3, 64
  sub sp, sp, t3
  li t3, 60
  add t3, sp, t3
  sw ra, 0(t3)
.L0_entry:
  call getch
  li t3, 0
  add t3, sp, t3
  sw a0, 0(t3)
  li t3, 0
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 40
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L0_while_cond_1
  jr t3
.L0_while_cond_1:
  li t3, 40
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 4
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 4
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 10
  xor t0, t0, t1
  snez t0, t0
  li t3, 8
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 0
  li t3, 44
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  lw t0, 0(t3)
  beqz t0, .Lbranch_skip_0
  la t3, .L0_sc_rhs_4
  jr t3
.Lbranch_skip_0:
  la t3, .L0_sc_end_5
  jr t3
.L0_while_body_2:
  li t3, 40
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 32
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 32
  add t3, sp, t3
  lw a0, 0(t3)
  call putch
  call getch
  li t3, 36
  add t3, sp, t3
  sw a0, 0(t3)
  li t3, 36
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 40
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L0_while_cond_1
  jr t3
.L0_while_end_3:
  li a0, 10
  call putch
  li a0, 0
  li t3, 60
  add t3, sp, t3
  lw ra, 0(t3)
  li t3, 64
  add sp, sp, t3
  ret
.L0_sc_rhs_4:
  li t3, 40
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 12
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 0
  li t1, 1
  sub t0, t0, t1
  li t3, 16
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 12
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 16
  add t3, sp, t3
  lw t1, 0(t3)
  xor t0, t0, t1
  snez t0, t0
  li t3, 20
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 20
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 0
  xor t0, t0, t1
  snez t0, t0
  li t3, 24
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 24
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 44
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L0_sc_end_5
  jr t3
.L0_sc_end_5:
  li t3, 44
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 28
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 28
  add t3, sp, t3
  lw t0, 0(t3)
  beqz t0, .Lbranch_skip_1
  la t3, .L0_while_body_2
  jr t3
.Lbranch_skip_1:
  la t3, .L0_while_end_3
  jr t3
