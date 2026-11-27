// native word .n_to_r n>r
.n_to_r:
    pop %rax
    movq %rax, %rdi
.n_to_r0:
    cmp $0, %rdi
    je .n_to_r1
    pop %rsi
    movq %rsi, (%r13)
    add $8, %r13
    sub $1, %rdi
    jmp .n_to_r0
.n_to_r1:
    movq %rax, (%r13)
    add $8, %r13
    jmp .next
