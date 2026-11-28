// native word .ugt u>
.ugt:
    pop %rsi
    pop %rdi
    cmp %rsi, %rdi
    ja .ptrue
    jmp .pfalse
