/* sec_4008cbbc: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.4008cbbc, "ax", %progbits
/* ---- asm/func_4008cbbc.s */
    .syntax unified
    .arm
    .global func_4008cbbc
    .type func_4008cbbc, %function
func_4008cbbc:  /* 0x4008cbbc */
.Lstart_4008cbbc:
    mov r0, #1  /* 4008cbbc */
    movs r0, #1  /* 4008cbc0 */
    cmp r0, #0  /* 4008cbc4 */
    beq .L4008cbd0  /* 4008cbc8 */
    blx __scatterload  /* 4008cbcc */
.L4008cbd0:
    nop  /* 4008cbd0 */
    mov r0, #0  /* 4008cbd4 */
    nop  /* 4008cbd8 */
    bl main  /* 4008cbdc */
    blx exit  /* 4008cbe0 */
.L4008cbe4:
    blx _sys_exit  /* 4008cbe4 */
    b .L4008cbe4  /* 4008cbe8 */
    .size func_4008cbbc, . - func_4008cbbc
