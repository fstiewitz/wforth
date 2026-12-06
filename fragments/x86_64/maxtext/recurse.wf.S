// native immediate word .recurse recurse
.recurse:
    leaq sys_current(%rip), %rdi
    movq 8(%rdi), %rdi
    addq $16, %rdi
    push %rdi
    jmp .comma
