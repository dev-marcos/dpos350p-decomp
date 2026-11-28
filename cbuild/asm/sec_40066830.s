/* sec_40066830: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.40066830, "ax", %progbits
/* ---- asm/func_40066830.s */
    .syntax unified
    .arm
    .global func_40066830
    .type func_40066830, %function
func_40066830:  /* 0x40066830 */
.Lstart_40066830:
    stmdb sp!, {lr}  /* 40066830 */
    sub sp, sp, #4  /* 40066834 */
    mrc p15, #0, r0, c1, c0, #0  /* 40066838 */
    add sp, sp, #4  /* 4006683c */
    bic r0, r0, #1  /* 40066840 */
    ldm sp!, {lr}  /* 40066844 */
    b func_4006680c  /* 40066848 */
    .size func_40066830, . - func_40066830
