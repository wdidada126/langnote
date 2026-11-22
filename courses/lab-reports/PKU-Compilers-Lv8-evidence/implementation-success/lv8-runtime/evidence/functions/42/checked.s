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
  li t3, 656
  sub sp, sp, t3
.L1_entry:
  mv t0, a0
  li t3, 480
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a1
  li t3, 484
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a2
  li t3, 488
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a3
  li t3, 492
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a4
  li t3, 496
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a5
  li t3, 500
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a6
  li t3, 504
  add t3, sp, t3
  sw t0, 0(t3)
  mv t0, a7
  li t3, 508
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 656
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 512
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 660
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 516
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 664
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 520
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 668
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 524
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 672
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 528
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 676
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 532
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 680
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 536
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 684
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 540
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 688
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 544
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 692
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 548
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 696
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 552
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 700
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 556
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 704
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 560
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 708
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 564
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 712
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 568
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 716
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 572
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 720
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 576
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 724
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 580
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 728
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 584
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 732
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 588
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 736
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 592
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 740
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 596
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 744
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 600
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 748
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 604
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 752
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 608
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 756
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 612
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 760
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 616
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 764
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 620
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 768
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 624
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 772
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 628
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 776
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 632
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 780
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 636
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 480
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 1
  mul t0, t0, t1
  li t3, 4
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 484
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 2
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
  li t3, 488
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 20
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 20
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 3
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
  li t3, 492
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 32
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 32
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 4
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
  li t3, 496
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 44
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 44
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 6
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
  li t3, 500
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 56
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 56
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 3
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
  li t3, 504
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 68
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 68
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 3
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
  li t3, 508
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 80
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 80
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 1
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
  li t3, 512
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 92
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 92
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 6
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
  li t3, 516
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 104
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 104
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 6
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
  li t3, 520
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 116
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 116
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 3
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
  li t3, 524
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 128
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 128
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 6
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
  li t3, 528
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
  li t3, 532
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 152
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 152
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 5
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
  li t3, 536
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 164
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 164
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 3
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
  li t3, 540
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 176
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 176
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 5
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
  li t3, 544
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 188
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 188
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 3
  mul t0, t0, t1
  li t3, 192
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 184
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 192
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 196
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 548
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 200
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 200
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 1
  mul t0, t0, t1
  li t3, 204
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 196
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 204
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 208
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 552
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 212
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 212
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 1
  mul t0, t0, t1
  li t3, 216
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 208
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 216
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 220
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 556
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 224
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 224
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 4
  mul t0, t0, t1
  li t3, 228
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 220
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 228
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 232
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 560
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 236
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 236
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 1
  mul t0, t0, t1
  li t3, 240
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 232
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 240
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 244
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 564
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 248
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 248
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 5
  mul t0, t0, t1
  li t3, 252
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 244
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 252
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 256
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 568
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 260
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 260
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 3
  mul t0, t0, t1
  li t3, 264
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 256
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 264
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 268
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 572
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 272
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 272
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 6
  mul t0, t0, t1
  li t3, 276
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 268
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 276
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 280
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 576
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 284
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 284
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 5
  mul t0, t0, t1
  li t3, 288
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 280
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 288
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 292
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 580
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 296
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 296
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 5
  mul t0, t0, t1
  li t3, 300
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 292
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 300
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 304
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 584
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 308
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 308
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 1
  mul t0, t0, t1
  li t3, 312
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 304
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 312
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 316
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 588
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 320
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 320
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 3
  mul t0, t0, t1
  li t3, 324
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 316
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 324
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 328
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 592
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 332
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 332
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 2
  mul t0, t0, t1
  li t3, 336
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 328
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 336
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 340
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 596
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 344
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 344
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 1
  mul t0, t0, t1
  li t3, 348
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 340
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 348
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 352
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 600
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 356
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 356
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 1
  mul t0, t0, t1
  li t3, 360
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 352
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 360
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 364
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 604
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 368
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 368
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 4
  mul t0, t0, t1
  li t3, 372
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 364
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 372
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 376
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 608
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 380
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 380
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 6
  mul t0, t0, t1
  li t3, 384
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 376
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 384
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 388
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 612
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 392
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 392
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 2
  mul t0, t0, t1
  li t3, 396
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 388
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 396
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 400
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 616
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 404
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 404
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 6
  mul t0, t0, t1
  li t3, 408
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 400
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 408
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 412
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 620
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 416
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 416
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 1
  mul t0, t0, t1
  li t3, 420
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 412
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 420
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 424
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 624
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 428
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 428
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 5
  mul t0, t0, t1
  li t3, 432
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 424
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 432
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 436
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 628
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 440
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 440
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 2
  mul t0, t0, t1
  li t3, 444
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 436
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 444
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 448
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 632
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 452
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 452
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 6
  mul t0, t0, t1
  li t3, 456
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 448
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 456
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 460
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 636
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 464
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 464
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 3
  mul t0, t0, t1
  li t3, 468
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 460
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 468
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 472
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 472
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 640
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 640
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 476
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 476
  add t3, sp, t3
  lw a0, 0(t3)
  li t3, 656
  add sp, sp, t3
  ret
  .globl main
main:
  andi t0, sp, 15
  bnez t0, .Labi_fail
  li t3, 432
  sub sp, sp, t3
  li t3, 428
  add t3, sp, t3
  sw ra, 0(t3)
