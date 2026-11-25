// native word .linux0 linux0
.linux0:
    pop %rax
    syscall
    push %rax
    jmp .next
