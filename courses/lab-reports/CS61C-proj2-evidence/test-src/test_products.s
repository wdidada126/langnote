.import ../src/utils.s
.import ../src/matmul.s
.import ../src/dot.s

.data
.align 4
m0: .word -2147483648 2147483647 2147483647 2147483647 2147483647 -7 0 0 -7 13 2147483647 -7 2147483647 13 13 13 13 0 -2147483648 -2147483648 0 -7 -7 2147483647
.align 4
m1: .word 99 -3 89 59 -92 -80 20 32 28 -76 49 79 5 53 64 -53 77 93 -100 -43 -16 29 25 73
.align 4
m2: .word -123 -123 -123 -123 -123 -123 -123 -123 -123 -123 -123 -123 -123 -123 -123 -123
.align 4
m3: .word -2147483554 2147483455 -208 -526 2147483552 -2147482723 414 2147481938 -2147483513 2147483521 -2147483308 -2147483512 2147483090 -1051 227 599
msg0: .asciiz "Expected m2 to be:\n-2147483554 2147483455 -208 -526 2147483552 -2147482723 414 2147481938 -2147483513 2147483521 -2147483308 -2147483512 2147483090 -1051 227 599\nInstead it is:\n"
.align 4
m4: .word -2147483648 2147483647 2147483647 2147483647 2147483647 -7 0 0 -7 13 2147483647 -7 2147483647 13 13 13 13 0 -2147483648 -2147483648 0 -7 -7 2147483647
msg1: .asciiz "Expected m0 to be:\n-2147483648 2147483647 2147483647 2147483647 2147483647 -7 0 0 -7 13 2147483647 -7 2147483647 13 13 13 13 0 -2147483648 -2147483648 0 -7 -7 2147483647\nInstead it is:\n"
.align 4
m5: .word 99 -3 89 59 -92 -80 20 32 28 -76 49 79 5 53 64 -53 77 93 -100 -43 -16 29 25 73
msg2: .asciiz "Expected m1 to be:\n99 -3 89 59 -92 -80 20 32 28 -76 49 79 5 53 64 -53 77 93 -100 -43 -16 29 25 73\nInstead it is:\n"

.globl main_test
.text
# main_test function for testing
main_test:

    # load address to array m0 into a0
    la a0 m0

    # load 4 into a1
    li a1 4

    # load 6 into a2
    li a2 6

    # load address to array m1 into a3
    la a3 m1

    # load 6 into a4
    li a4 6

    # load 4 into a5
    li a5 4

    # load address to array m2 into a6
    la a6 m2

    # call matmul function
    jal ra matmul

    ##################################
    # check that m2 == [-2147483554, 2147483455, -208, -526, 2147483552, -2147482723, 414, 2147481938, -2147483513, 2147483521, -2147483308, -2147483512, 2147483090, -1051, 227, 599]
    ##################################
    # a0: exit code
    li a0, 2
    # a1: expected data
    la a1, m3
    # a2: actual data
    la a2, m2
    # a3: length
    li a3, 16
    # a4: error message
    la a4, msg0
    jal compare_int_array

    ##################################
    # check that m0 == [-2147483648, 2147483647, 2147483647, 2147483647, 2147483647, -7, 0, 0, -7, 13, 2147483647, -7, 2147483647, 13, 13, 13, 13, 0, -2147483648, -2147483648, 0, -7, -7, 2147483647]
    ##################################
    # a0: exit code
    li a0, 2
    # a1: expected data
    la a1, m4
    # a2: actual data
    la a2, m0
    # a3: length
    li a3, 24
    # a4: error message
    la a4, msg1
    jal compare_int_array

    ##################################
    # check that m1 == [99, -3, 89, 59, -92, -80, 20, 32, 28, -76, 49, 79, 5, 53, 64, -53, 77, 93, -100, -43, -16, 29, 25, 73]
    ##################################
    # a0: exit code
    li a0, 2
    # a1: expected data
    la a1, m5
    # a2: actual data
    la a2, m1
    # a3: length
    li a3, 24
    # a4: error message
    la a4, msg2
    jal compare_int_array

    # exit normally
    li a0 0
    jal exit
