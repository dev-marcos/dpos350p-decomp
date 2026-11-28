/* sec_4006684c: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.4006684c, "ax", %progbits
/* ---- asm/func_4006684c.s */
    .syntax unified
    .arm
    .global func_4006684c
    .type func_4006684c, %function
func_4006684c:  /* 0x4006684c */
.Lstart_4006684c:
    stmdb sp!, {lr}  /* 4006684c */
    sub sp, sp, #4  /* 40066850 */
    mrc p15, #0, r0, c1, c0, #0  /* 40066854 */
    add sp, sp, #4  /* 40066858 */
    orr r0, r0, #4  /* 4006685c */
    ldm sp!, {lr}  /* 40066860 */
    b func_4006680c  /* 40066864 */
    .size func_4006684c, . - func_4006684c
