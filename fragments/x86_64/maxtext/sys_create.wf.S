// native word .create_internal (create)
.create_internal:
    pop %rdi
    call .docreate
    jmp .next
.docreate:
    push %rdi
    movq $32, %rcx
    call .parse_name0
    cmp $0, %rax
    je .throw16

    movq .hereptr(%rip), %rsi
    movq %rsi, %rcx
    addq $1, %rcx
    addq %rax, %rcx
.ca0:
    movq %rcx, %rdx
    andq $7, %rdx
    cmp $0, %rdx
    je .ca1
    addq $1, %rsi
    addq $1, %rcx
    jmp .ca0
.ca1:
    movb $0, (%rsi)
    addq $1, %rsi
.cp0:
    cmp $0, %rax
    je .cp1
    movb (%rdi), %cl
    movb %cl, (%rsi)
    addq $1, %rdi
    addq $1, %rsi
    subq $1, %rax
    jmp .cp0
.cp1:
    leaq sys_current(%rip), %rdx
    leaq forth_wordlist(%rip), %rcx
    movq %rsi, 8(%rdx)
    movq 8(%rcx), %rcx
    movq %rcx, (%rsi)
    addq $8, %rsi

    pop %rax
    movq %rax, (%rsi)
    addq $8, %rsi
    leaq .variable(%rip), %rax
    movq %rax, (%rsi)
    addq $8, %rsi
    movq %rsi, .hereptr(%rip)
    ret
.throw16:
    push $-16
    jmp .throw
