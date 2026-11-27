// native word .n_r_from nr>
.n_r_from:
    sub $8, %r13
    movq (%r13), %rax
    movq %rax, %rdi
.n_r_from0:
    cmp $0, %rdi
    je .n_r_from1
    sub $8, %r13
    movq (%r13), %rsi
    push %rsi
    sub $1, %rdi
    jmp .n_r_from0
.n_r_from1:
    push %rax
    jmp .next
