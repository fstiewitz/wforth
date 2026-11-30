// native word .2rot 2rot
.2rot:
    pop %rdi
    pop %rsi
    pop %rdx
    pop %rcx
    pop %r8
    pop %r9
    push %rcx
    push %rdx
    push %rsi
    push %rdi
    push %r9
    push %r8
    jmp .next
