  .option norelax
  .data
  .text
  .globl __sysy_function_0
__sysy_function_0:
  andi t0, sp, 15
  bnez t0, .Labi_fail
.L0_entry:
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
  li a0, 123456789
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
