// native word .d2sl d2/
.d2sl:
    pop %rdi
    pop %rsi
    shr $1, %rsi
    sar $1, %rdi
    jae .d2sl1
    bts $63, %rsi
.d2sl1:
    push %rsi
    push %rdi
    jmp .next
