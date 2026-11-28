/* sec_400668bc: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.400668bc, "ax", %progbits
/* ---- asm/func_400668bc.s */
    .syntax unified
    .arm
    .global func_400668bc
    .type func_400668bc, %function
func_400668bc:  /* 0x400668bc */
.Lstart_400668bc:
    movs r0, #0  /* 400668bc */
    mcr p15, #0, r0, c7, c10, #4  /* 400668c0 */
    mcr p15, #0, r0, c8, c6, #0  /* 400668c4 */
    mcr p15, #0, r0, c8, c5, #0  /* 400668c8 */
    bx lr  /* 400668cc */
    .size func_400668bc, . - func_400668bc
