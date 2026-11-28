/* sec_40066868: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.40066868, "ax", %progbits
/* ---- asm/func_40066868.s */
    .syntax unified
    .arm
    .global func_40066868
    .type func_40066868, %function
func_40066868:  /* 0x40066868 */
.Lstart_40066868:
    stmdb sp!, {lr}  /* 40066868 */
    sub sp, sp, #4  /* 4006686c */
    mrc p15, #0, r0, c1, c0, #0  /* 40066870 */
    add sp, sp, #4  /* 40066874 */
    bic r0, r0, #4  /* 40066878 */
    ldm sp!, {lr}  /* 4006687c */
    b func_4006680c  /* 40066880 */
    .size func_40066868, . - func_40066868
