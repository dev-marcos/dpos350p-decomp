/* sec_4006a550: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.4006a550, "ax", %progbits
/* ---- asm/func_4006a550.s */
    .syntax unified
    .arm
    .global func_4006a550
    .type func_4006a550, %function
func_4006a550:  /* 0x4006a550 */
.Lstart_4006a550:
    push {r4, r5, r6, r7, r8, sb, sl, fp}  /* 4006a550 */
    dmb sy  /* 4006a554 */
    mrc p15, #1, r0, c0, c0, #1  /* 4006a558 */
    lsr r3, r0, #0x17  /* 4006a55c */
    ands r3, r3, #0xe  /* 4006a560 */
    beq .L4006a5e4  /* 4006a564 */
    mov sl, #0  /* 4006a568 */
.L4006a56c:
    add r2, sl, sl, lsr #1  /* 4006a56c */
    lsr r1, r0, r2  /* 4006a570 */
    and r1, r1, #7  /* 4006a574 */
    cmp r1, #2  /* 4006a578 */
    blt .L4006a5d8  /* 4006a57c */
    mcr p15, #2, sl, c0, c0, #0  /* 4006a580 */
    isb sy  /* 4006a584 */
    mrc p15, #1, r1, c0, c0, #0  /* 4006a588 */
    and r2, r1, #7  /* 4006a58c */
    add r2, r2, #4  /* 4006a590 */
    movw r4, #0x3ff  /* 4006a594 */
    ands r4, r4, r1, lsr #3  /* 4006a598 */
    clz r5, r4  /* 4006a59c */
    movw r7, #0x7fff  /* 4006a5a0 */
    ands r7, r7, r1, lsr #13  /* 4006a5a4 */
.L4006a5a8:
    mov sb, r7  /* 4006a5a8 */
.L4006a5ac:
    orr fp, sl, r4, lsl r5  /* 4006a5ac */
    lsl r6, r4, r5  /* 4006a5b0 */
    orr fp, sl, r6  /* 4006a5b4 */
    orr fp, fp, sb, lsl r2  /* 4006a5b8 */
    lsl r6, sb, r2  /* 4006a5bc */
    orr fp, fp, r6  /* 4006a5c0 */
    mcr p15, #0, fp, c7, c14, #2  /* 4006a5c4 */
    subs sb, sb, #1  /* 4006a5c8 */
    bge .L4006a5ac  /* 4006a5cc */
    subs r4, r4, #1  /* 4006a5d0 */
    bge .L4006a5a8  /* 4006a5d4 */
.L4006a5d8:
    add sl, sl, #2  /* 4006a5d8 */
    cmp r3, sl  /* 4006a5dc */
    bgt .L4006a56c  /* 4006a5e0 */
.L4006a5e4:
    mov sl, #0  /* 4006a5e4 */
    mcr p15, #2, sl, c0, c0, #0  /* 4006a5e8 */
    dsb st  /* 4006a5ec */
    isb sy  /* 4006a5f0 */
    pop {r4, r5, r6, r7, r8, sb, sl, fp}  /* 4006a5f4 */
    bx lr  /* 4006a5f8 */
    .size func_4006a550, . - func_4006a550
