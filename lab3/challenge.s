.data
q:      .word 2,-1,3,0,1,-2,4,1
k:      .word 1,3,-2,4,0,1,2,-1
result:  .word 0
.text
main:
    la a0,q
    la a1,k
    li a2,8
    jal ra,kernel
    la t0,result
    sw a0,0(t0)
    li a7,10
    ecall

# GCC -O3 kernel with the loop unrolled by 8.
# a5,a1 = q,k pointers   a0 = sum   a2 = end of q   t6 = end of .L5
kernel:
    beq a2,zero,.L4         # N = 0: return 0
    andi t6,a2,-8           # N rounded down to a multiple of 8
    slli a2,a2,2
    slli t6,t6,2
    mv a5,a0
    add a2,a0,a2            # a2 = end of q
    add t6,a0,t6            # t6 = where .L5 stops
    li a0,0                 # sum = 0
    beq a5,t6,.L3           # N < 8: skip the unrolled loop
.L5:                        # new loop: 8 products per iteration
    lw t0,0(a5)             # products 0 to 3
    lw t1,0(a1)
    lw t2,4(a5)
    lw t3,4(a1)
    lw t4,8(a5)
    lw t5,8(a1)
    lw a6,12(a5)
    lw a7,12(a1)
    mul t0,t0,t1
    mul t2,t2,t3
    mul t4,t4,t5
    mul a6,a6,a7
    add a0,a0,t0
    add a0,a0,t2
    add a0,a0,t4
    add a0,a0,a6
    lw t0,16(a5)            # products 4 to 7
    lw t1,16(a1)
    lw t2,20(a5)
    lw t3,20(a1)
    lw t4,24(a5)
    lw t5,24(a1)
    lw a6,28(a5)
    lw a7,28(a1)
    addi a5,a5,32           # next 8 elements
    addi a1,a1,32
    mul t0,t0,t1
    mul t2,t2,t3
    mul t4,t4,t5
    mul a6,a6,a7
    add a0,a0,t0
    add a0,a0,t2
    add a0,a0,t4
    add a0,a0,a6
    bne a5,t6,.L5
    beq a5,a2,.L6           # no products left
.L3:                        # original GCC loop: the N % 8 left
    lw a4,0(a5)
    lw a3,0(a1)
    addi a5,a5,4
    addi a1,a1,4
    mul a4,a4,a3
    add a0,a0,a4
    bne a2,a5,.L3
.L6:
    ret
.L4:
    li a0,0
    ret
