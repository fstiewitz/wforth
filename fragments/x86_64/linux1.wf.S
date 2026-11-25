// native word .linux1 linux1
.linux1:
    pop %rax
    pop %rdi
    syscall
    push %rax
    jmp .next
