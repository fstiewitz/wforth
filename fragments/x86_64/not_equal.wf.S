// native word .neq <>
.neq:
    pop %rsi
    pop %rdi
    cmp %rsi, %rdi
    je .pfalse
    jmp .ptrue
