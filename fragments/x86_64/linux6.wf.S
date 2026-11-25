// native word .linux6 linux6
.linux6:
    pop %rax
    pop %r9
    pop %r8
    pop %r10
    pop %rdx
    pop %rsi
    pop %rdi
    syscall
    push %rax
    jmp .next
