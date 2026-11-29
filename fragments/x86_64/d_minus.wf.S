// native word .dm d-
.dm:
    pop %rdi
    pop %rsi
    pop %rdx
    pop %rcx
    sub %rsi, %rcx
    sbb %rdi, %rdx
    push %rcx
    push %rdx
    jmp .next
