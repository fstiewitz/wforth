// native word .linux2 linux2
.linux2:
    pop %rax
    pop %rsi
    pop %rdi
    syscall
    push %rax
    jmp .next
