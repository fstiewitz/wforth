// native word .linux5 linux5
.linux5:
    pop %rax
    pop %r8
    pop %r10
    pop %rdx
    pop %rsi
    pop %rdi
    syscall
    push %rax
    jmp .next
