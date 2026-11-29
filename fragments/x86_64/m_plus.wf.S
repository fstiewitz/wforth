// native word .madd m+
.madd:
    pop %rdi
    mov $0, %rax
    mov $0, %rsi
    cmp $0, %rdi
    setl %sil
    sub %rsi, %rax
    addq %rdi, 8(%rsp)
    adcq %rax, (%rsp)
    jmp .next
