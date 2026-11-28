// native word .zgt 0>
.zgt:
    pop %rdi
    cmp $0, %rdi
    jg .ptrue
    jmp .pfalse
