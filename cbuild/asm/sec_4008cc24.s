/* sec_4008cc24: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.4008cc24, "ax", %progbits
/* ---- asm/func_4008cc24.s */
    .syntax unified
    .thumb
    .global exit
    .type exit, %function
    .thumb_func
exit:  /* 0x4008cc24 */
.Lstart_4008cc24:
    b.w __rt_exit_veneer  /* 4008cc24 */
    .size exit, . - exit
