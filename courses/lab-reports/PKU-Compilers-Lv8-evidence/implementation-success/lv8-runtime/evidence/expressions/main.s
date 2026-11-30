  .option norelax
  .data
  .text
  .globl main
main:
  li t3, 48
  sub sp, sp, t3
.L0_entry:
  li t0, 29
  li t1, 33
  xor t0, t0, t1
  seqz t0, t0
  li t3, 0
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 997
  rem t0, t0, t1
  li t3, 4
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 73
  li t1, 17
  mul t0, t0, t1
  li t3, 8
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 997
  rem t0, t0, t1
  li t3, 12
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 4
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 12
  add t3, sp, t3
  lw t1, 0(t3)
  mul t0, t0, t1
  li t3, 16
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 16
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 997
  rem t0, t0, t1
  li t3, 20
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 68
  li t1, 23
  add t0, t0, t1
  li t3, 24
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 24
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 997
  rem t0, t0, t1
  li t3, 28
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 28
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 64
  mul t0, t0, t1
  li t3, 32
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 32
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 997
  rem t0, t0, t1
  li t3, 36
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 20
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 36
  add t3, sp, t3
  lw t1, 0(t3)
  slt t0, t1, t0
  li t3, 40
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 40
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 997
  rem t0, t0, t1
  li t3, 44
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 44
  add t3, sp, t3
  lw a0, 0(t3)
  li t3, 48
  add sp, sp, t3
  ret
