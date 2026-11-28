/* sec_400668a0: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.400668a0, "ax", %progbits
/* ---- asm/func_400668a0.s */
    .syntax unified
    .arm
    .global func_400668a0
    .type func_400668a0, %function
func_400668a0:  /* 0x400668a0 */
.Lstart_400668a0:
    stmdb sp!, {lr}  /* 400668a0 */
    sub sp, sp, #4  /* 400668a4 */
    mrc p15, #0, r0, c1, c0, #0  /* 400668a8 */
    add sp, sp, #4  /* 400668ac */
    bic r0, r0, #64, #26  /* 400668b0 */
    ldm sp!, {lr}  /* 400668b4 */
    b func_4006680c  /* 400668b8 */
    .size func_400668a0, . - func_400668a0
