/* sec_400632fc: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.400632fc, "ax", %progbits
/* ---- asm/func_400632fc.s */
    .syntax unified
    .arm
    .global func_400632fc
    .type func_400632fc, %function
func_400632fc:  /* 0x400632fc */
.Lstart_400632fc:
    mrc p15, #0, r0, c1, c0, #1  /* 400632fc */
    orr r0, r0, #0x40  /* 40063300 */
    mcr p15, #0, r0, c1, c0, #1  /* 40063304 */
    bx lr  /* 40063308 */
    .size func_400632fc, . - func_400632fc
