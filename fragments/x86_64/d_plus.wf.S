// native word .dp d+
.dp:
    pop %rdi
    pop %rsi
    pop %rdx
    pop %rcx
    add %rsi, %rcx
    adc %rdi, %rdx
    push %rcx
    push %rdx
    jmp .next
