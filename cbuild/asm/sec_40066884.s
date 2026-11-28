/* sec_40066884: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.40066884, "ax", %progbits
/* ---- asm/func_40066884.s */
    .syntax unified
    .arm
    .global func_40066884
    .type func_40066884, %function
func_40066884:  /* 0x40066884 */
.Lstart_40066884:
    stmdb sp!, {lr}  /* 40066884 */
    sub sp, sp, #4  /* 40066888 */
    mrc p15, #0, r0, c1, c0, #0  /* 4006688c */
    add sp, sp, #4  /* 40066890 */
    orr r0, r0, #64, #26  /* 40066894 */
    ldm sp!, {lr}  /* 40066898 */
    b func_4006680c  /* 4006689c */
    .size func_40066884, . - func_40066884
