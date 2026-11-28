/* sec_40066814: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.40066814, "ax", %progbits
/* ---- asm/func_40066814.s */
    .syntax unified
    .arm
    .global func_40066814
    .type func_40066814, %function
func_40066814:  /* 0x40066814 */
.Lstart_40066814:
    stmdb sp!, {lr}  /* 40066814 */
    sub sp, sp, #4  /* 40066818 */
    mrc p15, #0, r0, c1, c0, #0  /* 4006681c */
    add sp, sp, #4  /* 40066820 */
    orr r0, r0, #1  /* 40066824 */
    ldm sp!, {lr}  /* 40066828 */
    b func_4006680c  /* 4006682c */
    .size func_40066814, . - func_40066814
