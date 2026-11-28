/* sec_4008cbec: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.4008cbec, "ax", %progbits
/* ---- asm/func_4008cbec.s */
    .syntax unified
    .thumb
    .global __scatterload
    .type __scatterload, %function
    .thumb_func
__scatterload:  /* 0x4008cbec */
.Lstart_4008cbec:
    push {r4, lr}  /* 4008cbec */
    movw r1, #:lower16:(d_4008d9f0 - . + 0)  /* 4008cbee */
    movt r1, #:upper16:(d_4008d9f0 - . + 4)  /* 4008cbf2 */
    add r1, pc  /* 4008cbf6 */
    sub.w r1, r1, #0xc  /* 4008cbf8 */
    movw r4, #:lower16:(d_4008da00 - . + 0)  /* 4008cbfc */
    movt r4, #:upper16:(d_4008da00 - . + 4)  /* 4008cc00 */
    add r4, pc  /* 4008cc04 */
    sub.w r4, r4, #0xc  /* 4008cc06 */
    b .L4008cc16  /* 4008cc0a */
.L4008cc0c:
    ldr r2, [r1]  /* 4008cc0c */
    adds r0, r1, #4  /* 4008cc0e */
    add r1, r2  /* 4008cc10 */
    blx r1  /* 4008cc12 */
    mov r1, r0  /* 4008cc14 */
.L4008cc16:
    cmp r1, r4  /* 4008cc16 */
    bne .L4008cc0c  /* 4008cc18 */
    pop {r4, pc}  /* 4008cc1a */
    .size __scatterload, . - __scatterload
