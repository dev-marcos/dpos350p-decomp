/* sec_4008cc28: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.4008cc28, "ax", %progbits
/* ---- asm/func_4008cc28.s */
    .syntax unified
    .thumb
    .global _sys_exit
    .type _sys_exit, %function
    .thumb_func
_sys_exit:  /* 0x4008cc28 */
.Lstart_4008cc28:
    push {r7, lr}  /* 4008cc28 */
    nop.w  /* 4008cc2a */
    movs r3, #0x26  /* 4008cc2e */
    movt r3, #2  /* 4008cc30 */
.L4008cc34:
    mov r1, r3  /* 4008cc34 */
    movs r0, #0x18  /* 4008cc36 */
    svc #0xab  /* 4008cc38 */
    b .L4008cc34  /* 4008cc3a */
    .size _sys_exit, . - _sys_exit
