/* sec_4006680c: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.4006680c, "ax", %progbits
/* ---- asm/func_4006680c.s */
    .syntax unified
    .arm
    .global func_4006680c
    .type func_4006680c, %function
func_4006680c:  /* 0x4006680c */
.Lstart_4006680c:
    mcr p15, #0, r0, c1, c0, #0  /* 4006680c */
    bx lr  /* 40066810 */
    .size func_4006680c, . - func_4006680c
