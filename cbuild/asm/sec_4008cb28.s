/* sec_4008cb28: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.4008cb28, "ax", %progbits
/* ---- asm/func_4008cb28.s */
    .syntax unified
    .arm
    .global Reset_Handler
    .type Reset_Handler, %function
Reset_Handler:  /* 0x4008cb28 */
.Lstart_4008cb28:
    cpsid i  /* 4008cb28 */
    cps #0x12  /* 4008cb2c */
    ldr sp, .Lp_4008cb80  /* 4008cb30 */
    cps #0x1f  /* 4008cb34 */
    ldr sp, .Lp_4008cb84  /* 4008cb38 */
    cps #0x13  /* 4008cb3c */
    ldr sp, .Lp_4008cb88  /* 4008cb40 */
    mrc p15, #0, r0, c1, c0, #0  /* 4008cb44 */
    bic r0, r0, #128, #26  /* 4008cb48 */
    mcr p15, #0, r0, c1, c0, #0  /* 4008cb4c */
    ldr r0, .Lp_4008cb8c  /* 4008cb50 */
    mrc p15, #0, r2, c1, c0, #0  /* 4008cb54 */
    ands r2, r2, #128, #26  /* 4008cb58 */
    moveq r1, #0  /* 4008cb5c */
    ldrne r1, .Lp_4008cb90  /* 4008cb60 */
    ldm r0!, {r2, r3, r4, r5, r6, r7, r8, sl}  /* 4008cb64 */
    stm r1!, {r2, r3, r4, r5, r6, r7, r8, sl}  /* 4008cb68 */
    ldm r0!, {r2, r3, r4, r5, r6, r7, r8, sl}  /* 4008cb6c */
    stm r1!, {r2, r3, r4, r5, r6, r7, r8, sl}  /* 4008cb70 */
    nop  /* 4008cb74 */
    bl vfp_enable  /* 4008cb78 */
    b func_4008cbbc  /* 4008cb7c */
.Lp_4008cb80:
    .word 0x43068d28  /* 4008cb80 */
.Lp_4008cb84:
    .word 0x42ee8d28  /* 4008cb84 */
.Lp_4008cb88:
    .word 0x42fe8d28  /* 4008cb88 */
.Lp_4008cb8c:
    .word vectors  /* 4008cb8c */
.Lp_4008cb90:
    .word 0xffff0000  /* 4008cb90 */
    .size Reset_Handler, . - Reset_Handler