.L2_entry:
  la t3, __sysy_global_0
  lw t0, 0(t3)
  li t3, 128
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 128
  add t3, sp, t3
  lw t0, 0(t3)
  li t1, 100
  add t0, t0, t1
  li t3, 132
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 132
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 420
  add t3, sp, t3
  sw t0, 0(t3)
  li a0, 40
  call __sysy_function_0
  li t3, 136
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 44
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
  li t0, 0
  li t1, 28
  sub t0, t0, t1
  li t3, 148
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 148
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 152
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 45
  sub t0, t0, t1
  li t3, 156
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 156
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 160
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 9
  sub t0, t0, t1
  li t3, 164
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 164
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 168
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 5
  call __sysy_function_0
  li t3, 172
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 10
  call __sysy_function_0
  li t3, 176
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 23
  sub t0, t0, t1
  li t3, 180
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 180
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 184
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 6
  call __sysy_function_0
  li t3, 188
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 27
  sub t0, t0, t1
  li t3, 192
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 192
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 196
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 35
  sub t0, t0, t1
  li t3, 200
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 200
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 204
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 26
  call __sysy_function_0
  li t3, 208
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 50
  call __sysy_function_0
  li t3, 212
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 16
  sub t0, t0, t1
  li t3, 216
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 216
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 220
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 28
  call __sysy_function_0
  li t3, 224
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 16
  call __sysy_function_0
  li t3, 228
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 25
  call __sysy_function_0
  li t3, 232
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 32
  sub t0, t0, t1
  li t3, 236
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 236
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 240
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 3
  sub t0, t0, t1
  li t3, 244
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 244
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 248
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 29
  sub t0, t0, t1
  li t3, 252
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 252
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 256
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 21
  sub t0, t0, t1
  li t3, 260
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 260
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 264
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 44
  call __sysy_function_0
  li t3, 268
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 45
  call __sysy_function_0
  li t3, 272
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 8
  sub t0, t0, t1
  li t3, 276
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 276
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 280
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 20
  sub t0, t0, t1
  li t3, 284
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 284
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 288
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 47
  call __sysy_function_0
  li t3, 292
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 47
  sub t0, t0, t1
  li t3, 296
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 296
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 300
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 31
  sub t0, t0, t1
  li t3, 304
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 304
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 308
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 36
  sub t0, t0, t1
  li t3, 312
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 312
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 316
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 29
  sub t0, t0, t1
  li t3, 320
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 320
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 324
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 22
  sub t0, t0, t1
  li t3, 328
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 328
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 332
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 37
  sub t0, t0, t1
  li t3, 336
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 336
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 340
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 31
  call __sysy_function_0
  li t3, 344
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 44
  sub t0, t0, t1
  li t3, 348
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 348
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 352
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 49
  sub t0, t0, t1
  li t3, 356
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 356
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 360
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 44
  sub t0, t0, t1
  li t3, 364
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 364
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 368
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 27
  sub t0, t0, t1
  li t3, 372
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 372
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 376
  add t3, sp, t3
  sw a0, 0(t3)
  li t0, 0
  li t1, 14
  sub t0, t0, t1
  li t3, 380
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 380
  add t3, sp, t3
  lw a0, 0(t3)
  call __sysy_function_0
  li t3, 384
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 36
  call __sysy_function_0
  li t3, 388
  add t3, sp, t3
  sw a0, 0(t3)
  li a0, 38
  call __sysy_function_0
  li t3, 392
  add t3, sp, t3
  sw a0, 0(t3)
  li t3, 136
  add t3, sp, t3
  lw a0, 0(t3)
  li t3, 144
  add t3, sp, t3
  lw a1, 0(t3)
  li t3, 152
  add t3, sp, t3
  lw a2, 0(t3)
  li t3, 160
  add t3, sp, t3
  lw a3, 0(t3)
  li t3, 168
  add t3, sp, t3
  lw a4, 0(t3)
  li t3, 172
  add t3, sp, t3
  lw a5, 0(t3)
  li t3, 176
  add t3, sp, t3
  lw a6, 0(t3)
  li t3, 184
  add t3, sp, t3
  lw a7, 0(t3)
  li t3, 188
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 0
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 196
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 4
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 204
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 8
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 208
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 12
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 212
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 16
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 220
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 20
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 224
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 24
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 228
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 28
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 232
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 32
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 240
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 36
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 248
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 40
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 256
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 44
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 264
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 48
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 268
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 52
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 272
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 56
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 280
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 60
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 288
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 64
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 292
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 68
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 300
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 72
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 308
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 76
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 316
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 80
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 324
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 84
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 332
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 88
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 340
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 92
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 344
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 96
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 352
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 100
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 360
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 104
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 368
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 108
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 376
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 112
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 384
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 116
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 388
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 120
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 392
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 124
  add t3, sp, t3
  sw t0, 0(t3)
  call __sysy_function_1
  li t3, 396
  add t3, sp, t3
  sw a0, 0(t3)
  li t3, 396
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 424
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 420
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 400
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 424
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 404
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 400
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 404
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 408
  add t3, sp, t3
  sw t0, 0(t3)
  la t3, __sysy_global_0
  lw t0, 0(t3)
  li t3, 412
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 408
  add t3, sp, t3
  lw t0, 0(t3)
  li t3, 412
  add t3, sp, t3
  lw t1, 0(t3)
  add t0, t0, t1
  li t3, 416
  add t3, sp, t3
  sw t0, 0(t3)
  li t3, 416
  add t3, sp, t3
  lw a0, 0(t3)
  li t3, 428
  add t3, sp, t3
  lw ra, 0(t3)
  li t3, 432
  add sp, sp, t3
  ret

.Labi_fail:
  li a0, 1
  li a7, 93
  ecall
