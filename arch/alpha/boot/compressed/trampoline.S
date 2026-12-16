        .set noreorder
        .globl trampoline_start
        .globl trampoline_end
        .ent   trampoline_start
trampoline_start:
        addq   $18,7,$18
        bic    $18,7,$18
        addq   $19,7,$19
        bic    $19,7,$19
        subq   $19,$18,$19
1:      beq    $18,2f
        ldq    $1,0($17)
        stq    $1,0($16)
        addq   $17,8,$17
        addq   $16,8,$16
        subq   $18,8,$18
        br     $31,1b
2:
        beq    $19,3f
        stq    $31,0($16)
        addq   $16,8,$16
        subq   $19,8,$19
        br     $31,2b
3:      imb
        jmp    $31,($20)
        .end trampoline_start
trampoline_end:
