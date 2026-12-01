// native word .search search
.search:
    pop %rdi
    pop %rsi
    pop %rdx
    pop %rcx
    mov $0, %r8
.search0:
    mov %r8, %rax
    add %rdi, %rax
    cmp %rdx, %rax
    jg .search_bad
    mov $0, %r9
.search1:
    cmp %rdi, %r9
    je .search_good
    movb (%rsi, %r9), %al
    cmp %al, (%rcx, %r8)
    jne .search2
    addq $1, %r8
    addq $1, %r9
    jmp .search1
.search2:
    sub %r9, %r8
    addq $1, %r8
    jmp .search0
.search_good:
    leaq (%rcx, %r8), %rax
    sub %r9, %rax
    push %rax
    sub %r8, %rdx
    add %rdi, %rdx
    push %rdx
    movq $-1, %rax
    push %rax
    jmp .next
.search_bad:
    push %rcx
    push %rdx
    movq $0, %rax
    push %rax
    jmp .next
