// native word .pick pick
.pick:
    movq (%rsp), %rdi
    movq 8(%rsp, %rdi, 8), %rdi
    movq %rdi, (%rsp)
    jmp .next
