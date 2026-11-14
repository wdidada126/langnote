.globl ownership
.text
ownership:
 addi sp sp -16
 sw ra 12(sp)
 jal read_matrix
 jal free
 lw ra 12(sp)
 addi sp sp 16
 jr ra
