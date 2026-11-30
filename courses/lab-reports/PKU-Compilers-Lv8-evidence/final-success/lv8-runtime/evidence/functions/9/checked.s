  .option norelax
  .data
__sysy_global_0:
  .word 0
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
  li a0, 1
  li t3, 16
  add sp, sp, t3
  ret
  .globl main
main:
  andi t0, sp, 15
  bnez t0, .Labi_fail
  li t3, 96
  sub sp, sp, t3
  li t3, 92
  add t3, sp, t3
  sw ra, 0(t3)
.L1_entry:
  li t0, 0
  li t3, 68
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 1
  li t3, 72
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 68
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 0
  li t3, 76
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  lw t0, 0(t3)
  beqz t0, .Lbranch_skip_0
  la t3, .L1_sc_rhs_1
  jr t3
.Lbranch_skip_0:
  la t3, .L1_sc_end_2
  jr t3
.L1_sc_rhs_1:
  call __sysy_function_0
  li t3, 4
  add t3, sp, t3
  sw a0, 0(t3)
  li t3, 4
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 0
  xor t0, t0, t1
  snez t0, t0
  li t3, 8
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 76
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L1_sc_end_2
  jr t3
.L1_sc_end_2:
  li t3, 76
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 12
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 72
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 16
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 1
  li t3, 80
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 16
  add t3, sp, t3
  lw t0, 0(t3)
  beqz t0, .Lbranch_skip_1
  la t3, .L1_sc_end_4
  jr t3
.Lbranch_skip_1:
  la t3, .L1_sc_rhs_3
  jr t3
.L1_sc_rhs_3:
  call __sysy_function_0
  li t3, 20
  add t3, sp, t3
  sw a0, 0(t3)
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
  li t3, 80
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L1_sc_end_4
  jr t3
.L1_sc_end_4:
  li t3, 80
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 28
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 72
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 32
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 0
  li t3, 84
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 32
  add t3, sp, t3
  lw t0, 0(t3)
  beqz t0, .Lbranch_skip_2
  la t3, .L1_sc_rhs_5
  jr t3
.Lbranch_skip_2:
  la t3, .L1_sc_end_6
  jr t3
.L1_sc_rhs_5:
  call __sysy_function_0
  li t3, 36
  add t3, sp, t3
  sw a0, 0(t3)
  li t3, 36
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 0
  xor t0, t0, t1
  snez t0, t0
  li t3, 40
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 40
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 84
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L1_sc_end_6
  jr t3
.L1_sc_end_6:
  li t3, 84
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 44
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 68
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 48
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 1
  li t3, 88
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 48
  add t3, sp, t3
  lw t0, 0(t3)
  beqz t0, .Lbranch_skip_3
  la t3, .L1_sc_end_8
  jr t3
.Lbranch_skip_3:
  la t3, .L1_sc_rhs_7
  jr t3
.L1_sc_rhs_7:
  call __sysy_function_0
  li t3, 52
  add t3, sp, t3
  sw a0, 0(t3)
  li t3, 52
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 0
  xor t0, t0, t1
  snez t0, t0
  li t3, 56
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 56
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 88
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, .L1_sc_end_8
  jr t3
.L1_sc_end_8:
  li t3, 88
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 60
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, __sysy_global_0
  lw t0, 0(t3)
  li t3, 64
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 64
  add t3, sp, t3
  lw a0, 0(t3)
  li t3, 92
  add t3, sp, t3
  lw ra, 0(t3)
  li t3, 96
  add sp, sp, t3
  ret

.Labi_fail:
  li a0, 1
  li a7, 93
  ecall
