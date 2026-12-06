// native word .immediate immediate
.immediate:
    leaq forth_wordlist(%rip), %rdi
    movq 8(%rdi), %rdi
    orq $1, 8(%rdi)
    jmp .next
