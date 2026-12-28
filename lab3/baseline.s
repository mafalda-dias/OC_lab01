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

kernel:
    li a3,0
    beq a2,zero,done
loop:
    lw t0,0(a0)
    lw t1,0(a1)
    mul t0,t0,t1
    add a3,a3,t0
    addi a0,a0,4
    addi a1,a1,4
    addi a2,a2,-1
    bne a2,zero,loop
done:
    mv a0,a3
    ret
