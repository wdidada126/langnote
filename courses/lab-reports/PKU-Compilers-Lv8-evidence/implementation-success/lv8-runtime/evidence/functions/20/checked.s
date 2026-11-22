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
  mv t0, a0
  li t3, 12
  add t3, sp, t3
  sw t0, 0(t3)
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
  li t3, 12
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  lw a0, 0(t3)
  li t3, 16
  add sp, sp, t3
  ret
  .globl __sysy_function_1
__sysy_function_1:
  andi t0, sp, 15
  bnez t0, .Labi_fail
  li t3, 272
  sub sp, sp, t3
.L1_entry:
  mv t0, a0
  li t3, 192
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a1
  li t3, 196
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a2
  li t3, 200
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a3
  li t3, 204
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a4
  li t3, 208
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a5
  li t3, 212
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a6
  li t3, 216
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a7
  li t3, 220
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 272
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 224
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 276
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 228
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 280
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 232
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 284
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 236
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 288
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 240
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 292
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 244
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 296
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 248
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 300
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 252
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 192
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 2
  mul t0, t0, t1
  li t3, 4
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 196
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 6
  mul t0, t0, t1
  li t3, 12
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 4
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 12
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 16
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 200
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 20
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 20
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 5
  mul t0, t0, t1
  li t3, 24
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 16
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 24
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 28
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 204
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 32
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 32
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 1
  mul t0, t0, t1
  li t3, 36
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 28
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 36
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 40
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 208
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 44
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 44
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 4
  mul t0, t0, t1
  li t3, 48
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 40
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 48
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 52
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 212
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 56
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 56
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 2
  mul t0, t0, t1
  li t3, 60
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 52
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 60
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 64
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 216
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 68
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 68
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 1
  mul t0, t0, t1
  li t3, 72
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 64
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 72
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 76
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 220
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 80
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 80
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 4
  mul t0, t0, t1
  li t3, 84
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 76
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 84
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 88
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 224
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 92
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 92
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 1
  mul t0, t0, t1
  li t3, 96
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 88
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 96
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 100
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 228
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 104
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 104
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 2
  mul t0, t0, t1
  li t3, 108
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 100
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 108
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 112
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 232
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 116
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 116
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 1
  mul t0, t0, t1
  li t3, 120
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 112
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 120
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 124
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 236
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 128
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 128
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 1
  mul t0, t0, t1
  li t3, 132
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 124
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 132
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 136
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 240
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 140
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 140
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 3
  mul t0, t0, t1
  li t3, 144
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 136
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 144
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 148
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 244
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 152
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 152
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 1
  mul t0, t0, t1
  li t3, 156
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 148
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 156
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 160
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 248
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 164
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 164
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 4
  mul t0, t0, t1
  li t3, 168
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 160
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 168
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 172
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 252
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 176
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 176
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 4
  mul t0, t0, t1
  li t3, 180
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 172
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 180
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 184
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 184
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 256
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 256
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 188
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 188
  add t3, sp, t3
  lw a0, 0(t3)
  li t3, 272
  add sp, sp, t3
  ret
  .globl main
main:
  andi t0, sp, 15
  bnez t0, .Labi_fail
  li t3, 192
  sub sp, sp, t3
  li t3, 188
  add t3, sp, t3
  sw ra, 0(t3)
.L2_entry:
  la t3, __sysy_global_0
  lw t0, 0(t3)
  li t3, 32
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 32
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 100
  add t0, t0, t1
  li t3, 36
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 36
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 172
  add t3, sp, t3
  sw t0, 0(t3)
  li t0, 0
  li t1, 20
  sub t0, t0, t1
  li t3, 40
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 40
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 44
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 25
  sub t0, t0, t1
  li t3, 48
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 48
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 52
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 12
  call __sysy_function_0
  li t3, 56
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 25
  sub t0, t0, t1
  li t3, 60
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 60
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 64
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 34
  call __sysy_function_0
  li t3, 68
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 19
  sub t0, t0, t1
  li t3, 72
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 72
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 76
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 1
  call __sysy_function_0
  li t3, 80
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 8
  sub t0, t0, t1
  li t3, 84
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 84
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 88
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 17
  sub t0, t0, t1
  li t3, 92
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 92
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 96
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 50
  call __sysy_function_0
  li t3, 100
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 27
  call __sysy_function_0
  li t3, 104
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 11
  sub t0, t0, t1
  li t3, 108
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 108
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 112
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 16
  sub t0, t0, t1
  li t3, 116
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 116
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 120
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 48
  sub t0, t0, t1
  li t3, 124
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 124
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 128
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 10
  sub t0, t0, t1
  li t3, 132
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 132
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 136
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 8
  sub t0, t0, t1
  li t3, 140
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 140
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 144
  add t3, sp, t3
  sw a0, 0(t3)
  li t3, 44
  add t3, sp, t3
  lw a0, 0(t3)
  li t3, 52
  add t3, sp, t3
  lw a1, 0(t3)
  li t3, 56
  add t3, sp, t3
  lw a2, 0(t3)
  li t3, 64
  add t3, sp, t3
  lw a3, 0(t3)
  li t3, 68
  add t3, sp, t3
  lw a4, 0(t3)
  li t3, 76
  add t3, sp, t3
  lw a5, 0(t3)
  li t3, 80
  add t3, sp, t3
  lw a6, 0(t3)
  li t3, 88
  add t3, sp, t3
  lw a7, 0(t3)
  li t3, 96
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 100
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 4
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 104
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 112
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 12
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 120
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 16
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 128
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 20
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 136
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 24
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 144
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 28
  add t3, sp, t3
  sw t0, 0(t3)
  call __sysy_function_1
  li t3, 148
  add t3, sp, t3
  sw a0, 0(t3)
  li t3, 148
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 176
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 172
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 152
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 176
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 156
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 152
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 156
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 160
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, __sysy_global_0
  lw t0, 0(t3)
  li t3, 164
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 160
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 164
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 168
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 168
  add t3, sp, t3
  lw a0, 0(t3)
  li t3, 188
  add t3, sp, t3
  lw ra, 0(t3)
  li t3, 192
  add sp, sp, t3
  ret

.Labi_fail:
  li a0, 1
  li a7, 93
  ecall
