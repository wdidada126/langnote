  .option norelax
  .data
  .text
  .globl __sysy_function_0
__sysy_function_0:
  andi t0, sp, 15
  bnez t0, .Labi_fail
  li t3, 160
  sub sp, sp, t3
.L0_entry:
  mv t0, a0
  li t3, 112
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a1
  li t3, 116
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a2
  li t3, 120
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a3
  li t3, 124
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a4
  li t3, 128
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a5
  li t3, 132
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a6
  li t3, 136
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a7
  li t3, 140
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 160
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 144
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 164
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 148
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 112
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 116
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 4
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 2
  li t3, 4
  add t3, sp, t3
  lw t1, 0(t3)
  mul t0, t0, t1
  li t3, 8
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 12
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 120
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 16
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 3
  li t3, 16
  add t3, sp, t3
  lw t1, 0(t3)
  mul t0, t0, t1
  li t3, 20
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 12
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 20
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 24
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 124
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 28
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 4
  li t3, 28
  add t3, sp, t3
  lw t1, 0(t3)
  mul t0, t0, t1
  li t3, 32
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 24
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 32
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 36
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 128
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 40
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 5
  li t3, 40
  add t3, sp, t3
  lw t1, 0(t3)
  mul t0, t0, t1
  li t3, 44
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 36
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 44
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 48
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 132
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 52
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 6
  li t3, 52
  add t3, sp, t3
  lw t1, 0(t3)
  mul t0, t0, t1
  li t3, 56
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 48
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 56
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 60
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 136
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 64
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 7
  li t3, 64
  add t3, sp, t3
  lw t1, 0(t3)
  mul t0, t0, t1
  li t3, 68
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 60
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 68
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 72
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 140
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 76
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 8
  li t3, 76
  add t3, sp, t3
  lw t1, 0(t3)
  mul t0, t0, t1
  li t3, 80
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 72
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 80
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 84
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 144
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 88
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 9
  li t3, 88
  add t3, sp, t3
  lw t1, 0(t3)
  mul t0, t0, t1
  li t3, 92
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 84
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 92
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 96
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 148
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 100
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 10
  li t3, 100
  add t3, sp, t3
  lw t1, 0(t3)
  mul t0, t0, t1
  li t3, 104
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 96
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 104
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 108
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 108
  add t3, sp, t3
  lw a0, 0(t3)
  li t3, 160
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
  li a0, 1
  li a1, 2
  li a2, 3
  li a3, 4
  li a4, 5
  li a5, 6
  li a6, 7
  li a7, 8
  li t0, 9
  li t3, 4
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 10
  li t3, 4
  add t3, sp, t3
  sw t0, 0(t3)
  call __sysy_function_0
  li t3, 8
  add t3, sp, t3
  sw a0, 0(t3)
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
