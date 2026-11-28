/* sec_4005c604: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.4005c604, "ax", %progbits
/* ---- asm/func_4005c604.s */
    .syntax unified
    .arm
    .global __aeabi_memset_entry
    .type __aeabi_memset_entry, %function
__aeabi_memset_entry:  /* 0x4005c604 */
.Lstart_4005c604:
    bfi r2, r2, #8, #8  /* 4005c604 */
    bfi r2, r2, #0x10, #0x10  /* 4005c608 */
    .global loc_4005c60c
loc_4005c60c:
.L4005c60c:
    add r0, r0, r1  /* 4005c60c */
    ands r3, r0, #3  /* 4005c610 */
    beq .L4005c62c  /* 4005c614 */
    subs r1, r1, r3  /* 4005c618 */
    blo func_4005c664  /* 4005c61c */
    lsls r3, r3, #0x1f  /* 4005c620 */
    strbmi r2, [r0, #-1]!  /* 4005c624 */
    strhhs r2, [r0, #-2]!  /* 4005c628 */
.L4005c62c:
    mov r3, r2  /* 4005c62c */
    .size __aeabi_memset_entry, . - __aeabi_memset_entry
    .balign 4
/* ---- asm/func_4005c630.s */
    .syntax unified
    .arm
    .global func_4005c630
    .type func_4005c630, %function
func_4005c630:  /* 0x4005c630 */
.Lstart_4005c630:
    stmdb sp!, {lr}  /* 4005c630 */
    mov ip, r2  /* 4005c634 */
    mov lr, r2  /* 4005c638 */
.L4005c63c:
    subs r1, r1, #0x10  /* 4005c63c */
    stmdbhs r0!, {r2, r3, ip, lr}  /* 4005c640 */
    bhi .L4005c63c  /* 4005c644 */
    lsls r1, r1, #0x1d  /* 4005c648 */
    stmdbhs r0!, {r2, r3}  /* 4005c64c */
    strmi r2, [r0, #-4]!  /* 4005c650 */
    lsls r1, r1, #2  /* 4005c654 */
    strhhs r2, [r0, #-2]!  /* 4005c658 */
    strbmi r2, [r0, #-1]!  /* 4005c65c */
    ldm sp!, {pc}  /* 4005c660 */
    .size func_4005c630, . - func_4005c630
