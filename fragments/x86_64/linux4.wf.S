// native word .linux4 linux4
.linux4:
    pop %rax
    pop %r10
    pop %rdx
    pop %rsi
    pop %rdi
    syscall
    push %rax
    jmp .next
