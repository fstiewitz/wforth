// native word .nametostring name>string
.nametostring:
    pop %rdi
    mov $0, %rax
.nts:
    movb -1(%rdi), %sil
    cmp $0, %sil
    je .nts1
    add $1, %rax
    sub $1, %rdi
    jmp .nts
.nts1:
    push %rdi
    push %rax
    jmp .next
