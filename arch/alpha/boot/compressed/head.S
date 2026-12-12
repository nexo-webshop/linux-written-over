#include <linux/init.h>
#include <asm/pal.h>

        .set noreorder

__HEAD
        .globl  __start
        .ent    __start
__start:
        br      $29,1f
1:      ldgp    $29,0($29)

        lda           $1,_bss
        lda           $2,_ebss
2:      cmpult        $1,$2,$3
        beq           $3,3f
        stq           $31,0($1)
        addq          $1,8,$1
        br            $31,2b

3:      jsr           $26,decompress_and_boot
        call_pal      PAL_halt
        .end __start
