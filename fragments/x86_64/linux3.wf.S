// native word .linux3 linux3
.linux3:
    pop %rax
    pop %rdx
    pop %rsi
    pop %rdi
    syscall
    push %rax
    jmp .next
