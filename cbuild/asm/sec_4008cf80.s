/* sec_4008cf80: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.4008cf80, "ax", %progbits
/* ---- asm/func_4008cf80.s */
    .syntax unified
    .thumb
    .global __scatterload_zeroinit
    .type __scatterload_zeroinit, %function
    .thumb_func
__scatterload_zeroinit:  /* 0x4008cf80 */
.Lstart_4008cf80:
    push {r4, r5}  /* 4008cf80 */
    movs r5, #0  /* 4008cf82 */
    b .L4008cfac  /* 4008cf84 */
.L4008cf86:
    ldr r2, [r0], #4  /* 4008cf86 */
    lsls r3, r2, #0x1f  /* 4008cf8a */
    itt mi  /* 4008cf8c */
    .inst.n 0x444a  /* 4008cf8e */
    .inst.n 0x1e52  /* 4008cf90 */
.L4008cf92:
    .inst.n 0x1f09  /* 4008cf92 */
    cmp r1, #4  /* 4008cf94 */
    str r5, [r2], #4  /* 4008cf96 */
    bhs .L4008cf92  /* 4008cf9a */
    mov r3, r2  /* 4008cf9c */
    lsls r4, r1, #0x1e  /* 4008cf9e */
    itt mi  /* 4008cfa0 */
    .inst.n 0x8015  /* 4008cfa2 */
    .inst.n 0x1c9b  /* 4008cfa4 */
    lsls r1, r1, #0x1f  /* 4008cfa6 */
    it mi  /* 4008cfa8 */
    .inst.n 0x701d  /* 4008cfaa */
.L4008cfac:
    ldr r1, [r0], #4  /* 4008cfac */
    cmp r1, #0  /* 4008cfb0 */
    bne .L4008cf86  /* 4008cfb2 */
    pop {r4, r5}  /* 4008cfb4 */
    bx lr  /* 4008cfb6 */
    .size __scatterload_zeroinit, . - __scatterload_zeroinit
