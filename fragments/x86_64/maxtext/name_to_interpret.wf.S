// native word .nametointerpret name>interpret
.nametointerpret:
    pop %rdi
    addq $8, %rdi
    movq %rdi, %rsi
    call .nti
    addq $8, %rdi
    push %rdi
    jmp .doaligned
.nti:
    movb (%rdi), %al
    addq $1, %rdi
    cmp $0, %al
    je .nti1
    jmp .nti
.nti1:
    ret
