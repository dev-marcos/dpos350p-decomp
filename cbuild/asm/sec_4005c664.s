/* sec_4005c664: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.4005c664, "ax", %progbits
/* ---- asm/func_4005c664.s */
    .syntax unified
    .arm
    .global func_4005c664
    .type func_4005c664, %function
func_4005c664:  /* 0x4005c664 */
.Lstart_4005c664:
    adds r1, r1, r3  /* 4005c664 */
    strbne r2, [r0, #-1]!  /* 4005c668 */
    tst r1, #2  /* 4005c66c */
    strbne r2, [r0, #-1]!  /* 4005c670 */
    bx lr  /* 4005c674 */
    .size func_4005c664, . - func_4005c664
