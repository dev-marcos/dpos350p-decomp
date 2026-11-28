/* sec_4008cb94: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.4008cb94, "ax", %progbits
/* ---- asm/func_4008cb94.s */
    .syntax unified
    .arm
    .global vfp_enable
    .type vfp_enable, %function
vfp_enable:  /* 0x4008cb94 */
.Lstart_4008cb94:
    mrc p15, #0, r0, c1, c0, #2  /* 4008cb94 */
    orr r0, r0, #240, #16  /* 4008cb98 */
    mcr p15, #0, r0, c1, c0, #2  /* 4008cb9c */
    mov r0, #1  /* 4008cba0 */
    mcr p15, #0, r0, c7, c5, #4  /* 4008cba4 */
    mov r0, #64, #8  /* 4008cba8 */
    vmsr fpexc, r0  /* 4008cbac */
    mov r0, #128, #14  /* 4008cbb0 */
    vmsr fpscr, r0  /* 4008cbb4 */
    bx lr  /* 4008cbb8 */
    .size vfp_enable, . - vfp_enable
