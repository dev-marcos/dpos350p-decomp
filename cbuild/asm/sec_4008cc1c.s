/* sec_4008cc1c: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.4008cc1c, "ax", %progbits
/* ---- asm/func_4008cc1c.s */
    .syntax unified
    .thumb
    .global __rt_exit_veneer
    .type __rt_exit_veneer, %function
    .thumb_func
__rt_exit_veneer:  /* 0x4008cc1c */
.Lstart_4008cc1c:
    ldr.w pc, .Lp_4008cc20  /* 4008cc1c */
.Lp_4008cc20:
    .word __rt_exit  /* 4008cc20 */
    .size __rt_exit_veneer, . - __rt_exit_veneer
