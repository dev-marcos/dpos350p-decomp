/* sec_40030060: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.40030060, "ax", %progbits
/* ---- asm/func_400300e8.s */
    .syntax unified
    .arm
    .global func_400300e8
    .type func_400300e8, %function
func_400300e8:  /* 0x400300e8 */
.Lstart_400300e8:
    push {r4, r5, lr}  /* 400300e8 */
    cmp r0, #1  /* 400300ec */
    ldr r2, .Lp_40030f64  /* 400300f0 */
    mov r3, #0  /* 400300f4 */
    rsbeq r1, r1, #0  /* 400300f8 */
    mov lr, #0  /* 400300fc */
    add r4, r2, #136, #28  /* 40030100 */
.L40030104:
    ldrsh r5, [r4], #2  /* 40030104 */
    cmp r5, r1  /* 40030108 */
    beq .L40030120  /* 4003010c */
    add lr, lr, #1  /* 40030110 */
    cmp lr, #0x18  /* 40030114 */
    blt .L40030104  /* 40030118 */
    b .L40030138  /* 4003011c */
.L40030120:
    add r3, r2, #136, #28  /* 40030120 */
    mov r1, #0  /* 40030124 */
    add ip, r3, lr, lsl #1  /* 40030128 */
    mov r3, #1  /* 4003012c */
    strh r1, [ip]  /* 40030130 */
    mov ip, lr  /* 40030134 */
.L40030138:
    mov lr, #0  /* 40030138 */
    movw r1, #0x8ae  /* 4003013c */
    cmp ip, #0x18  /* 40030140 */
    strh lr, [r2, r1]  /* 40030144 */
    bge .L40030168  /* 40030148 */
    add r4, r2, #136, #28  /* 4003014c */
    add r1, r4, ip, lsl #1  /* 40030150 */
    rsb ip, ip, #0x18  /* 40030154 */
.L40030158:
    ldrsh lr, [r1, #2]  /* 40030158 */
    subs ip, ip, #1  /* 4003015c */
    strh lr, [r1], #2  /* 40030160 */
    bne .L40030158  /* 40030164 */
.L40030168:
    cmp r3, #0  /* 40030168 */
    beq .L400301a4  /* 4003016c */
    cmp r0, #1  /* 40030170 */
    bne .L40030194  /* 40030174 */
    movw r0, #0x801  /* 40030178 */
    ldrb r1, [r2, r0]  /* 4003017c */
    cmp r1, #0  /* 40030180 */
    beq .L400301a4  /* 40030184 */
    sub r1, r1, #1  /* 40030188 */
    strb r1, [r2, r0]  /* 4003018c */
    pop {r4, r5, pc}  /* 40030190 */
.L40030194:
    ldrb r0, [r2, #0x800]  /* 40030194 */
    cmp r0, #0  /* 40030198 */
    subne r0, r0, #1  /* 4003019c */
    strbne r0, [r2, #0x800]  /* 400301a0 */
.L400301a4:
    pop {r4, r5, pc}  /* 400301a4 */
    .size func_400300e8, . - func_400300e8
/* literals of measure_item_draw (linked from C) read by the assembly around it */
    .balign 4
.Lp_40030f64:
    .word 0x40544e68
