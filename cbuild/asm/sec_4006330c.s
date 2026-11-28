/* sec_4006330c: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.4006330c, "ax", %progbits
/* ---- asm/func_4006330c.s */
    .syntax unified
    .arm
    .global func_4006330c
    .type func_4006330c, %function
func_4006330c:  /* 0x4006330c */
.Lstart_4006330c:
    mrc p15, #0, r0, c1, c0, #2  /* 4006330c */
    orr r0, r0, #240, #16  /* 40063310 */
    mcr p15, #0, r0, c1, c0, #2  /* 40063314 */
    isb sy  /* 40063318 */
    mov r0, #64, #8  /* 4006331c */
    vmsr fpexc, r0  /* 40063320 */
    bx lr  /* 40063324 */
    .size func_4006330c, . - func_4006330c
