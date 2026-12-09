// native word .cbye bye
.cbye:
    mv a0, x0
    mv sp, s7
    addi sp, sp, 24
    ld ra, -8(sp)
    ld fp, -16(sp)
    ld s1, -24(sp)
    ret
