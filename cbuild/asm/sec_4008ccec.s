/* sec_4008ccec: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.4008ccec, "ax", %progbits
/* ---- asm/func_4008ccec.s */
    .syntax unified
    .arm
    .global PAbort_Handler
    .type PAbort_Handler, %function
PAbort_Handler:  /* 0x4008ccec */
.Lstart_4008ccec:
    b .Lstart_4008ccec  /* 4008ccec */
    .size PAbort_Handler, . - PAbort_Handler
