// native word .d2st d2*
.d2st:
    pop %rdi
    pop %rsi
    sal $1, %rdi
    sal $1, %rsi
    adc $0, %rdi
    push %rsi
    push %rdi
    jmp .next
