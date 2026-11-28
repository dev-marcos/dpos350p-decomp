/* sec_40000000: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.40000000, "ax", %progbits
/* ---- asm/vectors.s */
    .syntax unified
    .arm
    .global vectors
vectors:
    ldr pc, [pc, #0x18]  /* 40000000 */
    ldr pc, [pc, #0x18]  /* 40000004 */
    ldr pc, [pc, #0x18]  /* 40000008 */
    ldr pc, [pc, #0x18]  /* 4000000c */
    ldr pc, [pc, #0x18]  /* 40000010 */
    andeq r0, r0, r0  /* 40000014 */
    ldr pc, [pc, #0x18]  /* 40000018 */
    ldr pc, [pc, #0x18]  /* 4000001c */
    .word Reset_Handler  /* 40000020 */
    .word Undef_Handler  /* 40000024 */
    .word SWI_Handler  /* 40000028 */
    .word PAbort_Handler  /* 4000002c */
    .word DAbort_Handler  /* 40000030 */
    .word 0x00000000  /* 40000034 */
    .word IRQ_Handler  /* 40000038 */
    .word FIQ_Handler  /* 4000003c */
