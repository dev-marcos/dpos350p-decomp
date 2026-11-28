/* sec_40066cf0: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.40066cf0, "ax", %progbits
/* ---- asm/func_40066fb8.s */
    .syntax unified
    .arm
    .global func_40066fb8
    .type func_40066fb8, %function
func_40066fb8:  /* 0x40066fb8 */
.Lstart_40066fb8:
    sub r0, r6, #1  /* 40066fb8 */
    pop {r4, r5, r6, r7, r8, pc}  /* 40066fbc */
    .size func_40066fb8, . - func_40066fb8
    .balign 4
/* ---- asm/func_40066fc0.s */
    .syntax unified
    .arm
    .global func_40066fc0
    .type func_40066fc0, %function
func_40066fc0:  /* 0x40066fc0 */
.Lstart_40066fc0:
    mov r0, #0x25  /* 40066fc0 */
    bl console_putc  /* 40066fc4 */
    mov r0, r6  /* 40066fc8 */
    pop {r4, r5, r6, r7, r8, pc}  /* 40066fcc */
    .byte 0x00, 0x00, 0x58, 0xe3  /* 40066fd0 */
    .size func_40066fc0, . - func_40066fc0
    .balign 4
/* ---- asm/func_40066fd4.s */
    .syntax unified
    .arm
    .global func_40066fd4
    .type func_40066fd4, %function
func_40066fd4:  /* 0x40066fd4 */
.Lstart_40066fd4:
    beq .L40066fe0  /* 40066fd4 */
    and r0, r5, #0x7f  /* 40066fd8 */
    bl console_putc  /* 40066fdc */
.L40066fe0:
    cmp r7, #0  /* 40066fe0 */
    ble .L40066ff4  /* 40066fe4 */
    sub r1, r7, #1  /* 40066fe8 */
    mov r0, r4  /* 40066fec */
    bl console_putn  /* 40066ff0 */
.L40066ff4:
    cmp r8, #0  /* 40066ff4 */
    bne loc_40067094  /* 40066ff8 */
    and r0, r5, #0x7f  /* 40066ffc */
    bl console_putc  /* 40067000 */
    mov r0, r6  /* 40067004 */
    pop {r4, r5, r6, r7, r8, pc}  /* 40067008 */
    .byte 0x00, 0x00, 0x58, 0xe3  /* 4006700c */
    .size func_40066fd4, . - func_40066fd4
    .balign 4
/* ---- asm/func_40067010.s */
    .syntax unified
    .arm
    .global func_40067010
    .type func_40067010, %function
func_40067010:  /* 0x40067010 */
.Lstart_40067010:
    beq .L4006701c  /* 40067010 */
    mov r0, r5  /* 40067014 */
    bl console_puts  /* 40067018 */
.L4006701c:
    mov r0, r5  /* 4006701c */
    bl strlen  /* 40067020 */
    cmp r0, r7  /* 40067024 */
    bhs .L40067040  /* 40067028 */
    mov r0, r5  /* 4006702c */
    bl strlen  /* 40067030 */
    sub r1, r7, r0  /* 40067034 */
    mov r0, r4  /* 40067038 */
    bl console_putn  /* 4006703c */
.L40067040:
    cmp r8, #0  /* 40067040 */
    bne loc_40067094  /* 40067044 */
    mov r0, r5  /* 40067048 */
    bl console_puts  /* 4006704c */
    mov r0, r6  /* 40067050 */
    pop {r4, r5, r6, r7, r8, pc}  /* 40067054 */
    .size func_40067010, . - func_40067010
    .balign 4
/* ---- asm/func_40067058.s */
    .syntax unified
    .arm
    .global func_40067058
    .type func_40067058, %function
func_40067058:  /* 0x40067058 */
.Lstart_40067058:
    mvn r1, #9  /* 40067058 */
    b loc_4006707c  /* 4006705c */
    .size func_40067058, . - func_40067058
    .balign 4
/* ---- asm/func_40067060.s */
    .syntax unified
    .arm
    .global func_40067060
    .type func_40067060, %function
func_40067060:  /* 0x40067060 */
.Lstart_40067060:
    mov r1, #0xa  /* 40067060 */
    b loc_4006707c  /* 40067064 */
    .size func_40067060, . - func_40067060
    .balign 4
/* ---- asm/func_40067068.s */
    .syntax unified
    .arm
    .global func_40067068
    .type func_40067068, %function
func_40067068:  /* 0x40067068 */
.Lstart_40067068:
    mov r1, #0x10  /* 40067068 */
    b loc_4006707c  /* 4006706c */
    .size func_40067068, . - func_40067068
    .balign 4
/* ---- asm/func_40067070.s */
    .syntax unified
    .arm
    .global func_40067070
    .type func_40067070, %function
func_40067070:  /* 0x40067070 */
.Lstart_40067070:
    mov r1, #8  /* 40067070 */
    b loc_4006707c  /* 40067074 */
    .size func_40067070, . - func_40067070
    .balign 4
/* ---- asm/func_40067078.s */
    .syntax unified
    .arm
    .global func_40067078
    .type func_40067078, %function
func_40067078:  /* 0x40067078 */
.Lstart_40067078:
    mov r1, #3  /* 40067078 */
    .global loc_4006707c
loc_4006707c:
.L4006707c:
    cmp r8, #0  /* 4006707c */
    mov r3, r4  /* 40067080 */
    rsbne r7, r7, #0  /* 40067084 */
    mov r0, r5  /* 40067088 */
    mov r2, r7  /* 4006708c */
    bl console_print_num  /* 40067090 */
    .global loc_40067094
loc_40067094:
.L40067094:
    mov r0, r6  /* 40067094 */
    pop {r4, r5, r6, r7, r8, pc}  /* 40067098 */
    .size func_40067078, . - func_40067078
